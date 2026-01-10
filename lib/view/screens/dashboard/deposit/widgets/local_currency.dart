import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../../../widgets/common_image.dart';

class LocalCurrencyCard extends StatelessWidget {
  final String currencyCode;
  final String description;
  final String icon;
  final String? buttonText;
  final VoidCallback? onTap;

  const LocalCurrencyCard({
    super.key,
    required this.currencyCode,
    required this.description,
    required this.icon,
    this.buttonText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          // Background gradient (optional - for better glass effect)
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff2A2A2A).withValues(alpha: 0.3),
                  Color(0xff1A1A1A).withValues(alpha: 0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
          ),

          // Liquid Glass Layer
          LiquidGlassLayer(
            settings: const LiquidGlassSettings(
              thickness: 20,
              blur: 10,
              visibility: 2,
              saturation: 1,
              lightAngle: 7,
              glassColor: Colors.transparent,
            ),
            child: LiquidGlass(
              shape: LiquidRoundedSuperellipse(borderRadius: 16),
              child: Container(
                height: 80,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 0,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    // Currency Icon
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: CommonImageView(svgPath: icon),
                    ),

                    SizedBox(width: 14),

                    // Currency Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            currencyCode,
                            style: TextStyle(
                              color: kAppTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.0,
                              fontFamily: "SFPRODISPLAY",
                              height: 1.45,
                            ),
                          ),
                          // SizedBox(height: 4),
                          Text(
                            description,
                            style: TextStyle(
                              color: kAppGreyColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Add Button
                    Container(
                      height: 27,
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: kWhiteColor.withValues(alpha: 0.1),
                          width: 1.5,
                        ),
                        color: kWhiteColor.withValues(alpha: 0.33),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Center(
                        child: Text(
                          buttonText ?? t.dashboard.deposit.coming_soon,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
