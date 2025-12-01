import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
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
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: CommonImageView(svgPath: Assets.iconsLeftIcon),
                ),

                SizedBox(height: 18),
                MyText(
                  text: "Sign Up",
                  size: 24,
                  fontFamily: "SFPRODISPLAY",
                  weight: FontWeight.w700,
                  color: kWhiteColor,
                ),
                SizedBox(height: 10),
                MyText(
                  text: "Create an account to continue!",
                  size: 14,
                  fontFamily: "SFPRODISPLAY",
                  weight: FontWeight.w400,
                  color: kAppGreyColor,
                ),
                SizedBox(height: 30),
                MyTextField(hint: "Ali Husni", label: "Full Name"),
                MyTextField(hint: "mailali@gmail.com", label: "Email"),
                MyTextField(
                  hint: "(+12) - 2324-2321",
                  label: "Phone Number",
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 28),
                MyButton.filled(buttonText: "Sign Up", onTap: () {}),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyText(
                      text: "Already have an account? ",
                      color: kAppGreyColor,
                      size: 12,
                      weight: FontWeight.w500,
                    ),
                    MyText(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      text: "Log In",
                      color: kAppPrimaryColor,
                      size: 12,
                      weight: FontWeight.w700,
                    ),
                  ],
                ),
                SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
