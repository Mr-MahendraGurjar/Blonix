import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/utils/payment_qr_parser.dart';
import 'package:blonix/view/screens/dashboard/send/set_amount_screen.dart';
import 'package:blonix/view/widgets/custom_glass_button_widget.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/qr_share_screen.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/common_image.dart';

class ReceiveScreen extends ConsumerStatefulWidget {
  const ReceiveScreen({super.key});

  @override
  ConsumerState<ReceiveScreen> createState() => _ReceiveScreenState();
}

class _ReceiveScreenState extends ConsumerState<ReceiveScreen> {
  String? amountValue; // null means no amount set
  String selectedCurrency = 'USDT';
  bool _isLoadingProfile = false;

  @override
  void initState() {
    super.initState();
    // Fetch profile if not already loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ensureProfileLoaded();
    });
  }

  Future<void> _ensureProfileLoaded() async {
    final userProfile = ref.read(authProvider).userProfile;
    if (userProfile == null || userProfile['email'] == null) {
      setState(() => _isLoadingProfile = true);
      await ref.read(authProvider.notifier).fetchProfile(context);
      if (mounted) {
        setState(() => _isLoadingProfile = false);
      }
    }
  }

  // Get QR code data with user email and optional amount
  String _getQrData(String? userEmail) {
    final email = userEmail ?? '';
    return buildPaymentQrData(
      email: email,
      amount: amountValue,
      currency: selectedCurrency,
    );
  }

  // Navigate to Set Amount Screen and get the result
  Future<void> _navigateToSetAmount() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SetAmountScreen(
          initialAmount: amountValue,
          initialCurrency: selectedCurrency,
        ),
      ),
    );

    // If result is returned, update the amount
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        amountValue = result['amount'];
        selectedCurrency = result['currency'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get current user's email from auth provider
    final userProfile = ref.watch(authProvider).userProfile;
    final userEmail = userProfile?['email'] as String?;

    // Check if email is available
    final hasValidEmail = userEmail != null && userEmail.isNotEmpty;

    // Check if amount is set
    bool hasAmount =
        amountValue != null && amountValue!.isNotEmpty && amountValue != '0';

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
        // actions: [
        //   IconButton(
        //     onPressed: () {},
        //     icon: CommonImageView(svgPath: Assets.iconsRefresh),
        //   ),
        // ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: context.t.send.receive,
                size: 29,
                weight: FontWeight.w500,
                fontFamily: "SFPRODISPLAY",
              ),
              MyText(
                text: hasAmount
                    ? context.t.send.receive_crypto_wallet
                    : context.t.send.scan_to_pay,
                size: 10,
                weight: FontWeight.w400,
                color: kAppGreyColor,
                fontFamily: "SFPRODISPLAY",
              ),

              SizedBox(height: 14),

              // QR Code Container
              Center(
                child: Container(
                  padding: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: kAppTextColor.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      MyText(
                        text: context.t.send.scan_to_pay,
                        size: 12,
                        weight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.7),
                        fontFamily: "SFPRODISPLAY",
                      ),

                      SizedBox(height: 24),

                      // QR Code with Center Icon
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: _isLoadingProfile
                                ? SizedBox(
                                    width: 250,
                                    height: 250,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: kAppPrimaryColor,
                                      ),
                                    ),
                                  )
                                : hasValidEmail
                                ? QrImageView(
                                    data: _getQrData(userEmail),
                                    version: QrVersions.auto,
                                    size: 250.0,
                                    backgroundColor: Colors.black,
                                    eyeStyle: const QrEyeStyle(
                                      eyeShape: QrEyeShape.square,
                                      color: kWhiteColor,
                                    ),
                                    dataModuleStyle: const QrDataModuleStyle(
                                      dataModuleShape: QrDataModuleShape.square,
                                      color: kWhiteColor,
                                    ),
                                  )
                                : SizedBox(
                                    width: 250,
                                    height: 250,
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.error_outline,
                                            size: 48,
                                            color: Colors.grey,
                                          ),
                                          SizedBox(height: 12),
                                          Text(
                                            'Unable to load QR code.\nPlease try again.',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                          ),
                          // Center Icon Overlay (only show if email is valid and not loading)
                          // if (hasValidEmail && !_isLoadingProfile)
                          //   Container(
                          //     width: 60,
                          //     height: 60,
                          //     decoration: BoxDecoration(
                          //       // color: Color(0xFF00D9C8), // Turquoise color
                          //       shape: BoxShape.circle,
                          //     ),
                          //     child: CommonImageView(
                          //       svgPath: Assets.currencyCryptocurrencyColorUsdt,
                          //       height: 35,
                          //       width: 35,
                          //     ),
                          //   ),
                        ],
                      ),

                      // Show Amount and Currency if set
                      if (hasAmount) ...[
                        SizedBox(height: 20),
                        // Currency Badge
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: kAppTextColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: CommonImageView(
                                  svgPath:
                                      Assets.currencyCryptocurrencyColorUsdt,
                                  height: 16,
                                  width: 16,
                                ),
                              ),
                              SizedBox(width: 6),
                              MyText(
                                text: selectedCurrency,
                                size: 12,
                                weight: FontWeight.w500,
                                color: kAppTextColor,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        // Amount Display
                        MyText(
                          text: "\$ ${_formatAmount(amountValue!)}",
                          size: 36,
                          weight: FontWeight.w600,
                          color: kAppTextColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              SizedBox(height: 18),

              // Buttons Container
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  color: kWhiteColor.withValues(alpha: 0.07),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      // Set Amount / Edit Amount Button
                      Expanded(
                        child: CustomGlassButtonWidget(
                          text: hasAmount
                              ? context.t.send.edit_amount
                              : context.t.send.set_amount,
                          isDark: true,
                          icon: hasAmount ? Assets.edit : Assets.setAmountIcons,
                          onTap: _navigateToSetAmount,
                        ),
                      ),

                      SizedBox(width: 16),

                      // Share QR Code Button
                      Expanded(
                        child: CustomGlassButtonWidget(
                          text: context.t.send.share_qr_code,
                          isDark: false,
                          icon: Assets.iconsE,
                          onTap: () {
                            if (!hasValidEmail) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Unable to share QR code. Please try again.',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                            // Share QR code functionality
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => QrShareScreen(
                                  title: '',
                                  subtitle: 'Scan with the BLONIX App to pay',
                                  amount: hasAmount
                                      ? _formatAmount(amountValue!)
                                      : '0',
                                  tokenSymbol: selectedCurrency,
                                  qrImagePath: Assets.imagesQrCode,
                                  qrData: _getQrData(userEmail),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Format amount with commas
  String _formatAmount(String amount) {
    try {
      final value = double.parse(amount);
      if (value == value.toInt()) {
        return value.toInt().toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
      }
      return value
          .toStringAsFixed(2)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    } catch (e) {
      return amount;
    }
  }
}
