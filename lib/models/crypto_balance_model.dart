import 'package:blonix/models/wallet_model.dart';

/// Response from `GET /crypto/balance`
class CryptoBalanceData {
  final double mainBalance;
  final double balance;
  final Map<String, NetworkBalanceEntry> networks;

  CryptoBalanceData({
    required this.mainBalance,
    required this.balance,
    required this.networks,
  });

  factory CryptoBalanceData.fromJson(Map<String, dynamic> json) {
    final networksRaw = json['networks'];
    final Map<String, NetworkBalanceEntry> networks = {};
    if (networksRaw is Map) {
      for (final e in networksRaw.entries) {
        final key = e.key.toString().toLowerCase();
        final v = e.value;
        if (v is Map<String, dynamic>) {
          networks[key] = NetworkBalanceEntry.fromJson(v);
        } else if (v is Map) {
          networks[key] = NetworkBalanceEntry.fromJson(
            Map<String, dynamic>.from(v),
          );
        }
      }
    }
    return CryptoBalanceData(
      mainBalance: _parseDouble(json['mainBalance']),
      balance: _parseDouble(json['balance']),
      networks: networks,
    );
  }

  static double _parseDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0.0;
  }

  /// Build legacy [WalletModel] for BSC (default deposit / from-address flows).
  WalletModel? buildBscWalletModel() {
    final bsc = networks['bsc'];
    if (bsc == null) return null;
    return WalletModel(
      address: bsc.address,
      mainBalance: mainBalance,
      balances: WalletBalances(
        bnb: bsc.native,
        usdt: bsc.usdt,
        usdtDatabase: '0',
      ),
      createdAt: '',
    );
  }

  /// TRON row for dashboard / deposit; amount uses USDT on TRON.
  WalletModel? buildTronWalletModel() {
    final tron = networks['tron'];
    if (tron == null || !tron.active) return null;
    final usdtAmount = double.tryParse(tron.usdt) ?? 0.0;
    return WalletModel(
      address: tron.address,
      mainBalance: usdtAmount,
      balances: WalletBalances(
        bnb: tron.native,
        usdt: tron.usdt,
        usdtDatabase: '0',
      ),
      createdAt: '',
    );
  }
}

class NetworkBalanceEntry {
  final bool active;
  final String address;
  /// USDT (or app) balance for this chain from the backend DB.
  final double dbBalance;
  final String native;
  final String usdt;
  final bool error;

  NetworkBalanceEntry({
    required this.active,
    required this.address,
    required this.dbBalance,
    required this.native,
    required this.usdt,
    required this.error,
  });

  factory NetworkBalanceEntry.fromJson(Map<String, dynamic> json) {
    return NetworkBalanceEntry(
      active: json['active'] == true,
      address: json['address']?.toString() ?? '',
      dbBalance: CryptoBalanceData._parseDouble(json['dbBalance']),
      native: json['native']?.toString() ?? '0',
      usdt: json['usdt']?.toString() ?? '0',
      error: json['error'] == true,
    );
  }
}
