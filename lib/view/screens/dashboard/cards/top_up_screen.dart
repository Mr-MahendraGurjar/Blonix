import 'dart:async';
import 'package:blonix/constant/card_constant.dart';
import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/models/crypto_balance_model.dart';
import 'package:blonix/view/screens/dashboard/cards/deposit_successful_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:dio/dio.dart';

class TopUpScreen extends StatefulWidget {
  final Map<String, dynamic> cardData;

  const TopUpScreen({super.key, required this.cardData});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  final TextEditingController _amountController = TextEditingController();
  final WalletRepository _walletRepository = WalletRepository();
  String _amount = "";
  bool _isMaxSelected = false;
  String? _maxAmountSet; // Amount string when set from wallet (for Max button state)
  bool _isValidAmount = true;
  bool _isLoading = false;
  bool _isLoadingMax = false;
  bool _isLoadingFee = false;
  double? _fee = 0.0;
  double? _totalCharge = 0.0;
  Timer? _feeCalculationTimer;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() {
      setState(() {
        _amount = _amountController.text;
        _isValidAmount = true;
        _isMaxSelected = _maxAmountSet != null && _amount == _maxAmountSet;
      });
      _calculateFeeDebounced();
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _feeCalculationTimer?.cancel();
    super.dispose();
  }

  void _calculateFeeDebounced() {
    _feeCalculationTimer?.cancel();
    _feeCalculationTimer = Timer(const Duration(milliseconds: 500), () {
      _calculateFee();
    });
  }

  Future<void> _calculateFee() async {
    final amountText = _amountController.text.trim();
    if (amountText.isEmpty) {
      setState(() {
        _fee = 0.0;
        _totalCharge = 0.0;
        _isLoadingFee = false;
      });
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      setState(() {
        _fee = 0.0;
        _totalCharge = 0.0;
        _isLoadingFee = false;
      });
      return;
    }

    setState(() => _isLoadingFee = true);

    try {
      final token = await _getToken();
      if (token == null) {
        setState(() {
          _fee = 0.0;
          _totalCharge = amount;
          _isLoadingFee = false;
        });
        return;
      }

      final response = await CardRepository().calculateRechargeFee(
        token: token,
        cardId: widget.cardData['cardId'],
        amount: amount,
      );

      if (mounted) {
        // Handle different possible response formats
        if (response is Map<String, dynamic>) {
          // The API returns: { status: "success", data: { feeAmount: 0.28, totalCharge: 14.28, ... } }
          final fee = response['data']?['feeAmount'] ?? 
                     response['data']?['fee'] ?? 
                     response['feeAmount'] ??
                     response['rechargeFee'] ?? 
                     response['fee'] ??
                     0.0;
          
          final totalCharge = response['data']?['totalCharge'] ?? 
                             response['totalCharge'] ??
                             amount;
          
          final feeValue = (fee is num) ? fee.toDouble() : (double.tryParse(fee.toString()) ?? 0.0);
          final totalChargeValue = (totalCharge is num) ? totalCharge.toDouble() : (double.tryParse(totalCharge.toString()) ?? amount);
          
          setState(() {
            _fee = feeValue;
            _totalCharge = totalChargeValue;
          });
        } else {
          setState(() {
            _fee = 0.0;
            _totalCharge = amount;
          });
        }
      }
    } catch (e) {
      // On error, default to 0 fee
      if (mounted) {
        setState(() {
          _fee = 0.0;
          _totalCharge = amount;
        });
      }
    } finally {
      if (mounted) {
        setState(() => _isLoadingFee = false);
      }
    }
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  /// Fetches wallet balance from API and sets the amount in the text field (Max button).
  Future<void> _fetchWalletAndSetMax() async {
    if (_isLoadingMax) return;
    setState(() => _isLoadingMax = true);
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        if (mounted) {
          CustomSnackBar.showError(
            context,
            message: context.t.apply_card.auth_token_missing,
          );
        }
        return;
      }
      final response = await _walletRepository.getCryptoBalance(token);
      if (response is! Map || response['success'] != true) {
        if (mounted) {
          CustomSnackBar.showError(
            context,
            message: context.t.apply_card.something_went_wrong,
          );
        }
        return;
      }
      final data = response['data'];
      if (data == null || data is! Map<String, dynamic>) {
        if (mounted) {
          CustomSnackBar.showError(
            context,
            message: context.t.apply_card.something_went_wrong,
          );
        }
        return;
      }
      final balanceData = CryptoBalanceData.fromJson(data);
      final balance = balanceData.mainBalance;
      final amountStr = balance.toStringAsFixed(2);
      if (mounted) {
        setState(() {
          _amountController.text = amountStr;
          _maxAmountSet = amountStr;
          _isMaxSelected = true;
        });
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoadingMax = false);
      }
    }
  }

  Future<void> _rechargeCard() async {
    final double? amount = double.tryParse(_amount);
    if (amount == null || amount < 10 || amount > 100000) {
      setState(() {
        _isValidAmount = false;
      });
      return;
    }

    setState(() => _isLoading = true);

    final token = await _getToken();
    if (token == null) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      await CardRepository().rechargeCard(
        token: token,
        cardId: widget.cardData['cardId'],
        amount: _amountController.text,
      );

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DepositSuccessfulScreen(
              amount: amount,
              cardId: widget.cardData['cardId'],
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = context.t.cards.top_up.error_generic;
        
        // Extract the actual error message from the exception
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          // ApiService throws Exception with the actual error message
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        
        CustomSnackBar.showError(
          context,
          message: errorMessage,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: MyText(
          text: context.t.cards.top_up.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Card Preview (Small)
                  Center(
                    child: SizedBox(
                      height: 100, // Smaller height for preview
                      width: 160,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          CardConstant.isVirtualCard(widget.cardData)
                              ? Assets.virtualCardImg
                              : Assets.physicalCardImg,
                          fit: CardConstant.isVirtualCard(widget.cardData)
                              ? BoxFit.contain
                              : BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Card Selector / Display
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MyText(
                          text:
                              "${CardConstant.isVirtualCard(widget.cardData) ? context.t.cards.virtual_card : context.t.cards.physical_card} .. ${widget.cardData['cardNumber']?.toString().length != null && widget.cardData['cardNumber'].toString().length >= 4 ? widget.cardData['cardNumber'].toString().substring(widget.cardData['cardNumber'].toString().length - 4) : ''}",
                          size: 12,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Card Balance
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: context.t.cards.card_balance,
                          size: 12,
                          color: Colors.grey,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            MyText(
                              text:
                                  "${widget.cardData['cardBalance']?.toString().split('.').first ?? '0'}.",
                              // Dynamic data
                              size: 32,
                              weight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            MyText(
                              text:
                                  (widget.cardData['cardBalance']
                                          ?.toString()
                                          .contains('.') ??
                                      false)
                                  ? widget.cardData['cardBalance']
                                        .toString()
                                        .split('.')
                                        .last
                                  : "00",
                              size: 32,
                              weight: FontWeight.bold,
                              color: const Color(0xFFA0A0A0),
                              // Lighter grey part
                              fontFamily: "SFPRODISPLAY",
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6.0),
                              child: MyText(
                                text:
                                    widget.cardData['cardCurrency'] ??
                                    context.t.dashboard.apply_card.price
                                        .split(' ')
                                        .last,
                                size: 16,
                                weight: FontWeight.w600,
                                color: Colors.grey,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Top-Up Amount Input
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: context.t.cards.top_up.amount_label,
                          size: 14,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        MyText(
                          text: context.t.cards.top_up.min_amount,
                          size: 10,
                          color: Colors.grey,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: _isValidAmount
                                  ? Colors.grey.withValues(alpha: 0.3)
                                  : Colors.red,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  controller: _amountController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "0",
                                    hintStyle: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ),
                              MyText(
                                text:
                                    widget.cardData['cardCurrency'] ??
                                    context.t.dashboard.apply_card.price
                                        .split(' ')
                                        .last,
                                size: 14,
                                color: Colors.grey,
                                fontFamily: "SFPRODISPLAY",
                              ),
                              const SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  if (_isLoadingMax) return;
                                  if (_isMaxSelected) {
                                    _amountController.clear();
                                    setState(() {
                                      _maxAmountSet = null;
                                      _isMaxSelected = false;
                                    });
                                  } else {
                                    _fetchWalletAndSetMax();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _isMaxSelected
                                        ? const Color(0xFFFF4D9E)
                                        : Colors.transparent,
                                    border: _isMaxSelected
                                        ? null
                                        : Border.all(
                                            color: const Color(0xFFFF4D9E),
                                          ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: _isLoadingMax
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Color(0xFFFF4D9E),
                                          ),
                                        )
                                      : MyText(
                                          text: context.t.cards.top_up.max,
                                          size: 12,
                                          color: _isMaxSelected
                                              ? Colors.white
                                              : const Color(0xFFFF4D9E),
                                          weight: FontWeight.bold,
                                          fontFamily: "SFPRODISPLAY",
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Fees & Received
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: context.t.cards.top_up.fees,
                        size: 14,
                        color: Colors.grey,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      MyText(
                        text: _isLoadingFee
                            ? "Loading..."
                            : "${_fee?.toStringAsFixed(2) ?? "0.00"} ${widget.cardData['cardCurrency'] ?? context.t.dashboard.apply_card.price.split(' ').last}",
                        size: 14,
                        color: _isLoadingFee ? Colors.grey : Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: 'Total Amount',
                        size: 16,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      MyText(
                        text: "${_totalCharge?.toStringAsFixed(2) ?? "0.00"} ${widget.cardData['cardCurrency'] ?? context.t.dashboard.apply_card.price.split(' ').last}",
                        size: 16,
                        color: const Color(0xFF2ECC71),
                        fontFamily: "SFPRODISPLAY",
                        weight: FontWeight.bold,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Confirm Button
                  GestureDetector(
                    onTap: _isLoading ? null : _rechargeCard,
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFE050D3),
                            Color(0xFFFF4D9E),
                          ], // Pink gradient
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                MyText(
                                  text: context.t.cards.top_up.confirm,
                                  size: 16,
                                  weight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.send,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
