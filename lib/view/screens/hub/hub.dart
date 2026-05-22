import 'package:blonix/view/screens/dashboard/earn/withdraw_bottom_sheet.dart';
import 'package:blonix/utils/payment_qr_parser.dart';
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
import '../dashboard/send/transfer_amount_screen.dart';
import 'widgets/coming_soon_dialog.dart';
import 'widgets/hub_card.dart';
import 'package:blonix/i18n/strings.g.dart';

class Hub extends StatelessWidget {
  const Hub({super.key, this.controller, this.onTabChange});

  final ScrollController? controller;
  final Function(int)? onTabChange;

  Future<void> _scanPaymentQr(BuildContext context) async {
    final scannedCode = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );

    if (!context.mounted || scannedCode == null || scannedCode.isEmpty) {
      return;
    }

    final paymentQrData = parsePaymentQrData(scannedCode);
    if (paymentQrData == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TransferAmountScreen(
          toUniqueId: paymentQrData.email,
          recipientType: 'Email',
          initialAmount: paymentQrData.amount,
          initialCurrency: paymentQrData.currency,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isAndroid = Theme.of(context).platform == TargetPlatform.android;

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
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: context.t.hub.categories.popular,
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (isAndroid) ...[
                      HubCard(
                        icon: Assets.iconsP2pIc,
                        title: context.t.hub.items.p2p,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.p2p,
                        ),
                      ),
                      const SizedBox(width: 22),
                    ],
                    HubCard(
                      icon: Assets.iconsReferl,
                      title: context.t.hub.items.referral,
                      onTap: () {
                        if (onTabChange != null) {
                          onTabChange!(2);
                        }
                      },
                    ),
                    if (isAndroid) ...[
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsGift,
                        title: context.t.hub.items.gift,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.gift,
                        ),
                      ),
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsVoucher,
                        title: context.t.hub.items.vouchers,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.vouchers,
                        ),
                      ),
                    ] else ...[
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsWith,
                        title: context.t.hub.items.withdraw,
                        onTap: () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.black,
                          useRootNavigator: true,
                          builder: (context) => WithdrawBottomSheet(),
                        ),
                      ),
                    ],
                  ],
                ),
                if (isAndroid) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      HubCard(
                        icon: Assets.iconsCredit,
                        title: context.t.hub.items.credit,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.credit,
                        ),
                      ),
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsWith,
                        title: context.t.hub.items.withdraw,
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
                ],
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: context.t.hub.categories.card,
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    HubCard(
                      icon: Assets.iconsApply,
                      title: context.t.hub.items.apply,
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
                      title: context.t.hub.items.priority,
                      onTap: () {
                        if (onTabChange != null) {
                          onTabChange!(1);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: context.t.hub.categories.transaction,
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    HubCard(
                      icon: Assets.iconsDep,
                      title: context.t.hub.items.deposit,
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
                    if (isAndroid) ...[
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsEar,
                        title: context.t.hub.items.earn,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.earn,
                        ),
                      ),
                    ],
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsSe,
                      title: context.t.hub.items.send,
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
                    const SizedBox(width: 22),
                    HubCard(
                      icon: Assets.iconsRe,
                      title: context.t.hub.items.receive,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ReceiveScreen(),
                          ),
                        );
                      },
                    ),
                    if (!isAndroid) ...[
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsSc,
                        title: context.t.hub.items.scan,
                        onTap: () {
                          _scanPaymentQr(context);
                        },
                      ),
                    ],
                  ],
                ),
                if (isAndroid) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      HubCard(
                        icon: Assets.iconsSc,
                        title: context.t.hub.items.scan,
                        onTap: () {
                          _scanPaymentQr(context);
                        },
                      ),
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsCo,
                        title: context.t.hub.items.convert,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.convert,
                        ),
                      ),
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsAl,
                        title: context.t.hub.items.alert,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.alert,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: MyText(
                    text: context.t.hub.categories.support,
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (isAndroid) ...[
                      HubCard(
                        icon: Assets.iconsHo,
                        title: context.t.hub.items.help,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.help,
                        ),
                      ),
                      const SizedBox(width: 22),
                    ],
                    HubCard(
                      icon: Assets.iconsComu,
                      title: context.t.hub.items.community,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CommunityScreen(),
                          ),
                        );
                      },
                    ),
                    if (isAndroid) ...[
                      const SizedBox(width: 22),
                      HubCard(
                        icon: Assets.iconsCh,
                        title: context.t.hub.items.chat,
                        onTap: () => ComingSoonDialog.show(
                          context,
                          context.t.hub.items.chat,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 150),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
