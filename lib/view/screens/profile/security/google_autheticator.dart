import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_menu_list_item.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class GoogleAutheticator extends StatelessWidget {
  const GoogleAutheticator({super.key});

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
          text: t.security.authentication_methods.google_authenticator,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            CommonImageView(
              svgPath: Assets.googleAuthenticatorIc,
              height: 70,
              width: 70,
            ),
            MyText(
              text: t.security.authentication_methods.google_authenticator,
              size: 20,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
            MyText(
              text:
                  'Enable Google Authenticator to add an extra layer of security for your assests',
              size: 14,
              color: Colors.white.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 30),
            CustomMenuListItem(icon: '', title: 'Bind Google Authenticator'),
          ],
        ),
      ),
    );
  }
}
