import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/auth/biometric_auth_screen.dart';
import 'package:blonix/view/screens/auth/reset_password.dart';
import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_pin_code.dart';

import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:easy_loading_button/easy_loading_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

import '../../../generated/assets.dart';

class Otp extends ConsumerStatefulWidget {
  final bool isForgotPassword;
  final bool isLogin;
  final String? password; // Add password parameter

  const Otp({
    super.key,
    this.isForgotPassword = false,
    this.isLogin = false,
    this.password,
  });

  @override
  ConsumerState<Otp> createState() => _OtpState();
}

class _OtpState extends ConsumerState<Otp> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                      ), // For balance
                    ],
                  ),
                  SizedBox(height: 25),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(svgPath: Assets.iconsLeftIcon),
                  ),
                  SizedBox(height: 25),
                  MyText(
                    text: "Verification",
                    size: 26,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                    color: kWhiteColor,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: "We’ve sent you the verification code on your email",
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w500,
                    color: kAppDescriptionColor,
                  ),
                  SizedBox(height: 30),
                  MyPinCode(
                    controller: _otpController,
                    onChanged: (val) {},
                    onCompleted: (val) {},
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Please enter a valid 6-digit code';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: const MyText(
                        text: 'Continue',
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
                          if (widget.isForgotPassword) {
                            final success = await authNotifier
                                .verifyForgotPasswordOtp(
                                  context,
                                  _otpController.text,
                                );
                            if (success) {
                              if (context.mounted) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ResetPassword(),
                                  ),
                                );
                              }
                            }
                          } else if (widget.isLogin) {
                            final success = await authNotifier.verifyLoginOtp(
                              context,
                              _otpController.text,
                            );
                            if (success) {
                              if (context.mounted) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const BiometricAuthScreen(
                                      child: BottomNavBar(),
                                    ),
                                  ),
                                  (route) => false,
                                );
                              }
                            }
                          } else {
                            if (widget.password == null) {
                              CustomSnackBar.showError(
                                context,
                                message: 'Password missing for registration',
                              );
                              return;
                            }
                            final success = await authNotifier.register(
                              context,
                              widget.password!,
                              _otpController.text,
                            );
                            if (success) {
                              if (context.mounted) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const BiometricAuthScreen(
                                      child: BottomNavBar(),
                                    ),
                                  ),
                                  (route) => false,
                                );
                              }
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
