class TransactionModel {
  final String type;
  final String asset;
  final String amount;
  final String status;
  final String? txHash;
  final String createdAt;

  TransactionModel({
    required this.type,
    required this.asset,
    required this.amount,
    required this.status,
    this.txHash,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      type: json['type'] ?? '',
      asset: json['asset'] ?? '',
      amount: json['amount']?.toString() ?? '0.0',
      status: json['status'] ?? '',
      txHash: json['txHash'],
      createdAt: json['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'asset': asset,
      'amount': amount,
      'status': status,
      'txHash': txHash,
      'createdAt': createdAt,
    };
  }

  // Helper to check if transaction is a deposit
  bool get isDeposit => type.toLowerCase() == 'deposit';

  // Helper to check if transaction is a withdrawal
  bool get isWithdrawal => type.toLowerCase() == 'withdrawal';

  // Helper to get display amount with sign
  String get displayAmount {
    final sign = isDeposit ? '+' : '-';
    return '$sign \$$amount';
  }
}

class TransactionPagination {
  final int total;
  final int pages;
  final int page;
  final int limit;

  TransactionPagination({
    required this.total,
    required this.pages,
    required this.page,
    required this.limit,
  });

  factory TransactionPagination.fromJson(Map<String, dynamic> json) {
    return TransactionPagination(
      total: json['total'] ?? 0,
      pages: json['pages'] ?? 0,
      page: json['page'] ?? 1,
      limit: json['limit'] ?? 20,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'pages': pages,
      'page': page,
      'limit': limit,
    };
  }
}
