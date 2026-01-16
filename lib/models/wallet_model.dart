class WalletModel {
  final String address;
  final WalletBalances balances;
  final String createdAt;

  WalletModel({
    required this.address,
    required this.balances,
    required this.createdAt,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      address: json['address'] ?? '',
      balances: WalletBalances.fromJson(json['balances'] ?? {}),
      createdAt: json['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'balances': balances.toJson(),
      'createdAt': createdAt,
    };
  }
}

class WalletBalances {
  final String bnb;
  final String usdt;

  WalletBalances({
    required this.bnb,
    required this.usdt,
  });

  factory WalletBalances.fromJson(Map<String, dynamic> json) {
    return WalletBalances(
      bnb: json['bnb']?.toString() ?? '0.00',
      usdt: json['usdt']?.toString() ?? '0.00',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bnb': bnb,
      'usdt': usdt,
    };
  }

  // Helper to format USDT/USDC value
  String get formattedUsdt {
    final value = double.tryParse(usdt) ?? 0.0;
    return value.toStringAsFixed(2);
  }

  // Helper to format BNB value
  String get formattedBnb {
    final value = double.tryParse(bnb) ?? 0.0;
    return value.toStringAsFixed(4);
  }
}
