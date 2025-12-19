import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class PasskeyAuthentication extends StatelessWidget {
  const PasskeyAuthentication({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(
          text: t.create_passkey.title,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),

            CommonImageView(svgPath: Assets.passkeyIc, height: 70, width: 70),
            const SizedBox(height: 20),
            MyText(
              text: t.create_passkey.title,
              size: 20,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kAppTextColor.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textSubtitle(
                    t.create_passkey.no_password_title,
                    t.create_passkey.no_password_subtitle,
                    Assets.iconsPer,
                  ),
                  const SizedBox(height: 20),
                  textSubtitle(
                    t.create_passkey.more_secure_title,
                    t.create_passkey.more_secure_subtitle,
                    Assets.iconsSecurity,
                  ),
                  const SizedBox(height: 20),
                  textSubtitle(
                    t.create_passkey.cross_device_title,
                    t.create_passkey.cross_device_subtitle,
                    Assets.devicesIc,
                  ),
                ],
              ),
            ),
            Spacer(),
            MyButton.filled(
              buttonText: t.create_passkey.add_new_passkey,
              onTap: () {},
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

Widget textSubtitle(String text, String subtitle, String svgPath) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CommonImageView(svgPath: svgPath, height: 18, width: 18),
      SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: text,
              size: 16,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
            MyText(
              text: subtitle,
              size: 14,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    ],
  );
}
