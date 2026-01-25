import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/receipt_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../generated/assets.dart';
import '../../../widgets/common_image.dart';

class WithdrawalDetailScreen extends StatefulWidget {
  final Map<String, dynamic> withdrawal;

  const WithdrawalDetailScreen({
    super.key,
    required this.withdrawal,
  });

  @override
  State<WithdrawalDetailScreen> createState() => _WithdrawalDetailScreenState();
}

class _WithdrawalDetailScreenState extends State<WithdrawalDetailScreen> {
  String? _loggedInUserEmail;
  final GlobalKey _receiptKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadLoggedInUserEmail();
  }

  Future<void> _loadLoggedInUserEmail() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userString = prefs.getString('user');
      if (userString != null) {
        final userData = jsonDecode(userString) as Map<String, dynamic>;
        setState(() {
          _loggedInUserEmail = userData['email']?.toString();
        });
      }
    } catch (e) {
      // If parsing fails, keep null
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('yyyy-MM-dd').format(date);
    } catch (e) {
      return dateString;
    }
  }

  String _formatTime(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('HH:mm:ss').format(date);
    } catch (e) {
      return '';
    }
  }

  String _formatStatus(String? status) {
    if (status == null || status.isEmpty) return 'UNKNOWN';
    return status.toUpperCase();
  }

  Future<void> _copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Copied to clipboard'),
          duration: Duration(seconds: 2),
          backgroundColor: kAppGreenColor,
        ),
      );
    }
  }

  Future<void> _shareTransaction() async {
    final amount = widget.withdrawal['amount']?.toString() ?? '0';
    final asset = widget.withdrawal['asset']?.toString() ?? 'USDT';
    final transactionId = widget.withdrawal['_id']?.toString() ?? '';
    final status = widget.withdrawal['status']?.toString() ?? '';
    final toAddress = widget.withdrawal['toAddress']?.toString() ?? '';
    final fee = widget.withdrawal['fee']?.toString() ?? '0';
    final createdAt = widget.withdrawal['createdAt']?.toString() ?? '';
    
    final formattedDate = _formatDate(createdAt);
    final formattedTime = _formatTime(createdAt);
    final formattedStatus = _formatStatus(status);

    // Build receipt widget
    final receiptWidget = ReceiptWidget(
      transactionType: 'WITHDRAWAL',
      amount: amount,
      asset: asset,
      fee: fee != '0' && fee.isNotEmpty ? fee : null,
      status: formattedStatus,
      date: formattedDate,
      time: formattedTime,
      transactionId: transactionId,
      from: _loggedInUserEmail,
      to: toAddress,
      address: toAddress,
    );

    if (!mounted) return;

    // Show receipt dialog with share functionality
    await showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) => _ReceiptShareDialog(
        receiptKey: _receiptKey,
        receiptWidget: receiptWidget,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final amount = widget.withdrawal['amount']?.toString() ?? '0';
    final asset = widget.withdrawal['asset']?.toString() ?? 'USDT';
    final status = widget.withdrawal['status']?.toString() ?? '';
    final transactionId = widget.withdrawal['_id']?.toString() ?? '';
    final type = widget.withdrawal['type']?.toString() ?? '';
    final toAddress = widget.withdrawal['toAddress']?.toString() ?? '';
    final walletAddress = widget.withdrawal['walletAddress']?.toString() ?? '';
    final fee = widget.withdrawal['fee']?.toString() ?? '0';
    final confirmations = widget.withdrawal['confirmations']?.toString() ?? '0';
    final txHash = widget.withdrawal['txHash']?.toString();
    final createdAt = widget.withdrawal['createdAt']?.toString() ?? '';

    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: MyText(
          text: 'Withdrawal Details',
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Transaction Details Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kLightBlockColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: 'Transaction Details',
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        const SizedBox(height: 16),
                        _buildDetailRow('Date', _formatDate(createdAt)),
                        const SizedBox(height: 12),
                        _buildDetailRow('Time', _formatTime(createdAt)),
                        const SizedBox(height: 12),
                        _buildDetailRowWithCopy('Transaction ID', transactionId),
                        const SizedBox(height: 12),
                        _buildDetailRow('Type', type.replaceAll('_', ' ').toUpperCase()),
                        const SizedBox(height: 12),
                        _buildDetailRow('Asset', asset),
                        const SizedBox(height: 12),
                        _buildDetailRow('Amount', '$amount $asset'),
                        if (fee != '0' && fee.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _buildDetailRow('Fee', '$fee $asset'),
                        ],
                        const SizedBox(height: 12),
                        _buildDetailRow('Status', _formatStatus(status)),
                        if (_loggedInUserEmail != null && _loggedInUserEmail!.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _buildDetailRow('From', _loggedInUserEmail!),
                        ],
                        if (toAddress.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _buildDetailRow('To', toAddress),
                        ],
                        if (walletAddress.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _buildDetailRow('Wallet Address', walletAddress),
                        ],
                        if (txHash != null && txHash.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _buildDetailRow('Transaction Hash', txHash),
                        ],
                        if (confirmations != '0') ...[
                          const SizedBox(height: 12),
                          _buildDetailRow('Confirmations', confirmations),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          // Share Button
          Padding(
            padding: const EdgeInsets.all(18),
            child: MyButton.filled(
              buttonText: 'Share Transaction Details',
              backgroundColor: kWhiteColor,
              textColor: kAppBGColor,
              onTap: _shareTransaction,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: MyText(
            text: label,
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ),
        Expanded(
          flex: 3,
          child: MyText(
            text: value,
            size: 12,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRowWithCopy(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: MyText(
            text: label,
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ),
        Expanded(
          flex: 3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: MyText(
                  text: value,
                  size: 12,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                  textAlign: TextAlign.end,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _copyToClipboard(value),
                child: CommonImageView(
                  svgPath: Assets.copyIcon,
                  width: 16,
                  height: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReceiptShareDialog extends StatefulWidget {
  final GlobalKey receiptKey;
  final Widget receiptWidget;

  const _ReceiptShareDialog({
    required this.receiptKey,
    required this.receiptWidget,
  });

  @override
  State<_ReceiptShareDialog> createState() => _ReceiptShareDialogState();
}

class _ReceiptShareDialogState extends State<_ReceiptShareDialog> {
  bool _isSharing = false;

  Future<void> _captureAndShare() async {
    setState(() => _isSharing = true);

    try {
      // Wait for rendering
      await Future.delayed(const Duration(milliseconds: 300));

      // Capture the image
      final boundary = widget.receiptKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not capture receipt'),
              backgroundColor: kAppRedColor,
            ),
          );
        }
        return;
      }

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();
      
      // Save to temporary file
      final tempDir = await getTemporaryDirectory();
      final file = File(
        '${tempDir.path}/blonix_receipt_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(pngBytes);

      // Share image
      if (mounted) {
        await Share.shareXFiles([XFile(file.path)]);
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing receipt: $e'),
            backgroundColor: kAppRedColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSharing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Stack(
        children: [
          RepaintBoundary(
            key: widget.receiptKey,
            child: widget.receiptWidget,
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 24),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: MyButton.filled(
                buttonText: _isSharing ? 'Sharing...' : 'Share Receipt',
                backgroundColor: kWhiteColor,
                textColor: kAppBGColor,
                onTap: _isSharing ? () {} : () => _captureAndShare(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
