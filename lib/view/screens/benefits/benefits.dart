import 'package:blonix/view/screens/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../../constant/app_colors.dart';
import '../../../generated/assets.dart';
import '../../widgets/common_image.dart';
import '../../widgets/my_text_widget.dart';

class Benefits extends StatelessWidget {
  const Benefits({super.key, this.controller});
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: CommonImageView(svgPath: Assets.iconsPer),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Profile()),
            );
          },
        ),
        centerTitle: true,
        title: MyText(
          text: "Benefits",
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsNotification),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: controller,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Refer & Earn Card
              _buildReferAndEarnCard(context),

              SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  color: kWhiteColor.withValues(alpha: 0.07),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      // Send Amount Button with Glass Effect
                      Expanded(
                        child: _buildGlassButton(
                          text: "Send Amount",
                          isDark: true,
                          onTap: () {
                            // Navigate to send screen
                          },
                        ),
                      ),

                      SizedBox(width: 16),

                      // Share QR Code Button with Glass Effect
                      Expanded(
                        child: _buildGlassButton(
                          text: "Share QR Code",
                          isDark: false,
                          icon: Icons.share_outlined,
                          onTap: () {
                            // Share QR code
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              MyText(
                text: "Hot Picks",
                size: 14,
                weight: FontWeight.w500,
                fontFamily: "SFPRODISPLAY",
              ),

              SizedBox(height: 16),

              // Limited Sale Card
              _buildLimitedSaleCard(context),

              SizedBox(height: 16),

              // Referral Challenge Card
              _buildReferralChallengeCard(context),

              SizedBox(height: 16),

              // P2P Card
              _buildP2PCard(context),

              SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReferAndEarnCard(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          // Background Image
          CommonImageView(
            imagePath: 'assets/images/refer.png', // Your refer background image
            width: double.infinity,
            radius: 20,
          ),

          // Content Overlay
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: "Refer\n& Earn",
                  size: 30,
                  weight: FontWeight.w700,
                  lineHeight: 1.1,
                  fontFamily: "SFPRODISPLAY",
                ),

                SizedBox(height: 8),

                MyText(
                  text: "Upto 40%\nCommission!",
                  size: 14,
                  weight: FontWeight.w700,
                  fontFamily: "SFPRODISPLAY",
                ),

                SizedBox(height: 20),

                // Total Earned Container
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: kAppBGColor.withValues(alpha: 0.26),
                    border: Border.all(
                      color: kWhiteColor.withValues(alpha: 0.31),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CommonImageView(
                            height: 8,
                            svgPath: Assets.iconsTokenUsdt,
                          ),
                          SizedBox(width: 4),
                          MyText(
                            text: "Total Earned (USDT)",
                            size: 8,
                            fontFamily: "SFPRODISPLAY",
                            color: kAppGreyColor,
                          ),
                        ],
                      ),
                      SizedBox(width: 4),
                      MyText(text: "0.00", size: 8, fontFamily: "SFPRODISPLAY"),
                    ],
                  ),
                ),

                SizedBox(height: 12),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: kAppBGColor.withValues(alpha: 0.26),
                    border: Border.all(
                      color: kWhiteColor.withValues(alpha: 0.31),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CommonImageView(
                            height: 8,
                            svgPath: Assets.iconsFriends,
                          ),
                          SizedBox(width: 4),
                          MyText(
                            text: "Friends Referred",
                            size: 8,
                            fontFamily: "SFPRODISPLAY",
                            color: kAppGreyColor,
                          ),
                        ],
                      ),
                      SizedBox(width: 4),
                      MyText(text: "0.00", size: 8, fontFamily: "SFPRODISPLAY"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLimitedSaleCard(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          CommonImageView(
            imagePath:
                'assets/images/hot_pick.png', // Your hot pick background image
            width: double.infinity,

            fit: BoxFit.cover,
            radius: 20,
          ),

          // Content Overlay
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(height: 0.6, width: 40, color: kAppBGColor),
                      SizedBox(width: 6),
                      MyText(
                        text: "Exclusive Offers",
                        size: 10,
                        weight: FontWeight.w500,
                        color: kAppBGColor,
                      ),
                    ],
                  ),

                  SizedBox(height: 4),

                  MyText(
                    text: "Limited Sale \n30% off",
                    size: 19,
                    weight: FontWeight.w700,
                    lineHeight: 1.1,
                    color: kAppBGColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReferralChallengeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          // Background Image
          CommonImageView(
            imagePath:
                'assets/images/hot_pick_one.png', // Your hot pick one background image
            width: double.infinity,
            fit: BoxFit.cover,
            radius: 20,
          ),

          // Content Overlay
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(height: 0.6, width: 40, color: kAppBGColor),
                      SizedBox(width: 6),
                      MyText(
                        text: "Let’s Invite",
                        size: 10,
                        weight: FontWeight.w500,
                        color: kAppBGColor,
                      ),
                    ],
                  ),

                  SizedBox(height: 4),

                  MyText(
                    text: "Referral\nChallenge",
                    size: 19,
                    weight: FontWeight.w700,
                    lineHeight: 1.1,
                    color: kAppBGColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildP2PCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          CommonImageView(
            imagePath: 'assets/images/p2p.png',
            width: double.infinity,
            fit: BoxFit.cover,
            radius: 20,
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(height: 0.6, width: 40, color: Colors.white),
                    SizedBox(width: 8),
                    MyText(
                      text: "Limited Offer",
                      size: 10,
                      weight: FontWeight.w600,
                      color: kAppGreyColor,
                    ),
                  ],
                ),

                SizedBox(height: 12),

                MyText(
                  text: "Use P2P",
                  size: 18,
                  weight: FontWeight.w700,
                  lineHeight: 1.2,
                ),

                MyText(
                  text: "Get Free",
                  size: 23,
                  weight: FontWeight.w800,
                  color: Colors.white,
                  lineHeight: 1.2,
                ),

                CommonImageView(imagePath: Assets.imagesAppName, height: 19),

                MyText(
                  text: "Card",
                  size: 23,
                  weight: FontWeight.w800,
                  color: Colors.white,
                  lineHeight: 1.2,
                ),

                SizedBox(height: 16),

                MyText(
                  text:
                      "Limited time offer to get the our\nBlonix Card for FREE!",
                  size: 10,
                  color: kAppGreyColor,
                ),
                SizedBox(height: 28),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: MyText(
                    text: "Last Period: 25 - 12 - 2025",
                    size: 12,
                    weight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassButton({
    required String text,
    required bool isDark,
    IconData? icon,
    required VoidCallback onTap,
  }) {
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
                        CommonImageView(svgPath: Assets.iconsE),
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
