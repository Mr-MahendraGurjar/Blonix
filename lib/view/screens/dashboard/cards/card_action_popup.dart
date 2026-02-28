import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/card_constant.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:blonix/view/screens/dashboard/cards/bind_card_billing_address_screen.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/screens/dashboard/apply_card/card_application_order.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

class CardActionPopup extends ConsumerWidget {
  const CardActionPopup({super.key, this.showBindOnly = false});

  final bool showBindOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!showBindOnly) ...[
              _buildActionItem(
                context,
                ref: ref,
                imagePath: Assets.imagesCardTwo,
                title: context.t.cards.card_actions.apply_physical,
                subtitle: context.t.cards.card_actions.apply_physical_subtitle,
                onTap: () {
                  Navigator.pop(context); // Close the dialog

                  // Check physical card limit
                  final cardList =
                      ref.read(cardListProvider).asData?.value ?? [];
                  final physicalCardCount = cardList
                      .where((card) => CardConstant.isPhysicalCard(card))
                      .length;

                  if (physicalCardCount >= 5) {
                    CustomSnackBar.showError(
                      context,
                      message:
                          context.t.dashboard.apply_card.errors.physical_limit,
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChooseCard(
                        initialIndex: 1,
                        showBackButton: true,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _buildActionItem(
                context,
                ref: ref,
                imagePath: Assets.imagesVirtualHorizontalCard,
                title: context.t.cards.card_actions.apply_virtual,
                subtitle: context.t.cards.card_actions.apply_virtual_subtitle,
                onTap: () {
                  Navigator.pop(context); // Close the dialog

                  // Check virtual card limit
                  final cardList =
                      ref.read(cardListProvider).asData?.value ?? [];
                  final virtualCardCount = cardList
                      .where((card) => CardConstant.isVirtualCard(card))
                      .length;

                  if (virtualCardCount >= 5) {
                    CustomSnackBar.showError(
                      context,
                      message:
                          context.t.dashboard.apply_card.errors.virtual_limit,
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CardApplicationOrder(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
            _buildActionItem(
              context,
              ref: ref,
              imagePath: Assets.imagesCardTwo,
              title: context.t.cards.card_actions.bind_physical,
              subtitle: context.t.cards.card_actions.bind_physical_subtitle,
              isLast: true,
              onTap: () {
                Navigator.pop(context); // Close the dialog
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BindCardBillingAddressScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(
    BuildContext context, {
    required WidgetRef ref,
    required String imagePath,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF2C2C2E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // Card Icon/Image
            Container(
              width: 50,
              height: 35,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  imagePath, // Use Image.asset for PNGs we likely have for card previews
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: kAppGreyColor),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.add_card, color: Colors.white, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: MyText(
                          text: title,
                          size: 14,
                          weight: FontWeight.w600,
                          color: kAppTextColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  MyText(
                    text: subtitle,
                    size: 10,
                    color: kAppGreyColor,
                    fontFamily: "SFPRODISPLAY",
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: kAppTextColor, size: 14),
          ],
        ),
      ),
    );
  }
}
