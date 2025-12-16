import 'package:blonix/view/screens/profile/profile.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';
import '../../widgets/common_image.dart';
import '../../widgets/my_text_widget.dart';
import 'widgets/hub_card.dart';

class Hub extends StatelessWidget {
  const Hub({super.key, this.controller});
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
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
        title: CommonImageView(imagePath: Assets.imagesAppName, height: 14),
        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsNotification),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: controller,
        child: Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.imagesHubBg),
              fit: BoxFit.fill,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Popular",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HubCard(icon: Assets.iconsP2pIc, title: 'P2P'),
                    HubCard(icon: Assets.iconsReferl, title: 'Referral'),
                    HubCard(icon: Assets.iconsGift, title: 'Gift'),
                    HubCard(icon: Assets.iconsVoucher, title: 'Vouchers'),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(icon: Assets.iconsCredit, title: 'Credit'),
                    SizedBox(width: 22),
                    HubCard(icon: Assets.iconsEar, title: 'Earn'),
                  ],
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Card",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(icon: Assets.iconsApply, title: 'Apply'),
                    SizedBox(width: 22),
                    HubCard(icon: Assets.iconsPriority, title: 'Priority'),
                  ],
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Transaction",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HubCard(icon: Assets.iconsDep, title: 'Deposit'),
                    HubCard(icon: Assets.iconsWith, title: 'Withdraw'),
                    HubCard(icon: Assets.iconsSe, title: 'Send'),
                    HubCard(icon: Assets.iconsRe, title: 'Receive'),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(icon: Assets.iconsSc, title: 'Scan'),
                    SizedBox(width: 22),
                    HubCard(icon: Assets.iconsCo, title: 'Convert'),
                    SizedBox(width: 22),
                    HubCard(icon: Assets.iconsAl, title: 'Alert'),
                  ],
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Support",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(icon: Assets.iconsHo, title: 'Scan'),
                    SizedBox(width: 22),
                    HubCard(icon: Assets.iconsComu, title: 'Convert'),
                    SizedBox(width: 22),
                    HubCard(icon: Assets.iconsCh, title: 'Alert'),
                  ],
                ),
                SizedBox(height: 150),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
