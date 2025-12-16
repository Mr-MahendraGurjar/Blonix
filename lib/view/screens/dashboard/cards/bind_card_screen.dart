import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class BindCardScreen extends StatefulWidget {
  const BindCardScreen({super.key});

  @override
  State<BindCardScreen> createState() => _BindCardScreenState();
}

class _BindCardScreenState extends State<BindCardScreen> {
  final TextEditingController _activationCodeController =
      TextEditingController();
  final TextEditingController _lastFourDigitsController =
      TextEditingController();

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
          text: t.bind_card.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      // Activation Code Field
                      _buildInputField(
                        label: t.bind_card.activation_code,
                        hint: t.bind_card.activation_code_hint,
                        controller: _activationCodeController,
                      ),
                      const SizedBox(height: 20),
                      // Last Four Digits Field
                      _buildInputField(
                        label: t.bind_card.last_four_digits,
                        hint: t.bind_card.last_four_digits_hint,
                        controller: _lastFourDigitsController,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 30),
                      // Attention Section
                      MyText(
                        text: t.bind_card.attention,
                        size: 14,
                        color: Colors.grey,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 16),
                      _buildAttentionPoint(t.bind_card.points.p1),
                      const SizedBox(height: 12),
                      _buildAttentionPoint(t.bind_card.points.p2),
                      const SizedBox(height: 12),
                      _buildAttentionPoint(t.bind_card.points.p3),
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
                            // TODO: Implement binding logic
                          },
                          child: MyText(
                            text: t.bind_card.next,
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
          );
        },
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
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
          height: 50,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.centerLeft,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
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
              contentPadding: const EdgeInsets.only(
                bottom: 4,
              ), // Align text vertically
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAttentionPoint(String text) {
    return MyText(
      text: text,
      size: 12, // Smaller font for attention text
      color: Colors.grey,
      fontFamily: "SFPRODISPLAY",
      // height: 1.4, // Removed as MyText might not support it directly, use style if needed
    );
  }
}
