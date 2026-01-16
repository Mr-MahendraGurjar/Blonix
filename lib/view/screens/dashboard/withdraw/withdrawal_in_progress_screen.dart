import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../widgets/custom_appbar.dart';

class WithdrawalInProgressScreen extends StatefulWidget {
  final String currencyCode;
  final String amount;
  final String toAddress;
  final String network;
  final String txHash;

  const WithdrawalInProgressScreen({
    super.key,
    required this.currencyCode,
    required this.amount,
    required this.toAddress,
    required this.network,
    required this.txHash,
  });

  @override
  State<WithdrawalInProgressScreen> createState() =>
      _WithdrawalInProgressScreenState();
}

class _WithdrawalInProgressScreenState
    extends State<WithdrawalInProgressScreen> {
  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}......${address.substring(address.length - 6)}';
  }

  String _formatDate() {
    final now = DateTime.now();
    final formatter = DateFormat('MMM d, yyyy h:mm a');
    return formatter.format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: '',
        context: context,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.purple.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 64,
                      color: Colors.pink.withValues(alpha: 0.8),
                    ),
                    Positioned(
                      top: 20,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.pink,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.access_time,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Title
              MyText(
                text: 'In Progress',
                size: 28,
                weight: FontWeight.bold,
                color: Colors.white,
              ),

              const SizedBox(height: 8),

              // Subtitle
              MyText(
                text: 'The Transfer is under process',
                size: 14,
                color: kAppGreyColor,
              ),

              const SizedBox(height: 32),

              // Transaction Details Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildDetailRow(
                      label: 'Date',
                      value: _formatDate(),
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    _buildDetailRow(
                      label: 'Status',
                      value: 'In-Process',
                      isStatus: true,
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    _buildDetailRow(
                      label: 'Recipient',
                      value: _truncateAddress(widget.toAddress),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Network Details Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildDetailRow(
                      label: 'Network Fee',
                      value: '0.00002321 BNB (\$0.00)',
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    _buildDetailRow(
                      label: 'Confirmation',
                      value: '--',
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    _buildDetailRow(
                      label: 'Nonce',
                      value: '233',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Transition Information Button
              GestureDetector(
                onTap: () {
                  // Navigate to transaction details if needed
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: kLightBlockColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.info_outline,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyText(
                              text: 'Transition Information',
                              size: 16,
                              weight: FontWeight.w500,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 4),
                            MyText(
                              text: 'View your transition details',
                              size: 12,
                              color: kAppGreyColor,
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    bool isStatus = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(
          text: label,
          size: 14,
          color: kAppGreyColor,
        ),
        if (isStatus)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.yellow.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: MyText(
              text: value,
              size: 12,
              weight: FontWeight.w500,
              color: Colors.orange,
            ),
          )
        else
          MyText(
            text: value,
            size: 14,
            weight: FontWeight.w500,
            color: Colors.white,
          ),
      ],
    );
  }
}