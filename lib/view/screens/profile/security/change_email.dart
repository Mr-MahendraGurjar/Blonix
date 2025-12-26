import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_menu_list_item.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/profile/change_email.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangeEmail extends ConsumerWidget {
  const ChangeEmail({super.key});

  String _obscureEmail(String email) {
    if (email.isEmpty || !email.contains('@')) return email;
    final parts = email.split('@');
    final name = parts[0];
    final domain = parts[1];
    if (name.length <= 2) return email;
    return '${name.substring(0, 2)}******@$domain';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final userProfile = authState.userProfile;
    final email = userProfile?['email'] ?? '';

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
          text: t.security.authentication_methods.email,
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

            CommonImageView(svgPath: Assets.emailIc, height: 70, width: 70),
            MyText(
              text: t.security.authentication_methods.email,
              size: 20,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
            MyText(
              text: _obscureEmail(email),
              size: 14,
              color: Colors.white.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UpdateEmailScreen(),
                  ),
                );
              },
              child: CustomMenuListItem(
                icon: '',
                title: 'Change email address',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
