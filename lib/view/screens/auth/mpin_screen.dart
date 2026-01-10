import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/mpin_provider.dart';
import 'package:blonix/view/screens/auth/biometric_auth_screen.dart';
import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_pin_code_4.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';

class MpinScreen extends ConsumerStatefulWidget {
  final bool canSkip;

  const MpinScreen({
    super.key,
    this.canSkip = true,
  });

  @override
  ConsumerState<MpinScreen> createState() => _MpinScreenState();
}

class _MpinScreenState extends ConsumerState<MpinScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();
  String? _pinError;
  String? _confirmPinError;

  @override
  void dispose() {
    _pinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  void _validatePins() {
    setState(() {
      _pinError = null;
      _confirmPinError = null;

      if (_pinController.text.length != 4) {
        _pinError = t.auth.mpin.pin_required;
      } else if (_confirmPinController.text.length != 4) {
        _confirmPinError = t.auth.mpin.pin_required;
      } else if (_pinController.text != _confirmPinController.text) {
        _confirmPinError = t.auth.mpin.pin_mismatch;
      }
    });
  }

  Future<void> _setPin() async {
    if (_formKey.currentState!.validate()) {
      _validatePins();
      if (_pinError == null && _confirmPinError == null) {
        final mpinNotifier = ref.read(mpinProvider.notifier);
        final success = await mpinNotifier.setPin(context, _pinController.text);
        if (success && context.mounted) {
          // If canSkip is false, it means PIN is required (called from cards screen)
          // Return true to indicate PIN was set successfully
          if (!widget.canSkip) {
            Navigator.pop(context, true);
          } else {
            // Normal flow - navigate to dashboard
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
  }

  void _skip() {
    // If canSkip is false, don't allow skipping (PIN is required)
    if (!widget.canSkip) {
      return;
    }
    
    // Normal flow - navigate to dashboard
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonImageView(
                        height: 14,
                        imagePath: Assets.imagesAppName,
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  // Back Button
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(svgPath: Assets.iconsLeftIcon),
                  ),
                  const SizedBox(height: 25),
                  // Title
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      MyText(
                        text: t.auth.mpin.title,
                        size: 26,
                        fontFamily: "SFPRODISPLAY",
                        letterSpacing: 1.2,
                        weight: FontWeight.w700,
                        color: kWhiteColor,
                      ),
                      const SizedBox(width: 8),
                      MyText(
                        text: t.auth.mpin.optional,
                        size: 14,
                        fontFamily: "SFPRODISPLAY",
                        letterSpacing: 1.2,
                        weight: FontWeight.w500,
                        color: kAppDescriptionColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Description
                  MyText(
                    text: t.auth.mpin.description,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w500,
                    color: kAppDescriptionColor,
                  ),
                  const SizedBox(height: 40),
                  // Enter the New Pin Section
                  MyText(
                    text: t.auth.mpin.enter_new_pin,
                    size: 14,
                    fontFamily: "SFPRODISPLAY",
                    weight: FontWeight.w600,
                    color: kWhiteColor,
                  ),
                  const SizedBox(height: 12),
                  MyPinCode4(
                    controller: _pinController,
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
                      if (_pinController.text.isNotEmpty &&
                          value != _pinController.text) {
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
                  // Set Pin Button
                  EasyButton(
                    idleStateWidget: MyText(
                      text: t.auth.mpin.set_pin,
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
                    onPressed: mpinState.isLoading ? null : _setPin,
                  ),
                  if (widget.canSkip) ...[
                    const SizedBox(height: 16),
                    // Skip Option
                    Center(
                      child: GestureDetector(
                        onTap: _skip,
                        child: MyText(
                          text: t.auth.mpin.skip,
                          size: 14,
                          weight: FontWeight.w500,
                          color: kAppDescriptionColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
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
