import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';

import '../../constant/app_colors.dart';

import 'my_button.dart';
import 'my_text_widget.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    this.ontap,
    this.title,
    this.subtitle,
    this.btncolor,
    this.btncolor2,
    this.btntext,
    this.fontcolor1,
    this.fontcolor2,
    this.isrow = true,
    this.iscol = false,
    this.path,
    this.btntext2,
    this.ontap2,
    this.height,
    this.outline1color,
    this.outline2color,
    this.mbtnhoriz,
    this.color1,
    this.color2,
    this.weight1,
    this.weight2,
    this.size1,
    this.size2,
    this.padends,
    this.mhoriz,
    this.hasclose,
    this.mainAxisAlignment,
    this.image,
  });
  final String? title, subtitle, btntext, btntext2, path, image;
  final Color? btncolor,
      btncolor2,
      fontcolor1,
      fontcolor2,
      color1,
      color2,
      outline1color,
      outline2color;
  final bool? isrow, iscol, hasclose;
  final FontWeight? weight1, weight2;
  final VoidCallback? ontap, ontap2;
  final MainAxisAlignment? mainAxisAlignment;
  final double? height, mbtnhoriz, size1, size2, padends, mhoriz;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            // Background blur effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaY: 0.0, sigmaX: 0),
                child: Container(
                  color: Color(
                    0XFF565555,
                  ).withValues(alpha: 0.53), // Add opacity to background
                ),
              ),
            ),
            // Your content
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment:
                    mainAxisAlignment ?? MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: kWhiteColor,
                            border: Border.all(color: Colors.transparent),
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 18.0,
                                  top: 18,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Bounce(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      duration: Duration(milliseconds: 100),
                                      child: Icon(
                                        Icons.close,
                                        color: kAppGreyColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18.0,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const SizedBox(height: 10),
                                    if (image != null)
                                      Image.asset(image!, height: height ?? 90),
                                    if (path != null)
                                      Image.asset(path!, height: height ?? 90),
                                    const SizedBox(height: 25),
                                    MyText(
                                      paddingTop: 30,
                                      text: title ?? 'Log Out Now?',

                                      textAlign: TextAlign.center,
                                      size: size1 ?? 20,
                                    ),
                                    if (subtitle != null) ...[
                                      SizedBox(height: 10),
                                      MyText(
                                        text: subtitle!,
                                        textAlign: TextAlign.center,
                                        size: 14,
                                        color: kAppGreyColor,
                                      ),
                                    ],
                                    const SizedBox(height: 20),
                                    if (btntext != null)
                                      MyButton.filled(
                                        onTap: ontap ?? () {},
                                        buttonText: btntext!,
                                      ),
                                    const SizedBox(height: 10),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
