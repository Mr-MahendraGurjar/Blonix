import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/withdrawal_history_provider.dart';
import 'package:blonix/view/screens/dashboard/withdraw/withdrawal_detail_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class WithdrawalHistoryScreen extends ConsumerStatefulWidget {
  const WithdrawalHistoryScreen({super.key});

  @override
  ConsumerState<WithdrawalHistoryScreen> createState() => _WithdrawalHistoryScreenState();
}

class _WithdrawalHistoryScreenState extends ConsumerState<WithdrawalHistoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch initial withdrawals
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(withdrawalHistoryProvider.notifier).fetchWithdrawals();
    });

    // Add scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      final withdrawalState = ref.read(withdrawalHistoryProvider);
      if (withdrawalState.hasMore && !withdrawalState.isLoadingMore && !withdrawalState.isLoading) {
        ref.read(withdrawalHistoryProvider.notifier).fetchWithdrawals(loadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy • HH:mm').format(date);
    } catch (e) {
      return dateString;
    }
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
        return kAppGreenColor; // Green
      case 'pending':
        return const Color(0xFFFFA500); // Orange
      case 'processing':
        return kBlueColor; // Blue
      case 'failed':
      case 'cancelled':
        return kAppRedColor; // Red
      default:
        return kAppGreyColor; // Grey
    }
  }

  @override
  Widget build(BuildContext context) {
    final withdrawalState = ref.watch(withdrawalHistoryProvider);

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
          text: 'Withdrawal History',
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(withdrawalHistoryProvider.notifier).fetchWithdrawals();
        },
        child: _buildContent(withdrawalState),
      ),
    );
  }

  Widget _buildContent(WithdrawalHistoryState withdrawalState) {
    if (withdrawalState.isLoading && withdrawalState.withdrawals.isEmpty) {
      return _buildShimmerLoader();
    }

    if (withdrawalState.error != null && withdrawalState.withdrawals.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyText(
                text: withdrawalState.error ?? 'Failed to load withdrawals',
                color: kAppRedColor,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(withdrawalHistoryProvider.notifier).fetchWithdrawals();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (withdrawalState.withdrawals.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: kAppGreyColor),
            const SizedBox(height: 16),
            MyText(
              text: 'No withdrawals yet',
              size: 16,
              color: kAppGreyColor,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      itemCount: withdrawalState.withdrawals.length + (withdrawalState.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= withdrawalState.withdrawals.length) {
          // Loading more indicator
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: CircularProgressIndicator(
                color: kAppPrimaryColor,
              ),
            ),
          );
        }

        final withdrawal = withdrawalState.withdrawals[index];
        return _buildWithdrawalItem(withdrawal);
      },
    );
  }

  Widget _buildShimmerLoader() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: kAppGreyColor.withValues(alpha: 0.3),
          highlightColor: kAppGreyColor.withValues(alpha: 0.1),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kLightBlockColor,
              borderRadius: BorderRadius.circular(12),
            ),
            height: 80,
          ),
        );
      },
    );
  }

  Widget _buildWithdrawalItem(Map<String, dynamic> withdrawal) {
    final amount = withdrawal['amount']?.toString() ?? '0';
    final asset = withdrawal['asset']?.toString() ?? 'USDT';
    final status = withdrawal['status']?.toString() ?? '';
    final toAddress = withdrawal['toAddress']?.toString() ?? '';
    final txHash = withdrawal['txHash']?.toString();
    final fee = withdrawal['fee']?.toString() ?? '0';
    final createdAt = withdrawal['createdAt']?.toString() ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WithdrawalDetailScreen(withdrawal: withdrawal),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kLightBlockColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: '-$amount $asset',
                      size: 18,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    if (fee != '0' && fee.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      MyText(
                        text: 'Fee: $fee $asset',
                        size: 12,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getStatusColor(status).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: MyText(
                  text: status.toUpperCase(),
                  size: 10,
                  weight: FontWeight.w600,
                  color: _getStatusColor(status),
                  fontFamily: "SFPRODISPLAY",
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: 'To',
                      size: 10,
                      color: kAppGreyColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    const SizedBox(height: 2),
                    MyText(
                      text: _truncateAddress(toAddress),
                      size: 12,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ],
                ),
              ),
              if (txHash != null && txHash.isNotEmpty) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: 'Tx Hash',
                        size: 10,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 2),
                      MyText(
                        text: _truncateAddress(txHash),
                        size: 12,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          MyText(
            text: _formatDate(createdAt),
            size: 11,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
      ),
    );
  }

  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}......${address.substring(address.length - 6)}';
  }
}
