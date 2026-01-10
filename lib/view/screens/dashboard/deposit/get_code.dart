import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/my_button.dart';
import '../../../widgets/my_text_widget.dart';
import '../../../../i18n/strings.g.dart';

class GetCode extends StatefulWidget {
  const GetCode({super.key});

  @override
  State<GetCode> createState() => _GetCodeState();
}

class _GetCodeState extends State<GetCode> {
  final TextEditingController amountController = TextEditingController(
    text: '1,250',
  );
  final FocusNode amountFocusNode = FocusNode();

  @override
  void dispose() {
    amountController.dispose();
    amountFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: t.dashboard.deposit.deposit_code_title,
        context: context,
        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 26),

                  // Deposit Amount Label
                  MyText(
                    text: t.dashboard.deposit.enter_code_label,
                    size: 16,
                    weight: FontWeight.w500,
                    fontFamily: "SFPRODISPLAY",
                  ),

                  SizedBox(height: 16),

                  // Amount TextField (looks like text, acts as input)
                  IntrinsicWidth(
                    child: TextField(
                      focusNode: amountFocusNode,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[\d,]')),
                      ],
                      style: TextStyle(
                        fontSize: 43,
                        fontFamily: "SFPRODISPLAY",
                        color: kAppTextColor,
                        fontWeight: FontWeight.w400,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 0,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: t.dashboard.deposit.code_hint,
                        hintStyle: TextStyle(
                          fontSize: 43,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor.withValues(alpha: 0.3),
                        ),
                        prefixText: '\$',
                        prefixStyle: TextStyle(
                          fontSize: 43,
                          fontFamily: "SFPRODISPLAY",
                          color: kAppTextColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onChanged: (value) {
                        // Auto-format with commas as user types
                      },
                    ),
                  ),

                  SizedBox(height: 24),

                  // Divider
                  Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                ],
              ),
            ),

            // Bottom Button
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: MyButton.filled(
                buttonText: t.dashboard.send.next,
                onTap: () {},
                backgroundColor: kAppGreyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
