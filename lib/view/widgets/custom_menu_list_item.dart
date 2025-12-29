import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class CustomMenuListItem extends StatelessWidget {
  final String icon;
  final String title;
  final Function()? onTap;
  final String? trailing;
  final Color? trailingColor;
  const CustomMenuListItem({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.trailing,
    this.trailingColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              CommonImageView(svgPath: icon, height: 20, width: 20),
              SizedBox(width: 16),
              Expanded(
                child: MyText(text: title, size: 13, fontFamily: "SFPRODISPLAY"),
              ),
              if (trailing != null)
                MyText(
                  text: trailing ?? '',
                  size: 10,
                  color: trailingColor ?? Colors.white,
                ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}
