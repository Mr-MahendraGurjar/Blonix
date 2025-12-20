import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class CustomGlassButtonWidget extends StatelessWidget {
  final String text;
  final bool isDark;
  final String? icon;
  final VoidCallback onTap;
  const CustomGlassButtonWidget({
    super.key,
    required this.text,
    this.isDark = false,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background
        Container(
          height: 38,
          decoration: BoxDecoration(
            color: isDark
                ? Color(0xff2C2C2E).withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(28),
          ),
        ),

        // Liquid Glass Layer
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 20,
            blur: 10,
            visibility: 2,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 20),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(28),
              child: Container(
                height: 38,
                decoration: BoxDecoration(
                  color: isDark
                      ? Color(0xff3A3A3C).withValues(alpha: 0.8)
                      : Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        CommonImageView(
                          svgPath: Assets.iconsE,
                          svgColor: kWhiteColor,
                        ),
                        SizedBox(width: 8),
                      ],
                      MyText(
                        text: text,
                        size: 10,
                        weight: FontWeight.w500,
                        color: isDark ? Colors.white : Colors.black,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
