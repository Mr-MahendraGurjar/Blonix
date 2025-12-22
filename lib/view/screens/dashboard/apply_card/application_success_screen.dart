import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicationSuccessScreen extends ConsumerWidget {
  final String? cardId;

  const ApplicationSuccessScreen({super.key, this.cardId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: customAppbar(context: context, title: "Card Application Order"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          children: [
            const Spacer(),
            const Icon(
              Icons.verified_rounded,
              size: 100,
              color: Color(0xFF2ECC71),
            ),
            const SizedBox(height: 24),
            MyText(
              text: "Application Successful",
              size: 24,
              weight: FontWeight.w700,
              color: kWhiteColor,
              fontFamily: "SFPRODISPLAY",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            MyText(
              text:
                  "Your application is successfully complete,\nyou can start using your BLONIX Card",
              size: 14,
              weight: FontWeight.w400,
              color: kAppGreyColor,
              fontFamily: "SFPRODISPLAY",
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            MyButton.filled(
              buttonText: "View Card",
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
