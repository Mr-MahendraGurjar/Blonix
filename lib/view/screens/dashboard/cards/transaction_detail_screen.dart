import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionDetailScreen extends StatefulWidget {
  final String orderId;
  final Map<String, dynamic> transaction;

  const TransactionDetailScreen({
    super.key,
    required this.orderId,
    required this.transaction,
  });

  @override
  State<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState extends State<TransactionDetailScreen> {
  final ApiService _apiService = ApiService();
  bool _isLoading = true;
  Map<String, dynamic>? _transactionDetail;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadTransactionDetail();
  }

  Future<void> _loadTransactionDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        setState(() {
          _errorMessage = 'Session expired';
          _isLoading = false;
        });
        return;
      }

      final response = await _apiService.getBillDetail(token, widget.orderId);

      if (response['status'] == 'success') {
        setState(() {
          _transactionDetail = response['data']['data'];
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = response['message'] ?? 'Failed to load details';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : _errorMessage != null
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MyText(
                                text: _errorMessage!,
                                size: 14,
                                color: Colors.red,
                                fontFamily: "SFPRODISPLAY",
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: _loadTransactionDetail,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: kAppPrimaryColor,
                                ),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        )
                      : _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            ),
          ),
          const Expanded(
            child: Center(
              child: MyText(
                text: "Transaction Details",
                size: 20,
                weight: FontWeight.w600,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_transactionDetail == null) {
      return const Center(
        child: MyText(
          text: "No transaction details available",
          size: 14,
          color: Colors.grey,
          fontFamily: "SFPRODISPLAY",
        ),
      );
    }

    final detail = _transactionDetail!;
    final merchantName = detail['merchantName'] ?? 'Unknown';
    final merchantCity = detail['merchantCity'] ?? '';
    final merchantCountry = detail['merchantCountry'] ?? '';
    final customerPrincipal = detail['customerPrincipal'] ?? 0;
    final principalCurrency = detail['principalCurrency'] ?? 'USD';
    final status = detail['status'] ?? 0;
    final refund = detail['refund'] ?? 0;
    final createTime = detail['createTime'] ?? '';
    final cardId = detail['cardId'] ?? '';
    final orderId = detail['orderId'] ?? '';
    final mccCode = detail['mccCode'] ?? '';
    final eventType = detail['eventType'] ?? '';

    // Calculate if it's a successful transaction
    final isSuccess = status == 2 && (refund == null || refund == 0);
    final isFailed = status >= 3 || (status == 2 && refund != null && refund > 0);

    // Format amount
    final amount = customerPrincipal.toStringAsFixed(2);
    final formattedAmount = isSuccess ? "-$amount" : amount;

    // Format date
    String formattedDate = createTime;
    String formattedTime = '';
    if (createTime.isNotEmpty) {
      try {
        final date = DateTime.parse(createTime.replaceAll(' ', 'T'));
        formattedDate = "${date.year}-${_padZero(date.month)}-${_padZero(date.day)}";
        formattedTime = "${_padZero(date.hour)}:${_padZero(date.minute)}:${_padZero(date.second)}";
      } catch (e) {
        formattedDate = createTime;
      }
    }

    // Get last 4 digits of card
    final cardNumber = cardId.length >= 4 ? "*** ${cardId.substring(cardId.length - 4)}" : cardId;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          // Profile/Icon Section
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: kAppPrimaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: MyText(
                text: merchantName.isNotEmpty ? merchantName[0].toUpperCase() : 'T',
                size: 32,
                weight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Merchant Name
          MyText(
            text: merchantName,
            size: 24,
            weight: FontWeight.w600,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),
          const SizedBox(height: 8),

          // Amount
          MyText(
            text: "$principalCurrency $formattedAmount",
            size: 20,
            weight: FontWeight.w600,
            color: isSuccess
                ? const Color(0xFFE74C3C)
                : isFailed
                    ? const Color(0xFF888888)
                    : const Color(0xFFFFA500),
            fontFamily: "SFPRODISPLAY",
          ),
          const SizedBox(height: 8),

          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyText(
                  text: _getStatusText(status, eventType, refund),
                  size: 12,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.info_outline,
                  size: 14,
                  color: Colors.white,
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Payment Account Section
          _buildSection(
            title: "Payment Account",
            children: [
              _buildDetailRow("Amount", "$customerPrincipal $principalCurrency"),
            ],
          ),

          const SizedBox(height: 24),

          // Payment Method Section
          _buildSection(
            title: "Payment Method",
            children: [
              Row(
                children: [
                  Icon(Icons.credit_card, color: Colors.grey, size: 20),
                  const SizedBox(width: 8),
                  MyText(
                    text: "Credit Account",
                    size: 14,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  const Spacer(),
                  MyText(
                    text: "$customerPrincipal $principalCurrency",
                    size: 14,
                    weight: FontWeight.w600,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Transaction Details Section
          _buildSection(
            title: "Transaction Details",
            children: [
              _buildDetailRow("Date", "$formattedDate $formattedTime"),
              const SizedBox(height: 12),
              _buildDetailRow("Card Number", cardNumber),
              const SizedBox(height: 12),
              _buildDetailRow("MCC", mccCode),
              const SizedBox(height: 12),
              _buildDetailRow("Eating Place", "$merchantCity${merchantCity.isNotEmpty ? ', ' : ''}$merchantCountry"),
              const SizedBox(height: 12),
              _buildDetailRow("Type", eventType),
              const SizedBox(height: 12),
              _buildDetailRow("Channel", "POS"),
              const SizedBox(height: 12),
              _buildDetailRow("Merchant Country", merchantCountry),
              const SizedBox(height: 12),
              _buildDetailRow(
                "Transaction ID",
                orderId,
                isCopyable: true,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Sub-transactions (Detail array)
          if (detail['detail'] != null && (detail['detail'] as List).isNotEmpty) ...[
            _buildSection(
              title: "Transaction Events",
              children: [
                ...(detail['detail'] as List).map((subTransaction) {
                  return _buildSubTransactionItem(subTransaction);
                }).toList(),
              ],
            ),
            const SizedBox(height: 24),
          ],

          // Note Section
          _buildSection(
            title: "Note",
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C1C1E),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: MyText(
                  text: eventType,
                  size: 14,
                  color: Colors.grey,
                  fontFamily: "SFPRODISPLAY",
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Share Button
          GestureDetector(
            onTap: _shareTransactionDetails,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.share, color: Colors.black, size: 20),
                  const SizedBox(width: 8),
                  MyText(
                    text: "Share Transaction Details",
                    size: 16,
                    weight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: title,
          size: 16,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1E),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isCopyable = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: label,
          size: 14,
          color: Colors.grey,
          fontFamily: "SFPRODISPLAY",
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: MyText(
                  text: value,
                  size: 14,
                  weight: FontWeight.w500,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                  textAlign: TextAlign.right,
                ),
              ),
              if (isCopyable) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Copied to clipboard'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.copy,
                    size: 16,
                    color: Colors.grey,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubTransactionItem(Map<String, dynamic> subTransaction) {
    final eventType = subTransaction['eventType'] ?? '';
    final principal = subTransaction['principal'] ?? 0;
    final refund = subTransaction['refund'] ?? 0;
    final reversal = subTransaction['reversal'] ?? 0;
    final remark = subTransaction['remark'] ?? '';
    final createTime = subTransaction['createTime'] ?? '';

    String formattedTime = createTime;
    if (createTime.isNotEmpty) {
      try {
        final date = DateTime.parse(createTime.replaceAll(' ', 'T'));
        formattedTime = "${_padZero(date.hour)}:${_padZero(date.minute)}:${_padZero(date.second)}";
      } catch (e) {
        formattedTime = createTime;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: MyText(
                  text: eventType,
                  size: 14,
                  weight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),
              ),
              MyText(
                text: formattedTime,
                size: 12,
                color: Colors.grey,
                fontFamily: "SFPRODISPLAY",
              ),
            ],
          ),
          const SizedBox(height: 4),
          MyText(
            text: remark,
            size: 12,
            color: Colors.grey,
            fontFamily: "SFPRODISPLAY",
          ),
          const SizedBox(height: 4),
          if (principal > 0)
            MyText(
              text: "Principal: $principal",
              size: 12,
              color: Colors.grey,
              fontFamily: "SFPRODISPLAY",
            ),
          if (reversal > 0)
            MyText(
              text: "Reversal: $reversal",
              size: 12,
              color: Colors.grey,
              fontFamily: "SFPRODISPLAY",
            ),
          if (refund > 0)
            MyText(
              text: "Refund: $refund",
              size: 12,
              color: Colors.grey,
              fontFamily: "SFPRODISPLAY",
            ),
          const SizedBox(height: 8),
          Container(
            height: 1,
            color: const Color(0xFF2C2C2E),
          ),
        ],
      ),
    );
  }

  String _padZero(int value) {
    return value.toString().padLeft(2, '0');
  }

  String _getStatusText(int status, String eventType, dynamic refund) {
    if (status == 1) {
      return 'Authorization';
    } else if (status == 2) {
      if (refund != null && refund > 0) {
        return 'Refunded';
      }
      return 'Completed';
    } else if (status == 3) {
      return 'Failed';
    }
    return eventType;
  }

  void _shareTransactionDetails() {
    if (_transactionDetail == null) return;

    final detail = _transactionDetail!;
    final merchantName = detail['merchantName'] ?? 'Unknown';
    final customerPrincipal = detail['customerPrincipal'] ?? 0;
    final principalCurrency = detail['principalCurrency'] ?? 'USD';
    final createTime = detail['createTime'] ?? '';
    final orderId = detail['orderId'] ?? '';

    final shareText = '''
Transaction Details
------------------
Merchant: $merchantName
Amount: $principalCurrency $customerPrincipal
Date: $createTime
Transaction ID: $orderId
''';

    Clipboard.setData(ClipboardData(text: shareText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Transaction details copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

