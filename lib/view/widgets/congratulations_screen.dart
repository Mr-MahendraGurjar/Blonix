import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:flutter/material.dart';

class CongratulationsScreen extends StatelessWidget {
  const CongratulationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a4d3a), Color(0xFF000000), Color(0xFF2d1a33)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Congratulations Text
                    Text(
                      t.auth.sign_up.referal.congratulations,
                      style: TextStyle(
                        color: kAppTextColor,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),

                    // You have earned text
                    Text(
                      t.auth.sign_up.referal.you_have_earned,
                      style: TextStyle(color: kAppGreyColor, fontSize: 18),
                    ),
                    SizedBox(height: 40),

                    // Tesla/Tether Logo
                    SizedBox(
                      width: 180,
                      height: 180,
                      child: CommonImageView(
                        imagePath: Assets.congratulationsImage,
                      ),
                    ),
                    SizedBox(height: 20),

                    // Amount Container
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF1a1a1a),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '23.43',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'USDT',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Continue Button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: MyButton.filled(
                  buttonText: context.t.auth.sign_up.referal.continue_action,
                  onTap: () {},
                  backgroundColor: kWhiteColor,
                  textColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
