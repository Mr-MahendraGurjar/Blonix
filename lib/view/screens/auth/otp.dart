import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_pin_code.dart';

import 'package:blonix/view/widgets/my_text_widget.dart';

import 'package:flutter/material.dart';

import '../../../generated/assets.dart';

class Otp extends StatelessWidget {
  const Otp({super.key});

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
                GestureDetector(
                  onTap: () {
                    // Navigator.pop(context);
                  },
                  child: CommonImageView(svgPath: Assets.iconsLeftIcon),
                ),
                SizedBox(height: 18),
                MyText(
                  text: "Set PIN Code",
                  size: 24,
                  fontFamily: "SFPRODISPLAY",
                  weight: FontWeight.w700,
                  color: kWhiteColor,
                ),
                SizedBox(height: 10),
                MyText(
                  text:
                      "Set your access code for the security of every transaction you make",
                  size: 14,
                  fontFamily: "SFPRODISPLAY",
                  weight: FontWeight.w400,
                  color: kAppGreyColor,
                ),
                SizedBox(height: 30),
                MyPinCode(onChanged: (val) {}, onCompleted: (va) {}),
                SizedBox(height: 28),
                MyButton.filled(buttonText: "Continue", onTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
