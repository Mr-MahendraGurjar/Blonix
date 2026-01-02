import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:flutter/material.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/my_text_widget.dart';

import 'billing_address_bottom_sheet.dart';
import 'package:blonix/data/repository/card_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'application_success_screen.dart';
import 'application_in_progress_screen.dart';

class CardApplicationOrder extends ConsumerStatefulWidget {
  final bool isVirtual;
  
  const CardApplicationOrder({super.key, this.isVirtual = true});

  @override
  ConsumerState<CardApplicationOrder> createState() =>
      _CardApplicationOrderState();
}

class _CardApplicationOrderState extends ConsumerState<CardApplicationOrder> {
  final TextEditingController promoController = TextEditingController();
  final CardRepository _cardRepository = CardRepository();
  bool isPromoExpanded = false;
  String _billingAddress = "";
  Map<String, dynamic>? _billingDaTa;
  bool _isLoading = false;

  @override
  void dispose() {
    promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(context: context, title: "Card Application Order"),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.imagesPaymentBg),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: 18),

                  // Card Image
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonImageView(
                        height: 170,
                        imagePath: Assets.imagesHorCard,
                      ),
                    ],
                  ),

                  SizedBox(height: 40),

                  // Order Details Section
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            // Type Row
                            _buildDetailRow(
                              label: "Type",
                              value: widget.isVirtual ? "Virtual Card" : "Physical Card",
                              hasAction: false,
                            ),

                            SizedBox(height: 12),

                            // Billing Address Row
                            _buildDetailRow(
                              label: widget.isVirtual ? "Billing Address" : "Postal Address",
                              value: _billingAddress,
                              hasAction: true,
                            ),

                            SizedBox(height: 24),

                            // Subtotal Row
                            _buildDetailRow(
                              label: "Subtotal",
                              value: "10 USD",
                              hasAction: false,
                            ),

                            SizedBox(height: 16),

                            // Promo Code Section
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isPromoExpanded = !isPromoExpanded;
                                });
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  MyText(
                                    text: "Promo Code",
                                    size: 14,
                                    weight: FontWeight.w400,
                                    color: Colors.white.withValues(alpha: 0.7),
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                  Icon(
                                    isPromoExpanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: Colors.white.withValues(alpha: 0.7),
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),

                            // Promo Code Input
                            AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              height: isPromoExpanded ? 70 : 0,
                              child: isPromoExpanded
                                  ? Padding(
                                      padding: const EdgeInsets.only(top: 16),
                                      child: Container(
                                        height: 54,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Colors.white.withValues(
                                              alpha: 0.2,
                                            ),
                                            width: 1,
                                          ),
                                        ),
                                        child: TextField(
                                          controller: promoController,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontFamily: "SFPRODISPLAY",
                                          ),
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Enter promo code",
                                            hintStyle: TextStyle(
                                              color: Colors.white.withValues(
                                                alpha: 0.3,
                                              ),
                                              fontSize: 14,
                                              fontFamily: "SFPRODISPLAY",
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : SizedBox.shrink(),
                            ),

                            SizedBox(height: 24),

                            // Discount Row
                            _buildDetailRow(
                              label: "Discount",
                              value: "-0 USD",
                              hasAction: false,
                            ),

                            SizedBox(height: 10),

                            // Total Row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyText(
                                  text: "Total",
                                  size: 14,
                                  weight: FontWeight.w700,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                MyText(
                                  text: "10 USD",
                                  size: 14,
                                  weight: FontWeight.w700,
                                  color: kAppRedColor,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                              ],
                            ),

                            SizedBox(height: 80),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: MyButton.filled(
                  buttonText: "Pay",
                  isLoading: _isLoading,
                  onTap: () async {
                    if (_billingDaTa == null) {
                      CustomSnackBar.showError(
                        context,
                        message: widget.isVirtual 
                            ? "Please add billing address"
                            : "Please add postal address",
                      );
                      return;
                    }
                    setState(() => _isLoading = true);

                    try {
                      final prefs = await SharedPreferences.getInstance();
                      final token = prefs.getString('token');
                      final userProfile = ref.read(authProvider).userProfile;
                      // Use email from billing data, fallback to profile email
                      final email =
                          _billingDaTa!['email'] ?? userProfile?['email'];

                      if (token == null) {
                        throw Exception("Authentication token missing");
                      }
                      if (email == null || email.toString().isEmpty) {
                        throw Exception(
                          "User email missing. Please update profile or enter in billing address.",
                        );
                      }

                      final response = await _cardRepository.applyCard(
                        token: token,
                        cardCode: widget.isVirtual ? 1100 : 2100,
                        dialCode: _billingDaTa!['dialCode'].toString().trim(),
                        phoneNumber: _billingDaTa!['phoneNumber']
                            .toString()
                            .trim(),
                        email: email.toString().trim(),
                        address:
                            _billingDaTa!['address']
                                as Map<String, dynamic>,
                        isVirtual: widget.isVirtual,
                      );

                      if (context.mounted) {
                        final status = response['status'];
                        final message =
                            response['message'] ??
                            "Card application submitted successfully";

                        if (status == 'success') {
                          CustomSnackBar.showSuccess(context, message: message);
                          final cardId =
                              response['data']['tevau']['data']['cardId'];
                          
                          // Navigate to different screens based on card type
                          if (widget.isVirtual) {
                            // Virtual card - show success screen
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ApplicationSuccessScreen(cardId: cardId),
                              ),
                            );
                          } else {
                            // Physical card - show in progress screen
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ApplicationInProgressScreen(cardId: cardId),
                              ),
                            );
                          }
                        } else {
                          throw Exception(message);
                        }
                      }
                    } catch (e) {
                      if (context.mounted) {
                        String message = "Something went wrong";
                        if (e is DioException) {
                          message = e.response?.data?['message'] ?? message;
                        } else {
                          message = e.toString().replaceAll('Exception: ', '');
                        }

                        CustomSnackBar.showError(context, message: message);
                      }
                    } finally {
                      if (mounted) {
                        setState(() {
                          _isLoading = false;
                        });
                      }
                    }
                  },
                  backgroundColor: kAppSecondaryColor,
                ),
              ),
            ],
          ),
        ],
      ),

      // Pay Button (Bottom)
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    required bool hasAction,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyText(
              text: label,
              size: 10,
              weight: FontWeight.w400,
              color: kAppGreyColor,
              fontFamily: "SFPRODISPLAY",
            ),
            Row(
              children: [
                if (value.isNotEmpty)
                  MyText(
                    text: value,
                    size: 10,
                    weight: FontWeight.w500,
                    fontFamily: "SFPRODISPLAY",
                  ),
                if (hasAction)
                  GestureDetector(
                    onTap: () async {
                      final result = await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => BillingAddressBottomSheet(
                          initialData: (label == "Billing Address" || label == "Postal Address")
                              ? _billingDaTa
                              : null,
                          isPhysicalCard: !widget.isVirtual,
                        ),
                      );
                      if (result != null && result is Map<String, dynamic>) {
                        setState(() {
                          _billingDaTa = result;
                          _billingAddress = result['displayAddress'];
                        });
                      }
                    },
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.add, color: Colors.white, size: 18),
                    ),
                  ),
              ],
            ),
          ],
        ),
        SizedBox(height: 12),
        Container(height: 1, color: Colors.white.withValues(alpha: 0.1)),
      ],
    );
  }
}
