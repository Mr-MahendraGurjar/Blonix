import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

class ChangePassword extends ConsumerStatefulWidget {
  const ChangePassword({super.key});

  @override
  ConsumerState<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<ChangePassword> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _newConfirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _newConfirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(
          text: t.security.advanced_security.change_password,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 32,
              ), // 32 is total vertical padding
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Warning Container
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFF1F1F1F), // Dark grey background
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Colors.white,
                            size: 16,
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'For added security, withdrawal and internal transfer will be disabled and \$1000 transaction limit will be set for 24 hours.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    MyTextField(
                      label: "*Old Password",
                      controller: _oldPasswordController,
                      isObSecure: authState.isOldPasswordObscure,
                      maxLines: 1,
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: CommonImageView(
                          svgPath: authState.isOldPasswordObscure
                              ? Assets.iconsEyeOff
                              : Assets.iconsEyeOff,
                          svgColor: kAppGreyColor,
                        ),
                      ),
                      suffixTap: authNotifier.toggleOldPasswordVisibility,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        return null;
                      },
                    ),
                    MyTextField(
                      label: "*New Password",
                      controller: _newPasswordController,
                      isObSecure: authState.isObscure,
                      maxLines: 1,
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: CommonImageView(
                          svgPath: authState.isObscure
                              ? Assets.iconsEyeOff
                              : Assets.iconsEyeOff,
                          svgColor: kAppGreyColor,
                        ),
                      ),
                      suffixTap: authNotifier.togglePasswordVisibility,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),
                    MyTextField(
                      label: "*New Password Confirmed",
                      controller: _newConfirmPasswordController,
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
                          return "Confirm password is required";
                        }
                        if (value != _newPasswordController.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                    ),
                    Spacer(),
                    authState.isLoading
                        ? Center(
                            child: CircularProgressIndicator(
                              color: kAppPrimaryColor,
                            ),
                          )
                        : MyButton.filled(
                            buttonText: "Save",
                            onTap: () {
                              if (_oldPasswordController.text.isNotEmpty &&
                                  _newPasswordController.text.isNotEmpty &&
                                  _newConfirmPasswordController
                                      .text
                                      .isNotEmpty) {
                                authNotifier.changePassword(
                                  context,
                                  _oldPasswordController.text,
                                  _newPasswordController.text,
                                  _newConfirmPasswordController.text,
                                );
                              } else {
                                CustomSnackBar.showError(
                                  context,
                                  message: "Please fill all fields",
                                );
                              }
                            },
                          ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
