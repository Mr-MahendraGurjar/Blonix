import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class ReceiptWidget extends StatelessWidget {
  final String transactionType; // 'WITHDRAWAL', 'DEPOSIT', 'SENT', 'RECEIVED'
  final String amount;
  final String asset;
  final String? fee;
  final String status;
  final String date;
  final String time;
  final String transactionId;
  final String? from;
  final String? to;
  final String? address;
  final String? walletAddress;
  final String? txHash;
  final String? sweepTxHash;
  final String? blockNumber;
  final String? confirmations;
  final bool? sweptToAdmin;
  final bool? gasSponsored;

  const ReceiptWidget({
    super.key,
    required this.transactionType,
    required this.amount,
    required this.asset,
    this.fee,
    required this.status,
    required this.date,
    required this.time,
    required this.transactionId,
    this.from,
    this.to,
    this.address,
    this.walletAddress,
    this.txHash,
    this.sweepTxHash,
    this.blockNumber,
    this.confirmations,
    this.sweptToAdmin,
    this.gasSponsored,
  });

  Color _getStatusColor() {
    switch (status.toUpperCase()) {
      case 'COMPLETED':
      case 'SUCCESS':
        return kAppGreenColor; // Green (#22C55E or similar)
      case 'PENDING':
        return Colors.orange;
      case 'FAILED':
      case 'CANCELLED':
        return kAppRedColor;
      default:
        return kAppGreyColor;
    }
  }

  String _getStatusEmoji() {
    switch (status.toUpperCase()) {
      case 'COMPLETED':
      case 'SUCCESS':
        return '✓';
      case 'PENDING':
        return '⏳';
      case 'FAILED':
      case 'CANCELLED':
        return '✗';
      default:
        return '•';
    }
  }

  String _getTransactionIcon() {
    switch (transactionType.toUpperCase()) {
      case 'WITHDRAWAL':
        return '📤';
      case 'DEPOSIT':
        return '📥';
      case 'SENT':
        return '📤';
      case 'RECEIVED':
        return '📥';
      default:
        return '💰';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A), // Dark background
        borderRadius: BorderRadius.circular(
          0,
        ), // No border radius (full screen)
      ),
      child: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Padding for top spacing
              const SizedBox(height: 35),

              // Header - BLONIX Logo
              CommonImageView(svgPath: Assets.blonixTextLogo),
              const SizedBox(height: 25),

              // Success Badge - Star shaped with checkmark
              SizedBox(
                width: 80,
                height: 80,
                child: CommonImageView(svgPath: Assets.completeIcon),
              ),
              const SizedBox(height: 15),

              // Status Label
              const Text(
                'COMPLETED',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),

              // Date and Time
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: "SFPRODISPLAY",
                      color: kAppGreyColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: "SFPRODISPLAY",
                      color: kAppGreyColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              // Divider
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0),
                      Colors.white.withOpacity(0.1),
                      Colors.white.withOpacity(0),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Amount Section
              Text(
                '\$$amount',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                asset,
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: "SFPRODISPLAY",
                  color: Colors.white.withOpacity(0.5),
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 20),
              Divider(color: kAppGreyColor, thickness: 1),
              const SizedBox(height: 10),
              // Transfer From Section
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.08),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Transfer From',
                          style: TextStyle(
                            fontSize: 12,
                            color: kWhiteColor,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),

                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: fromColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: MyText(
                                    text: from!.isNotEmpty
                                        ? from![0].toUpperCase()
                                        : 'T',
                                    size: 20,
                                    weight: FontWeight.bold,
                                    color: kWhiteColor,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      from ?? 'Sukardi Mengerti',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: kWhiteColor,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      from ?? '',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: kAppGreyColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    Divider(color: kAppGreyColor, thickness: 1),
                    // Transfer To Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Send To',
                          style: TextStyle(
                            fontSize: 12,
                            color: kWhiteColor,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),

                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF06B6D4),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: MyText(
                                    text: to!.isNotEmpty
                                        ? to![0].toUpperCase()
                                        : 'T',
                                    size: 20,
                                    weight: FontWeight.bold,
                                    color: kWhiteColor,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      to ?? 'Alimmart Sidoario',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: kWhiteColor,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      to ?? '',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: kAppGreyColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Transaction Details Section
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.08),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transaction Details',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'SFPRODISPLAY',
                        color: kAppGreyColor,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildDetailRow('Date', '$date $time'),
                    const SizedBox(height: 12),
                    _buildDetailRow(
                      'Transaction ID',
                      transactionId,
                      isCopyable: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              const SizedBox(height: 24),

              // Footer Message
              Text(
                'Thank you using Blonix!',
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: 'SFPRODISPLAY',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isCopyable = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontFamily: 'SFPRODISPLAY',
            color: kAppGreyColor,
            fontWeight: FontWeight.w400,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontFamily: 'SFPRODISPLAY',
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        if (isCopyable)
          Icon(
            Icons.content_copy,
            size: 14,
            color: Colors.white.withOpacity(0.4),
          ),
      ],
    );
  }
}
