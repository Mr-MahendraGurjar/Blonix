import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangePassword extends ConsumerStatefulWidget {
  const ChangePassword({super.key});

  @override
  ConsumerState<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<ChangePassword> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _newConfirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _newConfirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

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
          text: t.security.advanced_security.change_password,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            MyTextField(
              label: t.auth.sign_in.password_label,
              controller: _oldPasswordController,
              isObSecure: authState.isObscure,
              maxLines: 1,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: CommonImageView(
                  svgPath: authState.isObscure
                      ? Assets.iconsEyeOff
                      : Assets.iconsEyeOff,
                  svgColor: kAppGreyColor,
                ),
              ),
              suffixTap: authNotifier.togglePasswordVisibility,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return t.auth.sign_in.validators.password_required;
                }
                if (value.length < 6) {
                  return t.auth.sign_up.validators.password_length;
                }
                return null;
              },
            ),
            MyTextField(
              label: t.auth.sign_in.password_label,
              controller: _newPasswordController,
              isObSecure: authState.isObscure,
              maxLines: 1,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: CommonImageView(
                  svgPath: authState.isObscure
                      ? Assets.iconsEyeOff
                      : Assets.iconsEyeOff,
                  svgColor: kAppGreyColor,
                ),
              ),
              suffixTap: authNotifier.togglePasswordVisibility,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return t.auth.sign_in.validators.password_required;
                }
                if (value.length < 6) {
                  return t.auth.sign_up.validators.password_length;
                }
                return null;
              },
            ),
            MyTextField(
              label: t.auth.sign_up.repeat_password_label,
              controller: _newConfirmPasswordController,
              isObSecure: authState.isRepeatObscure,
              maxLines: 1,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: CommonImageView(
                  svgPath: authState.isRepeatObscure
                      ? Assets.iconsEyeOff
                      : Assets.iconsEyeOff,
                  svgColor: kAppGreyColor,
                ),
              ),
              suffixTap: authNotifier.toggleRepeatPasswordVisibility,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return t.auth.sign_up.validators.repeat_password_required;
                }
                if (value != _newPasswordController.text) {
                  return t.auth.sign_up.validators.password_mismatch;
                }
                return null;
              },
            ),
            Spacer(),
            MyButton.filled(
              buttonText: t.verification.form.button,
              onTap: () {},
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
