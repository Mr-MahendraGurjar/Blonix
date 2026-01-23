import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/profile/profile.dart';
import 'package:blonix/view/widgets/custom_glass_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../constant/app_colors.dart';
import '../../../generated/assets.dart';
import '../../widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';

class Benefits extends ConsumerStatefulWidget {
  const Benefits({super.key, this.controller});
  final ScrollController? controller;

  @override
  ConsumerState<Benefits> createState() => _BenefitsState();
}

class _BenefitsState extends ConsumerState<Benefits> {
  @override
  void initState() {
    super.initState();
    // Fetch profile data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authProvider.notifier).fetchProfile(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userProfile = authState.userProfile;
    final referredUsersCount = userProfile?['referredUsersCount'] ?? 0;
    final totalCommissionEarned = (userProfile?['totalCommissionEarned'] ?? 0).toDouble();
    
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
          text: context.t.benefits.title,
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
        controller: widget.controller,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Refer & Earn Card
              _buildReferAndEarnCard(context, referredUsersCount, totalCommissionEarned),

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
                        child: CustomGlassButtonWidget(
                          text: context.t.benefits.send_amount,
                          isDark: true,
                          onTap: () {
                            // Navigate to send screen
                          },
                        ),
                      ),

                      SizedBox(width: 16),

                      // Share QR Code Button with Glass Effect
                      Expanded(
                        child: CustomGlassButtonWidget(
                          text: context.t.benefits.share_qr,
                          isDark: false,
                          icon: Assets.qrCodeIcon,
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
                text: context.t.benefits.hot_picks,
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

  Widget _buildReferAndEarnCard(BuildContext context, int referredUsersCount, double totalCommissionEarned) {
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
                  text: context.t.benefits.refer_earn,
                  size: 30,
                  weight: FontWeight.w700,
                  lineHeight: 1.1,
                  fontFamily: "SFPRODISPLAY",
                ),

                SizedBox(height: 8),

                MyText(
                  text: context.t.benefits.commission,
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
                            text: context.t.benefits.total_earned,
                            size: 8,
                            fontFamily: "SFPRODISPLAY",
                            color: kAppGreyColor,
                          ),
                        ],
                      ),
                      SizedBox(width: 4),
                      MyText(text: totalCommissionEarned.toStringAsFixed(2), size: 8, fontFamily: "SFPRODISPLAY"),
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
                            text: context.t.benefits.friends_referred,
                            size: 8,
                            fontFamily: "SFPRODISPLAY",
                            color: kAppGreyColor,
                          ),
                        ],
                      ),
                      SizedBox(width: 4),
                      MyText(text: referredUsersCount.toString(), size: 8, fontFamily: "SFPRODISPLAY"),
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
                        text: context.t.benefits.exclusive_offers,
                        size: 10,
                        weight: FontWeight.w500,
                        color: kAppBGColor,
                      ),
                    ],
                  ),

                  SizedBox(height: 4),

                  MyText(
                    text: context.t.benefits.limited_sale,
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
                        text: context.t.benefits.lets_invite,
                        size: 10,
                        weight: FontWeight.w500,
                        color: kAppBGColor,
                      ),
                    ],
                  ),

                  SizedBox(height: 4),

                  MyText(
                    text: context.t.benefits.referral_challenge,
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
                      text: context.t.benefits.limited_offer,
                      size: 10,
                      weight: FontWeight.w600,
                      color: kAppGreyColor,
                    ),
                  ],
                ),

                SizedBox(height: 12),

                MyText(
                  text: context.t.benefits.use_p2p,
                  size: 18,
                  weight: FontWeight.w700,
                  lineHeight: 1.2,
                ),

                MyText(
                  text: context.t.benefits.get_free,
                  size: 23,
                  weight: FontWeight.w800,
                  color: Colors.white,
                  lineHeight: 1.2,
                ),

                CommonImageView(imagePath: Assets.imagesAppName, height: 19),

                MyText(
                  text: context.t.benefits.card,
                  size: 23,
                  weight: FontWeight.w800,
                  color: Colors.white,
                  lineHeight: 1.2,
                ),

                SizedBox(height: 16),

                MyText(
                  text: context.t.benefits.p2p_desc,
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
                    text: context.t.benefits.last_period,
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
}
