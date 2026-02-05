import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/providers/mpin_provider.dart';
import 'package:blonix/view/screens/auth/biometric_auth_screen.dart';
import 'package:blonix/view/screens/auth/mpin_screen.dart';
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
import '../../../i18n/strings.g.dart';

class Otp extends ConsumerStatefulWidget {
  final bool isForgotPassword;
  final bool isLogin;
  final bool isPhoneLogin;
  final String? password; // Add password parameter
  final String? referralCode; // Add referral code parameter

  const Otp({
    super.key,
    this.isForgotPassword = false,
    this.isLogin = false,
    this.isPhoneLogin = false,
    this.password,
    this.referralCode,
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
                    text: t.auth.otp.title,
                    size: 26,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                    color: kWhiteColor,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: widget.isPhoneLogin
                        ? t.auth.phone_login.otp_subtitle
                        : t.auth.otp.subtitle,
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
                        return t.auth.otp.validator;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: MyText(
                        text: t.buttons.continue_action,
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
                            bool success;
                            if (widget.isPhoneLogin) {
                              success = await authNotifier.verifyPhoneLoginOtp(
                                context,
                                _otpController.text,
                              );
                            } else {
                              success = await authNotifier.verifyLoginOtp(
                                context,
                                _otpController.text,
                              );
                            }
                            if (success) {
                              if (context.mounted) {
                                // Check mPIN status after successful login
                                final mpinNotifier = ref.read(
                                  mpinProvider.notifier,
                                );
                                final pinEnabled = await mpinNotifier
                                    .checkPinStatus();

                                if (!pinEnabled) {
                                  // mPIN not set, show setup screen
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const MpinScreen(canSkip: true),
                                    ),
                                    (route) => false,
                                  );
                                } else {
                                  // mPIN is set, proceed to dashboard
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
                          } else {
                            if (widget.password == null) {
                              CustomSnackBar.showError(
                                context,
                                message: t.auth.otp.error_missing_password,
                              );
                              return;
                            }
                            final success = await authNotifier.register(
                              context,
                              widget.password!,
                              _otpController.text,
                              referralCode: widget.referralCode,
                            );
                            if (success) {
                              if (context.mounted) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const MpinScreen(),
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
