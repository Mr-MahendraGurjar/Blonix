import 'package:blonix/constant/app_colors.dart';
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
        return kAppGreenColor;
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
      width: 400,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '💰',
                style: TextStyle(fontSize: 32),
              ),
              const SizedBox(width: 8),
              Text(
                'BLONIX',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Transaction Receipt',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          
          // Divider
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 24),

          // Transaction Type
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _getTransactionIcon(),
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(width: 8),
              Text(
                transactionType,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Amount
          Text(
            '₹$amount',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            asset,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          
          if (fee != null && fee!.isNotEmpty && fee != '0') ...[
            const SizedBox(height: 12),
            Text(
              'Fee: ₹$fee $asset',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
          
          const SizedBox(height: 24),
          
          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _getStatusColor().withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _getStatusColor(),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _getStatusEmoji(),
                  style: TextStyle(
                    fontSize: 16,
                    color: _getStatusColor(),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: _getStatusColor(),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Divider
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 20),

          // Details Section
          _buildDetailRow('Date', date, icon: '📅'),
          const SizedBox(height: 12),
          _buildDetailRow('Time', time, icon: '🕐'),
          const SizedBox(height: 12),
          _buildDetailRow('Transaction ID', transactionId, isLongText: true),
          
          if (from != null && from!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('From', from!, isLongText: true),
          ],
          
          if (to != null && to!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('To', to!, isLongText: true),
          ],
          
          if (address != null && address!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Address', address!, isLongText: true),
          ],
          
          if (walletAddress != null && walletAddress!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Wallet Address', walletAddress!, isLongText: true),
          ],
          
          if (txHash != null && txHash!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Transaction Hash', txHash!, isLongText: true),
          ],
          
          if (sweepTxHash != null && sweepTxHash!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Sweep Transaction Hash', sweepTxHash!, isLongText: true),
          ],
          
          if (blockNumber != null && blockNumber!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Block Number', blockNumber!),
          ],
          
          if (confirmations != null && confirmations!.isNotEmpty && confirmations != '0') ...[
            const SizedBox(height: 12),
            _buildDetailRow('Confirmations', confirmations!),
          ],
          
          if (sweptToAdmin == true) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Swept to Admin', 'Yes'),
          ],
          
          if (gasSponsored == true) ...[
            const SizedBox(height: 12),
            _buildDetailRow('Gas Sponsored', 'Yes'),
          ],

          const SizedBox(height: 24),
          
          // Footer
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Thank you for using Blonix!',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {String? icon, bool isLongText = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          Text(icon, style: TextStyle(fontSize: 16)),
          const SizedBox(width: 6),
        ],
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
            maxLines: isLongText ? 3 : 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
