import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_details_screen.dart';
import 'package:blonix/view/screens/dashboard/earn/withdraw_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class SelectNetworkWidget extends StatelessWidget {
  final String name;
  final String arrival;
  /// Optional second line on the trailing side (same style as [arrival]).
  final String? trailingExtra;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDepositSelected;
  /// When set, this is called instead of default navigation (e.g. for Tron to fetch address first).
  final Future<void> Function()? customTap;

  const SelectNetworkWidget({
    super.key,
    required this.name,
    required this.arrival,
    this.trailingExtra,
    required this.isSelected,
    required this.onTap,
    required this.isDepositSelected,
    this.customTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        onTap();
        if (customTap != null) {
          await customTap!();
          return;
        }
        if (isDepositSelected) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DepositDetailsScreen(network: name),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WithdrawScreen(network: name),
            ),
          );
        }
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
                  Row(
                    children: [
                      MyText(
                        text: name,
                        size: 16,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      Spacer(),
                      if (trailingExtra != null) ...[
                        const SizedBox(height: 4),
                        MyText(
                          text: trailingExtra!,
                          size: 12,
                          color: kAppTextColor,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: context.t.deposit.est_arrival,
                        size: 12,
                        color: kAppTextColor.withValues(alpha: 0.5),
                      ),
                      const Spacer(),
                      MyText(
                        text: arrival,
                        size: 12,
                        color: kAppTextColor,
                      ),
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
