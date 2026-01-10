import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_pin_code.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpdateEmailScreen extends ConsumerStatefulWidget {
  const UpdateEmailScreen({super.key});

  @override
  ConsumerState<UpdateEmailScreen> createState() => _UpdateEmailScreenState();
}

class _UpdateEmailScreenState extends ConsumerState<UpdateEmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  bool _isOtpSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _handleSendOtp() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;

    final success = await ref
        .read(authProvider.notifier)
        .changeEmailSendOtp(context, email);
    if (success) {
      setState(() {
        _isOtpSent = true;
      });
    }
  }

  void _handleVerify() async {
    final email = _emailController.text.trim();
    final otp = _otpController.text.trim();
    if (email.isEmpty || otp.isEmpty) return;

    final success = await ref
        .read(authProvider.notifier)
        .changeEmailVerify(context, email, otp);
    if (success) {
      // Navigate back to profile root or dashboard to reflect changes effectively
      // Or just pop twice to go back to ProfileDetails which will show new email
      Navigator.pop(context); // Pop ChangeEmail
      Navigator.pop(context); // Pop EmailDetails
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
        ),
        title: MyText(
          text: context.t.profile.change_email,
          size: 16,
          weight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              MyText(text: context.t.profile.new_email_address, size: 14, color: kAppGreyColor),
              SizedBox(height: 8),
              MyTextField(
                controller: _emailController,
                hint: context.t.profile.enter_new_email,
                readOnly: _isOtpSent, // Disable editing after OTP sent
                filledColor: kLightBlockColor,
                hintColor: kAppGreyColor,
                textColor: Colors.white,
                fbordercolor: kAppGreyColor.withValues(alpha: 0.2),
              ),

              if (_isOtpSent) ...[
                SizedBox(height: 20),
                MyText(text: context.t.profile.otp_code, size: 14, color: kAppGreyColor),
                SizedBox(height: 8),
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
              ],

              Spacer(),

              !_isOtpSent
                  ? MyButton.filled(
                      buttonText: context.t.profile.send_otp,
                      isLoading: authState.isLoading,
                      onTap: _handleSendOtp,
                    )
                  : MyButton.filled(
                      buttonText: context.t.profile.verify_update,
                      isLoading: authState.isLoading,
                      onTap: _handleVerify,
                    ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
