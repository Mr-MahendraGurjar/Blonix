import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/screens/dashboard/cards/bind_card_confirmation_screen.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class BindCardScreen extends StatefulWidget {
  final Map<String, dynamic>? billingData;

  const BindCardScreen({super.key, this.billingData});

  @override
  State<BindCardScreen> createState() => _BindCardScreenState();
}

class _BindCardScreenState extends State<BindCardScreen> {
  final TextEditingController _activationCodeController =
      TextEditingController();
  final TextEditingController _lastFourDigitsController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _activationCodeController.dispose();
    _lastFourDigitsController.dispose();
    super.dispose();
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
          text: context.t.bind_card.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),

                          // Show billing address summary if available
                          if (widget.billingData != null) ...[
                            _buildSectionTitle(
                              context.t.bind_card.card_details,
                            ),
                            _buildBillingAddressSummary(),
                            const SizedBox(height: 24),
                          ],

                          // Activation Code Field
                          _buildInputField(
                            label: context.t.bind_card.activation_code,
                            hint: context.t.bind_card.activation_code_hint,
                            controller: _activationCodeController,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                          ),
                          const SizedBox(height: 20),
                          // Last Four Digits Field
                          _buildInputField(
                            label: context.t.bind_card.last_four_digits,
                            hint: context.t.bind_card.last_four_digits_hint,
                            controller: _lastFourDigitsController,
                            keyboardType: TextInputType.number,
                            validator: (val) {
                              if (val == null || val.isEmpty) return "Required";
                              if (val.length != 4) {
                                return "Must be exactly 4 digits";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 30),
                          // Attention Section
                          MyText(
                            text: context.t.bind_card.attention,
                            size: 14,
                            color: Colors.grey,
                            fontFamily: "SFPRODISPLAY",
                          ),
                          const SizedBox(height: 16),
                          _buildAttentionPoint(context.t.bind_card.points.p1),
                          const SizedBox(height: 12),
                          _buildAttentionPoint(context.t.bind_card.points.p2),
                          const SizedBox(height: 12),
                          _buildAttentionPoint(context.t.bind_card.points.p3),
                          const Spacer(),
                          // Next Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  if (widget.billingData == null) {
                                    CustomSnackBar.showError(
                                      context,
                                      message: context.t.bind_card.billing_req,
                                    );
                                    return;
                                  }

                                  // Navigate to confirmation screen
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          BindCardConfirmationScreen(
                                            activeCode:
                                                _activationCodeController.text,
                                            cardNumber:
                                                _lastFourDigitsController.text,
                                            billingData: widget.billingData!,
                                          ),
                                    ),
                                  );
                                }
                              },
                              child: MyText(
                                text: context.t.bind_card.next,
                                size: 16,
                                weight: FontWeight.w600,
                                color: Colors.black,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: label,
          size: 14,
          color: Colors.grey,
          fontFamily: "SFPRODISPLAY",
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "SFPRODISPLAY",
              fontSize: 16,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hint,
              hintStyle: TextStyle(
                color: Colors.white.withValues(alpha: 0.3),
                fontFamily: "SFPRODISPLAY",
                fontSize: 16,
              ),
              errorStyle: const TextStyle(color: kAppRedColor, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBillingAddressSummary() {
    if (widget.billingData == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kAppGreyColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAppGreyColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: context.t.apply_card.billing_address,
                size: 14,
                weight: FontWeight.w600,
                color: kWhiteColor,
                fontFamily: "SFPRODISPLAY",
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.edit,
                  color: kAppSecondaryColor,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          MyText(
            text: widget.billingData!['displayAddress'] ?? '',
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
          const SizedBox(height: 8),
          MyText(
            text: widget.billingData!['email'] ?? '',
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
          MyText(
            text:
                "+${widget.billingData!['dialCode']} ${widget.billingData!['phoneNumber']}",
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }

  Widget _buildAttentionPoint(String text) {
    return MyText(
      text: text,
      size: 12, // Smaller font for attention text
      color: Colors.grey,
      fontFamily: "SFPRODISPLAY",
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
}
