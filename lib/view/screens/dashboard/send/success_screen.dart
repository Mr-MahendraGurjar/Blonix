import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:blonix/i18n/strings.g.dart';

import '../../../widgets/common_image.dart';
import '../../../../generated/assets.dart';

class SuccessScreen extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? paymentTo;
  final String? amount;
  final String? currency;
  const SuccessScreen({
    super.key, 
    required this.title, 
    this.subtitle,
    this.paymentTo,
    this.amount,
    this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: customAppbar(context: context, title: ""),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(height: 80),
              // Success Icon
              CommonImageView(
                svgPath: Assets.iconsSuccessIconNew,
                height: 50,
                width: 50,
              ),

              const SizedBox(height: 15),

              // Success Title
              MyText(
                text: title,
                size: 28,
                weight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Container(
                // color: kLightBlockColor,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        MyText(
                          text: context.t.success_screen.payment_to,
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor.withValues(alpha: 0.5),
                        ),
                        Spacer(),
                        MyText(
                          text: paymentTo ?? "miheerojha02@gmail.com",
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        MyText(
                          text: context.t.success_screen.amount,
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor.withValues(alpha: 0.5),
                        ),
                        Spacer(),
                        MyText(
                          text: amount != null && currency != null 
                              ? "$amount $currency" 
                              : "2,23,423.00 USD",
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              _buildStepRow(
                icon: Icons.person_add_alt,
                text: context.t.success_screen.transition_info,
                subText: context.t.success_screen.view_details,
              ),
              Spacer(),
              // Back Home Button
              MyButton.filled(
                buttonText: context.t.success_screen.back_home,
                backgroundColor: kWhiteColor,
                onTap: () {
                  // Navigate back to dashboard or home
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepRow({
    required IconData icon,
    required String text,
    required String subText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(16),
      ),
      // color: kLightBlockColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon(icon, color: kAppGreyColor, size: 24),
          CommonImageView(
            svgPath: 'assets/icons/send_bs_icon.svg',
            height: 24,
            width: 24,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: text,
                  fontFamily: "SFPRODISPLAY",
                  size: 14,
                  weight: FontWeight.w500,
                ),
                MyText(
                  text: subText,
                  size: 10,
                  fontFamily: "SFPRODISPLAY",
                  weight: FontWeight.w400,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: kAppGreyColor, size: 20),
        ],
      ),
    );
  }
}
