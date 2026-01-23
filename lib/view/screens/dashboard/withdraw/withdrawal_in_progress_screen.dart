import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../widgets/custom_appbar.dart';
import '../../bottom_bar/bottom_bar.dart';

class WithdrawalInProgressScreen extends ConsumerStatefulWidget {
  final String currencyCode;
  final String amount;
  final String toAddress;
  final String status;
  final String transactionId;

  const WithdrawalInProgressScreen({
    super.key,
    required this.currencyCode,
    required this.amount,
    required this.toAddress,
    required this.status,
    required this.transactionId,
  });

  @override
  ConsumerState<WithdrawalInProgressScreen> createState() =>
      _WithdrawalInProgressScreenState();
}

class _WithdrawalInProgressScreenState
    extends ConsumerState<WithdrawalInProgressScreen> {
  @override
  void initState() {
    super.initState();
    // Handle back press to navigate to home
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
  }

  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}......${address.substring(address.length - 6)}';
  }

  String _truncateTransactionId(String id) {
    if (id.length <= 12) return id;
    return '${id.substring(0, 6)}......${id.substring(id.length - 6)}';
  }

  String _formatDate() {
    final now = DateTime.now();
    final formatter = DateFormat('MMM d, yyyy h:mm a');
    return formatter.format(now);
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return kAppGreenColor;
      case 'pending':
        return const Color(0xFFFFA500); // Orange
      case 'processing':
        return kBlueColor;
      case 'failed':
      case 'cancelled':
        return kAppRedColor;
      default:
        return kAppGreyColor;
    }
  }

  String _formatStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 'Pending';
      case 'processing':
        return 'Processing';
      case 'completed':
        return 'Completed';
      case 'failed':
        return 'Failed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  Future<void> _goToHome() async {
    // Refresh wallet before navigating back to dashboard
    await ref.read(walletProvider.notifier).fetchWallet();
    // Navigate back to dashboard
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const BottomNavBar(currentIndex: 0),
        ),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) {
          _goToHome();
        }
      },
      child: Scaffold(
        appBar: customAppbar(title: '', context: context),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                const SizedBox(height: 50),

                CommonImageView(svgPath: Assets.inProgressIcon, height: 50),
                const SizedBox(height: 10),

                // Title
                MyText(
                  text: 'In Progress',
                  size: 28,
                  weight: FontWeight.w700,
                  fontFamily: 'SFPRODISPLAY',
                  color: kAppTextColor,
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
                      _buildDetailRow(label: 'Date', value: _formatDate()),
                      SizedBox(height: 10),
                      _buildDetailRow(
                        label: 'Status',
                        value: _formatStatus(widget.status),
                        isStatus: true,
                        statusColor: _getStatusColor(widget.status),
                      ),
                      SizedBox(height: 10),
                      _buildDetailRow(
                        label: 'Amount',
                        value: '${widget.amount} ${widget.currencyCode}',
                      ),
                      SizedBox(height: 10),
                      _buildDetailRow(
                        label: 'Recipient',
                        value: _truncateAddress(widget.toAddress),
                      ),
                      SizedBox(height: 10),
                      _buildDetailRow(
                        label: 'Transaction ID',
                        value: _truncateTransactionId(widget.transactionId),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Go to Home Button
                MyButton.filled(
                  buttonText: 'Go to Home',
                  backgroundColor: kAppPinkButtonColor,
                  textColor: kAppTextColor,
                  onTap: _goToHome,
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    bool isStatus = false,
    Color? statusColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(text: label, size: 14, color: kAppGreyColor),
        if (isStatus)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: (statusColor ?? kAppGreyColor).withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: MyText(
              text: value,
              size: 12,
              weight: FontWeight.w500,
              color: statusColor ?? kAppGreyColor,
            ),
          )
        else
          Flexible(
            child: MyText(
              text: value,
              size: 14,
              weight: FontWeight.w500,
              color: Colors.white,
              textAlign: TextAlign.end,
            ),
          ),
      ],
    );
  }
}
