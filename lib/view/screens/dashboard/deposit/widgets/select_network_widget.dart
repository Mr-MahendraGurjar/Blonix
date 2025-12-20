import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_details_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class SelectNetworkWidget extends StatelessWidget {
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;
  final String name;
  final bool isSelected;
  const SelectNetworkWidget({
    super.key,
    this.borderColor = kAppGreenColor,
    this.borderWidth = 2.0,
    this.borderRadius = 16.0,
    this.backgroundColor = kAppTextColor,
    this.padding,
    this.margin,
    this.alignment,
    required this.name,
    required this.isSelected,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DepositDetailsScreen(network: name),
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
            width: 1,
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
                        text: "Fee",
                        size: 12,
                        color: kAppTextColor.withValues(alpha: 0.5),
                      ),
                      Spacer(),
                      MyText(text: "1.00 USDT", size: 12, color: kAppTextColor),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      MyText(
                        text: "Est. arrival",
                        size: 12,
                        color: kAppTextColor.withValues(alpha: 0.5),
                      ),
                      Spacer(),
                      MyText(text: "1m", size: 12, color: kAppTextColor),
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
