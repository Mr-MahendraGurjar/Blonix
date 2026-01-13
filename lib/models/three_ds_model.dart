class ThreeDSModel {
  final String type;
  final String title;
  final String message;
  final String authId;
  final String cardId;
  final String transactionAmount;
  final String transactionCurrency;
  final String cardPan;
  final String merchantName;
  final String expiresAt;
  final int expiresInSeconds;
  final String createdAt;
  final String actionRequired;

  ThreeDSModel({
    required this.type,
    required this.title,
    required this.message,
    required this.authId,
    required this.cardId,
    required this.transactionAmount,
    required this.transactionCurrency,
    required this.cardPan,
    required this.merchantName,
    required this.expiresAt,
    required this.expiresInSeconds,
    required this.createdAt,
    required this.actionRequired,
  });

  factory ThreeDSModel.fromJson(Map<String, dynamic> json) {
    return ThreeDSModel(
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      authId: json['authId'] ?? '',
      cardId: json['cardId'] ?? '',
      transactionAmount: json['transactionAmount']?.toString() ?? '0',
      transactionCurrency: json['transactionCurrency'] ?? '',
      cardPan: json['cardPan'] ?? '',
      merchantName: json['merchantName'] ?? '',
      expiresAt: json['expiresAt'] ?? '',
      expiresInSeconds: json['expiresInSeconds'] ?? 0,
      createdAt: json['createdAt'] ?? '',
      actionRequired: json['actionRequired'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'title': title,
      'message': message,
      'authId': authId,
      'cardId': cardId,
      'transactionAmount': transactionAmount,
      'transactionCurrency': transactionCurrency,
      'cardPan': cardPan,
      'merchantName': merchantName,
      'expiresAt': expiresAt,
      'expiresInSeconds': expiresInSeconds,
      'createdAt': createdAt,
      'actionRequired': actionRequired,
    };
  }

  ThreeDSModel copyWith({
    String? type,
    String? title,
    String? message,
    String? authId,
    String? cardId,
    String? transactionAmount,
    String? transactionCurrency,
    String? cardPan,
    String? merchantName,
    String? expiresAt,
    int? expiresInSeconds,
    String? createdAt,
    String? actionRequired,
  }) {
    return ThreeDSModel(
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      authId: authId ?? this.authId,
      cardId: cardId ?? this.cardId,
      transactionAmount: transactionAmount ?? this.transactionAmount,
      transactionCurrency: transactionCurrency ?? this.transactionCurrency,
      cardPan: cardPan ?? this.cardPan,
      merchantName: merchantName ?? this.merchantName,
      expiresAt: expiresAt ?? this.expiresAt,
      expiresInSeconds: expiresInSeconds ?? this.expiresInSeconds,
      createdAt: createdAt ?? this.createdAt,
      actionRequired: actionRequired ?? this.actionRequired,
    );
  }
}
