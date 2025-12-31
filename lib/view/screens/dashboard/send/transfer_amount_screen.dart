import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/currency_selector.dart';
import 'package:flutter/material.dart';

import '../../../widgets/my_button.dart';
import 'success_screen.dart';

class TransferAmountScreen extends StatefulWidget {
  const TransferAmountScreen({super.key});

  @override
  State<TransferAmountScreen> createState() => _TransferAmountScreenState();
}

class _TransferAmountScreenState extends State<TransferAmountScreen> {
  String selectedCurrency = 'USDT';
  final TextEditingController amountController = TextEditingController(
    text: '0',
  );

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: MyText(
          text: "Transfer Amount",
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              // Currency Selector
              CurrencySelector(
                currency: selectedCurrency,
                isSelectable: true,
                onCurrencyChanged: (newCurrency) {
                  setState(() => selectedCurrency = newCurrency);
                },
              ),

              const SizedBox(height: 40),

              // Amount Display
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyText(
                    text: "\$ ",
                    size: 48,
                    weight: FontWeight.bold,
                    color: kAppTextColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  Flexible(
                    child: IntrinsicWidth(
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: kAppTextColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              MyText(
                text: "0 USD",
                size: 12,
                color: kAppGreyColor,
                fontFamily: "SFPRODISPLAY",
              ),

              const SizedBox(height: 20),

              // Recipient Chip
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.person,
                      color: Colors.white.withValues(alpha: 0.7),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "Recipient",
                          size: 10,
                          color: Colors.white.withValues(alpha: 0.7),
                          fontFamily: "SFPRODISPLAY",
                        ),
                        MyText(
                          text: "transfersha02@gmail.com",
                          size: 12,
                          weight: FontWeight.w500,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Spacer(),
              // Send Money Button
              MyButton.icon(
                buttonText: "Send Money",
                iconData: Icons.send,
                backgroundColor: kAppSecondaryColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SuccessScreen(title: "Send Successfully"),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
