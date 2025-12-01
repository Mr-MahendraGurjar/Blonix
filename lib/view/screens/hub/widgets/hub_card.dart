import 'package:blonix/constant/app_colors.dart';

import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HubCard extends StatelessWidget {
  const HubCard({super.key, required this.icon, required this.title});

  final String icon, title;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      width: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: kWhiteColor.withValues(alpha: 0.15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(icon),
          SizedBox(height: 4),
          MyText(
            text: title,
            size: 10,
            weight: FontWeight.w500,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }
}
