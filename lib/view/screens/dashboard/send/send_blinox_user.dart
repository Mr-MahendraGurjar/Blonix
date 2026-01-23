import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/send/transfer_amount_screen.dart';

import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../../../generated/assets.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/common_image.dart';
import 'recieve_payment.dart';
import 'qr_scanner_screen.dart';
import 'transfer_history_screen.dart';

class SentToBlonixUser extends StatefulWidget {
  const SentToBlonixUser({super.key});

  @override
  State<SentToBlonixUser> createState() => _SentToBlonixUserState();
}

class _SentToBlonixUserState extends State<SentToBlonixUser> {
  int selectedTabIndex = 0;
  final TextEditingController uidController = TextEditingController();
  final List<String> tabs = [
    'UID',
    'Email',
    'Phone',
  ]; // Keeping these hardcoded or localized? Probably generic.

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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TransferHistoryScreen(),
                ),
              );
            },
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _buildGlassButton(
              text: t.dashboard.send.receive,
              onTap: () {},
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () {
          // Dismiss keyboard when tapping outside
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              SizedBox(height: 20),
              // Title
              MyText(
                text: t.dashboard.send.title,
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
                label: t.dashboard.send.new_recipient,
                hint: tabs[selectedTabIndex],
                controller: uidController,
              ),
              SizedBox(height: 24),

              MyButton.filled(
                buttonText: t.dashboard.send.next,
                onTap: () {
                  if (_isInputValid()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TransferAmountScreen(
                          toUniqueId: uidController.text.trim(),
                          recipientType: tabs[selectedTabIndex],
                        ),
                      ),
                    );
                  }
                },
                backgroundColor: _isInputValid() ? kWhiteColor : kAppGreyColor,
                textColor: _isInputValid() ? kAppGreyColor : kWhiteColor,
              ),
              SizedBox(height: 40),

           
            ],
          ),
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
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 0.5,
                ),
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
                            text: tabs[index], // Keeping these generic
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
                if (scannedCode != null && scannedCode.isNotEmpty) {
                  // Validate the scanned code based on current tab
                  bool isValid = false;
                  switch (selectedTabIndex) {
                    case 0: // UID
                      isValid = scannedCode.isNotEmpty;
                      break;
                    case 1: // Email
                      isValid = _isValidEmail(scannedCode);
                      break;
                    case 2: // Phone
                      isValid = _isValidPhone(scannedCode);
                      break;
                  }
                  
                  if (isValid) {
                    // Navigate directly to transfer amount screen
                    if (mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TransferAmountScreen(
                            toUniqueId: scannedCode,
                            recipientType: tabs[selectedTabIndex],
                          ),
                        ),
                      );
                    }
                  } else {
                    // If invalid, show error and set in text field for user to correct
                    if (mounted) {
                      setState(() {
                        uidController.text = scannedCode;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Invalid ${tabs[selectedTabIndex]} format'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                }
              },
              borderRadius: BorderRadius.circular(28),
              child: Container(
                width: 56,
                height: 38,
                decoration: BoxDecoration(
                  color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 0.5,
                  ),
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
