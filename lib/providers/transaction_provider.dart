import 'package:blonix/data/repository/transaction_repository.dart';
import 'package:blonix/models/transaction_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionState {
  final List<TransactionModel> transactions;
  final TransactionPagination? pagination;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;

  TransactionState({
    this.transactions = const [],
    this.pagination,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  TransactionState copyWith({
    List<TransactionModel>? transactions,
    TransactionPagination? pagination,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      pagination: pagination ?? this.pagination,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
    );
  }

  bool get hasMore {
    if (pagination == null) return false;
    return pagination!.page < pagination!.pages;
  }
}

class TransactionNotifier extends Notifier<TransactionState> {
  final TransactionRepository _transactionRepository = TransactionRepository();

  @override
  TransactionState build() {
    return TransactionState();
  }

  Future<void> fetchTransactions({bool loadMore = false}) async {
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

      final page = loadMore ? (state.pagination?.page ?? 0) + 1 : 1;
      final response = await _transactionRepository.getTransactions(
        token,
        page: page,
        limit: 20,
      );

      if (response['success'] == true) {
        final transactionsData = response['data'] as List;
        final paginationData = response['pagination'] as Map<String, dynamic>;

        final transactions = transactionsData
            .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
            .toList();

        final pagination = TransactionPagination.fromJson(paginationData);

        if (loadMore) {
          state = state.copyWith(
            transactions: [...state.transactions, ...transactions],
            pagination: pagination,
            isLoadingMore: false,
            error: null,
          );
        } else {
          state = state.copyWith(
            transactions: transactions,
            pagination: pagination,
            isLoading: false,
            error: null,
          );
        }
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch transactions');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch transactions';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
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
    fetchTransactions(loadMore: false);
  }
}

final transactionProvider = NotifierProvider<TransactionNotifier, TransactionState>(() {
  return TransactionNotifier();
});
