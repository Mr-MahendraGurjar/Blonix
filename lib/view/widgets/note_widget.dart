import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class NoteWidget extends StatelessWidget {
  final String title;
  const NoteWidget({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: MyText(
              text: title,
              size: 12,
              color: Colors.white.withOpacity(0.7),
              maxLines: 5,
            ),
          ),
        ],
      ),
    );
  }
}
