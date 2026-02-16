import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/deposit/select_network_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
// import 'package:blonix/view/widgets/note_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

// import '../../hub/widgets/coming_soon_dialog.dart';

class DepositBottomSheet extends StatelessWidget {
  const DepositBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
            MyText(text: context.t.deposit.deposit_usd, size: 10, color: kAppGreyColor),
            const SizedBox(height: 20),
            CommonImageView(
              height: 47,
              svgPath: Assets.currencyCryptocurrencyColorUsd,
            ),
            const SizedBox(height: 10),
            MyText(
              text: context.t.deposit.select_method,
              size: 24,
              weight: FontWeight.w700,
              fontFamily: "SFPRODISPLAY",
            ),

            // const SizedBox(height: 16),
            // NoteWidget(title: context.t.deposit.deposited_note),
            const SizedBox(height: 20),
            MyButton.icon(
              outlineColor: kAppTextColor,
              svgPath: Assets.chainIcon,
              buttonText: context.t.deposit.on_chain_deposit,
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
            // const SizedBox(height: 12),
            // MyButton.icon(
            //   outlineColor: kAppDiableButtonColor,
            //   backgroundColor: kAppDiableButtonColor,
            //   svgPath: Assets.binanceIcon,
            //   buttonText: context.t.deposit.binance_pay,
            //   onTap: () => ComingSoonDialog.show(context, context.t.deposit.binance_pay),
            // ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
