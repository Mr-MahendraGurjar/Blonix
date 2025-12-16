import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LimitsScreen extends StatelessWidget {
  const LimitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: MyText(
          text: t.limits.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Header: Non-ATM Transactions
            Row(
              children: [
                MyText(
                  text: t.limits.non_atm,
                  size: 16,
                  weight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),
                const Spacer(),
                const Icon(Icons.credit_card, color: Colors.white, size: 24),
              ],
            ),
            const SizedBox(height: 16),
            // Limits Container
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildLimitRow(
                    context,
                    label: t.limits.per_transaction,
                    value: "1,000,000 USD",
                  ),
                  const SizedBox(height: 24),
                  _buildLimitRow(
                    context,
                    label: t.limits.daily,
                    value: "3,000,000 USD",
                  ),
                  const SizedBox(height: 24),
                  _buildLimitRow(
                    context,
                    label: t.limits.monthly,
                    value: "3,000,000 USD",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Header: ATM Transactions
            Row(
              children: [
                MyText(
                  text: "ATM Transactions",
                  size: 16,
                  weight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),
              ],
            ),
            const SizedBox(height: 16),
            // ATM Limits Container
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildLimitRow(
                    context,
                    label: t.limits.per_transaction,
                    value: "3,000 USD",
                  ),
                  const SizedBox(height: 24),
                  _buildLimitRow(
                    context,
                    label: t.limits.daily,
                    value: "10,000 USD",
                  ),
                  const SizedBox(height: 24),
                  _buildLimitRow(
                    context,
                    label: t.limits.monthly,
                    value: "100,000 USD",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLimitRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(
          text: label,
          size: 14,
          color: Colors.white70,
          fontFamily: "SFPRODISPLAY",
        ),
        Row(
          children: [
            MyText(
              text: value,
              size: 16,
              weight: FontWeight.bold,
              color: Colors.white,
              fontFamily: "SFPRODISPLAY",
            ),
          ],
        ),
      ],
    );
  }
}
