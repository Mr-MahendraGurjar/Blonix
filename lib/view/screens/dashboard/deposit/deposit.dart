import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/deposit/get_code.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../generated/assets.dart';

import '../../../widgets/my_text_widget.dart';
import '../../../../i18n/strings.g.dart';

class Deposit extends StatefulWidget {
  const Deposit({super.key});

  @override
  State<Deposit> createState() => _DepositState();
}

class _DepositState extends State<Deposit> {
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

  String _formatAmount(String value) {
    // Remove all non-digit characters except decimal point
    String digitsOnly = value.replaceAll(RegExp(r'[^\d.]'), '');

    if (digitsOnly.isEmpty) return '';

    // Parse to number
    final number = double.tryParse(digitsOnly) ?? 0;

    // Format with commas
    final formatted = number
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );

    return formatted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: t.dashboard.deposit.title,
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
                  SizedBox(height: 38),
                  CommonImageView(
                    height: 47,
                    svgPath: Assets.currencyCryptocurrencyColorUsd,
                  ),

                  SizedBox(height: 26),

                  // Deposit Amount Label
                  MyText(
                    text: t.dashboard.deposit.amount_label,
                    size: 16,
                    weight: FontWeight.w500,
                    fontFamily: "SFPRODISPLAY",
                  ),

                  SizedBox(height: 16),

                  // Amount TextField (looks like text, acts as input)
                  IntrinsicWidth(
                    child: TextField(
                      controller: amountController,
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
                        hintText: '0',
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
                        String formatted = _formatAmount(value);
                        if (formatted != value.replaceAll('\$', '').trim()) {
                          amountController.value = TextEditingValue(
                            text: formatted,
                            selection: TextSelection.collapsed(
                              offset: formatted.length,
                            ),
                          );
                        }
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

                  SizedBox(height: 16),

                  // Min - Max Range
                  MyText(
                    text: t.dashboard.deposit.min_max_limit,
                    size: 10,
                    color: kAppGreyColor,
                  ),
                ],
              ),
            ),

            // Bottom Button
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GetCode()),
                  );
                  // Handle send money action
                },
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Color(0xffF760D6),
                    borderRadius: BorderRadius.circular(36),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: t.dashboard.deposit.button,
                        size: 12,
                        weight: FontWeight.w500,
                        color: kAppTextColor,
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.send, color: kWhiteColor, size: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
