import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../generated/assets.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_snackbar.dart';
import 'confirm_withdrawal_screen.dart';
import 'withdrawal_history_screen.dart';
import '../send/qr_scanner_screen.dart';
import '../../../../providers/wallet_provider.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../deposit/deposit_details_screen.dart';

class WithdrawScreen extends ConsumerStatefulWidget {
  final String currencyCode;
  final String currencySymbol;

  const WithdrawScreen({
    super.key,
    required this.currencyCode,
    required this.currencySymbol,
  });

  @override
  ConsumerState<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends ConsumerState<WithdrawScreen>
    with TickerProviderStateMixin {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final GlobalKey _addressFieldKey = GlobalKey();
  final GlobalKey _amountFieldKey = GlobalKey();
  late AnimationController _addressShakeController;
  late Animation<double> _addressShakeAnimation;
  late AnimationController _amountShakeController;
  late Animation<double> _amountShakeAnimation;
  bool _showAddressError = false;
  bool _showAmountError = false;
  String? _amountErrorMessage;
  String selectedNetwork = 'BNB Smart Chain';
  String selectedNetworkFullName = 'BNB Smart Chain (BEP20)';

  @override
  void initState() {
    super.initState();
    _addressShakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _addressShakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _addressShakeController,
        curve: Curves.elasticOut,
      ),
    );
    _amountShakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _amountShakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _amountShakeController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    addressController.dispose();
    amountController.dispose();
    _addressShakeController.dispose();
    _amountShakeController.dispose();
    super.dispose();
  }

  void _triggerAddressShake() {
    HapticFeedback.mediumImpact();
    if (_addressShakeController.isAnimating) {
      _addressShakeController.stop();
    }
    _addressShakeController.reset();
    _addressShakeController.forward().then((_) {
      _addressShakeController.reset();
    });
  }

  void _triggerAmountShake() {
    HapticFeedback.mediumImpact();
    if (_amountShakeController.isAnimating) {
      _amountShakeController.stop();
    }
    _amountShakeController.reset();
    _amountShakeController.forward().then((_) {
      _amountShakeController.reset();
    });
  }

  void _triggerBothShake() {
    HapticFeedback.mediumImpact();
    // Trigger both animations simultaneously but with slight delay for visual difference
    _triggerAddressShake();
    Future.delayed(const Duration(milliseconds: 50), () {
      _triggerAmountShake();
    });
  }

  final List<Map<String, dynamic>> networks = [
    {
      "shortName": "BNB Smart Chain",
      "fullName": "BNB Smart Chain (BEP20)",
      "fee": "1.00 USDT",
      "arrival": "1m",
      "iconPath": Assets.binanceIcon,
      "iconColor": Colors.amber,
    },
    {
      "shortName": "Tron",
      "fullName": "Tron (TRC20)",
      "fee": "5.00 USDT",
      "arrival": "1m",
      "iconPath": Assets.currencyCryptocurrencyColorUsdt,
      "iconColor": Colors.red,
    },
    // {
    //   "shortName": "Ethereum",
    //   "fullName": "Ethereum (ERC20)",
    //   "fee": "1.00 USDT",
    //   "arrival": "1m",
    //   "iconPath": Assets.currencyCryptocurrencyColorEth,
    //   "iconColor": Colors.blue,
    // },
  ];

  double get mainBalance {
    final walletState = ref.watch(walletProvider);
    return double.tryParse(walletState.mainBalance) ?? 0.0;
  }

  String get selectedNetworkIcon {
    final network = networks.firstWhere(
      (element) => element['shortName'] == selectedNetwork,
      orElse: () => networks.first,
    );
    return network['iconPath']?.toString() ?? Assets.binanceIcon;
  }

  void _pasteAddress() async {
    final clipboardData = await Clipboard.getData('text/plain');
    if (clipboardData?.text != null) {
      setState(() {
        addressController.text = clipboardData!.text!;
      });
    }
  }

  Future<void> _scanQRCode() async {
    final scannedCode = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );
    if (scannedCode != null && scannedCode.isNotEmpty) {
      setState(() {
        addressController.text = scannedCode;
      });
    }
  }

  Future<void> _openTronWalletAddress() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (mounted) {
          Navigator.of(context).pop(); // dismiss loader
          CustomSnackBar.showError(
            context,
            message: 'Please sign in again',
          );
        }
        return;
      }
      final response =
          await WalletRepository().getWallet(token, network: 'TRON');

      if (!mounted) return;
      Navigator.of(context).pop(); // dismiss loader

      if (response is! Map || response['success'] != true) {
        final msg = response is Map
            ? (response['message']?.toString() ?? 'Could not load Tron address')
            : 'Could not load Tron address';
        CustomSnackBar.showError(context, message: msg);
        return;
      }
      final walletData = response['data'] as Map<String, dynamic>?;
      final address = walletData?['address']?.toString() ?? '';
      if (address.isEmpty) {
        CustomSnackBar.showError(
          context,
          message: 'Could not load Tron address',
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DepositDetailsScreen(
            network: 'Tron (TRC20)',
            overrideAddress: address,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop(); // dismiss loader on error
        CustomSnackBar.showError(
          context,
          message: 'Failed to load Tron wallet. Please try again.',
        );
      }
    }
  }

  Future<void> _selectNetwork() async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildNetworkBottomSheet(),
    );
  }

  Widget _buildNetworkBottomSheet() {
    return Container(
      decoration: BoxDecoration(
        color: kAppBGColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText(
                    text: 'Select Network',
                    size: 20,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Network list
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: networks.map((network) {
                  final isSelected = selectedNetwork == network['shortName'];
                  final isTron =
                      (network['shortName']?.toString() ?? '') == 'Tron';

                  return GestureDetector(
                    onTap: () async {
                      if (isTron) {
                        Navigator.pop(context);
                        await _openTronWalletAddress();
                        return;
                      }
                      setState(() {
                        selectedNetwork =
                            network['shortName']?.toString() ?? '';
                        selectedNetworkFullName =
                            network['fullName']?.toString() ?? '';
                      });
                      Navigator.pop(context);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: kLightBlockColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? kAppGreenColor
                              : kAppTextColor.withValues(alpha: 0.1),
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText(
                                  text: network['fullName']?.toString() ?? '',
                                  size: 16,
                                  weight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    MyText(
                                      text: 'Fee',
                                      size: 12,
                                      color: kAppTextColor.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                    const Spacer(),
                                    MyText(
                                      text: network['fee']?.toString() ?? '',
                                      size: 12,
                                      color: kAppTextColor,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    MyText(
                                      text: 'Est. arrival',
                                      size: 12,
                                      color: kAppTextColor.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                    const Spacer(),
                                    MyText(
                                      text:
                                          network['arrival']?.toString() ?? '',
                                      size: 12,
                                      color: kAppTextColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _setMaxAmount() {
    setState(() {
      amountController.text = mainBalance.toStringAsFixed(2);
    });
  }

  bool get _canProceed {
    final address = addressController.text.trim();
    final amountText = amountController.text.trim();

    if (address.isEmpty || amountText.isEmpty) {
      return false;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      return false;
    }

    return true;
  }

  void _handleNext() {
    final address = addressController.text.trim();
    final amountText = amountController.text.trim();

    // Reset error states
    setState(() {
      _showAddressError = false;
      _showAmountError = false;
      _amountErrorMessage = null;
    });

    // Check if address is empty
    bool addressEmpty = address.isEmpty;
    bool amountEmpty = amountText.isEmpty;

    // Check if amount is empty or zero
    final amount = double.tryParse(amountText);
    bool amountInvalid = amountText.isEmpty || amount == null || amount <= 0;

    // If both fields are empty, trigger both shakes
    if (addressEmpty && amountEmpty) {
      setState(() {
        _showAddressError = true;
        _showAmountError = true;
        _amountErrorMessage = 'Please enter a valid amount';
      });
      _triggerBothShake();
      CustomSnackBar.showError(
        context,
        message: 'Please fill in all required fields',
      );
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showAddressError = false;
            _showAmountError = false;
            _amountErrorMessage = null;
          });
        }
      });
      return;
    }

    // If only address is empty
    if (addressEmpty) {
      setState(() {
        _showAddressError = true;
      });
      _triggerAddressShake();
      CustomSnackBar.showError(
        context,
        message: 'Please enter the withdrawal address',
      );
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showAddressError = false;
          });
        }
      });
      return;
    }

    // If only amount is empty or invalid
    if (amountInvalid) {
      setState(() {
        _showAmountError = true;
        _amountErrorMessage = 'Please enter a valid amount';
      });
      _triggerAmountShake();
      CustomSnackBar.showError(
        context,
        message: 'Please enter a valid amount',
      );
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showAmountError = false;
            _amountErrorMessage = null;
          });
        }
      });
      return;
    }

    // Check minimum amount (10)
    if (amount < 10) {
      setState(() {
        _showAmountError = true;
        _amountErrorMessage = 'Minimum withdrawal amount is 10 ${widget.currencyCode}';
      });
      _triggerAmountShake();
      CustomSnackBar.showError(
        context,
        message: 'Minimum withdrawal amount is 10 ${widget.currencyCode}',
      );
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showAmountError = false;
            _amountErrorMessage = null;
          });
        }
      });
      return;
    }

    if (amount > mainBalance) {
      setState(() {
        _showAmountError = true;
        _amountErrorMessage = 'Amount exceeds available balance';
      });
      _triggerAmountShake();
      CustomSnackBar.showError(
        context,
        message:
            'Amount exceeds available balance (${mainBalance.toStringAsFixed(2)} ${widget.currencyCode})',
      );
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showAmountError = false;
            _amountErrorMessage = null;
          });
        }
      });
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmWithdrawalScreen(
          currencyCode: widget.currencyCode,
          toAddress: addressController.text.trim(),
          amount: amountController.text.trim(),
          network: selectedNetworkFullName,
          networkShortName: selectedNetwork,
          networkIcon: selectedNetworkIcon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: 'Withdraw',
        context: context,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WithdrawalHistoryScreen(),
                ),
              );
            },
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        _buildAddressSection(),
                        const SizedBox(height: 16),
                        _buildNetworkSection(),
                        const SizedBox(height: 16),
                        _buildAmountSection(),
                        const Spacer(),
                        const SizedBox(height: 20),
                        MyButton.filled(
                          buttonText: 'Next',
                          backgroundColor: _canProceed
                              ? kWhiteColor
                              : kAppGreyColor,
                          onTap: _handleNext,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAddressSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: 'Enter Address',
                size: 16,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
              Container(
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: kAppGreyColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    _buildActionButton(
                      icon: Assets.copyIcon,
                      label: 'Paste',
                      onTap: _pasteAddress,
                    ),
                    const SizedBox(width: 8),
                    _buildActionButton(
                      icon: Assets.iconsQr,
                      label: 'Scan',
                      onTap: _scanQRCode,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          MyText(text: 'Address', size: 12, color: kAppGreyColor),
          const SizedBox(height: 12),
          AnimatedBuilder(
            animation: _addressShakeAnimation,
            builder: (context, child) {
              final progress = _addressShakeAnimation.value;
              // Horizontal shake for address field
              final shakeOffset = (progress < 0.5)
                  ? -15 *
                        (progress * 4) // Move left
                  : 15 * ((1 - progress) * 4); // Move right
              return Transform.translate(
                offset: Offset(shakeOffset, 0),
                child: SizedBox(
                  height: 50,
                  key: _addressFieldKey,
                  child: MyTextField(
                    controller: addressController,
                    hint: "Enter Address",
                    marginBottom: 0,
                    isFilled: false,
                    fbordercolor: _showAddressError
                        ? Colors.red
                        : kAppGreyColor,
                    textInputAction: TextInputAction.next,
                    validator: (val) =>
                        val == null || val.isEmpty ? "Required" : null,
                    onChanged: (value) {
                      setState(() {
                        if (value.isNotEmpty) {
                          _showAddressError = false;
                        }
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: kAppBGColor.withAlpha(200),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CommonImageView(svgPath: icon, height: 14),
            const SizedBox(width: 4),
            MyText(text: label, size: 12, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkSection() {
    return GestureDetector(
      onTap: _selectNetwork,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          LiquidGlassLayer(
            settings: const LiquidGlassSettings(
              thickness: 20,
              blur: 10,
              visibility: 2,
              saturation: 1,
              glassColor: Colors.transparent,
            ),
            child: LiquidGlass(
              shape: LiquidRoundedSuperellipse(borderRadius: 20),
              child: IntrinsicHeight(
                child: Container(
                  constraints: const BoxConstraints(minHeight: 60),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xff2C2C2E).withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: CommonImageView(
                          svgPath: selectedNetworkIcon,
                          height: 32,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyText(
                              text: 'Select Network',
                              size: 12,
                              color: kAppGreyColor,
                            ),
                            const SizedBox(height: 2),
                            MyText(
                              text: selectedNetwork,
                              size: 16,
                              weight: FontWeight.w500,
                              color: Colors.white,
                              fontFamily: 'SFPRODISPLAY',
                              maxLines: 2,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_drop_down,
                        color: Colors.white,
                        size: 30,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  final bool _isValidAmount = true;
  Widget _buildAmountSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            text: 'Amount',
            size: 16,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
          const SizedBox(height: 4),
          MyText(
            text: '-\$${mainBalance.toStringAsFixed(2)}',
            size: 12,
            color: kAppGreyColor,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(
                color: _showAmountError
                    ? Colors.red
                    : (_isValidAmount
                          ? Colors.grey.withValues(alpha: 0.3)
                          : Colors.red),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: AnimatedBuilder(
              animation: _amountShakeAnimation,
              builder: (context, child) {
                final progress = _amountShakeAnimation.value;
                // Vertical shake for amount field (different from address)
                final shakeOffsetY = (progress < 0.5)
                    ? -8 *
                          (progress * 4) // Move up
                    : 8 * ((1 - progress) * 4); // Move down
                final shakeOffsetX = (progress < 0.3 || (progress > 0.4 && progress < 0.7))
                    ? -10 * (progress * 2)  // Move left
                    : 10 * ((1 - progress) * 2);  // Move right
                return Transform.translate(
                  offset: Offset(shakeOffsetX, shakeOffsetY),
                  child: Row(
                    key: _amountFieldKey,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: amountController,
                          onTapOutside: (event) {
                            FocusScope.of(context).unfocus();
                          },
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'SFPRODISPLAY',
                          ),
                          decoration: const InputDecoration(
                            hintText: '0.00',
                            hintStyle: TextStyle(
                              color: kAppGreyColor,
                              fontSize: 16,
                            ),
                            border: InputBorder.none,
                          ),
                          onChanged: (value) {
                            setState(() {
                              if (value.isNotEmpty &&
                                  double.tryParse(value) != null &&
                                  double.tryParse(value)! > 0) {
                                _showAmountError = false;
                                _amountErrorMessage = null;
                              }
                            });
                          },
                        ),
                      ),
                      MyText(
                        text: widget.currencyCode,
                        size: 16,
                        weight: FontWeight.w500,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _setMaxAmount,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4D9E),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: MyText(
                            text: 'Max',
                            size: 12,
                            weight: FontWeight.w500,
                            color: kAppTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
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
  }
}
