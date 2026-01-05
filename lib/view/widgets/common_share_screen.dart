import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import '../screens/refer_and_earn/referal_code_link_widget.dart';

class CommonShareScreen extends StatefulWidget {
  final String? referralCode;
  final String? referralLink;
  final List<String>? imageAssets;
  final int currentPage;

  const CommonShareScreen({
    super.key,
    this.referralCode = '11230s',
    this.referralLink = 'https://blonix.app/link/11230s',
    this.imageAssets = const [
      Assets.shareImage,
      Assets.imagesOnb,
      Assets.shareImage,
    ],
    this.currentPage = 0,
  });

  @override
  State<CommonShareScreen> createState() => _CommonShareScreenState();
}

class _CommonShareScreenState extends State<CommonShareScreen> {
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.currentPage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: customAppbar(title: 'Share', context: context),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            /// 🔳 Main Share Card
            GestureDetector(
              onHorizontalDragEnd: (details) {
                if (details.primaryVelocity! > 0) {
                  // Swipe right - previous image
                  setState(() {
                    if (_currentPage > 0) {
                      _currentPage--;
                    }
                  });
                } else if (details.primaryVelocity! < 0) {
                  // Swipe left - next image
                  setState(() {
                    if (_currentPage < (widget.imageAssets?.length ?? 1) - 1) {
                      _currentPage++;
                    }
                  });
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CommonImageView(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.5,
                    imagePath:
                        widget.imageAssets?[_currentPage] ?? Assets.shareImage,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// ⏺ Page Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.imageAssets?.length ?? 1,
                (index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == _currentPage ? 18 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == _currentPage
                          ? kWhiteColor
                          : kAppGreyColor.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: ReferalCodeLinkWidget(
                title: 'Referral Code',
                value: 'i1230ts',
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: ReferalCodeLinkWidget(
                title: 'Referral Link',
                value: 'hyyps://url.fk/i/en/i12dew3',
              ),
            ),

            const Spacer(),

            /// 📤 Share Buttons
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _shareButton(context, Assets.saveIcon, 'Save'),
                  _shareButton(context, Assets.xIcon, 'X'),
                  _shareButton(context, Assets.telegramIcon, 'Telegram'),
                  _shareButton(context, Assets.whatsAppIcon, 'WhatsApp'),
                  _shareButton(context, Assets.moreIcon, 'More'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔘 Share Icon Button
  Widget _shareButton(BuildContext context, String svgPath, String label) {
    return GestureDetector(
      onTap: () {
        // TODO: Implement share functionality based on button type
        switch (label) {
          case 'Save':
            // Save image functionality
            break;
          case 'X':
            Navigator.pop(context);
            break;
          case 'Telegram':
            // Share to Telegram
            break;
          case 'WhatsApp':
            // Share to WhatsApp
            break;
          case 'More':
            // Show more share options
            break;
        }
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kLightBlockColor,
            ),
            child: Center(
              child: CommonImageView(
                svgPath: svgPath,
                fit: BoxFit.contain,
                width: 40,
                height: 40,
              ),
            ),
          ),
          const SizedBox(height: 6),
          MyText(
            text: label,
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
            weight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}
