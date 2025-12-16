import 'package:blonix/data/network/api_service.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CardDetailScreen extends ConsumerStatefulWidget {
  final String cardId;
  final Map<String, dynamic>? initialCardData;

  const CardDetailScreen({
    super.key,
    required this.cardId,
    this.initialCardData,
  });

  @override
  ConsumerState<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends ConsumerState<CardDetailScreen> {
  bool _isLoading = true;
  Map<String, dynamic>? _cardDetails;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchCardDetails();
  }

  Future<void> _fetchCardDetails() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tokenToUse = prefs.getString('token');

      // Also get the user name if possible for the UI, though API might not provide it
      // final userString = prefs.getString('user');

      final apiService = ApiService();

      if (tokenToUse != null) {
        final response = await apiService.getCardDetail(
          tokenToUse,
          widget.cardId,
        );
        if (mounted) {
          setState(() {
            _cardDetails = response['data']['data'];
            _isLoading = false;
          });
        }
      } else {
        // Handle missing token/auth
        if (mounted) {
          setState(() {
            _error = "User not authenticated";
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: MyText(
          text: "Tevau",
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(
              child: Lottie.asset(Assets.lottieLoadingAnimation, height: 100),
            )
          : _error != null
          ? Center(
              child: MyText(
                text: _error!,
                color: Colors.red,
                fontFamily: "SFPRODISPLAY",
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Card Display
                  Container(
                    height: 220,
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E), // Dark container
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: 40,
                              width: 50,
                              decoration: const BoxDecoration(),
                              child: const Icon(
                                Icons.nfc,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                            const Spacer(),
                            // Card Number
                            MyText(
                              text:
                                  _cardDetails?['cardNumber'] ??
                                  "**** **** **** ****",
                              size: 16, // Adjusted size to fit
                              weight: FontWeight.w600,
                              color: Colors.white,
                              fontFamily: "SFPRODISPLAY",
                              letterSpacing: 1.2,
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () {
                                final cardNumber = _cardDetails?['cardNumber'];
                                if (cardNumber != null &&
                                    cardNumber.isNotEmpty) {
                                  Clipboard.setData(
                                    ClipboardData(text: cardNumber),
                                  );
                                  CustomSnackBar.showSuccess(
                                    context,
                                    message: "Card number copied to clipboard",
                                  );
                                }
                              },
                              child: const Icon(
                                Icons.copy,
                                color: Colors.white54,
                                size: 20,
                              ),
                            ),
                          ],
                        ),

                        Align(
                          alignment: Alignment.bottomRight,
                          child: MyText(
                            text: "VISA",
                            size: 24,
                            weight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "SFPRODISPLAY",
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Details List
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E), // Dark container
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        _buildDetailRow(t.card_detail.expiry_date, "12/25"),
                        const SizedBox(height: 24),
                        _buildDetailRow(
                          t.card_detail.card_holder,
                          "${_cardDetails?['billingAddress']?['address'] ?? 'User'}",
                        ),
                        const SizedBox(height: 24),
                        _buildDetailRow(t.card_detail.cvv_code, "***"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(
          text: label,
          size: 14,
          color: Colors.grey, // Grey label
          fontFamily: "SFPRODISPLAY",
        ),
        MyText(
          text: value,
          size: 16,
          weight: FontWeight.w600,
          color: const Color(0xFF00CFA2), // Green value kept
          fontFamily: "SFPRODISPLAY",
        ),
      ],
    );
  }
}
