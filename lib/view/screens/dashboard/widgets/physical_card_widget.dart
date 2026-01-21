import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../i18n/strings.g.dart';

class PhysicalCardWidget extends ConsumerWidget {
  const PhysicalCardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: kWhiteColor,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 20,
            spreadRadius: 0,
            color: Colors.black.withValues(alpha: 0.06),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MyText(
            text: context.t.dashboard.physical_card.title,
            size: 14,
            weight: FontWeight.w700,
            color: Colors.black,
          ),
          SizedBox(height: 5),
          MyText(
            text: context.t.dashboard.physical_card.subtitle,
            size: 10,
            weight: FontWeight.w400,
            color: kAppGreyColor,
          ),
          SizedBox(height: 15),
          MyButton.filled(
            height: 35,
            buttonText: context.t.buttons.apply_now,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChooseCard(initialIndex: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
