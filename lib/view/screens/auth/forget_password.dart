import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';

import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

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
                CommonImageView(height: 14, imagePath: Assets.imagesAppName),
                SizedBox(height: 25),
                MyText(
                  text: "Log In via\nPhone Number",
                  size: 26,
                  fontFamily: "SFPRODISPLAY",
                  letterSpacing: 1.2,
                  weight: FontWeight.w700,
                ),
                SizedBox(height: 10),
                MyText(
                  text: "Enter your phone number to log in to your account",
                  size: 12,
                  fontFamily: "SFPRODISPLAY",
                  letterSpacing: 1.2,
                ),
                SizedBox(height: 10),
                Texts(
                  children: [
                    TextSpan(
                      text: "Don’t have an account?  ",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: "SFPRODISPLAY",
                        color: kAppGreyColor,
                      ),
                    ),
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        fontFamily: "SFPRODISPLAY",
                        color: kBlueColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25),
                Row(
                  children: [
                    Expanded(
                      child: Divider(color: kAppBorderColor, thickness: 0.8),
                    ),
                    SizedBox(width: 18),
                    MyText(
                      text: "Or login with",
                      size: 10,
                      color: kAppGreyColor,
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Divider(color: kAppBorderColor, thickness: 0.8),
                    ),
                  ],
                ),
                SizedBox(height: 25),
                _socialWidget(
                  icon: Assets.imagesGoogle,
                  title: "Google",
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialWidget({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: kWhiteColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonImageView(svgPath: icon),
            SizedBox(width: 10),
            MyText(
              text: title,
              size: 12,
              weight: FontWeight.w600,
              color: kLightBlockColor,
            ),
          ],
        ),
      ),
    );
  }
}
