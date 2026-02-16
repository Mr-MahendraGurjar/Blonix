import 'package:blonix/constant/app_colors.dart';
import 'package:lottie/lottie.dart';
import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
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
        title: MyText(
          text: context.t.bind_card.confirm_title,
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
                  _buildSectionTitle(context.t.bind_card.card_details),
                  const SizedBox(height: 16),
                  _buildDetailRow(
                    context.t.bind_card.activation_code,
                    widget.activeCode,
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    context.t.bind_card.card_number,
                    _maskCardNumber(widget.cardNumber),
                  ),
                  const SizedBox(height: 24),

                  // Billing Address Section
                  _buildSectionTitle(context.t.apply_card.billing_address),
                  const SizedBox(height: 16),
                  _buildDetailRow(
                    context.t.apply_card.address_label,
                    _toDisplayString(widget.billingData['address']),
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    context.t.apply_card.city,
                    _toDisplayString(widget.billingData['city']),
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    context.t.apply_card.postal_code,
                    _toDisplayString(widget.billingData['postCode']),
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Country",
                    _toDisplayString(widget.billingData['countryArea']),
                  ),
                  const SizedBox(height: 24),

                  // Contact Information Section
                  _buildSectionTitle(context.t.bind_card.contact_info),
                  const SizedBox(height: 16),
                  _buildDetailRow(
                    context.t.apply_card.email,
                    _toDisplayString(widget.billingData['email']),
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Phone",
                    "+${_toDisplayString(widget.billingData['dialCode'])} ${_toDisplayString(widget.billingData['phoneNumber'])}",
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
                        Icon(Icons.info_outline, color: kAppRedColor, size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: MyText(
                            text: context.t.bind_card.verify_info,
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
              buttonText: context.t.bind_card.bind_btn,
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

  /// Coerce any value to String for display (avoids type error when API/form stores Map).
  String _toDisplayString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is num) return value.toString();
    if (value is Map) return value['msg']?.toString() ?? value['message']?.toString() ?? value.toString();
    return value.toString();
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
    bool isActivationDialogShowing = false;

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception(context.t.apply_card.auth_token_missing);
      }

      final bindResponse = await _cardRepository.bindCard(
        token: token,
        activeCode: widget.activeCode,
        cardNumber: widget.cardNumber,
        address: _toDisplayString(widget.billingData['address']),
        countryArea: _toDisplayString(widget.billingData['countryArea']),
        city: _toDisplayString(widget.billingData['city']),
        postCode: _toDisplayString(widget.billingData['postCode']),
        dialCode: _toDisplayString(widget.billingData['dialCode']),
        phoneNumber: _toDisplayString(widget.billingData['phoneNumber']),
        email: _toDisplayString(widget.billingData['email']),
      );

      // Extract cardId from nested response: data -> data -> cardId
      final cardId = bindResponse['data']?['data']?['cardId'];

      if (cardId != null && mounted) {
        _showLoadingDialog();
        isActivationDialogShowing = true;

        await _cardRepository.activateCard(
          token: token,
          cardId: cardId.toString(),
          activeCode: widget.activeCode,
        );

        if (mounted) {
          // Close loading dialog
          Navigator.of(context).pop();
          isActivationDialogShowing = false;

          // Refresh card list so the updated list is shown when user lands on cards screen
          ref.invalidate(cardListProvider);
          await ref.read(cardListProvider.future);

          if (!mounted) return;
          CustomSnackBar.showSuccess(
            context,
            message: context.t.bind_card.bound_success,
          );

          // Navigate back to cards screen
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      } else {
        if (mounted) {
          CustomSnackBar.showError(
            context,
            message: context.t.bind_card.failed_card_id,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        if (isActivationDialogShowing) {
          Navigator.of(context).pop();
        }

        String message = context.t.apply_card.something_went_wrong;
        if (e is DioException) {
          final data = e.response?.data;
          if (data != null && data is Map) {
            final topMsgStr = (data['message']?.toString() ?? '').trim();
            if (topMsgStr.isNotEmpty) message = topMsgStr;
          }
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

  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    'assets/lottie/loading_animation.json',
                    width: 150,
                    height: 150,
                  ),
                  const SizedBox(height: 20),
                  MyText(
                    text: context.t.bind_card.dont_go_back,
                    size: 16,
                    weight: FontWeight.w600,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
