import 'package:blonix/view/screens/dashboard/cards/limits_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';

class DepositSuccessfulScreen extends StatelessWidget {
  final double amount;
  final String? currency;
  final String? cardId;

  const DepositSuccessfulScreen({
    super.key,
    required this.amount,
    this.currency,
    this.cardId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Success Icon
              const Center(
                child: SizedBox(
                  child: CommonImageView(svgPath: Assets.iconsSuccessIcon),
                ),
              ),
              const SizedBox(height: 40),
              // Amount Row
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C1C1E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: context.t.success_screen.amount,
                      size: 14,
                      color: Colors.grey,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    MyText(
                      text: "$amount ${currency ?? context.t.dashboard.apply_card.price.split(' ').last}",
                      size: 16,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Transition Information Tile
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LimitsScreen(cardId: cardId ?? ''),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.perm_identity,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: context.t.success_screen.transition_info,
                            size: 16,
                            weight: FontWeight.w600,
                            color: Colors.white,
                            fontFamily: "SFPRODISPLAY",
                          ),
                          const SizedBox(height: 4),
                          MyText(
                            text: context.t.success_screen.view_details,
                            size: 12,
                            color: Colors.grey,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              // Back Home Button
              GestureDetector(
                onTap: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  // Or navigate to MainScreen/Dashboard if specific route needed
                },
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: MyText(
                    text: context.t.success_screen.back_home,
                    size: 16,
                    weight: FontWeight.w500,
                    color: Colors.black,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
