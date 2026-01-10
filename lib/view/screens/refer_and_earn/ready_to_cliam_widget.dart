import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../widgets/common_image.dart';

class ReadyToCliamWidget extends StatelessWidget {
  const ReadyToCliamWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            decoration: BoxDecoration(
              color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ready to Claim amount
                Flexible(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: context.t.referral.ready_to_claim,
                        size: 14,
                        weight: FontWeight.w400,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          MyText(
                            text: '0.00',
                            size: 24,
                            weight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "SFPRODISPLAY",
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: MyText(
                              text: 'USDT',
                              size: 16,
                              weight: FontWeight.w500,
                              color: kAppGreyColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                _buildClaimButton(context),
              ],
            ),
          ),
          // const SizedBox(height: 10),
          // Stats cards
          Row(
            children: [
              Flexible(
                child: _buildStatCard(
                  title: context.t.referral.invite_friends,
                  value: '0',
                  statTextSize: 9,
                ),
              ),
              const SizedBox(width: 16),
              Flexible(
                child: _buildStatCard(
                  title: 'Processing (USDT)',
                  value: '0.00',
                  statTextSize: 9,
                ),
              ),
              const SizedBox(width: 16),
              Flexible(
                child: _buildStatCard(
                  title: 'Settled (USDT)',
                  value: '0.00',
                  statTextSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClaimButton(BuildContext context) {
    return Stack(
      children: [
        Container(
          // height: 50,
          decoration: BoxDecoration(
            color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 20,
            blur: 10,
            visibility: 2,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 25),
            child: Container(
              height: 25,
              decoration: BoxDecoration(
                color: const Color(0xff2C2C2E).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(25),
              ),
              child: ElevatedButton(
                onPressed: () {
                  // Handle invite action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Row(
                  children: [
                    CommonImageView(
                      svgPath: Assets.claimIcon,
                      svgColor: kWhiteColor,
                      height: 12,
                      width: 15,
                    ),
                    SizedBox(width: 5),
                    MyText(
                      text: context.t.referral.claim,
                      size: 10,
                      weight: FontWeight.w500,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required double statTextSize,
  }) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 15,
            blur: 8,
            visibility: 1.5,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 10),
            child: Container(
              width: 100,
              decoration: BoxDecoration(
                color: const Color(0xff2C2C2E).withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10.0, 8.0, 10.0, 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: title,
                      size: statTextSize,
                      weight: FontWeight.w400,
                      color: kAppGreyColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    const SizedBox(height: 8),
                    MyText(
                      text: value,
                      size: statTextSize + 2,
                      weight: FontWeight.w600,
                      color: kAppTextColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
