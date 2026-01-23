import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransferHistoryState {
  final List<Map<String, dynamic>> transfers;
  final Map<String, dynamic>? pagination;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? error;

  TransferHistoryState({
    this.transfers = const [],
    this.pagination,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.error,
  });

  TransferHistoryState copyWith({
    List<Map<String, dynamic>>? transfers,
    Map<String, dynamic>? pagination,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    String? error,
  }) {
    return TransferHistoryState(
      transfers: transfers ?? this.transfers,
      pagination: pagination ?? this.pagination,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      error: error,
    );
  }
}

class TransferHistoryNotifier extends Notifier<TransferHistoryState> {
  final WalletRepository _walletRepository = WalletRepository();

  @override
  TransferHistoryState build() {
    return TransferHistoryState();
  }

  Future<void> fetchTransfers({bool loadMore = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      
      if (token == null || token.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          error: 'User not authenticated',
        );
        return;
      }

      if (loadMore) {
        if (!state.hasMore || state.isLoadingMore) return;
        state = state.copyWith(isLoadingMore: true, error: null);
      } else {
        state = state.copyWith(isLoading: true, error: null);
      }

      final currentPage = state.pagination?['page'] ?? 0;
      final page = loadMore ? currentPage + 1 : 1;
      
      final response = await _walletRepository.getTransfers(
        token: token,
        page: page,
        limit: 20,
      );

      if (response['success'] == true) {
        final transfersData = response['data'] as List;
        final paginationData = response['pagination'] as Map<String, dynamic>;

        final transfers = transfersData
            .map((item) => item as Map<String, dynamic>)
            .toList();

        if (loadMore) {
          state = state.copyWith(
            transfers: [...state.transfers, ...transfers],
            pagination: paginationData,
            isLoadingMore: false,
            hasMore: (paginationData['page'] ?? 0) < (paginationData['pages'] ?? 0),
            error: null,
          );
        } else {
          state = state.copyWith(
            transfers: transfers,
            pagination: paginationData,
            isLoading: false,
            hasMore: (paginationData['page'] ?? 0) < (paginationData['pages'] ?? 0),
            error: null,
          );
        }
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch transfers');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch transfers';
      if (e is DioException && e.response?.data != null) {
        final responseData = e.response?.data;
        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['error'] ?? 
                        responseData['message'] ?? 
                        errorMessage;
        }
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        error: errorMessage,
      );
    }
  }

  void refresh() {
    fetchTransfers();
  }
}

final transferHistoryProvider = NotifierProvider<TransferHistoryNotifier, TransferHistoryState>(() {
  return TransferHistoryNotifier();
});
