import 'package:flutter/material.dart';

import '../../../constant/app_colors.dart';
import '../../widgets/common_image.dart';
import '../../widgets/my_text_widget.dart';

class ReferStepsComponetWidget extends StatelessWidget {
  final String title;
  final String description;
  final String iconpath;
  const ReferStepsComponetWidget({
    super.key,
    required this.title,
    required this.description,
    required this.iconpath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Row(
          children: [
            CommonImageView(
              svgPath: iconpath,
              svgColor: kWhiteColor,
              height: 15,
              width: 15,
            ),
            SizedBox(width: 5),
            MyText(
              text: title,
              size: 14,
              fontFamily: "SFPRODISPLAY",
              weight: FontWeight.w500,
            ),
          ],
        ),

        MyText(
          text: description,
          size: 10,
          fontFamily: "SFPRODISPLAY",
          weight: FontWeight.w400,
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
