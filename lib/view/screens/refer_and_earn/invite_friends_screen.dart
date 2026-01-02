import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/refer_and_earn/referal_code_link_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/my_button.dart';
import '../../widgets/rich_texts.dart';
import 'level_reward_card.dart';
import 'ready_to_cliam_widget.dart';
import 'refer_steps_componet_widget.dart';

class InviteFriendsScreen extends StatefulWidget {
  const InviteFriendsScreen({super.key, this.controller, this.onTabChange});
  final ScrollController? controller;
  final Function(int)? onTabChange;

  @override
  State<InviteFriendsScreen> createState() => _InviteFriendsScreenState();
}

class _InviteFriendsScreenState extends State<InviteFriendsScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'Invite Friends', context: context,isBackButton: false),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      _topSecton(),

                      SizedBox(height: 260, child: LevelRewardsListView()),

                      // const SizedBox(height: 10),
                      ReadyToCliamWidget(),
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
                              title: 'Referral Code',
                              value: 'i1230ts',
                            ),
                            const SizedBox(height: 10),
                            ReferalCodeLinkWidget(
                              title: 'Referral Link',
                              value: 'hyyps://url.fk/i/en/i12dew3',
                            ),
                          ],
                        ),
                      ),

                      _buildHowToReferWidget(),
                      const SizedBox(height: 10),
                      MyButton.filled(
                        buttonText: "Invite Now",
                        backgroundColor: kWhiteColor,
                        onTap: () {
                          // Handle invite action
                        },
                      ),
                      // Invite Button
                      const SizedBox(height: 75),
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
            text: "How to Refer",
            size: 24,
            fontFamily: "SFPRODISPLAY",
            weight: FontWeight.w700,
          ),
          const SizedBox(height: 5),
          ReferStepsComponetWidget(
            title: "Share",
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
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Texts(
                children: [
                  TextSpan(
                    text: "Refer & Earn Up \n to ",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kAppGreyColor,
                      fontFamily: "Raleway",
                    ),
                  ),
                  TextSpan(
                    text: "40% \n",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kAppSecondaryColor,
                      fontFamily: "Raleway",
                    ),
                  ),

                  TextSpan(
                    text: "Commission",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kAppGreyColor,
                      fontFamily: "Raleway",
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
            text: "Share your referral link and start earning USDT rewards",
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
            textAlign: TextAlign.center,
            weight: FontWeight.w400,
          ),
          Text(
            'Referral Rules',
            style: TextStyle(
              decoration: TextDecoration.underline,
              color: kAppGreyColor,
              decorationColor: kAppGreyColor,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
