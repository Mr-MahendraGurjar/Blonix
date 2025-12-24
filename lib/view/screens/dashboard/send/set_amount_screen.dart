import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/currency_selector.dart';
import 'package:flutter/material.dart';

import 'transfer_amount_screen.dart';

class SetAmountScreen extends StatefulWidget {
  const SetAmountScreen({super.key});

  @override
  State<SetAmountScreen> createState() => _SetAmountScreenState();
}

class _SetAmountScreenState extends State<SetAmountScreen> {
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
        title: MyText(text: "Set Amount", size: 15, weight: FontWeight.w500),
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
              TextField(
                controller: amountController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),
                decoration: InputDecoration(
                  prefixText: '\$',
                  prefixStyle: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                ),
                onChanged: (value) {
                  // Optional: handle changes if needed
                },
              ),

              const SizedBox(height: 8),

              MyText(
                text: "0 USD",
                size: 12,
                color: kAppGreyColor,
                fontFamily: "SFPRODISPLAY",
              ),

              Spacer(),
              // Continue Button
              MyButton.filled(
                buttonText: "Continue",
                backgroundColor: kAppFilledColor,
                onTap: () {
                  // Navigate to TransferAmountScreen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TransferAmountScreen(
                        amount: amountController.text,
                        currency: selectedCurrency,
                      ),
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
