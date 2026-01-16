import 'package:blonix/data/repository/exchange_rate_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExchangeRateState {
  final double usdtToUsd;
  final double usdcToUsd;
  final bool isLoading;
  final String? error;
  final DateTime? lastUpdated;

  ExchangeRateState({
    this.usdtToUsd = 1.0,
    this.usdcToUsd = 1.0,
    this.isLoading = false,
    this.error,
    this.lastUpdated,
  });

  ExchangeRateState copyWith({
    double? usdtToUsd,
    double? usdcToUsd,
    bool? isLoading,
    String? error,
    DateTime? lastUpdated,
  }) {
    return ExchangeRateState(
      usdtToUsd: usdtToUsd ?? this.usdtToUsd,
      usdcToUsd: usdcToUsd ?? this.usdcToUsd,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class ExchangeRateNotifier extends Notifier<ExchangeRateState> {
  final ExchangeRateRepository _repository = ExchangeRateRepository();

  @override
  ExchangeRateState build() {
    // Fetch rates on initialization, but defer until after build completes
    Future.microtask(() => fetchRates());
    return ExchangeRateState();
  }

  Future<void> fetchRates() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      // Fetch both rates in parallel
      final results = await Future.wait([
        _repository.getUsdtToUsdRate(),
        _repository.getUsdcToUsdRate(),
      ]);

      state = state.copyWith(
        usdtToUsd: results[0],
        usdcToUsd: results[1],
        isLoading: false,
        error: null,
        lastUpdated: DateTime.now(),
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void refresh() {
    fetchRates();
  }
}

final exchangeRateProvider =
    NotifierProvider<ExchangeRateNotifier, ExchangeRateState>(() {
  return ExchangeRateNotifier();
});
