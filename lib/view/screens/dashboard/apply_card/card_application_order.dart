import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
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
import 'package:blonix/providers/card_pricing_provider.dart';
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
  bool _isPromoLoading = false;
  Map<String, dynamic>? _promoPreview;
  String? _appliedPromoCode;

  @override
  void initState() {
    super.initState();
    // Fetch card pricing when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cardPricingProvider.notifier).fetchCardPricing();
    });
  }

  @override
  void dispose() {
    promoController.dispose();
    super.dispose();
  }

  String _formatUsd(num value) {
    return value.toStringAsFixed(2);
  }

  /// Extracts the exact error message from API response (top-level and nested error.msg).
  String _extractApiErrorMessage(dynamic responseData, {required String fallback}) {
    if (responseData == null || responseData is! Map<String, dynamic>) {
      return fallback;
    }
    final data = responseData;
    final topMessage = data['message']?.toString();
    final error = data['error'];
    String? nestedMsg;
    if (error is Map<String, dynamic>) {
      nestedMsg = error['msg']?.toString() ?? error['message']?.toString();
    }
    if (nestedMsg != null && nestedMsg.isNotEmpty) {
      return topMessage != null && topMessage.isNotEmpty
          ? '$topMessage $nestedMsg'
          : nestedMsg;
    }
    return topMessage ?? fallback;
  }

  Future<void> _applyPromoCode() async {
    final promoCode = promoController.text.trim();
    if (promoCode.isEmpty) {
      CustomSnackBar.showError(
        context,
        message: context.t.apply_card.enter_promo,
      );
      return;
    }

    setState(() {
      _isPromoLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        throw Exception(context.t.apply_card.auth_token_missing);
      }
      final response = await _cardRepository.previewPromoCode(
        token: token,
        promoCode: promoCode,
        cardType: widget.isVirtual ? "VIRTUAL" : "PHYSICAL",
      );

      final responseMap =
      response is Map<String, dynamic> ? response : null;
      if (responseMap == null) {
        throw Exception(context.t.apply_card.something_went_wrong);
      }
      final data = responseMap['data'];
      final isValid = data is Map<String, dynamic> && data['isValid'] == true;
      if (isValid) {
        setState(() {
          _promoPreview = data;
          _appliedPromoCode = promoCode;
        });
        CustomSnackBar.showSuccess(
          context,
          message: responseMap['message'] ??
              context.t.apply_card.promo_code,
        );
      } else {
        setState(() {
          _promoPreview = null;
          _appliedPromoCode = null;
        });
        CustomSnackBar.showError(
          context,
          message:
          responseMap['message'] ??
              context.t.apply_card.something_went_wrong,
        );
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPromoLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch the card pricing provider
    final cardPricingState = ref.watch(cardPricingProvider);
    final pricing = widget.isVirtual
        ? cardPricingState.virtualCard
        : cardPricingState.physicalCard;
    final price = pricing?.price ?? 0;
    final originalPrice =
    (_promoPreview?['originalPrice'] ?? price) as num;
    final discountApplied =
    (_promoPreview?['discountApplied'] ?? 0) as num;
    final finalPrice = (_promoPreview?['finalPrice'] ?? price) as num;
    final subtotalText = "${originalPrice.toString()} USD";
    final totalText = "${_formatUsd(finalPrice)} USD";
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: customAppbar(context: context, title: context.t.apply_card.title),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
     Padding(
            padding: EdgeInsets.only(
              left: 18,
              right: 18,
              bottom: 18 + MediaQuery
                  .of(context)
                  .padding
                  .bottom,
            ),
            child: MyButton.filled(
              buttonText: context.t.apply_card.pay,
              isLoading: _isLoading,
              onTap: () async {
                if (_billingDaTa == null) {
                  CustomSnackBar.showError(
                    context,
                    message: widget.isVirtual
                        ? context.t.apply_card.add_billing_address
                        : context.t.apply_card.add_postal_address,
                  );
                  return;
                }
                setState(() => _isLoading = true);

                try {
                  final prefs = await SharedPreferences.getInstance();
                  final token = prefs.getString('token');
                  final userProfile = ref
                      .read(authProvider)
                      .userProfile;
                  // Use email from billing data, fallback to profile email
                  final email =
                      _billingDaTa!['email'] ?? userProfile?['email'];

                  if (token == null) {
                    throw Exception(
                      context.t.apply_card.auth_token_missing,
                    );
                  }
                  if (email == null || email
                      .toString()
                      .isEmpty) {
                    throw Exception(
                      context.t.apply_card.user_email_missing,
                    );
                  }

                      final String? promoToSend = _promoPreview != null
                          ? (_promoPreview!['promoCode'] as String? ??
                              _appliedPromoCode ??
                              promoController.text.trim())
                          : _appliedPromoCode;
                      final response = await _cardRepository.applyCard(
                        token: token,
                        dialCode: _billingDaTa!['dialCode'].toString().trim(),
                        phoneNumber: _billingDaTa!['phoneNumber']
                            .toString()
                            .trim(),
                        email: email.toString().trim(),
                        address:
                            _billingDaTa!['address'] as Map<String, dynamic>,
                        isVirtual: widget.isVirtual,
                        promoCode: promoToSend?.isNotEmpty == true
                            ? promoToSend
                            : null,
                      );

                  if (context.mounted) {
                    final status = response['status'];
                    final message =
                        response['message'] ??
                            context.t.apply_card.success_msg;

                    if (status == 'success') {
                      CustomSnackBar.showSuccess(context, message: message);
                      final data = response['data'] as Map<String, dynamic>?;
                      final cardId = data?['cardId'] as String?;
                      final userCode = data?['userCode'] as String?;
                      final cardType = data?['cardType'] as String?;
                      final payment = data?['payment'] as Map<String, dynamic>?;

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
                        // Physical card - show in progress screen with response data
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ApplicationInProgressScreen(
                              cardId: cardId,
                              userCode: userCode,
                              cardType: cardType,
                              payment: payment,
                            ),
                          ),
                        );
                      }
                    } else {
                      throw Exception(message);
                    }
                  }
                } catch (e) {
                  if (context.mounted) {
                    String message =
                        context.t.apply_card.something_went_wrong;
                    if (e is DioException) {
                      message = _extractApiErrorMessage(
                        e.response?.data,
                        fallback: message,
                      );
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
          )
        ],
      ),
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
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery
                      .of(context)
                      .viewInsets
                      .bottom + 100,
                ),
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
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Type Row
                          _buildDetailRow(
                            label: context.t.apply_card.type,
                            value: widget.isVirtual
                                ? context.t.apply_card.virtual_card
                                : context.t.apply_card.physical_card,
                            hasAction: false,
                          ),

                          SizedBox(height: 12),

                          // Billing Address Row
                          _buildDetailRow(
                            label: widget.isVirtual
                                ? context.t.apply_card.billing_address
                                : context.t.apply_card.postal_address,
                            value: _billingAddress,
                            hasAction: true,
                          ),

                          SizedBox(height: 24),

                          // Subtotal Row
                          _buildDetailRow(
                            label: context.t.apply_card.subtotal,
                            value: subtotalText,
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
                                  text: context.t.apply_card.promo_code,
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
                                child: TextFormField(
                                  controller: promoController,
                                  textAlignVertical:
                                  TextAlignVertical.center,
                                  onTapOutside: (event) {
                                    FocusScope.of(context)
                                        .requestFocus(FocusNode());
                                  },
                                  onChanged: (value) {
                                    final trimmed = value.trim();
                                    if (_appliedPromoCode != null &&
                                        trimmed != _appliedPromoCode) {
                                      setState(() {
                                        _promoPreview = null;
                                        _appliedPromoCode = null;
                                      });
                                    }
                                  },
                                  onFieldSubmitted: (_) => _applyPromoCode(),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    height: 1.25,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.only(
                                      left: 0,
                                      right: 8,
                                      top: 16,
                                      bottom: 16,
                                    ),
                                    hintText: context
                                        .t
                                        .apply_card
                                        .enter_promo,
                                    hintStyle: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.3,
                                      ),
                                      fontSize: 14,
                                      fontFamily: "SFPRODISPLAY",
                                    ),
                                    suffixIconConstraints:
                                    const BoxConstraints(
                                      minWidth: 60,
                                      minHeight: 32,
                                    ),
                                    suffixIcon: TextButton(
                                      onPressed: _isPromoLoading
                                          ? null
                                          : _applyPromoCode,
                                      child: _isPromoLoading
                                          ? SizedBox(
                                        width: 16,
                                        height: 16,
                                        child:
                                        CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                          : Text(
                                        context.t.hub.items.apply,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontFamily:
                                          "SFPRODISPLAY",
                                        ),
                                      ),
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
                            label: context.t.apply_card.discount,
                            value: "-${_formatUsd(discountApplied)} USD",
                            hasAction: false,
                          ),

                          SizedBox(height: 10),

                          // Total Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyText(
                                text: context.t.apply_card.total,
                                size: 14,
                                weight: FontWeight.w700,
                                fontFamily: "SFPRODISPLAY",
                              ),
                              MyText(
                                text: totalText,
                                size: 14,
                                weight: FontWeight.w700,
                                color: kAppRedColor,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ],
                          ),

                          SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

        ],
      ),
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
                        builder: (context) =>
                            BillingAddressBottomSheet(
                              initialData:
                              (label == context.t.apply_card.billing_address ||
                                  label == context.t.apply_card.postal_address)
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
