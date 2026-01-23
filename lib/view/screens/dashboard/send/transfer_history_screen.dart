import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/transfer_history_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class TransferHistoryScreen extends ConsumerStatefulWidget {
  const TransferHistoryScreen({super.key});

  @override
  ConsumerState<TransferHistoryScreen> createState() => _TransferHistoryScreenState();
}

class _TransferHistoryScreenState extends ConsumerState<TransferHistoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch initial transfers
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(transferHistoryProvider.notifier).fetchTransfers();
    });

    // Add scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      final transferState = ref.read(transferHistoryProvider);
      if (transferState.hasMore && !transferState.isLoadingMore && !transferState.isLoading) {
        ref.read(transferHistoryProvider.notifier).fetchTransfers(loadMore: true);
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
      case 'success':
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
    final transferState = ref.watch(transferHistoryProvider);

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
          text: 'Transfer History',
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(transferHistoryProvider.notifier).fetchTransfers();
        },
        child: _buildContent(transferState),
      ),
    );
  }

  Widget _buildContent(TransferHistoryState transferState) {
    if (transferState.isLoading && transferState.transfers.isEmpty) {
      return _buildShimmerLoader();
    }

    if (transferState.error != null && transferState.transfers.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyText(
                text: transferState.error ?? 'Failed to load transfers',
                color: kAppRedColor,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(transferHistoryProvider.notifier).fetchTransfers();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (transferState.transfers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: kAppGreyColor),
            const SizedBox(height: 16),
            MyText(
              text: 'No transfers yet',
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
      itemCount: transferState.transfers.length + (transferState.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= transferState.transfers.length) {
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

        final transfer = transferState.transfers[index];
        return _buildTransferItem(transfer);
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

  Widget _buildTransferItem(Map<String, dynamic> transfer) {
    final amount = transfer['amount']?.toString() ?? '0';
    final toUser = transfer['toUser'];
    final fromUser = transfer['fromUser'];
    final toAddress = toUser?['address']?.toString() ?? '';
    final fromAddress = fromUser?['address']?.toString() ?? '';
    final transactionId = transfer['transactionId']?.toString();
    final createdAt = transfer['createdAt']?.toString() ?? '';
    final status = transfer['status']?.toString() ?? 'completed';

    return Container(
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
                      text: '-$amount USD',
                      size: 18,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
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
          if (toAddress.isNotEmpty) ...[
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
              ],
            ),
            const SizedBox(height: 8),
          ],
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
          if (transactionId != null && transactionId.isNotEmpty) ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: 'Transaction ID',
                        size: 10,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 2),
                      MyText(
                        text: _truncateAddress(transactionId),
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
    );
  }

  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}......${address.substring(address.length - 6)}';
  }
}
