import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class ReferralRulesScreen extends StatelessWidget {
  const ReferralRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: customAppbar(
        title: context.t.referral.referral_rules,
        context: context,
        isBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              svgPath: Assets.iconsRefRules1,
              title: context.t.referral.rules.how_to_refer_title,
              content: context.t.referral.rules.how_to_refer_content,
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              svgPath: Assets.iconsRefRules2,
              title: context.t.referral.rules.how_to_earn_title,
              content: context.t.referral.rules.how_to_earn_content,
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              svgPath: Assets.iconsRefRules3,
              title: context.t.referral.rules.how_to_earn_more_title,
              content: context.t.referral.rules.how_to_earn_more_content,
            ),
            const SizedBox(height: 16),
            _buildStatementCard(context),
            const SizedBox(height: 16),
            _buildSignupLinkCard(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static const String _signupUrl = 'https://signup.blonix.io/';

  Widget _buildSignupLinkCard(BuildContext context) {
    return InkWell(
      onTap: () async {
        final uri = Uri.parse(_signupUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: kLightBlockColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: kAppTextColor.withValues(alpha: 0.1),
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: MyText(
                text: _signupUrl,
                size: 13,
                weight: FontWeight.w500,
                color: kAppSecondaryColor,
                fontFamily: 'SFPRODISPLAY',
              ),
            ),
            IconButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: _signupUrl));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(context.t.common.copied_to_clipboard)),
                );
              },
              icon: Icon(Icons.copy, color: kAppTextColor, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String svgPath,
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: kAppTextColor.withValues(alpha: 0.1),
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonImageView(
            svgPath: svgPath,

            svgColor: kAppTextColor,

          ),
          const SizedBox(height: 16),
          MyText(
            text: title,
            size: 15,
            weight: FontWeight.w700,
            color: kAppTextColor,
            fontFamily: 'SFPRODISPLAY',
          ),
          const SizedBox(height: 12),
          MyText(
            text: content,
            size: 13,
            weight: FontWeight.w400,
            color: kAppGreyColor,
            fontFamily: 'SFPRODISPLAY',
            maxLines: 100,
            lineHeight: 1.5,
          ),
        ],
      ),
    );
  }

  Widget _buildStatementCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: kAppTextColor.withValues(alpha: 0.1),
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            text: context.t.referral.rules.related_statement_title,
            size: 16,
            weight: FontWeight.w700,
            color: kAppTextColor,
            fontFamily: 'SFPRODISPLAY',
          ),
          const SizedBox(height: 12),
          MyText(
            text: context.t.referral.rules.related_statement_content,
            size: 14,
            weight: FontWeight.w400,
            color: kAppGreyColor,
            fontFamily: 'SFPRODISPLAY',
            maxLines: 100,
            lineHeight: 1.5,
          ),
        ],
      ),
    );
  }
}
