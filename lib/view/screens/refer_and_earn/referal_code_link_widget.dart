import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constant/app_colors.dart';
import '../../../i18n/strings.g.dart';
import '../../widgets/my_text_widget.dart';

class ReferalCodeLinkWidget extends StatelessWidget {
  final String title;
  final String value;
  final Function()? onPressed;
  const ReferalCodeLinkWidget({
    super.key,
    required this.title,
    required this.value,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: MyText(
              text: title,
              size: 12,
              weight: FontWeight.w500,
              color: kAppTextColor,
            ),
          ),
          MyText(
            text: value,
            size: 10,
            weight: FontWeight.w500,
            color: kAppTextColor,
          ),
          IconButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: value));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(t.common.copied_to_clipboard)),
              );
            },
            icon: Icon(Icons.copy, color: Colors.white, size: 16),
          ),
        ],
      ),
    );
  }
}
