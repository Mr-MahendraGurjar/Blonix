import 'package:blonix/view/screens/dashboard/earn/withdraw_bottom_sheet.dart';
import 'package:blonix/view/screens/hub/community_screen.dart';
import 'package:blonix/view/screens/profile/profile.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';
import '../../widgets/common_image.dart';
import '../../widgets/my_text_widget.dart';
import '../dashboard/apply_card/apply_card.dart';
import '../dashboard/deposit/select_currency.dart';

import '../dashboard/send/qr_scanner_screen.dart';
import '../dashboard/send/recieve_payment.dart';
import '../dashboard/send/send_bottom_sheet.dart';
import 'widgets/coming_soon_dialog.dart';
import 'widgets/hub_card.dart';

class Hub extends StatelessWidget {
  const Hub({super.key, this.controller, this.onTabChange});

  final ScrollController? controller;
  final Function(int)? onTabChange;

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
                    HubCard(
                      icon: Assets.iconsP2pIc,
                      title: 'P2P',
                      onTap: () => ComingSoonDialog.show(context, "P2P"),
                    ),
                    HubCard(
                      icon: Assets.iconsReferl,
                      title: 'Referral',
                      onTap: () {
                        if (onTabChange != null) {
                          onTabChange!(2);
                        }
                      },
                    ),
                    HubCard(
                      icon: Assets.iconsGift,
                      title: 'Gift',
                      onTap: () => ComingSoonDialog.show(context, "Gift"),
                    ),
                    HubCard(
                      icon: Assets.iconsVoucher,
                      title: 'Vouchers',
                      onTap: () => ComingSoonDialog.show(context, "Vouchers"),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(
                      icon: Assets.iconsCredit,
                      title: 'Credit',
                      onTap: () => ComingSoonDialog.show(context, "Credit"),
                    ),
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsWith,
                      title: 'Withdraw',
                      onTap: () => showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.black,
                        useRootNavigator: true,
                        builder: (context) => WithdrawBottomSheet(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Card",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(
                      icon: Assets.iconsApply,
                      title: 'Apply',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ChooseCard(initialIndex: 0),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsPriority,
                      title: 'Priority',
                      onTap: () {
                        if (onTabChange != null) {
                          onTabChange!(1);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Transaction",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HubCard(
                      icon: Assets.iconsDep,
                      title: 'Deposit',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                SelectCurrency(isDepositSelected: true),
                          ),
                        );
                      },
                    ),
                    HubCard(
                      icon: Assets.iconsEar,
                      title: 'Earn',
                      onTap: () => ComingSoonDialog.show(context, "Earn"),
                    ),
                    HubCard(
                      icon: Assets.iconsSe,
                      title: 'Send',
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.black,
                          useRootNavigator: true,
                          builder: (context) => SendBottomSheet(),
                        );
                      },
                    ),
                    HubCard(
                      icon: Assets.iconsRe,
                      title: 'Receive',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ReceiveScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(
                      icon: Assets.iconsSc,
                      title: 'Scan',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QRScannerScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsCo,
                      title: 'Convert',
                      onTap: () => ComingSoonDialog.show(context, "Convert"),
                    ),
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsAl,
                      title: 'Alert',
                      onTap: () => ComingSoonDialog.show(context, "Alert"),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: "Support",
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HubCard(
                      icon: Assets.iconsHo,
                      title: 'Help',
                      onTap: () =>
                          ComingSoonDialog.show(context, "Help Center"),
                    ),
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsComu,
                      title: 'Community',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CommunityScreen(),
                          ),
                        );
                      },
                      // onTap: () => ComingSoonDialog.show(context, "Community"),
                    ),
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsCh,
                      title: 'Chat',
                      onTap: () => ComingSoonDialog.show(context, "Live Chat"),
                    ),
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
