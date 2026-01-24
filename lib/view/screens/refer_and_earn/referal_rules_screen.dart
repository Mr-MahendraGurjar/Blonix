import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class ReferralRulesScreen extends StatelessWidget {
  const ReferralRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: context.t.referral.referral_rules,
        context: context,
        isBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // How to refer successfully
            _buildInfoCard(
              icon: Icons.people_outline,
              iconColor: Colors.blue,
              iconBgColor: Colors.blue.shade50,
              title: context.t.referral.rules.how_to_refer_title,
              content: context.t.referral.rules.how_to_refer_content,
            ),
            const SizedBox(height: 16),

            // How to earn commission
            _buildInfoCard(
              icon: Icons.attach_money,
              iconColor: Colors.green,
              iconBgColor: Colors.green.shade50,
              title: context.t.referral.rules.how_to_earn_title,
              content: context.t.referral.rules.how_to_earn_content,
            ),
            const SizedBox(height: 16),

            // How to earn more commissions
            _buildInfoCard(
              icon: Icons.trending_up,
              iconColor: Colors.purple,
              iconBgColor: Colors.purple.shade50,
              title: context.t.referral.rules.how_to_earn_more_title,
              content: context.t.referral.rules.how_to_earn_more_content,
            ),
            const SizedBox(height: 16),

            // Related statement
            _buildStatementCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String content,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatementCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade200),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.info_outline,
              color: Colors.amber.shade700,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            context.t.referral.rules.related_statement_title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.t.referral.rules.related_statement_content,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }
}
