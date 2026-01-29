import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/refer_and_earn/referal_code_link_widget.dart';
import 'package:blonix/view/screens/refer_and_earn/referal_rules_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/common_share_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/my_button.dart';
import '../../widgets/rich_texts.dart';
import 'level_reward_card.dart';
import 'ready_to_cliam_widget.dart';
import 'refer_steps_componet_widget.dart';

class InviteFriendsScreen extends ConsumerStatefulWidget {
  const InviteFriendsScreen({super.key, this.controller, this.onTabChange});
  final ScrollController? controller;
  final Function(int)? onTabChange;

  @override
  ConsumerState<InviteFriendsScreen> createState() =>
      _InviteFriendsScreenState();
}

class _InviteFriendsScreenState extends ConsumerState<InviteFriendsScreen> {
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    // Fetch profile data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authProvider.notifier).fetchProfile(context);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userProfile = authState.userProfile;
    final referralCode = userProfile?['referralCode'] ?? '';
    const signupBaseUrl = 'https://signup.blonix.io';
    final referralLink = referralCode.isNotEmpty
        ? '$signupBaseUrl/invite/$referralCode'
        : signupBaseUrl;
    final referredUsersCount = userProfile?['referredUsersCount'] ?? 0;
    return Scaffold(
      // appBar: customAppbar(title: 'Invite Friends', context: context,isBackButton: false),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // const SizedBox(height: 20),
                      SizedBox(height: 15),

                      // Title
                      MyText(
                        text: context.t.referral.invite_friends,
                        size: 20,
                        weight: FontWeight.w700,
                        color: kWhiteColor,
                        fontFamily: "SFPRODISPLAY",
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 5),
                      _topSecton(),

                      SizedBox(height: 185, child: LevelRewardsListView()),

                      // const SizedBox(height: 10),
                      ReadyToCliamWidget(
                        referredUsersCount: referredUsersCount,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 5,
                        ),
                        child: Column(
                          children: [
                            ReferalCodeLinkWidget(
                              title: context.t.referral.referral_code,
                              value: referralCode.isNotEmpty
                                  ? referralCode
                                  : 'N/A',
                            ),
                            const SizedBox(height: 10),
                            ReferalCodeLinkWidget(
                              title: context.t.referral.referral_link,
                              value: referralLink.isNotEmpty
                                  ? referralLink
                                  : 'N/A',
                            ),
                          ],
                        ),
                      ),

                      _buildHowToReferWidget(),
                      const SizedBox(height: 10),
                      MyButton.filled(
                        buttonText: context.t.referral.invite_now,
                        backgroundColor: kWhiteColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return CommonShareScreen(
                                  referralCode: referralCode.isNotEmpty
                                      ? referralCode
                                      : null,
                                  referralLink: referralLink.isNotEmpty
                                      ? referralLink
                                      : null,
                                );
                              },
                            ),
                          );
                        },
                      ),
                      // Invite Button
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHowToReferWidget() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 20, left: 5, right: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            text: context.t.referral.how_to_refer,
            size: 24,
            fontFamily: "SFPRODISPLAY",
            weight: FontWeight.w700,
          ),
          const SizedBox(height: 5),
          ReferStepsComponetWidget(
            title: context.t.common.share,
            description: "Send your referral link or code to friends.",
            iconpath: Assets.shareReferIcon,
          ),
          SizedBox(
            height: 15,
            child: VerticalDivider(thickness: 1, color: kAppTextColor),
          ),

          ReferStepsComponetWidget(
            title: "Register",
            description: "Friends sign up using your link or code.",
            iconpath: Assets.registerReferIcon,
          ),
          SizedBox(
            height: 15,
            child: VerticalDivider(thickness: 1, color: kAppTextColor),
          ),
          ReferStepsComponetWidget(
            title: "Earn!",
            description:
                "Get commission when they activate their card or spend.",
            iconpath: Assets.earnReferIcon,
          ),
        ],
      ),
    );
  }

  Widget _topSecton() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Texts(
                children: [
                  TextSpan(
                    text: context.t.referral.refer_earn_up_to,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kAppTextColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ),
                  TextSpan(
                    text: "40% \n",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kAppSecondaryColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ),

                  TextSpan(
                    text: context.t.referral.commission_label,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kAppTextColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ),
                ],
              ),
              Spacer(),
              CommonImageView(
                imagePath: Assets.blonixLogoPng,
                height: 80,
                width: 80,
              ),
            ],
          ),
          const SizedBox(height: 10),
          MyText(
            text: context.t.referral.share_referral_link,
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
            textAlign: TextAlign.center,
            weight: FontWeight.w400,
          ),
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ReferralRulesScreen(),
              ),
            ),
            child: Text(
              context.t.referral.referral_rules,
              style: TextStyle(
                decoration: TextDecoration.underline,
                color: kAppGreyColor,
                decorationColor: kAppGreyColor,
                fontWeight: FontWeight.w500,
                fontSize: 14,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
