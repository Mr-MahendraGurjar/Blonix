import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/view/screens/auth/forget_password.dart';
import 'package:blonix/view/screens/auth/otp.dart';
import 'package:blonix/view/screens/auth/phone_login_screen.dart';
import 'package:blonix/view/screens/auth/sign_up.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';
// import '../bottom_bar/bottom_bar.dart';

class SignIn extends ConsumerStatefulWidget {
  const SignIn({super.key});

  @override
  ConsumerState<SignIn> createState() => _SignInState();
}

class _SignInState extends ConsumerState<SignIn> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isSuccess = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      final authNotifier = ref.read(authProvider.notifier);
      final authState = ref.read(authProvider);
      if (authState.isEmailChecked &&
          authState.tempEmail != null &&
          _emailController.text != authState.tempEmail) {
        authNotifier.resetEmailCheck();
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
                  CommonImageView(height: 14, imagePath: Assets.imagesAppName),
                  SizedBox(height: 25),
                  MyText(
                    text: t.auth.sign_in.title,
                    size: 30,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: t.auth.sign_in.subtitle,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w500,
                    color: kAppGreyColor,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    controller: _emailController,
                    hint: t.auth.sign_in.email_hint,
                    label: t.auth.sign_in.email_label,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return t.auth.sign_in.validators.email_required;
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (!emailRegex.hasMatch(value)) {
                        return t.auth.sign_in.validators.email_invalid;
                      }
                      return null;
                    },
                  ),
                  if (authState.isEmailChecked && authState.isEmailExists)
                    MyTextField(
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      controller: _passwordController,
                      hint: t.auth.sign_in.password_hint,
                      label: t.auth.sign_in.password_label,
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
                          return t.auth.sign_in.validators.password_required;
                        }
                        return null;
                      },
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      MyText(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ForgetPassword(),
                            ),
                          );
                        },
                        text: t.auth.sign_in.forgot_password,
                        weight: FontWeight.w600,
                        size: 12,
                        color: kBlueColor,
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: _isSuccess
                          ? const Icon(Icons.check, color: Colors.white)
                          : MyText(
                              text:
                                  (authState.isEmailChecked &&
                                      authState.isEmailExists)
                                  ? t.buttons.login
                                  : t.buttons.continue_action,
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
                        FocusScope.of(context).unfocus();
                        if (authState.isEmailChecked &&
                            authState.isEmailExists) {
                          final success = await authNotifier.login(
                            context,
                            _emailController.text,
                            _passwordController.text,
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
                                      const Otp(isLogin: true),
                                ),
                              );
                              // Reset success state for back navigation
                              if (mounted) {
                                setState(() {
                                  _isSuccess = false;
                                });
                              }
                            }
                          }
                        } else {
                          await authNotifier.checkEmail(
                            context,
                            _emailController.text,
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Texts(
                        children: [
                          TextSpan(
                            text: t.auth.sign_in.no_account,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              fontFamily: "SFPRODISPLAY",
                              color: kAppGreyColor,
                            ),
                          ),
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignUp(),
                                  ),
                                );
                              },
                            text: t.buttons.sign_up,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              fontFamily: "SFPRODISPLAY",
                              color: kBlueColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(color: kAppBorderColor, thickness: 0.8),
                      ),
                      SizedBox(width: 18),
                      MyText(
                        text: t.auth.sign_in.or_login_with,
                        size: 10,
                        color: kAppGreyColor,
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: Divider(color: kAppBorderColor, thickness: 0.8),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      // Expanded(
                      //   child: _socialWidget(
                      //     icon: Assets.imagesGoogle,
                      //     title: t.auth.sign_in.google_title,
                      //     onTap: () {},
                      //   ),
                      // ),
                      // SizedBox(width: 18),
                      Expanded(
                        child: _socialWidget(
                          icon: Assets.imagesDeviceMobile,
                          title: t.auth.sign_in.phone_title,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PhoneLoginScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialWidget({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: kToolbarHeight - 5,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: kWhiteColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonImageView(svgPath: icon),
            SizedBox(width: 10),
            MyText(
              text: title,
              size: 12,
              weight: FontWeight.w600,
              color: kLightBlockColor,
            ),
          ],
        ),
      ),
    );
  }
}
