import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardPinScreen extends ConsumerWidget {
  final String cardId;

  const CardPinScreen({super.key, required this.cardId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pinAsyncValue = ref.watch(cardPinProvider(cardId));

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: MyText(
          text: context.t.cards.card_pin.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            // Shield Icon with PIN
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [

                // PIN Display Container
                Container(
                  width: double.infinity,
                 margin: EdgeInsets.only(top: 70),
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1E),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: pinAsyncValue.when(
                    data: (pin) => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: pin.split('').asMap().entries.map((entry) {
                        final index = entry.key;
                        final digit = entry.value;
                        return Row(
                          children: [
                            MyText(
                              text: digit,
                              size: 32,
                              weight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            if (index < pin.length - 1)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Container(
                                  width: 8,
                                  height: 2,
                                  color: Colors.grey,
                                ),
                              ),
                          ],
                        );
                      }).toList(),
                    ),
                    loading: () => const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                    error: (err, stack) => Center(
                      child: MyText(
                        text: context.t.cards.card_pin.error_loading,
                        size: 14,
                        color: kAppRedColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,

                  child: const CommonImageView(
                    imagePath: "assets/images/card_pin_img.png",
                    height: 100,
                    width: 100,
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Attention Section
            Align(
              alignment: Alignment.centerLeft,
              child: MyText(
                text: context.t.cards.card_pin.attention,
                size: 16,
                weight: FontWeight.w600,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
            const SizedBox(height: 16),

            _buildAttentionPoint(
              context.t.cards.card_pin.pin_required,
            ),
            const SizedBox(height: 8),
            _buildAttentionPoint(
              context.t.cards.card_pin.do_not_share,
            ),
            const SizedBox(height: 8),
            _buildAttentionPoint(
              context.t.cards.card_pin.change_limit,
              color: kAppRedColor,
            ),

            // const Spacer(),
            //
            // // Change PIN Button
            // SizedBox(
            //   width: double.infinity,
            //   height: 50,
            //   child: ElevatedButton(
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: Colors.white,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(30),
            //       ),
            //     ),
            //     onPressed: () {
            //       // Placeholder for Change PIN action
            //     },
            //     child: const MyText(
            //       text: "Change PIN",
            //       size: 16,
            //       weight: FontWeight.w600,
            //       color: Colors.black,
            //       fontFamily: "SFPRODISPLAY",
            //     ),
            //   ),
            // ),
            //
            // const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildAttentionPoint(String text, {Color color = Colors.grey}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: MyText(
            text: text,
            size: 13,
            color: color,
            fontFamily: "SFPRODISPLAY",
            // height: 1.5, // Commented out as MyText does not support height directly
          ),
        ),
      ],
    );
  }
}
