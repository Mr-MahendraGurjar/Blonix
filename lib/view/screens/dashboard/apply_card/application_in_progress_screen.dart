import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicationInProgressScreen extends ConsumerWidget {
  final String? cardId;
  final String? userCode;
  final String? cardType;
  final Map<String, dynamic>? payment;

  const ApplicationInProgressScreen({
    super.key,
    this.cardId,
    this.userCode,
    this.cardType,
    this.payment,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final amount = payment != null
        ? (payment!['amount'] is num
            ? (payment!['amount'] as num).toDouble()
            : null)
        : null;
    final remainingBalance = payment != null
        ? (payment!['remainingBalance'] is num
            ? (payment!['remainingBalance'] as num).toDouble()
            : null)
        : null;

    return Scaffold(
      appBar: customAppbar(context: context, title: context.t.apply_card.title),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          children: [
            const Spacer(),
            // Clock/Progress Icon with circular background
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFB968D4).withValues(alpha: 0.3),
                    Color(0xFF8B5CF6).withValues(alpha: 0.3),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: CommonImageView(
                svgPath: Assets.inProgressIcon,
                height: 40,
              ),
            ),
            const SizedBox(height: 24),
            MyText(
              text: context.t.apply_card.in_progress,
              size: 24,
              weight: FontWeight.w700,
              color: kWhiteColor,
              fontFamily: "SFPRODISPLAY",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            MyText(
              text: context.t.apply_card.in_progress_desc,
              size: 14,
              weight: FontWeight.w400,
              color: kAppGreyColor,
              fontFamily: "SFPRODISPLAY",
              textAlign: TextAlign.center,
            ),
            if (userCode != null && userCode!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: kWhiteColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: MyText(
                  text: 'Ref: $userCode',
                  size: 13,
                  weight: FontWeight.w500,
                  color: kAppGreyColor,
                  fontFamily: "SFPRODISPLAY",
                ),
              ),
            ],
            const Spacer(),
            MyButton.filled(
              buttonText: context.t.apply_card.back_home,
              onTap: () {
                if (cardId != null) {
                  ref.read(cardIdToSelectProvider.notifier).selectCard(cardId);
                }
                ref.invalidate(cardListProvider);
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              backgroundColor: kAppSecondaryColor,
              textColor: Colors.black,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
