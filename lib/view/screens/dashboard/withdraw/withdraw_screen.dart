import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/custom_appbar.dart';
import 'select_network_screen.dart';
import 'confirm_withdrawal_screen.dart';
import '../send/qr_scanner_screen.dart';
import '../../../../providers/wallet_provider.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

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

class _WithdrawScreenState extends ConsumerState<WithdrawScreen> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  String selectedNetwork = 'BNB Smart Chain';
  String selectedNetworkFullName = 'BNB Smart Chain (BEP20)';

  double get usdtBalance {
    final walletState = ref.watch(walletProvider);
    return double.tryParse(walletState.usdtBalance) ?? 0.0;
  }

  @override
  void dispose() {
    addressController.dispose();
    amountController.dispose();
    super.dispose();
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

  Future<void> _selectNetwork() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => const SelectNetworkScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        selectedNetwork = result['shortName'] ?? selectedNetwork;
        selectedNetworkFullName = result['fullName'] ?? selectedNetworkFullName;
      });
    }
  }

  void _setMaxAmount() {
    setState(() {
      amountController.text = usdtBalance.toStringAsFixed(2);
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
    
    // Allow proceeding even if amount exceeds balance (will be validated at API level)
    // But show a warning if amount is greater than balance
    return true;
  }

  void _handleNext() {
    if (!_canProceed) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields with valid values'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final amount = double.tryParse(amountController.text.trim());
    if (amount != null && amount > usdtBalance) {
      // Show warning but allow to proceed
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Amount exceeds available balance (${usdtBalance.toStringAsFixed(2)} USDT)'),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 3),
        ),
      );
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
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Enter Address Section
              _buildAddressSection(),

              const SizedBox(height: 16),

              // Select Network Section
              _buildNetworkSection(),

              const SizedBox(height: 16),

              // Amount Section
              _buildAmountSection(),

              const SizedBox(height: 40),

              // Next Button
              MyButton.filled(
                buttonText: 'Next',
                backgroundColor: _canProceed ? kWhiteColor : kAppGreyColor,
                onTap: _canProceed ? _handleNext : () {},
              ),

              const SizedBox(height: 20),
            ],
          ),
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
              Row(
                children: [
                  _buildActionButton(
                    icon: Assets.iconsShare,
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
            ],
          ),
          const SizedBox(height: 8),
          MyText(
            text: 'Address and Domain Name',
            size: 12,
            color: kAppGreyColor,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: kAppBGColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: TextField(
              controller: addressController,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'SFPRODISPLAY',
              ),
              decoration: const InputDecoration(
                hintText: 'Enter Address & Domain Name',
                hintStyle: TextStyle(
                  color: kAppGreyColor,
                  fontSize: 14,
                ),
                border: InputBorder.none,
              ),
              onChanged: (value) => setState(() {}),
            ),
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
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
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
            MyText(
              text: label,
              size: 12,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkSection() {
    return GestureDetector(
      onTap: _selectNetwork,
      child: Stack(
        children: [
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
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
              shape: LiquidRoundedSuperellipse(borderRadius: 12),
              child: Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.diamond,
                        color: Colors.amber,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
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
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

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
            text: '-\$${usdtBalance.toStringAsFixed(2)}',
            size: 12,
            color: kAppGreyColor,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: kAppBGColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
                    onChanged: (value) => setState(() {}),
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.pink.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: 'Max',
                      size: 12,
                      weight: FontWeight.w500,
                      color: Colors.pink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}