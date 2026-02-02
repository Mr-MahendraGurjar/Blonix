import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/transaction_model.dart';
import 'package:blonix/providers/transaction_provider.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../../../i18n/strings.g.dart';
import 'transaction_detail_screen.dart';

class TransactionHistoryScreen extends ConsumerStatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  ConsumerState<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState
    extends ConsumerState<TransactionHistoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch initial transactions
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(transactionProvider.notifier).fetchTransactions();
    });

    // Add scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      final transactionState = ref.read(transactionProvider);
      if (transactionState.hasMore &&
          !transactionState.isLoadingMore &&
          !transactionState.isLoading) {
        ref
            .read(transactionProvider.notifier)
            .fetchTransactions(loadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final transactionState = ref.watch(transactionProvider);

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
          text: context.t.dashboard.transaction_history,
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(transactionProvider.notifier).fetchTransactions();
        },
        child: _buildContent(transactionState),
      ),
    );
  }

  Widget _buildContent(TransactionState transactionState) {
    if (transactionState.isLoading && transactionState.transactions.isEmpty) {
      return _buildTransactionsShimmer();
    }

    if (transactionState.error != null &&
        transactionState.transactions.isEmpty) {
      return SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height - 200,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText(
                    text: transactionState.error!,
                    color: kAppRedColor,
                    size: 14,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  MyButton.filled(
                    buttonText: 'Retry',
                    onTap: () {
                      ref.read(transactionProvider.notifier).refresh();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (transactionState.transactions.isEmpty) {
      return SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height - 200,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: MyText(
                text: 'No transactions yet',
                color: kAppGreyColor,
                size: 14,
              ),
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      itemCount:
          transactionState.transactions.length +
          (transactionState.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= transactionState.transactions.length) {
          // Loading more indicator
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: CircularProgressIndicator(color: kAppPrimaryColor),
            ),
          );
        }

        final transaction = transactionState.transactions[index];
        return _buildTransactionItem(
          context: context,
          transaction: transaction,
          name: transaction.asset,
          date: _formatDate(transaction.createdAt),
          amount: transaction.displayAmount,
          subtitle: transaction.status,
          isPositive: transaction.isDeposit,
          txHash: transaction.txHash,
        );
      },
    );
  }

  Widget _buildTransactionItem({
    required BuildContext context,
    required TransactionModel transaction,
    required String name,
    required String date,
    required String amount,
    String? subtitle,
    required bool isPositive,
    String? txHash,
  }) {
    return InkWell(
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
        padding: EdgeInsets.only(bottom: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: name,
                    size: 16,
                    weight: FontWeight.w500,
                    color: kWhiteColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  SizedBox(height: 4),
                  MyText(
                    text: date,
                    size: 12,
                    color: kAppGreyColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ],
              ),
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
                  SizedBox(height: 4),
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
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(width: 120, height: 16, color: Colors.white),
                    SizedBox(height: 4),
                    Container(width: 150, height: 12, color: Colors.white),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(width: 80, height: 16, color: Colors.white),
                    SizedBox(height: 4),
                    Container(width: 60, height: 12, color: Colors.white),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
