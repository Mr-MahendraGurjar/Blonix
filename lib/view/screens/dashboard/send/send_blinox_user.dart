import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/send/transfer_amount_screen.dart';

import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/common_image.dart';
import 'recieve_payment.dart';
import 'qr_scanner_screen.dart';

class SentToBlonixUser extends StatefulWidget {
  const SentToBlonixUser({super.key});

  @override
  State<SentToBlonixUser> createState() => _SentToBlonixUserState();
}

class _SentToBlonixUserState extends State<SentToBlonixUser> {
  int selectedTabIndex = 0;
  final TextEditingController uidController = TextEditingController();
  final List<String> tabs = ['UID', 'Email', 'Phone'];

  @override
  void initState() {
    super.initState();
    uidController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    uidController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^\+?[0-9]{10,15}$').hasMatch(phone);
  }

  bool _isInputValid() {
    String input = uidController.text.trim();
    switch (selectedTabIndex) {
      case 0: // UID
        return input.isNotEmpty;
      case 1: // Email
        return input.isNotEmpty && _isValidEmail(input);
      case 2: // Phone
        return input.isNotEmpty && _isValidPhone(input);
      default:
        return false;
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

        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _buildGlassButton(text: "Recieve", onTap: () {}),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              // Title
              MyText(
                text: "Sent to Blonix User",
                size: 29,
                weight: FontWeight.w500,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),

              SizedBox(height: 20),

              // Tab Bar with Liquid Glass and QR Button
              Row(
                children: [
                  Expanded(child: _buildGlassTabBar()),

                  SizedBox(width: 56),

                  // QR Code Button
                  _buildGlassQRButton(),
                ],
              ),

              SizedBox(height: 20),

              // New Recipient Label
              MyTextField(
                label: "New Recipient",
                hint: tabs[selectedTabIndex],
                controller: uidController,
              ),
              SizedBox(height: 24),

              MyButton.filled(
                buttonText: "Next",
                onTap: () {
                  if (_isInputValid()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TransferAmountScreen(),
                      ),
                    );
                  }
                },
                backgroundColor: _isInputValid() ? kWhiteColor : kAppGreyColor,
                textColor: _isInputValid() ? kAppGreyColor : kWhiteColor,
              ),
              SizedBox(height: 40),

              // Recent Recipients Section
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: kWhiteColor.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: "Recent Recipient",
                        size: 10,
                        fontFamily: "SFPRODISPLAY",
                      ),

                      Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                Assets.imagesNoData,
                                color: kAppGreyColor.withValues(alpha: 0.13),
                                height: 71,
                              ),
                              SizedBox(height: 10),

                              MyText(
                                text: "No Data",
                                size: 10,
                                weight: FontWeight.w500,
                                color: kAppGreyColor,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Liquid Glass Button (Receive)
  Widget _buildGlassButton({
    required String text,
    required VoidCallback onTap,
  }) {
    return Stack(
      children: [
        Container(
          height: 25,
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20),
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
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReceiveScreen()),
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 25,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: MyText(
                    text: text,
                    size: 8,
                    weight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Liquid Glass Tab Bar
  Widget _buildGlassTabBar() {
    return Stack(
      children: [
        Container(
          height: 38,
          decoration: BoxDecoration(
            color: Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(28),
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
            child: Container(
              height: 38,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = selectedTabIndex == index;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTabIndex = index;
                          uidController.clear();
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 250),
                        margin: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.black : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Center(
                          child: MyText(
                            text: tabs[index],
                            size: 14,
                            weight: FontWeight.w500,
                            color: isSelected
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.6),
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Liquid Glass QR Button
  Widget _buildGlassQRButton() {
    return Stack(
      children: [
        Container(
          width: 56,
          height: 38,
          decoration: BoxDecoration(
            color: Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(28),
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
            child: InkWell(
              onTap: () async {
                final scannedCode = await Navigator.push<String>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QRScannerScreen(),
                  ),
                );
                if (scannedCode != null) {
                  setState(() {
                    uidController.text = scannedCode;
                  });
                }
              },
              borderRadius: BorderRadius.circular(28),
              child: Container(
                width: 56,
                height: 38,
                decoration: BoxDecoration(
                  color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [CommonImageView(svgPath: Assets.iconsQr)],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
