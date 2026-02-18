import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const String _supportEmail = 'support@blonix.io';

class SupportCenterScreen extends StatelessWidget {
  const SupportCenterScreen({super.key});

  Future<void> _openEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: _supportEmail,
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: _supportEmail));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Email copied to clipboard',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: kAppPrimaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(
          text: t.profile.general.support,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),

              // Header illustration
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: kAppPrimaryColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: kAppPrimaryColor.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  padding: const EdgeInsets.all(24),
                  child: CommonImageView(
                    svgPath: Assets.iconsCenter,
                    height: 72,
                    width: 72,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Title
              MyText(
                text: t.profile.general.support,
                size: 22,
                weight: FontWeight.w700,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              // Description
              MyText(
                text: 'For any support or assistance, please contact us at:',
                size: 15,
                color: kAppGreyColor,
                weight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Email card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: kAppTextColor.withValues(alpha: 0.1),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: kAppPrimaryColor.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    MyText(
                      text: _supportEmail,
                      size: 18,
                      weight: FontWeight.w600,
                      color: kAppPrimaryColor,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ActionButton(
                          icon: Icons.email_outlined,
                          label: 'Email us',
                          onTap: _openEmail,
                        ),
                        const SizedBox(width: 16),
                        _ActionButton(
                          icon: Icons.copy_outlined,
                          label: 'Copy',
                          onTap: () => _copyToClipboard(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Additional info
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kLightBlockColor.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: kAppTextColor.withValues(alpha: 0.06),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: kAppPrimaryColor,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: MyText(
                        text:
                            'Our support team typically responds within 24-48 hours. Please include your account details when reaching out for faster assistance.',
                        size: 13,
                        color: kAppGreyColor,
                        weight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: kAppPrimaryColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: kAppPrimaryColor.withValues(alpha: 0.4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: kAppPrimaryColor, size: 18),
              const SizedBox(width: 8),
              MyText(
                text: label,
                size: 14,
                weight: FontWeight.w600,
                color: kAppPrimaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
