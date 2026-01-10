import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../widgets/qr_share_screen.dart';

class DepositDetailsScreen extends StatelessWidget {
  final String network;

  const DepositDetailsScreen({super.key, required this.network});

  @override
  Widget build(BuildContext context) {
    final String depositAddress = _getDepositAddress(network);

    return Scaffold(
      appBar: customAppbar(
        title: "Deposit",
        context: context,
        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            NoteWidget(
              title: context.t.deposit.send_only_network.replaceAll('{network}', network),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: QrImageView(
                data: depositAddress,
                version: QrVersions.auto,
                size: 200.0,
                backgroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: context.t.deposit.network,
                    size: 12,
                    color: kAppTextColor.withValues(alpha: 0.7),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MyText(
                          text: 'BSC',
                          size: 14,
                          weight: FontWeight.w500,
                          color: kAppTextColor,
                        ),
                      ),
                      Icon(Icons.swap_horiz, color: kAppTextColor),
                    ],
                  ),
                  MyText(
                    text: network,
                    size: 12,
                    color: kAppTextColor.withValues(alpha: 0.7),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: context.t.deposit.address,
                    size: 12,
                    color: kAppTextColor.withValues(alpha: 0.7),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MyText(
                          text: depositAddress,
                          size: 14,
                          weight: FontWeight.w500,
                          color: kAppTextColor,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(text: depositAddress),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(context.t.deposit.address_copied),
                            ),
                          );
                        },
                        icon: Icon(Icons.copy, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: MyText(
                    text: context.t.deposit.minimum_deposit,
                    size: 12,
                    weight: FontWeight.w400,
                    color: kAppTextColor,
                  ),
                ),
                Spacer(),
                MyText(
                  text: '1.00 USD',
                  size: 14,
                  weight: FontWeight.w500,
                  color: kAppTextColor,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: MyText(
                    text: context.t.deposit.contract_address,
                    size: 12,
                    weight: FontWeight.w400,
                    color: kAppTextColor,
                  ),
                ),
                Spacer(),
                MyText(
                  text: '*** 29783',
                  size: 14,
                  weight: FontWeight.w500,
                  color: kAppTextColor,
                ),
                Icon(Icons.arrow_drop_down, color: Colors.grey),
              ],
            ),

            const Spacer(),
            MyButton.filled(
              outlineColor: kWhiteColor,
              backgroundColor: kWhiteColor,
              buttonText: context.t.deposit.share,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QrShareScreen(
                      title: '',
                      subtitle: 'Scan with the BLONIX App to pay',
                      amount: '1,250',
                      tokenSymbol: network,
                      qrImagePath: Assets.imagesQrCode,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  String _getDepositAddress(String network) {
    // Mock addresses for different networks
    switch (network) {
      case 'Ethereum':
        return '0x1234567890abcdef1234567890abcdef12345678';
      case 'Binance Smart Chain':
        return '0xabcdef1234567890abcdef1234567890abcdef12';
      case 'Polygon':
        return '0x7890abcdef1234567890abcdef1234567890abcd';
      case 'Arbitrum':
        return '0x4567890abcdef1234567890abcdef1234567890ab';
      case 'Optimism':
        return '0xcdef1234567890abcdef1234567890abcdef1234';
      default:
        return '0xdefaultaddress1234567890abcdef';
    }
  }
}
