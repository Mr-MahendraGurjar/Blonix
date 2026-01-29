import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/providers/mpin_provider.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/currency_selector.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/screens/auth/enter_mpin_screen.dart';
import 'package:blonix/view/screens/auth/mpin_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../widgets/my_button.dart';
import '../../../../i18n/strings.g.dart';
import 'success_screen.dart';

class TransferAmountScreen extends ConsumerStatefulWidget {
  final String toUniqueId;
  final String recipientType;
  final String? initialAmount;
  final String? initialCurrency;

  const TransferAmountScreen({
    super.key,
    required this.toUniqueId,
    required this.recipientType,
    this.initialAmount,
    this.initialCurrency,
  });

  @override
  ConsumerState<TransferAmountScreen> createState() => _TransferAmountScreenState();
}

class _TransferAmountScreenState extends ConsumerState<TransferAmountScreen> with SingleTickerProviderStateMixin {
  late String selectedCurrency;
  late TextEditingController amountController;
  final WalletRepository _walletRepository = WalletRepository();
  bool _isLoading = false;
  String? _amountErrorMessage;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    // Initialize with values from QR code if available
    selectedCurrency = widget.initialCurrency ?? 'USDT';
    amountController = TextEditingController(
      text: widget.initialAmount ?? '0',
    );
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _shakeController,
        curve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _triggerShake() {
    HapticFeedback.mediumImpact();
    if (_shakeController.isAnimating) {
      _shakeController.stop();
    }
    _shakeController.reset();
    _shakeController.forward().then((_) {
      _shakeController.reset();
    });
  }

  Future<void> _handleTransfer() async {
    if (_isLoading) return;

    final amountText = amountController.text.trim();
    final amount = double.tryParse(amountText);

    // Reset error state
    setState(() {
      _amountErrorMessage = null;
    });

    // Validate amount
    if (amountText.isEmpty || amount == null || amount <= 0) {
      setState(() {
        _amountErrorMessage = 'Please enter a valid amount';
      });
      _triggerShake();
      if (mounted) {
        CustomSnackBar.showError(
          context,
          message: 'Please enter a valid amount',
        );
      }
      return;
    }

    // Check minimum amount (10)
    if (amount < 10) {
      setState(() {
        _amountErrorMessage = 'Minimum transfer amount is 10 $selectedCurrency';
      });
      _triggerShake();
      if (mounted) {
        CustomSnackBar.showError(
          context,
          message: 'Minimum transfer amount is 10 $selectedCurrency',
        );
      }
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _amountErrorMessage = null;
          });
        }
      });
      return;
    }

    // Check if amount exceeds balance
    final walletState = ref.read(walletProvider);
    final mainBalance = double.tryParse(walletState.mainBalance) ?? 0.0;
    if (amount > mainBalance) {
      setState(() {
        _amountErrorMessage = 'Amount exceeds available balance';
      });
      _triggerShake();
      if (mounted) {
        CustomSnackBar.showError(
          context,
          message: 'Amount exceeds available balance (${mainBalance.toStringAsFixed(2)} $selectedCurrency)',
        );
      }
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _amountErrorMessage = null;
          });
        }
      });
      return;
    }

    // Check if mPIN is enabled
    final mpinNotifier = ref.read(mpinProvider.notifier);
    final pinEnabled = await mpinNotifier.checkPinStatus();

    if (pinEnabled) {
      // Show mPIN verification screen
      if (!mounted) return;
      final verified = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (context) => const EnterMpinScreen()),
      );

      if (verified != true) {
        // User cancelled or PIN verification failed
        return;
      }

      // Small delay to ensure the previous screen is fully popped
      await Future.delayed(const Duration(milliseconds: 100));
    } else {
      // mPIN not set, show setup screen first
      if (!mounted) return;
      final pinSet = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (context) => const MpinScreen(canSkip: false),
        ),
      );

      // If PIN was not set, don't proceed
      if (pinSet != true) {
        return;
      }
    }

    // Proceed with transfer after PIN verification
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null || token.isEmpty) {
        if (mounted) {
          CustomSnackBar.showError(
            context,
            message: 'User not authenticated',
          );
        }
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final response = await _walletRepository.transfer(
        token: token,
        toUniqueId: widget.toUniqueId,
        amount: amount.toStringAsFixed(2),
      );

      if (response['success'] == true) {
        final successMessage = response['message'] ?? 'Transfer successful';
        final transferData = response['data'];
        
        if (mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: successMessage,
          );
        }

        // Navigate to success screen after a short delay
        await Future.delayed(const Duration(milliseconds: 1500));
        
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => SuccessScreen(
                title: t.dashboard.send.success_title,
                paymentTo: widget.toUniqueId,
                amount: amount.toStringAsFixed(2),
                currency: selectedCurrency,
                transactionId: transferData?['transactionId']?.toString(),
                transferData: transferData,
              ),
            ),
          );
        }
      } else {
        throw Exception(response['message'] ?? 'Transfer failed');
      }
    } catch (e) {
      String errorMessage = 'Transfer failed. Please try again.';
      
      if (e is DioException && e.response?.data != null) {
        final responseData = e.response?.data;
        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['error'] ?? 
                        responseData['message'] ?? 
                        errorMessage;
        }
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      if (mounted) {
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
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: MyText(
          text: t.dashboard.send.transfer_amount.title,
          size: 15,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: GestureDetector(
        onTap: () {
          // Dismiss keyboard and remove focus when tapping outside
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
              // Currency Selector
              CurrencySelector(
                currency: selectedCurrency,
                isSelectable: true,
                onCurrencyChanged: (newCurrency) {
                  setState(() => selectedCurrency = newCurrency);
                },
              ),

              const SizedBox(height: 40),

              // Amount Display
              AnimatedBuilder(
                animation: _shakeAnimation,
                builder: (context, child) {
                  final progress = _shakeAnimation.value;
                  final shakeOffset = (progress < 0.5)
                      ? -12 * (progress * 4)
                      : 12 * ((1 - progress) * 4);
                  return Transform.translate(
                    offset: Offset(shakeOffset, 0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            MyText(
                              text: "\$ ",
                              size: 50,
                              weight: FontWeight.bold,
                              color: kAppTextColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            Flexible(
                              child: IntrinsicWidth(
                                child: TextField(
                                  controller: amountController,
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.bold,
                                    color: kAppTextColor,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    contentPadding: EdgeInsets.zero,
                                    isDense: true,
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      if (value.isNotEmpty && double.tryParse(value) != null && double.tryParse(value)! > 0) {
                                        _amountErrorMessage = null;
                                      }
                                    });
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        MyText(
                          text: "0 USD",
                          size: 12,
                          color: kAppGreyColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        // Inline error message
                        if (_amountErrorMessage != null && _amountErrorMessage!.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          MyText(
                            text: _amountErrorMessage!,
                            size: 12,
                            color: Colors.red,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Recipient Chip
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.person,
                      color: Colors.white.withValues(alpha: 0.7),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: t.dashboard.send.recipient,
                          size: 10,
                          color: Colors.white.withValues(alpha: 0.7),
                          fontFamily: "SFPRODISPLAY",
                        ),
                        MyText(
                          text: widget.toUniqueId,
                          size: 12,
                          weight: FontWeight.w500,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: MyButton.icon(
            buttonText: t.dashboard.deposit.button, // "Send Money"
            fontSize: 16,
            fontWeight: FontWeight.w400,
            iconData: Icons.send,
            backgroundColor: _isLoading ? kAppGreyColor : kAppPinkButtonColor,
            onTap: () {
              if (!_isLoading) {
                _handleTransfer();
              }
            },
          ),
        ),
      ),
    );
  }
}
