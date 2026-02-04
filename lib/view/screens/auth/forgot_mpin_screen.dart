import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/mpin_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_pin_code.dart';
import 'package:blonix/view/widgets/my_pin_code_4.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';

class ForgotMpinScreen extends ConsumerStatefulWidget {
  final VoidCallback? onReset;

  const ForgotMpinScreen({super.key, this.onReset});

  @override
  ConsumerState<ForgotMpinScreen> createState() => _ForgotMpinScreenState();
}

class _ForgotMpinScreenState extends ConsumerState<ForgotMpinScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _newPinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();

  bool _otpSent = false;
  String? _pinError;
  String? _confirmPinError;

  @override
  void dispose() {
    _otpController.dispose();
    _newPinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  void _validatePins() {
    setState(() {
      _pinError = null;
      _confirmPinError = null;

      if (_newPinController.text.length != 4) {
        _pinError = t.auth.mpin.pin_required;
      } else if (_confirmPinController.text.length != 4) {
        _confirmPinError = t.auth.mpin.pin_required;
      } else if (_newPinController.text != _confirmPinController.text) {
        _confirmPinError = t.auth.mpin.pin_mismatch;
      }
    });
  }

  Future<void> _sendOtp() async {
    final mpinNotifier = ref.read(mpinProvider.notifier);
    final success = await mpinNotifier.forgotPinSendOtp(context);

    if (success && mounted) {
      setState(() {
        _otpSent = true;
      });
    }
  }

  Future<void> _resetPin() async {
    if (_formKey.currentState!.validate()) {
      if (_otpController.text.length != 6) {
        CustomSnackBar.showError(context, message: t.auth.otp.validator);
        return;
      }

      _validatePins();
      if (_pinError == null && _confirmPinError == null) {
        final mpinNotifier = ref.read(mpinProvider.notifier);
        final success = await mpinNotifier.forgotPinReset(
          context,
          _otpController.text,
          _newPinController.text,
        );

        if (success && mounted) {
          widget.onReset?.call();
          Navigator.pop(context, true);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mpinState = ref.watch(mpinProvider);

    return Scaffold(
      backgroundColor: kAppBGColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 28),
                  // App Logo
                  Align(
                    alignment: Alignment.center,
                    child: CommonImageView(
                      height: 14,
                      imagePath: Assets.imagesAppName,
                    ),
                  ),
                  const SizedBox(height: 25),
                  // Back Button
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(
                      svgPath: Assets.iconsLeftIcon,
                      height: 15,
                    ),
                  ),
                  const SizedBox(height: 25),
                  // Title
                  MyText(
                    text: t.auth.forgot_mpin.title,
                    size: 26,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                    color: kWhiteColor,
                  ),
                  const SizedBox(height: 10),
                  // Description
                  MyText(
                    text: t.auth.forgot_mpin.subtitle,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w500,
                    color: kAppDescriptionColor,
                  ),
                  const SizedBox(height: 40),

                  if (!_otpSent) ...[
                    // Send OTP Section
                    MyText(
                      text: t.auth.forgot_mpin.send_otp_description,
                      size: 14,
                      fontFamily: "SFPRODISPLAY",
                      weight: FontWeight.w500,
                      color: kAppDescriptionColor,
                    ),
                    const SizedBox(height: 30),
                    // Send OTP Button
                    Align(
                      alignment: Alignment.center,
                      child: EasyButton(
                        idleStateWidget: MyText(
                          text: t.auth.forgot_mpin.send_otp,
                          size: 12,
                          weight: FontWeight.w600,
                          color: Colors.black,
                        ),
                        loadingStateWidget: const CircularProgressIndicator(
                          strokeWidth: 3.0,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                        useWidthAnimation: true,
                        useEqualLoadingStateWidgetDimension: true,
                        width: double.infinity,
                        height: kToolbarHeight - 5,
                        borderRadius: 12.0,
                        contentGap: 6.0,
                        buttonColor: kAppPrimaryColor,
                        onPressed: mpinState.isLoading ? null : _sendOtp,
                      ),
                    ),
                  ] else ...[
                    // OTP Input Section
                    MyText(
                      text: t.auth.otp.title,
                      size: 14,
                      fontFamily: "SFPRODISPLAY",
                      weight: FontWeight.w600,
                      color: kWhiteColor,
                    ),
                    const SizedBox(height: 12),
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
                    const SizedBox(height: 30),
                    // Enter New Pin Section
                    MyText(
                      text: t.auth.mpin.enter_new_pin,
                      size: 14,
                      fontFamily: "SFPRODISPLAY",
                      weight: FontWeight.w600,
                      color: kWhiteColor,
                    ),
                    const SizedBox(height: 12),
                    MyPinCode4(
                      controller: _newPinController,
                      onChanged: (val) {
                        setState(() {
                          _pinError = null;
                        });
                      },
                      onCompleted: (val) {
                        _validatePins();
                      },
                      validator: (value) {
                        if (value == null || value.length != 4) {
                          return '';
                        }
                        return null;
                      },
                    ),
                    if (_pinError != null) ...[
                      const SizedBox(height: 8),
                      MyText(
                        text: _pinError!,
                        size: 12,
                        color: kAppRedColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                    const SizedBox(height: 30),
                    // Re-Enter Pin Section
                    MyText(
                      text: t.auth.mpin.re_enter_pin,
                      size: 14,
                      fontFamily: "SFPRODISPLAY",
                      weight: FontWeight.w600,
                      color: kWhiteColor,
                    ),
                    const SizedBox(height: 12),
                    MyPinCode4(
                      controller: _confirmPinController,
                      onChanged: (val) {
                        setState(() {
                          _confirmPinError = null;
                        });
                      },
                      onCompleted: (val) {
                        _validatePins();
                      },
                      validator: (value) {
                        if (value == null || value.length != 4) {
                          return '';
                        }
                        if (_newPinController.text.isNotEmpty &&
                            value != _newPinController.text) {
                          return '';
                        }
                        return null;
                      },
                    ),
                    if (_confirmPinError != null) ...[
                      const SizedBox(height: 8),
                      MyText(
                        text: _confirmPinError!,
                        size: 12,
                        color: kAppRedColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                    const SizedBox(height: 40),
                    // Reset Pin Button
                    Align(
                      alignment: Alignment.center,
                      child: EasyButton(
                        idleStateWidget: MyText(
                          text: t.auth.forgot_mpin.reset_pin,
                          size: 12,
                          weight: FontWeight.w600,
                          color: Colors.black,
                        ),
                        loadingStateWidget: const CircularProgressIndicator(
                          strokeWidth: 3.0,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                        useWidthAnimation: true,
                        useEqualLoadingStateWidgetDimension: true,
                        width: double.infinity,
                        height: kToolbarHeight - 5,
                        borderRadius: 12.0,
                        contentGap: 6.0,
                        buttonColor: kAppPrimaryColor,
                        onPressed: mpinState.isLoading ? null : _resetPin,
                      ),
                    ),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
