import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/models/crypto_balance_model.dart';
import 'package:blonix/models/wallet_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WalletState {
  final WalletModel? wallet;
  final WalletModel? tronWallet;
  /// Per-chain withdrawable balance from `GET /crypto/balance` → `networks.*.dbBalance`.
  final double bscDbBalance;
  final double tronDbBalance;
  final bool isLoading;
  final String? error;

  WalletState({
    this.wallet,
    this.tronWallet,
    this.bscDbBalance = 0,
    this.tronDbBalance = 0,
    this.isLoading = false,
    this.error,
  });

  WalletState copyWith({
    WalletModel? wallet,
    WalletModel? tronWallet,
    double? bscDbBalance,
    double? tronDbBalance,
    bool? isLoading,
    String? error,
  }) {
    return WalletState(
      wallet: wallet ?? this.wallet,
      tronWallet: tronWallet ?? this.tronWallet,
      bscDbBalance: bscDbBalance ?? this.bscDbBalance,
      tronDbBalance: tronDbBalance ?? this.tronDbBalance,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  // Helper getters for easy access (backed by GET /crypto/balance)
  String get usdtBalance => wallet?.balances.formattedUsdt ?? '0.00';
  String get bnbBalance => wallet?.balances.formattedBnb ?? '0.0000';
  String get walletAddress => wallet?.address ?? '';
  String get tronWalletAddress => tronWallet?.address ?? '';
  String get mainBalance {
    final balance = wallet?.mainBalance ?? 0.0;
    return balance.toStringAsFixed(2);
  }
  String get tronMainBalance {
    final balance = tronWallet?.mainBalance ?? 0.0;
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

      final response = await _walletRepository.getCryptoBalance(token);

      if (response['success'] == true) {
        final dataMap = response['data'] as Map<String, dynamic>?;
        if (dataMap == null) {
          throw Exception('Invalid balance response');
        }
        final data = CryptoBalanceData.fromJson(dataMap);
        final bscDb = data.networks['bsc']?.dbBalance ?? 0.0;
        final tronDb = data.networks['tron']?.dbBalance ?? 0.0;
        final wallet = data.buildBscWalletModel() ??
            WalletModel(
              address: '',
              mainBalance: data.mainBalance,
              balances: WalletBalances(
                bnb: '0',
                usdt: '0',
                usdtDatabase: '0',
              ),
              createdAt: '',
            );
        final tronWallet = data.buildTronWalletModel() ??
            WalletModel(
              address: '',
              mainBalance: 0,
              balances: WalletBalances(
                bnb: '0',
                usdt: '0',
                usdtDatabase: '0',
              ),
              createdAt: '',
            );

        state = state.copyWith(
          wallet: wallet,
          tronWallet: tronWallet,
          bscDbBalance: bscDb,
          tronDbBalance: tronDb,
          isLoading: false,
          error: null,
        );
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch balance');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch balance';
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
