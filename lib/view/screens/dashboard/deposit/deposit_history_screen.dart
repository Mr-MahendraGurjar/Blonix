import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/deposit_history_provider.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_detail_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class DepositHistoryScreen extends ConsumerStatefulWidget {
  const DepositHistoryScreen({super.key});

  @override
  ConsumerState<DepositHistoryScreen> createState() => _DepositHistoryScreenState();
}

class _DepositHistoryScreenState extends ConsumerState<DepositHistoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch initial deposits
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(depositHistoryProvider.notifier).fetchDeposits();
    });

    // Add scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      final depositState = ref.read(depositHistoryProvider);
      if (depositState.hasMore && !depositState.isLoadingMore && !depositState.isLoading) {
        ref.read(depositHistoryProvider.notifier).fetchDeposits(loadMore: true);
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

  String _formatStatus(String? status) {
    if (status == null || status.isEmpty) return 'UNKNOWN';
    return status.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final depositState = ref.watch(depositHistoryProvider);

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
          text: 'Deposit History',
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(depositHistoryProvider.notifier).fetchDeposits();
        },
        child: _buildContent(depositState),
      ),
    );
  }

  Widget _buildContent(DepositHistoryState depositState) {
    if (depositState.isLoading && depositState.deposits.isEmpty) {
      return _buildShimmerLoader();
    }

    if (depositState.error != null && depositState.deposits.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyText(
                text: depositState.error ?? 'Failed to load deposits',
                color: kAppRedColor,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(depositHistoryProvider.notifier).fetchDeposits();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (depositState.deposits.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: kAppGreyColor),
            const SizedBox(height: 16),
            MyText(
              text: 'No deposits yet',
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
      itemCount: depositState.deposits.length + (depositState.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= depositState.deposits.length) {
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

        final deposit = depositState.deposits[index];
        return _buildDepositItem(deposit);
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

  Widget _buildDepositItem(Map<String, dynamic> deposit) {
    final amount = deposit['amount']?.toString() ?? '0';
    final asset = deposit['asset']?.toString() ?? 'USDT';
    final status = deposit['status']?.toString() ?? '';
    final fromAddress = deposit['fromAddress']?.toString() ?? '';
    final walletAddress = deposit['walletAddress']?.toString() ?? '';
    final txHash = deposit['txHash']?.toString();
    final createdAt = deposit['createdAt']?.toString() ?? '';
    final sweptToAdmin = deposit['sweptToAdmin'] ?? false;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DepositDetailScreen(deposit: deposit),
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
                      text: '+$amount $asset',
                      size: 18,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    if (sweptToAdmin) ...[
                      const SizedBox(height: 4),
                      MyText(
                        text: 'Swept to Admin',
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
                  text: _formatStatus(status),
                  size: 10,
                  weight: FontWeight.w600,
                  color: _getStatusColor(status),
                  fontFamily: "SFPRODISPLAY",
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (fromAddress.isNotEmpty) ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: 'From',
                        size: 10,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 2),
                      MyText(
                        text: _truncateAddress(fromAddress),
                        size: 12,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          if (walletAddress.isNotEmpty) ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: 'Wallet Address',
                        size: 10,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 2),
                      MyText(
                        text: _truncateAddress(walletAddress),
                        size: 12,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          if (txHash != null && txHash.isNotEmpty) ...[
            Row(
              children: [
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
            ),
            const SizedBox(height: 8),
          ],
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
