import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class VerificationIntro extends StatelessWidget {
  final VoidCallback onNext;

  const VerificationIntro({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            Spacer(),
                            // Title
                            MyText(
                              text: t.verification.intro.title,
                              size: 24,
                              weight: FontWeight.w700,
                              textAlign: TextAlign.center,
                              lineHeight: 1.2,
                            ),
                            SizedBox(height: 20),

                            // ID Scan Section
                            MyText(
                              text: t.verification.intro.id_scan_title,
                              size: 14,
                              weight: FontWeight.w600,
                              color: kWhiteColor,
                            ),
                            // SizedBox(height: 8),
                            MyText(
                              text: t.verification.intro.id_scan_desc,
                              size: 14,
                              color: kAppGreyColor,
                            ),
                            SizedBox(height: 20),

                            CommonImageView(
                              imagePath: Assets.imagesAvImage1,
                              // height: 210,
                              //  width: double.infinity,
                              fit: BoxFit.fill,
                            ),

                            SizedBox(height: 30),

                            // Face Scan Section
                            MyText(
                              text: t.verification.intro.face_scan_title,
                              size: 14,
                              weight: FontWeight.w600,
                              color: kWhiteColor,
                            ),
                            // SizedBox(height: 8),
                            MyText(
                              text: t.verification.intro.face_scan_desc,
                              size: 12,
                              color: kAppGreyColor,
                            ),
                            SizedBox(height: 20),

                            CommonImageView(
                              imagePath: Assets.imagesAvImage2,
                              //  height: 100,
                              //  width: double.infinity,
                              fit: BoxFit.fill,
                            ),

                            Spacer(),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Button
          Padding(
            padding: const EdgeInsets.only(left: 26, right: 26, top: 6),
            child: MyButton.filled(
              buttonText: t.verification.intro.button,
              backgroundColor: kWhiteColor,
              onTap: onNext,
            ),
          ),
        ],
      ),
    );
  }
}
