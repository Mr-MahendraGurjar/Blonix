import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/auth/biometric_auth_screen.dart';
import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';

class ResetPassword extends ConsumerStatefulWidget {
  const ResetPassword({super.key});

  @override
  ConsumerState<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends ConsumerState<ResetPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _repeatPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: CommonImageView(
                      height: 14,
                      imagePath: Assets.imagesAppName,
                    ),
                  ),
                  SizedBox(height: 25),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(
                      svgPath: Assets.iconsLeftIcon,
                      height: 15,
                    ),
                  ),
                  SizedBox(height: 25),
                  MyText(
                    text: t.auth.reset_password.title,
                    size: 26,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: t.auth.reset_password.subtitle,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    controller: _passwordController,
                    hint: t.auth.sign_in.password_hint,
                    label: t.auth.reset_password.new_password_label,
                    isObSecure: authState.isObscure,
                    suffixIcon: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          authState.isObscure
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: kAppGreyColor,
                          size: 20,
                        ),
                      ],
                    ),
                    suffixTap: authNotifier.togglePasswordVisibility,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return t.auth.reset_password.validators.required;
                      }
                      return null;
                    },
                  ),
                  MyTextField(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    controller: _repeatPasswordController,
                    hint: t.auth.sign_in.password_hint,
                    label: t.auth.reset_password.confirm_password_label,
                    isObSecure: authState.isRepeatObscure,
                    suffixIcon: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          authState.isRepeatObscure
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: kAppGreyColor,
                          size: 20,
                        ),
                      ],
                    ),
                    suffixTap: authNotifier.toggleRepeatPasswordVisibility,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return t
                            .auth
                            .reset_password
                            .validators
                            .confirm_required;
                      }
                      if (value != _passwordController.text) {
                        return t.auth.reset_password.validators.mismatch;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 25),
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: MyText(
                        text: t.auth.reset_password.change_button,
                        size: 12,
                        weight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      loadingStateWidget: const CircularProgressIndicator(
                        strokeWidth: 3.0,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      useWidthAnimation: true,
                      useEqualLoadingStateWidgetDimension: true,
                      width: double.infinity,
                      height: kToolbarHeight - 5,
                      borderRadius: 12.0,
                      contentGap: 6.0,
                      buttonColor: kAppPrimaryColor,
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final success = await authNotifier.resetPassword(
                            context,
                            _passwordController.text,
                          );
                          if (success) {
                            if (context.mounted) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const BiometricAuthScreen(
                                        child: BottomNavBar(),
                                      ),
                                ),
                                (route) => false,
                              );
                            }
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
