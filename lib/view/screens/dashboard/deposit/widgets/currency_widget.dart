import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_bottom_sheet.dart';
import 'package:blonix/view/screens/dashboard/deposit/select_network_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';

import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class CurrencyGlassCard extends StatelessWidget {
  final String currencyCode;
  final String currencySymbol;
  final String balance;
  final String usdValue;
  final String icon;
  final VoidCallback? onTap;
  final bool isDepositSelected;

  const CurrencyGlassCard({
    super.key,
    required this.currencyCode,
    required this.currencySymbol,
    required this.balance,
    required this.usdValue,
    required this.icon,
    this.onTap,
    this.isDepositSelected = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          // Background gradient (optional - for better glass effect)
          Container(
            height: 60,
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
              borderRadius: BorderRadius.circular(8),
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
              shape: LiquidRoundedSuperellipse(borderRadius: 8),
              child: GestureDetector(
                onTap: () async {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => DepositBottomSheet(),
                  //   ),
                  // );
                  isDepositSelected
                      ? await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => DepositBottomSheet(),
                        )
                      : Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                SelectNetworkScreen(isDepositSelected: false),
                          ),
                        );
                },
                child: Container(
                  // height: 60,
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 0,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      // Currency Icon
                      CommonImageView(svgPath: icon, height: 24),

                      SizedBox(width: 8),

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
                                // letterSpacing: 0.5,
                                fontFamily: "SFPRODISPLAY",
                                height: 0,
                              ),
                            ),
                            // SizedBox(height: 4),
                            Text(
                              currencySymbol,
                              style: TextStyle(
                                color: kAppGreyColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Balance Info
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            balance,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w500,
                              fontFamily: "SFPRODISPLAY",

                              height: 1.45,
                            ),
                          ),
                          // SizedBox(height: 6),
                          Text(
                            usdValue,
                            style: TextStyle(
                              color: kAppGreyColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
