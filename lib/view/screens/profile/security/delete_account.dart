import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/auth/sign_in.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeleteAccount extends ConsumerWidget {
  const DeleteAccount({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final userProfile = authState.userProfile;
    final email = userProfile?['email'] ?? '';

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
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: context.t.profile.delete_account,
                size: 28,
                weight: FontWeight.w700,
                color: Colors.white,
              ),
              SizedBox(height: 20),

              _buildBulletPoint(
                "You won't be able to retrieve this account after deletion",
                color: kAppGreyColor,
              ),
              SizedBox(height: 4),
              MyText(
                text: email,
                size: 14,
                color: Colors.red,
                weight: FontWeight.w500,
              ),
              SizedBox(height: 20),

              _buildBulletPoint(
                "All cards linked to this account will be canceled",
              ),
              _buildBulletPoint("all transaction records will be deleted"),
              _buildBulletPoint(
                "any assets not withdrawn will be considered voluntarily abandoned.",
              ),
              _buildBulletPoint(
                "No refund will be issued after account deletion.",
              ),
              _buildBulletPoint("a 15-days waiting period"),
              _buildBulletPoint(
                "Account with an outstanding balance cannot be deleted",
              ),
              _buildBulletPoint(
                "after Deletion, your authenticated identity will not be able to register a new account",
              ),

              Spacer(),

              MyButton.filled(
                buttonText: context.t.profile.delete_account,
                textColor: kWhiteColor,
                isLoading: authState.isLoading,
                backgroundColor: Color(0xFFFF3B30), // Red color
                onTap: () async {
                  final success = await ref
                      .read(authProvider.notifier)
                      .deleteAccount(context);
                  if (success) {
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => SignIn()),
                        (route) => false,
                      );
                    }
                  }
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(text: "•  ", size: 14, color: color ?? kAppGreyColor),
          Expanded(
            child: MyText(
              text: text,
              size: 14,
              color: color ?? kAppGreyColor,
              lineHeight: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
