import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/transaction_model.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class TransactionDetailScreen extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionDetailScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context),
            Expanded(child: _buildContent(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            ),
          ),
          Expanded(
            child: Center(
              child: MyText(
                text: 'Transaction Details',
                size: 20,
                weight: FontWeight.w600,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    // Determine colors based on transaction type
    final isDeposit = transaction.isDeposit;
    final amountColor = isDeposit ? kAppGreenColor : kAppRedColor;

    // Format date and time
    final formattedDate = _formatDate(transaction.createdAt);
    final formattedTime = _formatTime(transaction.createdAt);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          // Asset Icon/Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: kAppPrimaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: MyText(
                text: transaction.asset.isNotEmpty
                    ? transaction.asset[0].toUpperCase()
                    : 'T',
                size: 32,
                weight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Asset Name
          MyText(
            text: transaction.asset,
            size: 24,
            weight: FontWeight.w600,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),
          const SizedBox(height: 8),

          // Amount
          MyText(
            text: transaction.displayAmount,
            size: 20,
            weight: FontWeight.w600,
            color: amountColor,
            fontFamily: "SFPRODISPLAY",
          ),
          const SizedBox(height: 8),

          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyText(
                  text: _getStatusDisplay(transaction.status),
                  size: 12,
                  color: _getStatusColor(transaction.status),
                  fontFamily: "SFPRODISPLAY",
                ),
                const SizedBox(width: 4),
                Icon(
                  _getStatusIcon(transaction.status),
                  size: 14,
                  color: _getStatusColor(transaction.status),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Transaction Type Section
          _buildSection(
            context,
            title: 'Transaction Type',
            children: [_buildDetailRow('Type', transaction.type)],
          ),

          const SizedBox(height: 24),

          // Transaction Details Section
          _buildSection(
            context,
            title: 'Transaction Details',
            children: [
              _buildDetailRow('Asset', transaction.asset),
              const SizedBox(height: 12),
              _buildDetailRow('Amount', '\$${transaction.amount}'),
              const SizedBox(height: 12),
              _buildDetailRow('Status', transaction.status),
              const SizedBox(height: 12),
              _buildDetailRow('Date', formattedDate),
              const SizedBox(height: 12),
              _buildDetailRow('Time', formattedTime),
              if (transaction.txHash != null &&
                  transaction.txHash!.isNotEmpty) ...[
                const SizedBox(height: 12),
                _buildDetailRow(
                  'Transaction Hash',
                  transaction.txHash!,
                  isCopyable: true,
                  context: context,
                ),
              ],
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: title,
          size: 16,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1E),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isCopyable = false,
    BuildContext? context,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: label,
          size: 14,
          color: Colors.grey,
          fontFamily: "SFPRODISPLAY",
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: MyText(
                  text: value,
                  size: 14,
                  weight: FontWeight.w500,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                  textAlign: TextAlign.right,
                ),
              ),
              if (isCopyable && context != null) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Copied to clipboard'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Icon(Icons.copy, size: 16, color: Colors.grey),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('EEEE, dd MMM yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  String _formatTime(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('hh:mm:ss a').format(date);
    } catch (e) {
      return '';
    }
  }

  String _getStatusDisplay(String status) {
    final statusLower = status.toLowerCase();
    if (statusLower.contains('completed') || statusLower.contains('success')) {
      return 'Completed';
    } else if (statusLower.contains('pending')) {
      return 'Pending';
    } else if (statusLower.contains('failed') ||
        statusLower.contains('error')) {
      return 'Failed';
    } else if (statusLower.contains('processing')) {
      return 'Processing';
    }
    return status;
  }

  Color _getStatusColor(String status) {
    final statusLower = status.toLowerCase();
    if (statusLower.contains('completed') || statusLower.contains('success')) {
      return kAppGreenColor;
    } else if (statusLower.contains('pending') ||
        statusLower.contains('processing')) {
      return const Color(0xFFFFA500); // Orange
    } else if (statusLower.contains('failed') ||
        statusLower.contains('error')) {
      return kAppRedColor;
    }
    return Colors.grey;
  }

  IconData _getStatusIcon(String status) {
    final statusLower = status.toLowerCase();
    if (statusLower.contains('completed') || statusLower.contains('success')) {
      return Icons.check_circle_outline;
    } else if (statusLower.contains('pending') ||
        statusLower.contains('processing')) {
      return Icons.access_time;
    } else if (statusLower.contains('failed') ||
        statusLower.contains('error')) {
      return Icons.error_outline;
    }
    return Icons.info_outline;
  }
}
