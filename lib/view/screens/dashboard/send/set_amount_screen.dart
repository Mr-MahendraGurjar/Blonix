import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/currency_selector.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class SetAmountScreen extends StatefulWidget {
  final String? initialAmount;
  final String? initialCurrency;

  const SetAmountScreen({super.key, this.initialAmount, this.initialCurrency});

  @override
  State<SetAmountScreen> createState() => _SetAmountScreenState();
}

class _SetAmountScreenState extends State<SetAmountScreen> {
  late String selectedCurrency;
  late TextEditingController amountController;

  @override
  void initState() {
    super.initState();
    selectedCurrency = widget.initialCurrency ?? 'USDT';
    amountController = TextEditingController(text: widget.initialAmount ?? '0');
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void _handleContinue() {
    // Return the amount and currency to ReceiveScreen
    Navigator.pop(context, {
      'amount': amountController.text,
      'currency': selectedCurrency,
    });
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
        title: MyText(text: context.t.send.set_amount, size: 15, weight: FontWeight.w500),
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
                    size: 50,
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
                          fontSize: 50,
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
                text: "0 ${selectedCurrency}",
                size: 12,
                color: kAppGreyColor,
                fontFamily: "SFPRODISPLAY",
              ),

              Spacer(),

              // Continue Button
              MyButton.filled(
                buttonText: context.t.send.continue_action,
                backgroundColor: kAppFilledColor,
                onTap: _handleContinue,
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
