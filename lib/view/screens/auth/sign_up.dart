import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_checkbox.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';
import 'otp.dart';

class SignUp extends ConsumerStatefulWidget {
  const SignUp({super.key});

  @override
  ConsumerState<SignUp> createState() => _SignUpState();
}

class _SignUpState extends ConsumerState<SignUp>
    with SingleTickerProviderStateMixin {
  bool _isSuccess = false;
  bool _isTermsAccepted = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey _termsRowKey = GlobalKey();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _repeatPasswordController =
      TextEditingController();
  final TextEditingController _referralCodeController = TextEditingController();
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    _referralCodeController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _triggerShake() {
    _shakeController.forward(from: 0).then((_) {
      _shakeController.reset();
    });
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
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(
                      svgPath: Assets.iconsLeftIcon,
                      height: 15,
                    ),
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
                  MyTextField(
                    hint: t.auth.sign_up.referal.enter_referral_code,
                    label: t.auth.sign_up.referal.enter_referral_code,
                    controller: _referralCodeController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      // Referral code is optional, so no validation needed
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) {
                      // Create oscillating shake effect: shakes left and right
                      final progress = _shakeAnimation.value;
                      final shakeOffset = (progress < 0.5)
                          ? -8 *
                                (progress * 4) // Move left
                          : 8 * ((1 - progress) * 4); // Move right
                      return Transform.translate(
                        offset: Offset(shakeOffset, 0),
                        child: Row(
                          key: _termsRowKey,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2.0),
                              child: CustomCheckBox(
                                isActive: _isTermsAccepted,
                                onTap: () {
                                  setState(() {
                                    _isTermsAccepted = !_isTermsAccepted;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Texts(
                                children: [
                                  TextSpan(
                                    text: 'By signing up you agree to our ',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "SFPRODISPLAY",
                                      color: kAppGreyColor,
                                    ),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () async {
                                        final uri = Uri.parse('https://www.blonix.io/terms-and-conditions');
                                        if (await canLaunchUrl(uri)) {
                                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                                        }
                                      },
                                    text: 'Terms of Service',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "SFPRODISPLAY",
                                      color: kAppGreyColor,
                                      decoration: TextDecoration.underline,
                                      decorationColor: kAppGreyColor,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' & ',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "SFPRODISPLAY",
                                      color: kAppGreyColor,
                                    ),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () async {
                                        final uri = Uri.parse('https://www.blonix.io/privacy-policy');
                                        if (await canLaunchUrl(uri)) {
                                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                                        }
                                      },
                                    text: 'Privacy Policy',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "SFPRODISPLAY",
                                      color: kAppGreyColor,
                                      decoration: TextDecoration.underline,
                                      decorationColor: kAppGreyColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),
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
                        // First validate all form fields
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }

                        // Then check terms checkbox at the end
                        if (!_isTermsAccepted) {
                          // Trigger haptic feedback
                          HapticFeedback.mediumImpact();
                          // Trigger shake animation
                          _triggerShake();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Please accept the Terms of Service and Privacy Policy',
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        // All validations passed, proceed with registration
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
                                builder: (context) => Otp(
                                  password: _passwordController.text,
                                  referralCode:
                                      _referralCodeController.text
                                          .trim()
                                          .isEmpty
                                      ? null
                                      : _referralCodeController.text.trim(),
                                ),
                              ),
                            );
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
                  // SizedBox(height: 20),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     MyText(
                  //       text: t.auth.sign_up.any_referral,
                  //       color: kAppGreyColor,
                  //       size: 12,
                  //       weight: FontWeight.w500,
                  //     ),
                  //     MyText(
                  //       onTap: () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (context) => ReferralScreen(),
                  //           ),
                  //         );
                  //       },
                  //       text: t.auth.sign_up.apply_code,
                  //       color: kAppPrimaryColor,
                  //       size: 12,
                  //       weight: FontWeight.w700,
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: 30),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Divider(
                  //         color: kAppGreyColor.withValues(alpha: 0.2),
                  //       ),
                  //     ),
                  //     Padding(
                  //       padding: const EdgeInsets.symmetric(horizontal: 10),
                  //       child: MyText(
                  //         text: t.auth.sign_up.or_sign_up_with,
                  //         color: kAppGreyColor,
                  //         size: 12,
                  //         weight: FontWeight.w400,
                  //       ),
                  //     ),
                  //     Expanded(
                  //       child: Divider(
                  //         color: kAppGreyColor.withValues(alpha: 0.2),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: 20),
                  // Row(
                  //   children: [
                  //     // Expanded(
                  //     //   child: Container(
                  //     //     height: 50,
                  //     //     decoration: BoxDecoration(
                  //     //       color: kWhiteColor,
                  //     //       borderRadius: BorderRadius.circular(12),
                  //     //     ),
                  //     //     child: Row(
                  //     //       mainAxisAlignment: MainAxisAlignment.center,
                  //     //       children: [
                  //     //         CommonImageView(svgPath: Assets.imagesGoogle, height: 24, width: 24),
                  //     //         SizedBox(width: 10),
                  //     //         MyText(
                  //     //           text: t.auth.sign_in.google_title,
                  //     //           color: Colors.black,
                  //     //           size: 14,
                  //     //           weight: FontWeight.w600,
                  //     //         ),
                  //     //       ],
                  //     //     ),
                  //     //   ),
                  //     // ),
                  //     // SizedBox(width: 16),
                  //     Expanded(
                  //       child: Container(
                  //         height: 50,
                  //         decoration: BoxDecoration(
                  //           color: kWhiteColor,
                  //           borderRadius: BorderRadius.circular(12),
                  //         ),
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           children: [
                  //             CommonImageView(
                  //               svgPath: Assets.imagesDeviceMobile,
                  //               height: 24,
                  //               width: 24,
                  //               svgColor: Colors.black,
                  //             ),
                  //             SizedBox(width: 10),
                  //             MyText(
                  //               text: t.auth.sign_in.phone_title,
                  //               color: Colors.black,
                  //               size: 14,
                  //               weight: FontWeight.w600,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
