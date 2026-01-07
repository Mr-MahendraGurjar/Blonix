import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/deposit/select_network_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:flutter/material.dart';

import '../../hub/widgets/coming_soon_dialog.dart';

class DepositBottomSheet extends StatelessWidget {
  const DepositBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.56,
      decoration: BoxDecoration(
        color: kAppBGColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            MyText(text: "Deposit USD", size: 10, color: kAppGreyColor),
            const SizedBox(height: 20),
            CommonImageView(
              height: 47,
              svgPath: Assets.currencyCryptocurrencyColorUsd,
            ),
            const SizedBox(height: 10),
            MyText(
              text: "Select a Method",
              size: 24,
              weight: FontWeight.w700,
              fontFamily: "SFPRODISPLAY",
            ),

            const SizedBox(height: 16),
            NoteWidget(title: "Deposited USD is not available for withdrawal"),
            const SizedBox(height: 20),
            MyButton.icon(
              outlineColor: kAppTextColor,
              svgPath: Assets.chainIcon,
              buttonText: "On Chain Deposit",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SelectNetworkScreen(isDepositSelected: true),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),

            MyButton.icon(
              outlineColor: kAppDiableButtonColor,
              backgroundColor: kAppDiableButtonColor,
              svgPath: Assets.binanceIcon,
              buttonText: "Binance Pay",
              onTap: () => ComingSoonDialog.show(context, "Binance Pay"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
