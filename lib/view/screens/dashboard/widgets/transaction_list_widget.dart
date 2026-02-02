import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/transaction_model.dart';
import 'package:blonix/providers/transaction_provider.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../transaction_detail_screen.dart';

class TransactionListWidget extends ConsumerWidget {
  const TransactionListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use select to watch only the specific parts we need for better performance
    final transactionState = ref.watch(transactionProvider);

    if (transactionState.isLoading) {
      return _buildTransactionsShimmer();
    }

    if (transactionState.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              MyText(
                text: transactionState.error!,
                color: kAppRedColor,
                size: 14,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              MyButton.filled(
                buttonText: 'Retry',
                onTap: () {
                  ref.read(transactionProvider.notifier).refresh();
                },
              ),
            ],
          ),
        ),
      );
    }

    if (transactionState.transactions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: MyText(
            text: 'No transactions yet',
            color: kAppGreyColor,
            size: 14,
          ),
        ),
      );
    }

    return Column(
      children: [
        ...transactionState.transactions.take(4).map((transaction) {
          return _buildTransactionItem(
            context: context,
            transaction: transaction,
            key: ValueKey('${transaction.txHash}_${transaction.createdAt}'),
            name: transaction.asset,
            date: _formatDate(transaction.createdAt),
            amount: transaction.displayAmount,
            subtitle: transaction.status,
            isPositive: transaction.isDeposit,
            txHash: transaction.txHash,
          );
        }),
        if (transactionState.transactions.length > 4)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: TextButton(
              onPressed: () {
                // TODO: Navigate to full transaction history
              },
              child: MyText(
                text: 'View All',
                color: kAppPrimaryColor,
                size: 14,
                weight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTransactionItem({
    required BuildContext context,
    required TransactionModel transaction,
    Key? key,
    required String name,
    required String date,
    required String amount,
    String? subtitle,
    required bool isPositive,
    String? txHash,
  }) {
    return InkWell(
      key: key,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                TransactionDetailScreen(transaction: transaction),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: name,
                  size: 16,
                  weight: FontWeight.w500,
                  color: kWhiteColor,
                  fontFamily: "SFPRODISPLAY",
                ),
                const SizedBox(height: 4),
                MyText(
                  text: date,
                  size: 12,
                  color: kAppGreyColor,
                  fontFamily: "SFPRODISPLAY",
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MyText(
                  text: amount,
                  size: 16,
                  weight: FontWeight.w600,
                  fontFamily: "SFPRODISPLAY",
                  color: isPositive ? kAppGreenColor : kAppRedColor,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  MyText(
                    text: subtitle,
                    fontFamily: "SFPRODISPLAY",
                    size: 12,
                    color: kAppGreyColor,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('EEEE, dd MMM yy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildTransactionsShimmer() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1C1C1E),
      highlightColor: const Color(0xFF2C2C2E),
      child: Column(
        children: List.generate(4, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(width: 120, height: 16, color: Colors.white),
                    const SizedBox(height: 4),
                    Container(width: 150, height: 12, color: Colors.white),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(width: 80, height: 16, color: Colors.white),
                    const SizedBox(height: 4),
                    Container(width: 60, height: 12, color: Colors.white),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
