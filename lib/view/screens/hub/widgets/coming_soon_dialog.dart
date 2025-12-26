import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

class ComingSoonDialog extends StatelessWidget {
  final String featureTitle;

  const ComingSoonDialog({super.key, required this.featureTitle});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 40),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1E).withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF4D9E).withValues(alpha: 0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4D9E).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFFFF4D9E),
                  size: 40,
                ),
              ),
              const SizedBox(height: 24),
              MyText(
                text: featureTitle,
                size: 20,
                weight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
              const SizedBox(height: 12),
              MyText(
                text: "Coming Soon",
                size: 24,
                weight: FontWeight.w800,
                color: const Color(0xFFFF4D9E),
                fontFamily: "SFPRODISPLAY",
              ),
              const SizedBox(height: 16),
              MyText(
                text:
                    "We're working hard to bring this feature to you soon. Stay tuned for updates!",
                size: 14,
                color: Colors.grey,
                textAlign: TextAlign.center,
                fontFamily: "SFPRODISPLAY",
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE050D3), Color(0xFFFF4D9E)],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  alignment: Alignment.center,
                  child: MyText(
                    text: "Got it",
                    size: 16,
                    weight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void show(BuildContext context, String featureTitle) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => ComingSoonDialog(featureTitle: featureTitle),
    );
  }
}
