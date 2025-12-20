import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/custom_glass_button_widget.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/common_image.dart';

class ReceiveScreen extends StatelessWidget {
  const ReceiveScreen({super.key});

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
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: "Receive",
                size: 29,
                weight: FontWeight.w500,
                fontFamily: "SFPRODISPLAY",
              ),
              MyText(
                text: "Receive crypto from Blonix app to pay",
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
                        text: "Scan with the Blonix app to pay",
                        size: 12,
                        weight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.7),
                        fontFamily: "SFPRODISPLAY",
                      ),

                      SizedBox(height: 24),

                      // QR Code
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: QrImageView(
                          data: 'https://blonix.app/receive/user123456',
                          version: QrVersions.auto,
                          size: 250.0,
                          backgroundColor: Colors.white,
                          eyeStyle: const QrEyeStyle(
                            eyeShape: QrEyeShape.square,
                            color: Colors.black,
                          ),
                          dataModuleStyle: const QrDataModuleStyle(
                            dataModuleShape: QrDataModuleShape.square,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 18),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  color: kWhiteColor.withValues(alpha: 0.07),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      // Send Amount Button with Glass Effect
                      Expanded(
                        child: CustomGlassButtonWidget(
                          text: "Send Amount",
                          isDark: true,
                          onTap: () {
                            // Navigate to send screen
                          },
                        ),
                      ),

                      SizedBox(width: 16),

                      // Share QR Code Button with Glass Effect
                      Expanded(
                        child: CustomGlassButtonWidget(
                          text: "Share QR Code",
                          isDark: false,
                          icon: Assets.qrCodeIcon,
                          onTap: () {
                            // Share QR code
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
}
