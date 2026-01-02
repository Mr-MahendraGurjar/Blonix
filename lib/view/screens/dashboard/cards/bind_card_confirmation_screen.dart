import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BindCardConfirmationScreen extends ConsumerStatefulWidget {
  final String activeCode;
  final String cardNumber;
  final Map<String, dynamic> billingData;

  const BindCardConfirmationScreen({
    super.key,
    required this.activeCode,
    required this.cardNumber,
    required this.billingData,
  });

  @override
  ConsumerState<BindCardConfirmationScreen> createState() =>
      _BindCardConfirmationScreenState();
}

class _BindCardConfirmationScreenState
    extends ConsumerState<BindCardConfirmationScreen> {
  final CardRepository _cardRepository = CardRepository();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const MyText(
          text: "Confirm Bind Card",
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Details Section
                  _buildSectionTitle("Card Details"),
                  const SizedBox(height: 16),
                  _buildDetailRow("Activation Code", widget.activeCode),
                  const SizedBox(height: 12),
                  _buildDetailRow("Card Number", _maskCardNumber(widget.cardNumber)),
                  const SizedBox(height: 24),

                  // Billing Address Section
                  _buildSectionTitle("Billing Address"),
                  const SizedBox(height: 16),
                  _buildDetailRow("Address", widget.billingData['address'] ?? ''),
                  const SizedBox(height: 12),
                  _buildDetailRow("City", widget.billingData['city'] ?? ''),
                  const SizedBox(height: 12),
                  _buildDetailRow("Postal Code", widget.billingData['postCode'] ?? ''),
                  const SizedBox(height: 12),
                  _buildDetailRow("Country", widget.billingData['countryArea'] ?? ''),
                  const SizedBox(height: 24),

                  // Contact Information Section
                  _buildSectionTitle("Contact Information"),
                  const SizedBox(height: 16),
                  _buildDetailRow("Email", widget.billingData['email'] ?? ''),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Phone",
                    "+${widget.billingData['dialCode']} ${widget.billingData['phoneNumber']}",
                  ),
                  const SizedBox(height: 30),

                  // Warning Message
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kAppRedColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: kAppRedColor.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: kAppRedColor,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: MyText(
                            text:
                                "Please verify all information is correct. After successfully binding the card, your information will be linked to this card.",
                            size: 12,
                            color: Colors.white70,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bind Card Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: MyButton.filled(
              buttonText: "Bind Card",
              isLoading: _isLoading,
              onTap: _bindCard,
              backgroundColor: kAppSecondaryColor,
              textColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return MyText(
      text: title,
      size: 16,
      weight: FontWeight.w600,
      color: Colors.white,
      fontFamily: "SFPRODISPLAY",
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: MyText(
            text: label,
            size: 14,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ),
        Expanded(
          flex: 3,
          child: MyText(
            text: value,
            size: 14,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),
        ),
      ],
    );
  }

  String _maskCardNumber(String cardNumber) {
    if (cardNumber.length < 4) return cardNumber;
    final last4 = cardNumber.substring(cardNumber.length - 4);
    return "**** **** **** $last4";
  }

  Future<void> _bindCard() async {
    setState(() => _isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception("Authentication token missing");
      }

      final response = await _cardRepository.bindCard(
        token: token,
        activeCode: widget.activeCode,
        cardNumber: widget.cardNumber,
        address: widget.billingData['address'] ?? '',
        countryArea: widget.billingData['countryArea'] ?? '',
        city: widget.billingData['city'] ?? '',
        postCode: widget.billingData['postCode'] ?? '',
        dialCode: widget.billingData['dialCode'].toString(),
        phoneNumber: widget.billingData['phoneNumber'].toString(),
        email: widget.billingData['email'].toString(),
      );

      if (mounted) {
        // Refresh card list
        ref.invalidate(cardListProvider);

        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? "Card bound successfully!",
        );

        // Navigate back to cards screen
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      if (mounted) {
        String message = "Failed to bind card";
        if (e is DioException) {
          message = e.response?.data?['message'] ?? message;
        } else {
          message = e.toString().replaceAll('Exception: ', '');
        }

        CustomSnackBar.showError(context, message: message);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}

