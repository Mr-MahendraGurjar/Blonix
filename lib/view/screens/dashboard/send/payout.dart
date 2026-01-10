import 'package:blonix/view/screens/dashboard/send/add_recipient.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

import '../../../../constant/app_colors.dart';
import '../../../../generated/assets.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/common_image.dart';
import '../../../widgets/my_text_widget.dart';
import '../../glass.dart';

class Payout extends StatefulWidget {
  const Payout({super.key});

  @override
  State<Payout> createState() => _PayoutState();
}

class _PayoutState extends State<Payout> {
  final TextEditingController _amountController = TextEditingController();
  final FocusNode _amountFocusNode = FocusNode();
  double amountToSend = 10.00;
  double recipientGets = 9.00;
  final double feeAmount = 1.00; // Fixed fee of $1

  @override
  void initState() {
    super.initState();
    _amountController.text = amountToSend.toStringAsFixed(2);

    // Add listener to update amount display when typing
    _amountController.addListener(() {
      _calculateRecipientAmount(_amountController.text);
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _amountFocusNode.dispose();
    super.dispose();
  }

  void _calculateRecipientAmount(String value) {
    if (value.isEmpty || value == '.') {
      setState(() {
        amountToSend = 0.00;
        recipientGets = 0.00;
      });
      return;
    }

    try {
      double amount = double.parse(value);
      setState(() {
        amountToSend = amount;
        recipientGets = amount - feeAmount;
        if (recipientGets < 0) recipientGets = 0;
      });
    } catch (e) {
      // Invalid input, keep previous values
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: MyText(
          text: t.dashboard.send.payout.title,
          size: 14,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Refresh action
            },
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () {
          // Dismiss keyboard when tapping outside
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText(
                                  text: t.dashboard.send.payout.amount_label,
                                  size: 16,
                                  weight: FontWeight.w500,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                GestureDetector(
                                  onTap: () {
                                    // Focus on input when tapping the amount
                                    _amountFocusNode.requestFocus();
                                  },
                                  child: MyText(
                                    text:
                                        "\$ ${amountToSend.toStringAsFixed(2)}",
                                    size: 43,
                                    weight: FontWeight.w500,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                ),
                              ],
                            ),
                            ScreenshotStyleDropdown(),
                          ],
                        ),
                        SizedBox(height: 8),
                        // Input Field with Divider appearance
                        SizedBox(
                          height: 1,
                          child: TextField(
                            controller: _amountController,
                            focusNode: _amountFocusNode,
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,2}'),
                              ),
                            ],
                            style: TextStyle(
                              color: Colors.transparent,
                              fontSize: 0.1,
                            ),
                            cursorColor: Colors.transparent,
                            decoration: InputDecoration(
                              border: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: kAppTextColor.withValues(alpha: 0.17),
                                  width: 1,
                                ),
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: kAppTextColor.withValues(alpha: 0.17),
                                  width: 1,
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: kAppTextColor.withValues(alpha: 0.17),
                                  width: 1,
                                ),
                              ),
                              contentPadding: EdgeInsets.zero,
                              isDense: true,
                            ),
                          ),
                        ),
                        SizedBox(height: 18),

                        MyText(
                          text: t.dashboard.send.payout.available,
                          size: 10,
                          color: kAppGreyColor,
                        ),

                        SizedBox(height: 28),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText(
                                  text: t.dashboard.send.payout.recipient_label,
                                  size: 16,
                                  weight: FontWeight.w500,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                MyText(
                                  text:
                                      "\$ ${recipientGets.toStringAsFixed(2)}",
                                  size: 43,
                                  weight: FontWeight.w500,
                                  fontFamily: "SFPRODISPLAY",
                                  color: recipientGets > 0
                                      ? kAppTextColor
                                      : kAppGreyColor,
                                ),
                              ],
                            ),
                            ScreenshotStyleDropdown(),
                          ],
                        ),

                        SizedBox(height: 18),

                        MyText(
                          text: t.dashboard.send.payout.receive_with,
                          size: 10,
                          weight: FontWeight.w500,
                          color: kAppGreyColor,
                        ),
                        SizedBox(height: 6),
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: kAppTextColor,
                              width: 0.6,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CommonImageView(
                                      svgPath: Assets.iconsAddBtn,
                                    ),
                                    SizedBox(width: 8),
                                    MyText(
                                      text: t
                                          .dashboard
                                          .send
                                          .payout
                                          .select_recipient,
                                      size: 12,
                                      weight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    CommonImageView(svgPath: Assets.iconsCur),
                                    SizedBox(width: 8),
                                    CommonImageView(svgPath: Assets.iconsFar),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: 10),

                        Row(
                          children: [
                            MyText(
                              text: t.dashboard.send.payout.fee,
                              size: 8,
                              weight: FontWeight.w400,
                              color: kAppGreyColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            SizedBox(width: 4),
                            MyText(
                              text: "${feeAmount.toStringAsFixed(2)} USDT",
                              size: 8,
                              weight: FontWeight.w400,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ],
                        ),

                        SizedBox(height: 4),

                        Row(
                          children: [
                            MyText(
                              text: t.dashboard.send.payout.estimated_arrival,
                              size: 8,
                              weight: FontWeight.w400,
                              color: kAppGreyColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            SizedBox(width: 4),
                            MyText(
                              text: t.dashboard.send.payout.check_recipient,
                              size: 8,
                              weight: FontWeight.w400,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                MyButton.filled(
                  buttonText: t.buttons.send,
                  onTap: () {
                    // Validate and send
                    if (amountToSend > 0 && recipientGets > 0) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AddRecipient()),
                      );
                    } else {
                      // Show error
                      CustomSnackBar.showError(
                        context,
                        message: t.dashboard.send.payout.error_amount,
                      );
                    }
                  },
                  backgroundColor: kAppGreyColor.withValues(alpha: 0.13),
                  textColor: kWhiteColor,
                ),
                SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
