import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/models/wallet_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WalletState {
  final WalletModel? wallet;
  final bool isLoading;
  final String? error;

  WalletState({
    this.wallet,
    this.isLoading = false,
    this.error,
  });

  WalletState copyWith({
    WalletModel? wallet,
    bool? isLoading,
    String? error,
  }) {
    return WalletState(
      wallet: wallet ?? this.wallet,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  // Helper getters for easy access
  String get usdtBalance => wallet?.balances.formattedUsdt ?? '0.00';
  String get bnbBalance => wallet?.balances.formattedBnb ?? '0.0000';
  String get walletAddress => wallet?.address ?? '';
  String get mainBalance {
    final balance = wallet?.mainBalance ?? 0.0;
    return balance.toStringAsFixed(2);
  }
}

class WalletNotifier extends Notifier<WalletState> {
  final WalletRepository _walletRepository = WalletRepository();

  @override
  WalletState build() {
    return WalletState();
  }

  Future<void> fetchWallet() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      
      if (token == null || token.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          error: 'User not authenticated',
        );
        return;
      }

      state = state.copyWith(isLoading: true, error: null);

      final response = await _walletRepository.getWallet(token);

      if (response['success'] == true) {
        final walletData = response['data'] as Map<String, dynamic>;
        final wallet = WalletModel.fromJson(walletData);

        state = state.copyWith(
          wallet: wallet,
          isLoading: false,
          error: null,
        );
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch wallet');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch wallet';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );
    }
  }

  void refresh() {
    fetchWallet();
  }
}

final walletProvider = NotifierProvider<WalletNotifier, WalletState>(() {
  return WalletNotifier();
});
