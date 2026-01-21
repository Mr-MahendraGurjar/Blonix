import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/custom_appbar.dart';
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
    {
      "shortName": "Ethereum",
      "fullName": "Ethereum (ERC20)",
      "fee": "1.00 USDT",
      "arrival": "1m",
      "iconPath": Assets.currencyCryptocurrencyColorEth,
      "iconColor": Colors.blue,
    },
  ];

  double get usdtBalance {
    final walletState = ref.watch(walletProvider);
    return double.tryParse(walletState.usdtBalance) ?? 0.0;
  }

  String get selectedNetworkIcon {
    final network = networks.firstWhere(
      (element) => element['shortName'] == selectedNetwork,
      orElse: () => networks.first,
    );
    return network['iconPath']?.toString() ?? Assets.binanceIcon;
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

                  return GestureDetector(
                    onTap: () {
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

    return true;
  }

  void _handleNext() {
    if (!_canProceed) {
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Amount exceeds available balance (${usdtBalance.toStringAsFixed(2)} USDT)',
          ),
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
            onPressed: () {},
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
                          onTap: _canProceed ? _handleNext : () {},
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
          MyText(
            text: 'Address and Domain Name',
            size: 12,
            color: kAppGreyColor,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 50,
            child: MyTextField(
              controller: addressController,
              hint: "Enter Address & Domain Name",
              marginBottom: 0,
              isFilled: false,
              fbordercolor: kAppGreyColor,
              textInputAction: TextInputAction.next,
              validator: (val) =>
                  val == null || val.isEmpty ? "Required" : null,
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
          Padding(
            padding: const EdgeInsets.only(right: 120),
            child: LiquidGlassLayer(
              settings: const LiquidGlassSettings(
                thickness: 20,
                blur: 10,
                visibility: 2,
                saturation: 1,
                glassColor: Colors.transparent,
              ),
              child: LiquidGlass(
                shape: LiquidRoundedSuperellipse(borderRadius: 20),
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
                        child: CommonImageView(
                          svgPath: selectedNetworkIcon,
                          height: 32,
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
            text: '-\$${usdtBalance.toStringAsFixed(2)}',
            size: 12,
            color: kAppGreyColor,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
                      hintStyle: TextStyle(color: kAppGreyColor, fontSize: 16),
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
          ),
        ],
      ),
    );
  }
}
