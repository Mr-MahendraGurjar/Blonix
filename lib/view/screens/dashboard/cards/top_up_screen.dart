import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/cards/deposit_successful_screen.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TopUpScreen extends StatefulWidget {
  final Map<String, dynamic> cardData;

  const TopUpScreen({super.key, required this.cardData});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  final TextEditingController _amountController = TextEditingController();
  String _amount = "";
  bool _isMaxSelected = false;
  final double _cardBalance = 44346.95;
  bool _isValidAmount = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() {
      setState(() {
        _amount = _amountController.text;
        _isValidAmount = true;
        if (_amount == _cardBalance.toString()) {
          _isMaxSelected = true;
        } else {
          _isMaxSelected = false;
        }
      });
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> _rechargeCard() async {
    final double? amount = double.tryParse(_amount);
    if (amount == null || amount < 10 || amount > 100000) {
      setState(() {
        _isValidAmount = false;
      });
      return;
    }

    setState(() => _isLoading = true);

    final token = await _getToken();
    if (token == null) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      await CardRepository().rechargeCard(
        token: token,
        cardId: widget.cardData['cardId'],
        amount: _amountController.text,
      );

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DepositSuccessfulScreen(amount: amount)),
        );
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(context, message: e.toString().replaceAll("Exception: ", ""));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: MyText(
          text: "Top-Up",
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Card Preview (Small)
                  Center(
                    child: SizedBox(
                      height: 100, // Smaller height for preview
                      width: 160,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          widget.cardData['cardCode'] == "1100"
                              ? Assets.imagesVirtualHorizontalCard
                              : Assets.imagesCardTwo,
                          fit: widget.cardData['cardCode'] == "1100" ? BoxFit.contain : BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Card Selector / Display
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MyText(
                          text:
                              "${widget.cardData['cardCode'] == "1100" ? "Virtual Card" : "Physical Card"} .. ${widget.cardData['cardNumber']?.toString().length != null && widget.cardData['cardNumber'].toString().length >= 4 ? widget.cardData['cardNumber'].toString().substring(widget.cardData['cardNumber'].toString().length - 4) : ''}",
                          size: 12,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 16),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Card Balance
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "CARD BALANCE",
                          size: 12,
                          color: Colors.grey,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            MyText(
                              text: "44,346.",
                              // Mock data from design
                              size: 32,
                              weight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            MyText(
                              text: "95",
                              size: 24,
                              weight: FontWeight.bold,
                              color: const Color(0xFFA0A0A0),
                              // Lighter grey part
                              fontFamily: "SFPRODISPLAY",
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6.0),
                              child: MyText(
                                text: "USD",
                                size: 16,
                                weight: FontWeight.w600,
                                color: Colors.grey,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Top-Up Amount Input
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "Top-Up Amount",
                          size: 14,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        MyText(text: "Min. 10 USD", size: 10, color: Colors.grey, fontFamily: "SFPRODISPLAY"),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: _isValidAmount ? Colors.grey.withValues(alpha: 0.3) : Colors.red,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  autovalidateMode: AutovalidateMode.onUserInteraction,
                                  controller: _amountController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "0",
                                    hintStyle: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ),
                              MyText(text: "USD", size: 14, color: Colors.grey, fontFamily: "SFPRODISPLAY"),
                              const SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  if (_isMaxSelected) {
                                    _amountController.clear();
                                  } else {
                                    _amountController.text = _cardBalance.toString();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: _isMaxSelected
                                        ? const Color(0xFFFF4D9E)
                                        : Colors.transparent, // Pink
                                    border: _isMaxSelected
                                        ? null
                                        : Border.all(color: const Color(0xFFFF4D9E)),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: MyText(
                                    text: "Max",
                                    size: 12,
                                    color: _isMaxSelected ? Colors.white : const Color(0xFFFF4D9E),
                                    weight: FontWeight.bold,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Fees & Received
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(text: "Fees", size: 14, color: Colors.grey, fontFamily: "SFPRODISPLAY"),
                      MyText(text: "-0 USD", size: 14, color: Colors.white, fontFamily: "SFPRODISPLAY"),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: "Received Amount",
                        size: 16,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      MyText(
                        text: "${_amount.isEmpty ? "0" : _amount} USD",
                        size: 16,
                        color: const Color(0xFF2ECC71),
                        fontFamily: "SFPRODISPLAY",
                        weight: FontWeight.bold,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Confirm Button
                  GestureDetector(
                    onTap: _isLoading ? null : _rechargeCard,
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE050D3), Color(0xFFFF4D9E)], // Pink gradient
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                MyText(
                                  text: "Confirm",
                                  size: 16,
                                  weight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.send, color: Colors.white, size: 16),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
