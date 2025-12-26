import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/screens/profile/security/app_lock_screen.dart';
import 'package:blonix/view/screens/profile/security/card_privacy_screen.dart';
import 'package:blonix/view/screens/profile/security/change_email.dart';
import 'package:blonix/view/screens/profile/security/change_password.dart';
import 'package:blonix/view/screens/profile/security/delete_account.dart';
import 'package:blonix/view/screens/profile/security/device_screen.dart';
import 'package:blonix/view/screens/profile/security/google_autheticator.dart';
import 'package:blonix/view/screens/profile/security/passkey_authentication.dart';
import 'package:blonix/view/screens/profile/security/phone_authentication.dart';
import 'package:blonix/view/screens/profile/security/security_level.dart';
import 'package:blonix/view/widgets/custom_menu_list_item.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class Security extends StatelessWidget {
  const Security({super.key});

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
          text: t.profile.security.title,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Security Level Card
            const SecurityLevelCard(),
            // Authentication Methods
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kAppTextColor.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  MyText(
                    text: t.security.authentication_methods.title,
                    size: 18,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),

                  CustomMenuListItem(
                    icon: Assets.passkeyIc,
                    title: t.security.authentication_methods.passkey,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PasskeyAuthentication(),
                      ),
                    ),
                  ),
                  CustomMenuListItem(
                    icon: Assets.googleAuthenticatorIc,
                    title:
                        t.security.authentication_methods.google_authenticator,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GoogleAutheticator(),
                      ),
                    ),
                  ),
                  CustomMenuListItem(
                    icon: Assets.emailIc,
                    title: t.security.authentication_methods.email,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChangeEmail()),
                    ),
                  ),
                  CustomMenuListItem(
                    icon: Assets.phoneIc,
                    title: t.security.authentication_methods.phone,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PhoneAuthentication(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Advance Security
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kAppTextColor.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  MyText(
                    text: t.security.advanced_security.title,
                    size: 18,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),

                  CustomMenuListItem(
                    icon: Assets.devicesIc,
                    title: t.security.advanced_security.devices,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const DeviceScreen()),
                    ),
                  ),
                  CustomMenuListItem(
                    icon: Assets.changePasswordIc,
                    title: t.security.advanced_security.change_password,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChangePassword()),
                    ),
                  ),
                  CustomMenuListItem(
                    icon: Assets.appLockIc,
                    title: t.security.advanced_security.app_lock,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AppLockScreen()),
                    ),
                  ),
                  CustomMenuListItem(
                    icon: Assets.cardPrivacyControlIc,
                    title: t.security.advanced_security.card_privacy_control,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CardPrivacyScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),
            // Account Management
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kAppTextColor.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  MyText(
                    text: t.security.account_management.title,
                    size: 18,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),

                  CustomMenuListItem(
                    icon: Assets.accountEnabledIc,
                    title: t.security.account_management.account_enabled,
                  ),
                  CustomMenuListItem(
                    icon: Assets.deleteAccountIc,
                    title: t.security.account_management.delete_account,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const DeleteAccount()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
