import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class ChangeCardNameDialog extends StatefulWidget {
  final String currentName;
  final Function(String) onConfirm;

  const ChangeCardNameDialog({
    super.key,
    required this.currentName,
    required this.onConfirm,
  });

  @override
  State<ChangeCardNameDialog> createState() => _ChangeCardNameDialogState();
}

class _ChangeCardNameDialogState extends State<ChangeCardNameDialog> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1C1C1E), // Dark theme background
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: MyText(
                text: t.change_card_name.title,
                size: 18,
                weight: FontWeight.w700,
                color: Colors.white, // White text
                fontFamily: "SFPRODISPLAY",
              ),
            ),
            const SizedBox(height: 12),
            MyText(
              text: t.change_card_name.description,
              size: 14,
              color: Colors.white70, // Lighter text for description
              fontFamily: "SFPRODISPLAY",
              textAlign: TextAlign.center,
              lineHeight: 1.4,
            ),
            const SizedBox(height: 24),
            MyText(
              text: t.change_card_name.label,
              size: 14,
              weight: FontWeight.w600,
              color: Colors.white,
              fontFamily: "SFPRODISPLAY",
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _controller,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
                fontSize: 16,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                filled: true,
                fillColor: Colors.black, // Darker input background
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF2F5502)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white30),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: MyText(
                        text: t.change_card_name.cancel,
                        size: 16,
                        weight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            kAppPrimaryColor, // Common button color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        widget.onConfirm(_controller.text);
                        Navigator.pop(context);
                      },
                      child: MyText(
                        text: t.change_card_name.confirm,
                        size: 16,
                        weight: FontWeight.bold,
                        color: Colors.black, // Dark text on light button
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
