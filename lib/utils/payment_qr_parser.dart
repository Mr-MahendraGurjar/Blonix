class PaymentQrData {
  const PaymentQrData({required this.email, this.amount, this.currency});

  final String email;
  final String? amount;
  final String? currency;
}

final RegExp _emailRegExp = RegExp(
  r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
  caseSensitive: false,
);

final RegExp _currencyRegExp = RegExp(r'^[A-Z0-9]{2,10}$');

bool isValidPaymentEmail(String email) {
  return _emailRegExp.hasMatch(email.trim());
}

PaymentQrData? parsePaymentQrData(String rawValue) {
  final trimmed = rawValue.trim();
  if (trimmed.isEmpty) return null;

  if (isValidPaymentEmail(trimmed)) {
    return PaymentQrData(email: trimmed);
  }

  Uri uri;
  try {
    uri = Uri.parse(trimmed);
  } catch (_) {
    return null;
  }

  if (uri.scheme.toLowerCase() != 'blonix' || uri.host.toLowerCase() != 'pay') {
    return null;
  }

  final email = uri.queryParameters['email']?.trim() ?? '';
  if (!isValidPaymentEmail(email)) return null;

  final amount = _normalizeAmount(uri.queryParameters['amount']);
  if (uri.queryParameters.containsKey('amount') && amount == null) {
    return null;
  }

  final currency = _normalizeCurrency(uri.queryParameters['currency']);
  if (uri.queryParameters.containsKey('currency') && currency == null) {
    return null;
  }

  return PaymentQrData(email: email, amount: amount, currency: currency);
}

String buildPaymentQrData({
  required String email,
  String? amount,
  String? currency,
}) {
  final queryParameters = <String, String>{'email': email.trim()};

  final normalizedAmount = _normalizeAmount(amount);
  if (normalizedAmount != null) {
    queryParameters['amount'] = normalizedAmount;
    final normalizedCurrency = _normalizeCurrency(currency) ?? 'USDT';
    queryParameters['currency'] = normalizedCurrency;
  }

  return Uri(
    scheme: 'blonix',
    host: 'pay',
    queryParameters: queryParameters,
  ).toString();
}

String? _normalizeAmount(String? amount) {
  final trimmed = amount?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;

  final value = double.tryParse(trimmed);
  if (value == null || value <= 0) return null;

  return trimmed;
}

String? _normalizeCurrency(String? currency) {
  final trimmed = currency?.trim().toUpperCase();
  if (trimmed == null || trimmed.isEmpty) return null;
  if (!_currencyRegExp.hasMatch(trimmed)) return null;
  return trimmed;
}
