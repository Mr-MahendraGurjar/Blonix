import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/auth/otp.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';

class ForgetPassword extends ConsumerStatefulWidget {
  const ForgetPassword({super.key});

  @override
  ConsumerState<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends ConsumerState<ForgetPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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
                    text: t.auth.forgot_password.title,
                    size: 26,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: t.auth.forgot_password.subtitle,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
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
                  SizedBox(height: 25),
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: MyText(
                        text: t.auth.forgot_password.send_otp,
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
                          final success = await authNotifier
                              .sendForgotPasswordOtp(
                                context,
                                _emailController.text,
                              );
                          if (success) {
                            if (context.mounted) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const Otp(isForgotPassword: true),
                                ),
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
