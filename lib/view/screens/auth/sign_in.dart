import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/view/screens/auth/forget_password.dart';
import 'package:blonix/view/screens/auth/sign_up.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';
import '../bottom_bar/bottom_bar.dart';

class SignIn extends ConsumerWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Form(
              key: authNotifier.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 28),
                  CommonImageView(height: 14, imagePath: Assets.imagesAppName),
                  SizedBox(height: 25),
                  MyText(
                    text: "Sign in to your Account",
                    size: 26,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text:
                        "Enter your email and password to log in to your account",
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w500,
                    color: kAppGreyColor,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    controller: authNotifier.emailController,
                    hint: "mailali@gmail.com",
                    label: "Email",
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (!emailRegex.hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  MyTextField(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    controller: authNotifier.passwordController,
                    hint: "***********",
                    label: "Password",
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
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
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
                        text: "Forgot Password ?",
                        weight: FontWeight.w600,
                        size: 12,
                        color: kBlueColor,
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  authState.isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: kAppPrimaryColor,
                          ),
                        )
                      : MyButton.filled(
                          buttonText: "Log In",
                          onTap: () async {
                            final success = await authNotifier.login();
                            if (success && context.mounted) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BottomNavBar(),
                                ),
                                (route) => false,
                              );
                            }
                          },
                        ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Texts(
                        children: [
                          TextSpan(
                            text: "Don’t have an account?  ",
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
                            text: "Sign Up",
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
                        text: "Or login with",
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
                      Expanded(
                        child: _socialWidget(
                          icon: Assets.imagesGoogle,
                          title: "Google",
                          onTap: () {},
                        ),
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: _socialWidget(
                          icon: Assets.imagesDeviceMobile,
                          title: "Google",
                          onTap: () {},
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
        height: 40,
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
