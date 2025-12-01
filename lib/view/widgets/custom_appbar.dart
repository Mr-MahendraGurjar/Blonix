import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../generated/assets.dart';
import 'common_image.dart';
import 'my_text_widget.dart';

AppBar customAppbar({
  String? title,
  bool isTitle = true,
  List<Widget>? actions,
  VoidCallback? onBackPressed,
  required BuildContext context, // Added BuildContext context
}) {
  return AppBar(
    backgroundColor: kAppBGColor,
    centerTitle: true,
    elevation: 0,
    leading: IconButton(
      onPressed:
          onBackPressed ??
          () {
            Navigator.pop(
              context,
            ); // Replaced Get.back() with Navigator.pop(context)
          },
      icon: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CommonImageView(svgPath: Assets.iconsBackIc),
      ),
    ),
    title: (isTitle && title != null && title.isNotEmpty)
        ? MyText(
            text: title,
            size: 14,
            weight: FontWeight.w700,
            fontFamily: "SFPRODISPLAY",
          )
        : const SizedBox(),
    actions: actions,
  );
}
