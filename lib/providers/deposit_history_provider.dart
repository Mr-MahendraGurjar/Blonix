import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DepositHistoryState {
  final List<Map<String, dynamic>> deposits;
  final Map<String, dynamic>? pagination;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? error;

  DepositHistoryState({
    this.deposits = const [],
    this.pagination,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.error,
  });

  DepositHistoryState copyWith({
    List<Map<String, dynamic>>? deposits,
    Map<String, dynamic>? pagination,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    String? error,
  }) {
    return DepositHistoryState(
      deposits: deposits ?? this.deposits,
      pagination: pagination ?? this.pagination,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      error: error,
    );
  }
}

class DepositHistoryNotifier extends Notifier<DepositHistoryState> {
  final WalletRepository _walletRepository = WalletRepository();

  @override
  DepositHistoryState build() {
    return DepositHistoryState();
  }

  Future<void> fetchDeposits({bool loadMore = false}) async {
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
      
      final response = await _walletRepository.getDeposits(
        token: token,
        page: page,
        limit: 20,
      );

      if (response['success'] == true) {
        final depositsData = response['data'] as List;
        final paginationData = response['pagination'] as Map<String, dynamic>;

        final deposits = depositsData
            .map((item) => item as Map<String, dynamic>)
            .toList();

        if (loadMore) {
          state = state.copyWith(
            deposits: [...state.deposits, ...deposits],
            pagination: paginationData,
            isLoadingMore: false,
            hasMore: (paginationData['page'] ?? 0) < (paginationData['pages'] ?? 0),
            error: null,
          );
        } else {
          state = state.copyWith(
            deposits: deposits,
            pagination: paginationData,
            isLoading: false,
            hasMore: (paginationData['page'] ?? 0) < (paginationData['pages'] ?? 0),
            error: null,
          );
        }
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch deposits');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch deposits';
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
    fetchDeposits();
  }
}

final depositHistoryProvider = NotifierProvider<DepositHistoryNotifier, DepositHistoryState>(() {
  return DepositHistoryNotifier();
});
