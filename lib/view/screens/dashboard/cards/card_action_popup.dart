import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
// import 'package:blonix/view/widgets/common_image.dart'; // Unused
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:blonix/view/screens/dashboard/cards/bind_card_screen.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/screens/dashboard/apply_card/card_application_order.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/view/screens/verification/verification_bottom_sheet.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

class CardActionPopup extends ConsumerWidget {
  const CardActionPopup({super.key});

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
            _buildActionItem(
              context,
              imagePath: Assets.imagesCardTwo,
              title: "Apply for Physical Card",
              subtitle:
                  "Mark your physical card online\nSupport ATM Withdrawals and POS\ntransactions",
              onTap: () {
                Navigator.pop(context); // Close the dialog
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChooseCard(initialIndex: 1),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildActionItem(
              context,
              imagePath: Assets.imagesVirtualHorizontalCard,
              title: "Apply for Virtual Card",
              subtitle: "Apply for virtual card online",
              onTap: () async {
                Navigator.pop(context); // Close the dialog

                final cardList = ref.read(cardListProvider).asData?.value ?? [];
                final virtualCardCount = cardList
                    .where((card) => card['cardCode'] == "1100")
                    .length;

                if (virtualCardCount >= 5) {
                  CustomSnackBar.showError(
                    context,
                    message: "You can only have up to 5 virtual cards.",
                  );
                  return;
                }

                final verificationStatus =
                    ref.read(verificationProvider).verificationStatus ?? '';

                if (verificationStatus == 'ERROR') return;

                if (verificationStatus.toUpperCase().contains('SUCCESS') ||
                    verificationStatus.toUpperCase().contains('APPROVED')) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CardApplicationOrder(),
                    ),
                  );
                } else {
                  await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => VerificationBottomSheet(),
                  );
                  // Refresh status
                  ref
                      .read(verificationProvider.notifier)
                      .fetchVerificationStatusForProfile();
                }
              },
            ),
            const SizedBox(height: 12),
            _buildActionItem(
              context,
              imagePath: Assets.imagesCardTwo,
              title: "Bind Physical Card",
              subtitle: "Activate a card obtained from an\noffline agent",
              isLast: true,
              onTap: () {
                Navigator.pop(context); // Close the dialog
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BindCardScreen(),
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
