import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/i18n/strings.g.dart';

import '../../../widgets/common_image.dart';
import '../../../../generated/assets.dart';

class SuccessScreen extends ConsumerWidget {
  final String title;
  final String? subtitle;
  final String? paymentTo;
  final String? amount;
  final String? currency;
  final String? transactionId;
  final Map<String, dynamic>? transferData;
  
  const SuccessScreen({
    super.key, 
    required this.title, 
    this.subtitle,
    this.paymentTo,
    this.amount,
    this.currency,
    this.transactionId,
    this.transferData,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: customAppbar(context: context, title: ""),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(height: 80),
              // Success Icon
              CommonImageView(
                svgPath: Assets.iconsSuccessIconNew,
                height: 50,
                width: 50,
              ),

              const SizedBox(height: 15),

              // Success Title
              MyText(
                text: title,
                size: 28,
                weight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Container(
                // color: kLightBlockColor,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        MyText(
                          text: context.t.success_screen.payment_to,
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor.withValues(alpha: 0.5),
                        ),
                        Spacer(),
                        MyText(
                          text: paymentTo ?? 
                                transferData?['toUser']?['address']?.toString() ?? 
                                "N/A",
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        MyText(
                          text: context.t.success_screen.amount,
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor.withValues(alpha: 0.5),
                        ),
                        Spacer(),
                        MyText(
                          text: amount != null && currency != null 
                              ? "$amount $currency" 
                              : transferData?['amount'] != null
                                  ? "${_formatAmount(transferData!['amount'])} USD"
                                  : "N/A",
                          size: 12,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  _showTransactionDetails(context);
                },
                child: _buildStepRow(
                  icon: Icons.person_add_alt,
                  text: context.t.success_screen.transition_info,
                  subText: context.t.success_screen.view_details,
                ),
              ),
              Spacer(),
              // Back Home Button
              MyButton.filled(
                buttonText: context.t.success_screen.back_home,
                backgroundColor: kWhiteColor,
                onTap: () async {
                  // Refresh wallet before navigating back
                  await ref.read(walletProvider.notifier).fetchWallet();
                  // Navigate back to dashboard or home
                  if (context.mounted) {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepRow({
    required IconData icon,
    required String text,
    required String subText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(16),
      ),
      // color: kLightBlockColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon(icon, color: kAppGreyColor, size: 24),
          CommonImageView(
            svgPath: 'assets/icons/send_bs_icon.svg',
            height: 24,
            width: 24,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: text,
                  fontFamily: "SFPRODISPLAY",
                  size: 14,
                  weight: FontWeight.w500,
                ),
                MyText(
                  text: subText,
                  size: 10,
                  fontFamily: "SFPRODISPLAY",
                  weight: FontWeight.w400,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: kAppGreyColor, size: 20),
        ],
      ),
    );
  }

  String _formatAmount(dynamic amount) {
    if (amount == null) return '0.00';
    final numAmount = amount is num ? amount : double.tryParse(amount.toString()) ?? 0;
    return numAmount.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  void _showTransactionDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: kLightBlockColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: 'Transaction Details',
                  size: 18,
                  weight: FontWeight.w600,
                  fontFamily: "SFPRODISPLAY",
                ),
                IconButton(
                  icon: Icon(Icons.close, color: kAppTextColor),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (transactionId != null || transferData?['transactionId'] != null) ...[
              _buildDetailRow(
                'Transaction ID',
                transactionId ?? transferData?['transactionId']?.toString() ?? 'N/A',
              ),
              const SizedBox(height: 12),
            ],
            if (transferData?['amount'] != null) ...[
              _buildDetailRow(
                'Amount',
                '${_formatAmount(transferData!['amount'])} USD',
              ),
              const SizedBox(height: 12),
            ],
            if (transferData?['fromUser'] != null) ...[
              _buildDetailRow(
                'From Address',
                transferData!['fromUser']?['address']?.toString() ?? 'N/A',
              ),
              const SizedBox(height: 12),
              _buildDetailRow(
                'From Balance',
                '${_formatAmount(transferData!['fromUser']?['newBalance'])} USD',
              ),
              const SizedBox(height: 12),
            ],
            if (transferData?['toUser'] != null) ...[
              _buildDetailRow(
                'To Address',
                transferData!['toUser']?['address']?.toString() ?? 'N/A',
              ),
              const SizedBox(height: 12),
              _buildDetailRow(
                'To Balance',
                '${_formatAmount(transferData!['toUser']?['newBalance'])} USD',
              ),
            ],
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: MyText(
            text: label,
            size: 12,
            color: kAppTextColor.withValues(alpha: 0.5),
            fontFamily: "SFPRODISPLAY",
          ),
        ),
        Expanded(
          flex: 2,
          child: MyText(
            text: value,
            size: 12,
            color: kAppTextColor,
            fontFamily: "SFPRODISPLAY",
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
