import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constant/app_colors.dart';
import 'my_text_widget.dart';

class MyButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onTap;
  final double height;
  final double width;
  final Color? backgroundColor;
  final Color outlineColor;
  final Color? textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final double borderRadius;

  final String? svgPath;
  final String? imagePath;
  final IconData? iconData;
  final double iconSize;
  final bool hasIcon;
  final Gradient? gradient;
  final ButtonType _buttonType;
  final bool isLoading;

  const MyButton.outline({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.height = 45,
    this.textColor,
    this.width = double.infinity,
    this.outlineColor = kAppPrimaryColor,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w700,
    this.borderRadius = 8,
    this.isLoading = false,
  }) : backgroundColor = Colors.transparent,
       gradient = null,
       svgPath = null,
       imagePath = null,
       iconData = null,
       iconSize = 20,
       hasIcon = false,
       _buttonType = ButtonType.outline;

  const MyButton.gradient({
    super.key,
    required this.buttonText,
    required this.onTap,
    required this.gradient,
    this.height = 48,
    this.width = double.infinity,
    this.outlineColor = Colors.transparent,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w700,
    this.borderRadius = 6,
    this.isLoading = false,
  }) : backgroundColor = null,
       textColor = null,
       svgPath = null,
       imagePath = null,
       iconData = null,
       iconSize = 20,
       hasIcon = false,
       _buttonType = ButtonType.gradient;

  const MyButton.filled({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.backgroundColor = kAppPrimaryColor,
    this.height = 44,
    this.width = double.infinity,
    this.outlineColor = Colors.transparent,
    this.fontSize = 12,
    this.textColor,
    this.fontWeight = FontWeight.w700,
    this.borderRadius = 30,
    this.isLoading = false,
  }) : gradient = null,
       svgPath = null,
       imagePath = null,
       iconData = null,
       iconSize = 20,
       hasIcon = false,
       _buttonType = ButtonType.filled;

  const MyButton.icon({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.svgPath,
    this.imagePath,
    this.iconData,
    this.backgroundColor = Colors.black,
    this.height = 48,
    this.width = double.infinity,
    this.outlineColor = Colors.transparent,
    this.fontSize = 12,
    this.fontWeight = FontWeight.w600,
    this.borderRadius = 36,
    this.iconSize = 20,
    this.isLoading = false,
  }) : gradient = null,
       textColor = null,
       hasIcon = true,
       _buttonType = ButtonType.icon;

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(duration: Duration(milliseconds: 1000)),
        MoveEffect(curve: Curves.fastLinearToSlowEaseIn),
      ],
      child: Bounce(
        duration: Duration(milliseconds: 100),
        onPressed: isLoading ? () {} : onTap,
        child: Container(
          height: height,
          width: width,
          decoration: _getDecoration(),
          child: Material(
            color: Colors.transparent,
            child: Center(
              child: isLoading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: _getTextColor(),
                        strokeWidth: 2,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (hasIcon) ...[
                          _buildIcon(),
                          const SizedBox(width: 8),
                        ],
                        MyText(
                          text: buttonText,
                          size: fontSize,
                          fontFamily: "Raleway",
                          color: _getTextColor(),
                          weight: fontWeight,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    if (svgPath != null) {
      // SVG Icon
      return SvgPicture.asset(svgPath!, height: iconSize, width: iconSize);
    } else if (imagePath != null) {
      return Image.asset(imagePath!, height: iconSize, width: iconSize);
    } else if (iconData != null) {
      return Icon(iconData, size: iconSize, color: _getTextColor());
    }
    return const SizedBox.shrink();
  }

  BoxDecoration _getDecoration() {
    switch (_buttonType) {
      case ButtonType.outline:
        return BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: outlineColor, width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        );

      case ButtonType.gradient:
        return BoxDecoration(
          gradient: gradient,
          border: Border.all(color: outlineColor),
          borderRadius: BorderRadius.circular(borderRadius),
        );

      case ButtonType.filled:
      case ButtonType.icon:
        return BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: outlineColor),
          borderRadius: BorderRadius.circular(borderRadius),
        );
    }
  }

  Color _getTextColor() {
    switch (_buttonType) {
      case ButtonType.outline:
        return outlineColor;
      case ButtonType.gradient:
        return Colors.white;
      case ButtonType.filled:
        return textColor ?? Color(0xff191919);
      case ButtonType.icon:
        return Colors.white;
    }
  }
}

enum ButtonType { outline, gradient, filled, icon }
