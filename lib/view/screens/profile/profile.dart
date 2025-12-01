import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../generated/assets.dart';
import '../../widgets/common_image.dart';
import '../../widgets/my_text_widget.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(text: "Profile", size: 15, weight: FontWeight.w500),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Header
                Row(
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: CommonImageView(
                            imagePath: Assets.imagesProfile, // Your image
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CommonImageView(
                            imagePath: Assets.imagesIndiaFlag, // Your flag
                            height: 20,
                            width: 20,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: "Cameron Williamson",
                            size: 16,
                            weight: FontWeight.w700,
                            fontFamily: "SFPRODISPLAY",
                          ),
                          SizedBox(height: 4),
                          MyText(
                            text: "UID : 230482042",
                            size: 11,
                            color: kAppGreyColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),

                SizedBox(height: 16),

                // Referral Card
                Container(
                  height: 56,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: AssetImage(Assets.imagesGlass),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: "Referral",
                                size: 11,
                                weight: FontWeight.w600,
                                fontFamily: "SFPRODISPLAY",
                              ),
                              SizedBox(height: 4),
                              MyText(
                                text: "Refer & Earn Up to 40% Commission.",
                                size: 10,
                                color: kAppGreyColor,
                                maxLines: 2,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: MyText(
                            text: "Go Referral",
                            size: 10,
                            weight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24),

                // Security Settings
                MyText(
                  text: "Security Settings",
                  size: 16,
                  weight: FontWeight.w700,
                  fontFamily: "SFPRODISPLAY",
                ),
                SizedBox(height: 12),

                _buildMenuItem(
                  icon: Assets.iconsSecurity,
                  title: "Security",
                  trailing: "Medium",
                  trailingColor: Color(0xFFFFC919),
                ),

                SizedBox(height: 24),

                MyText(
                  text: "Payment Settings",
                  size: 16,
                  weight: FontWeight.w700,
                  fontFamily: "SFPRODISPLAY",
                ),
                SizedBox(height: 12),
                Divider(color: kAppTextColor.withValues(alpha: 0.17)),
                _buildMenuItem(
                  icon: Assets.iconsPayment,
                  title: "Payment Priority",
                ),
                _buildMenuItem(
                  icon: Assets.iconsAccount,
                  title: "Account Priority",
                ),
                _buildMenuItem(
                  icon: Assets.iconsLowBalance,
                  title: "Low Balance Alert",
                ),

                SizedBox(height: 24),

                // General
                MyText(
                  text: "General",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Colors.white,
                ),
                SizedBox(height: 12),

                _buildMenuItem(icon: Assets.iconsSettingIc, title: "Settings"),
                _buildMenuItem(
                  icon: Assets.iconsCenter,
                  title: "Support Center",
                ),
                _buildMenuItem(icon: Assets.iconsCommunity, title: "Community"),
                _buildMenuItem(icon: Assets.iconsShare, title: "Share"),

                SizedBox(height: 12),
                Divider(color: kAppTextColor.withValues(alpha: 0.17)),
                SizedBox(height: 12),
                _buildMenuItem(
                  icon: Assets.iconsAbout,
                  title: "About Us",
                  trailing: "v 2.4.3.4",
                  trailingColor: Colors.grey.shade400,
                ),

                SizedBox(height: 120),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required String icon,
    required String title,
    String? trailing,
    Color? trailingColor,
  }) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          CommonImageView(svgPath: icon, height: 20, width: 20),
          SizedBox(width: 16),
          Expanded(
            child: MyText(text: title, size: 13, fontFamily: "SFPRODISPLAY"),
          ),
          if (trailing != null)
            MyText(
              text: trailing,
              size: 10,
              color: trailingColor ?? Colors.white,
            ),
          SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
        ],
      ),
    );
  }
}
