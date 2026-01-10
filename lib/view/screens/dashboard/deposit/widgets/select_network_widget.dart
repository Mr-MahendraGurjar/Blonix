import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_details_screen.dart';
import 'package:blonix/view/screens/dashboard/earn/withdraw_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class SelectNetworkWidget extends StatelessWidget {
  final String name;
  final String fee;
  final String arrival;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDepositSelected;

  const SelectNetworkWidget({
    super.key,
    required this.name,
    required this.fee,
    required this.arrival,
    required this.isSelected,
    required this.onTap,
    required this.isDepositSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(); // Update selection state
        isDepositSelected
            ? Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DepositDetailsScreen(network: name),
                ),
              )
            : Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WithdrawScreen(network: name),
                ),
              );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kLightBlockColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? kAppGreenColor
                : kAppTextColor.withValues(alpha: 0.1),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: name,
                    size: 16,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      MyText(
                        text: context.t.deposit.fee,
                        size: 12,
                        color: kAppTextColor.withValues(alpha: 0.5),
                      ),
                      const Spacer(),
                      MyText(text: fee, size: 12, color: kAppTextColor),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      MyText(
                        text: context.t.deposit.est_arrival,
                        size: 12,
                        color: kAppTextColor.withValues(alpha: 0.5),
                      ),
                      const Spacer(),
                      MyText(text: arrival, size: 12, color: kAppTextColor),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
