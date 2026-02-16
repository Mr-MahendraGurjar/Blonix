import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/mpin_provider.dart';
import 'package:blonix/view/screens/auth/forgot_mpin_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_pin_code_4.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/numeric_keypad.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';

class EnterMpinScreen extends ConsumerStatefulWidget {
  final VoidCallback? onVerified;
  final VoidCallback? onForgotPin;

  const EnterMpinScreen({super.key, this.onVerified, this.onForgotPin});

  @override
  ConsumerState<EnterMpinScreen> createState() => _EnterMpinScreenState();
}

class _EnterMpinScreenState extends ConsumerState<EnterMpinScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _pinController = TextEditingController();
  final FocusNode _pinFocusNode = FocusNode();
  String? _pinError;
  bool _isPinVisible = false;
  bool _isVerifying = false; // Prevent double verification

  @override
  void initState() {
    super.initState();
    // Hide keyboard and focus on PIN field
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pinFocusNode.unfocus();
    });
  }

  @override
  void dispose() {
    _pinController.dispose();
    _pinFocusNode.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  void _onNumberTap(String number) {
    if (_pinController.text.length < 4 && !_isVerifying) {
      setState(() {
        _pinController.text += number;
        _pinError = null;
      });
      // Don't auto-verify - user must click Continue button
    }
  }

  void _onBackspaceTap() {
    if (_pinController.text.isNotEmpty) {
      setState(() {
        _pinController.text = _pinController.text.substring(
          0,
          _pinController.text.length - 1,
        );
        _pinError = null;
      });
    }
  }

  Future<void> _verifyPin() async {
    // Prevent double verification
    if (_isVerifying) {
      return;
    }

    if (_pinController.text.length != 4) {
      setState(() {
        _pinError = t.auth.enter_mpin.pin_required;
      });
      return;
    }

    setState(() {
      _isVerifying = true;
    });

    try {
      final mpinNotifier = ref.read(mpinProvider.notifier);
      final success = await mpinNotifier.verifyPin(
        context,
        _pinController.text,
      );

      if (success && mounted) {
        widget.onVerified?.call();
        // Pop with result immediately after successful verification
        if (mounted) {
          Navigator.pop(context, true);
        }
      } else {
        setState(() {
          _pinError = t.auth.enter_mpin.invalid_pin;
          _pinController.clear();
          _isVerifying = false;
        });
      }
    } catch (e) {
      setState(() {
        _isVerifying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mpinState = ref.watch(mpinProvider);

    return Scaffold(
      backgroundColor: kAppBGColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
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
                          text: t.auth.enter_mpin.title,
                          size: 26,
                          fontFamily: "SFPRODISPLAY",
                          letterSpacing: 1.2,
                          weight: FontWeight.w700,
                          color: kWhiteColor,
                        ),
                        const SizedBox(height: 10),
                        // Description
                        MyText(
                          text: t.auth.enter_mpin.subtitle,
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          letterSpacing: 1.2,
                          weight: FontWeight.w500,
                          color: kAppDescriptionColor,
                        ),
                        const SizedBox(height: 40),
                        // Enter mPin Label
                        MyText(
                          text: t.auth.enter_mpin.enter_mpin_label,
                          size: 14,
                          fontFamily: "SFPRODISPLAY",
                          weight: FontWeight.w600,
                          color: kWhiteColor,
                        ),
                        const SizedBox(height: 12),
                        // PIN Input Fields (custom keypad only – no system keyboard)
                        MyPinCode4(
                          controller: _pinController,
                          obscureText: !_isPinVisible,
                          useNativeKeyboard: false,
                          onChanged: (val) {
                            setState(() {
                              _pinError = null;
                            });
                          },
                          onCompleted: (val) {
                            // Don't auto-verify - user must click Continue button
                            // Just clear any previous errors
                            setState(() {
                              _pinError = null;
                            });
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
                        // Continue Button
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
                            onPressed: mpinState.isLoading ? null : _verifyPin,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Forgot mPin Link
                        Center(
                          child: GestureDetector(
                            onTap:
                                widget.onForgotPin ??
                                () async {
                                  // Navigate to forgot mPIN screen
                                  final reset = await Navigator.push<bool>(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgotMpinScreen(),
                                    ),
                                  );
                                  // If PIN was reset successfully, pop this screen
                                  if (reset == true && mounted) {
                                    Navigator.pop(context, true);
                                  }
                                },
                            child: MyText(
                              text: t.auth.enter_mpin.forgot_mpin,
                              size: 14,
                              weight: FontWeight.w500,
                              color: kBlueColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Numeric Keypad
            NumericKeypad(
              onNumberTap: _onNumberTap,
              onBackspaceTap: _onBackspaceTap,
            ),
          ],
        ),
      ),
    );
  }
}
