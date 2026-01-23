class WalletModel {
  final String address;
  final double mainBalance;
  final WalletBalances balances;
  final String createdAt;

  WalletModel({
    required this.address,
    required this.mainBalance,
    required this.balances,
    required this.createdAt,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    final mainBalanceValue = json['mainBalance'];
    double mainBalance = 0.0;
    if (mainBalanceValue != null) {
      if (mainBalanceValue is double) {
        mainBalance = mainBalanceValue;
      } else if (mainBalanceValue is int) {
        mainBalance = mainBalanceValue.toDouble();
      } else {
        mainBalance = double.tryParse(mainBalanceValue.toString()) ?? 0.0;
      }
    }
    
    return WalletModel(
      address: json['address'] ?? '',
      mainBalance: mainBalance,
      balances: WalletBalances.fromJson(json['balances'] ?? {}),
      createdAt: json['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'mainBalance': mainBalance,
      'balances': balances.toJson(),
      'createdAt': createdAt,
    };
  }
}

class WalletBalances {
  final String bnb;
  final String usdt;
  final String usdtDatabase;

  WalletBalances({
    required this.bnb,
    required this.usdt,
    required this.usdtDatabase,
  });

  factory WalletBalances.fromJson(Map<String, dynamic> json) {
    return WalletBalances(
      bnb: json['bnb']?.toString() ?? '0.00',
      usdt: json['usdt']?.toString() ?? '0.00',
      usdtDatabase: json['usdtDatabase']?.toString() ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bnb': bnb,
      'usdt': usdt,
      'usdtDatabase': usdtDatabase,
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
