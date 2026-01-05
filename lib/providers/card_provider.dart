import 'package:blonix/data/repository/card_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final cardListProvider = FutureProvider.autoDispose<List<dynamic>>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  if (token == null) {
    return [];
  }

  try {
    final repository = CardRepository();
    final response = await repository.getCardList(token: token);
    // Logic from previous CardRoot
    // response.data['data']['data']['list']
    final data = response.data['data'];
    return data['list'] ?? [];
  } catch (e) {
    // If error, return empty list or rethrow?
    // Rethrow to let UI handle error state if needed, or return empty list to show "Choose Card"
    // Usually better to return empty list if fetch fails or handle explicitly.
    // For now, let's rethrow to see errors in debug if any, or follow existing pattern.
    // Existing pattern was catch -> empty list implicitly (since _cardList was empty init).
    // Let's return empty list on error to fallback to ChooseCard safely.
    return [];
  }
});

final cardPinProvider = FutureProvider.family.autoDispose<String, String>((
  ref,
  cardId,
) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  if (token == null) {
    throw Exception("Authentication token missing");
  }

  final repository = CardRepository();
  final response = await repository.getCardPin(token: token, cardId: cardId);

  // Extract PIN from response: data -> data -> cardPin
  final pin = response['data']?['data']?['cardPin'];

  if (pin == null) {
    throw Exception("Failed to retrieve PIN");
  }

  return pin.toString();
});

class CardSelectionNotifier extends Notifier<String?> {
  @override
  String? build() {
    return null;
  }

  void selectCard(String? cardId) {
    state = cardId;
  }
}

final cardIdToSelectProvider = NotifierProvider<CardSelectionNotifier, String?>(
  () {
    return CardSelectionNotifier();
  },
);

// Transaction History State
class TransactionHistoryState {
  final List<dynamic> transactions;
  final bool isLoading;
  final bool hasMore;
  final int currentPage;
  final int total;
  final String? error;

  TransactionHistoryState({
    this.transactions = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.currentPage = 1,
    this.total = 0,
    this.error,
  });

  TransactionHistoryState copyWith({
    List<dynamic>? transactions,
    bool? isLoading,
    bool? hasMore,
    int? currentPage,
    int? total,
    String? error,
  }) {
    return TransactionHistoryState(
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      total: total ?? this.total,
      error: error,
    );
  }
}

// Transaction History Notifier
class TransactionHistoryNotifier extends Notifier<TransactionHistoryState> {
  final CardRepository _repository = CardRepository();
  String? _currentCardId;
  static const int _limit = 10;

  @override
  TransactionHistoryState build() {
    return TransactionHistoryState();
  }

  Future<void> loadTransactions(String cardId, {bool refresh = false}) async {
    if (_currentCardId != cardId) {
      // Different card, reset everything
      _currentCardId = cardId;
      state = TransactionHistoryState();
    }

    if (refresh) {
      state = TransactionHistoryState();
    }

    if (state.isLoading) return;
    if (!refresh && !state.hasMore) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Authentication token not found',
        );
        return;
      }

      final page = refresh ? 1 : state.currentPage;
      final response = await _repository.getTransactionHistory(
        token: token,
        cardId: cardId,
        page: page,
        limit: _limit,
      );

      final data = response['data']['data'];
      final List<dynamic> newTransactions = data['list'] ?? [];
      final int total = data['total'] ?? 0;

      final List<dynamic> updatedTransactions = refresh
          ? newTransactions
          : [...state.transactions, ...newTransactions];

      state = state.copyWith(
        transactions: updatedTransactions,
        isLoading: false,
        hasMore: updatedTransactions.length < total,
        currentPage: page + 1,
        total: total,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void reset() {
    _currentCardId = null;
    state = TransactionHistoryState();
  }
}

final transactionHistoryProvider =
    NotifierProvider<TransactionHistoryNotifier, TransactionHistoryState>(
      () => TransactionHistoryNotifier(),
    );
