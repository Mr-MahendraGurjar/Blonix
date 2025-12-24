import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';

class CustomSelectTypeWidget extends StatelessWidget {
  final String svgPath;
  final String title;
  final String subtitle;
  final bool isComingSoon;
  final TextStyle titleTextStyle = const TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  final TextStyle subtitleTextStyle = const TextStyle(
    color: Colors.white,
    fontSize: 12,
  );
  final Function() onTap;
  const CustomSelectTypeWidget({
    super.key,
    required this.svgPath,
    required this.title,
    required this.subtitle,
    this.isComingSoon = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CommonImageView(svgPath: svgPath, height: 40, width: 40),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(title, style: titleTextStyle)),
                      Visibility(
                        visible: isComingSoon,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: kWhiteColor.withValues(alpha: 0.15),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'Coming Soon',
                            style: const TextStyle(
                              color: kWhiteColor,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(subtitle, style: subtitleTextStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
