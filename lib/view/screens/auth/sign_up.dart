import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/auth/referral_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';
import 'otp.dart';

class SignUp extends ConsumerStatefulWidget {
  const SignUp({super.key});

  @override
  ConsumerState<SignUp> createState() => _SignUpState();
}

class _SignUpState extends ConsumerState<SignUp> {
  bool _isSuccess = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _repeatPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonImageView(
                        height: 14,
                        imagePath: Assets.imagesAppName,
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: CommonImageView(svgPath: Assets.iconsLeftIcon),
                  ),

                  SizedBox(height: 18),
                  MyText(
                    text: t.auth.sign_up.title,
                    size: 24,
                    fontFamily: "SFPRODISPLAY",
                    weight: FontWeight.w700,
                    color: kWhiteColor,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: t.auth.sign_up.subtitle,
                    size: 14,
                    fontFamily: "SFPRODISPLAY",
                    weight: FontWeight.w400,
                    color: kAppGreyColor,
                  ),
                  SizedBox(height: 30),
                  MyTextField(
                    hint: t.auth.sign_in.email_hint,
                    label: t.auth.sign_in.email_label,
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return t.auth.sign_in.validators.email_required;
                      }
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return t.auth.sign_in.validators.email_invalid;
                      }
                      return null;
                    },
                  ),
                  MyTextField(
                    hint: t.auth.sign_in.password_hint,
                    label: t.auth.sign_in.password_label,
                    controller: _passwordController,
                    isObSecure: authState.isObscure,
                    maxLines: 1,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: CommonImageView(
                        svgPath: authState.isObscure
                            ? Assets.iconsEyeOff
                            : Assets.iconsEyeOff,
                        // Using same icon for now as "Eye On" not found, logic handles state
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
                    hint: t.auth.sign_up.repeat_password_hint,
                    label: t.auth.sign_up.repeat_password_label,
                    controller: _repeatPasswordController,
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
                        return t
                            .auth
                            .sign_up
                            .validators
                            .repeat_password_required;
                      }
                      if (value != _passwordController.text) {
                        return t.auth.sign_up.validators.password_mismatch;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: _isSuccess
                          ? const Icon(Icons.check, color: Colors.white)
                          : MyText(
                              text: t.buttons.register,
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
                      buttonColor: _isSuccess ? Colors.green : kAppPrimaryColor,
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final success = await authNotifier.sendRegisterOtp(
                            context,
                            _emailController.text,
                          );
                          if (success) {
                            if (mounted) {
                              setState(() {
                                _isSuccess = true;
                              });
                            }
                            await Future.delayed(
                              const Duration(seconds: 1),
                            ); // Wait for tick animation
                            if (context.mounted) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      Otp(password: _passwordController.text),
                                ),
                              );
                            }
                          }
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: t.auth.sign_up.already_account,
                        color: kAppGreyColor,
                        size: 12,
                        weight: FontWeight.w500,
                      ),
                      MyText(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        text: t.buttons.login,
                        color: kAppPrimaryColor,
                        size: 12,
                        weight: FontWeight.w700,
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: t.auth.sign_up.any_referral,
                        color: kAppGreyColor,
                        size: 12,
                        weight: FontWeight.w500,
                      ),
                      MyText(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReferralScreen(),
                            ),
                          );
                        },
                        text: t.auth.sign_up.apply_code,
                        color: kAppPrimaryColor,
                        size: 12,
                        weight: FontWeight.w700,
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: kAppGreyColor.withValues(alpha: 0.2),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: MyText(
                          text: t.auth.sign_up.or_sign_up_with,
                          color: kAppGreyColor,
                          size: 12,
                          weight: FontWeight.w400,
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: kAppGreyColor.withValues(alpha: 0.2),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      // Expanded(
                      //   child: Container(
                      //     height: 50,
                      //     decoration: BoxDecoration(
                      //       color: kWhiteColor,
                      //       borderRadius: BorderRadius.circular(12),
                      //     ),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         CommonImageView(svgPath: Assets.imagesGoogle, height: 24, width: 24),
                      //         SizedBox(width: 10),
                      //         MyText(
                      //           text: t.auth.sign_in.google_title,
                      //           color: Colors.black,
                      //           size: 14,
                      //           weight: FontWeight.w600,
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: kWhiteColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CommonImageView(
                                svgPath: Assets.imagesDeviceMobile,
                                height: 24,
                                width: 24,
                                svgColor: Colors.black,
                              ),
                              SizedBox(width: 10),
                              MyText(
                                text: t.auth.sign_in.phone_title,
                                color: Colors.black,
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
