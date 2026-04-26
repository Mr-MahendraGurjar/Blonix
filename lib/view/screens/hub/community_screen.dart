import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Community',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.65,
                child: CommonImageView(
                  imagePath: Assets.communityPng,
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
              child: Column(
                children: [
                  // Twitter and Instagram Row
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: _SocialButton(
                  //         svgPath: Assets.twitterIcon,
                  //         label: 'Twitter',
                  //         onTap: () => _launchUrl('https://x.com/blonixpay'),
                  //       ),
                  //     ),
                  //     const SizedBox(width: 12),
                  //     Expanded(
                  //       child: _SocialButton(
                  //         svgPath: Assets.instagramIcon,
                  //         label: 'Instagram',
                  //         iconColor: const Color(0xFFE1306C),
                  //         onTap: () => _launchUrl(
                  //           'https://www.instagram.com/blonixpay/',
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  const SizedBox(height: 12),
                  // Website Button
                  _SocialButton(
                    svgPath: Assets.webSiteIcon,
                    label: 'Website',
                    fullWidth: true,
                    onTap: () => _launchUrl('https://www.blonix.io/'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String svgPath;
  final String label;
  final Color? iconColor;
  final VoidCallback onTap;
  final bool fullWidth;

  const _SocialButton({
    required this.svgPath,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF1a1a1a),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: const Color(0x26FFFFFF), width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonImageView(svgPath: svgPath, width: 20, height: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: kAppTextColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
