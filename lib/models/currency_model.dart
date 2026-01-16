class CurrencyModel {
  final String currencyCode;
  final String currencySymbol;
  final String balance;
  final String usdValue;
  final String icon;
  final bool comingSoon;

  CurrencyModel({
    required this.currencyCode,
    required this.currencySymbol,
    required this.balance,
    required this.usdValue,
    required this.icon,
    this.comingSoon = false,
  });
}
