import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WithdrawalHistoryState {
  final List<Map<String, dynamic>> withdrawals;
  final Map<String, dynamic>? pagination;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? error;

  WithdrawalHistoryState({
    this.withdrawals = const [],
    this.pagination,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.error,
  });

  WithdrawalHistoryState copyWith({
    List<Map<String, dynamic>>? withdrawals,
    Map<String, dynamic>? pagination,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    String? error,
  }) {
    return WithdrawalHistoryState(
      withdrawals: withdrawals ?? this.withdrawals,
      pagination: pagination ?? this.pagination,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      error: error,
    );
  }
}

class WithdrawalHistoryNotifier extends Notifier<WithdrawalHistoryState> {
  final WalletRepository _walletRepository = WalletRepository();

  @override
  WithdrawalHistoryState build() {
    return WithdrawalHistoryState();
  }

  Future<void> fetchWithdrawals({bool loadMore = false}) async {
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
      
      final response = await _walletRepository.getWithdrawals(
        token: token,
        page: page,
        limit: 20,
      );

      if (response['success'] == true) {
        final withdrawalsData = response['data'] as List;
        final paginationData = response['pagination'] as Map<String, dynamic>;

        final withdrawals = withdrawalsData
            .map((item) => item as Map<String, dynamic>)
            .toList();

        if (loadMore) {
          state = state.copyWith(
            withdrawals: [...state.withdrawals, ...withdrawals],
            pagination: paginationData,
            isLoadingMore: false,
            hasMore: (paginationData['page'] ?? 0) < (paginationData['pages'] ?? 0),
            error: null,
          );
        } else {
          state = state.copyWith(
            withdrawals: withdrawals,
            pagination: paginationData,
            isLoading: false,
            hasMore: (paginationData['page'] ?? 0) < (paginationData['pages'] ?? 0),
            error: null,
          );
        }
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch withdrawals');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch withdrawals';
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
    fetchWithdrawals();
  }
}

final withdrawalHistoryProvider = NotifierProvider<WithdrawalHistoryNotifier, WithdrawalHistoryState>(() {
  return WithdrawalHistoryNotifier();
});
