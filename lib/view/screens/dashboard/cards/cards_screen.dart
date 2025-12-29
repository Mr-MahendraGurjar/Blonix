import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/cards/top_up_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/card_detail_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/card_settings_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/screens/dashboard/cards/card_action_popup.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CardsScreen extends StatefulWidget {
  final List<dynamic> cardList;
  final String? highlightCardId;
  final VoidCallback? onCardSelected;

  const CardsScreen({
    super.key,
    required this.cardList,
    this.highlightCardId,
    this.onCardSelected,
  });

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.highlightCardId != null) {
      final index = widget.cardList.indexWhere(
        (card) => card['cardId'] == widget.highlightCardId,
      );
      if (index != -1) {
        _currentIndex = index;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_pageController.hasClients) {
            _pageController.jumpToPage(index);
            widget.onCardSelected?.call();
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cardList.isEmpty) {
      return const Scaffold(backgroundColor: Colors.black);
    }

    final currentCard = widget.cardList[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(),
                    MyText(
                      text: "Cards",
                      size: 20,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => const CardActionPopup(),
                        );
                      },
                      child: const Icon(Icons.add_circle, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MyText(
                          text:
                              "${currentCard['cardCode'] == "1100" ? "Virtual Card" : (currentCard['cardCode'] == "2100" ? "Physical Card" : "Card")} .. ${currentCard['cardNumber']?.toString().length != null && currentCard['cardNumber'].toString().length >= 4 ? currentCard['cardNumber'].toString().substring(currentCard['cardNumber'].toString().length - 4) : (currentCard['cardNumber'] ?? '')}",
                          size: 12,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Card Carousel
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: widget.cardList.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final card = widget.cardList[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              card['cardCode'] == "1100"
                                  ? Assets.imagesVirtualHorizontalCard
                                  : Assets.imagesCardTwo,
                            ),
                            fit: card['cardCode'] == "1100"
                                ? BoxFit.contain
                                : BoxFit.fill,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // You can add overlay content here if needed
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),

                // Indicators
                if (widget.cardList.length > 1)
                  Center(
                    child: SmoothPageIndicator(
                      controller: _pageController,
                      count: widget.cardList.length,
                      effect: const ExpandingDotsEffect(
                        activeDotColor: Colors.white,
                        dotColor: Colors.grey,
                        dotHeight: 8,
                        dotWidth: 8,
                        expansionFactor: 3,
                        spacing: 8,
                      ),
                    ),
                  ),
                const SizedBox(height: 30),

                // Virtual Card Balance
                _buildVirtualBalance(),

                const SizedBox(height: 30),

                const SizedBox(height: 30),

                // Action Buttons (Top-up, View, Settings, New Card)
                Consumer(
                  builder: (context, ref, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildActionButton(
                          Assets.iconsTopUp,
                          "Top-up",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TopUpScreen(cardData: currentCard),
                              ),
                            ).then((_) {
                              // ignore: unused_result
                              ref.invalidate(cardListProvider);
                            });
                          },
                        ),
                        _buildActionButton(
                          Assets.iconsViewCard,
                          "View",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CardDetailScreen(
                                  cardId: currentCard['cardId'] ?? '',
                                  cardData: currentCard,
                                ),
                              ),
                            );
                          },
                        ),
                        _buildActionButton(
                          Assets.iconsSettingCard,
                          "Settings",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    CardSettingsScreen(cardData: currentCard),
                              ),
                            ).then((_) {
                              // ignore: unused_result
                              ref.invalidate(cardListProvider);
                            });
                          },
                        ),
                        _buildActionButton(
                          Assets.iconsNewCard,
                          "New Card",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ChooseCard(),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 32),

                // Transaction History Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: "Transaction History",
                      size: 18,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    Row(
                      children: [
                        MyText(
                          text: "Monthly",
                          size: 14,
                          color: Colors.grey,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Transaction List (Mock Data matching image)
                _buildTransactionItem(
                  "Steven Ricardo",
                  "Sunday, 12 Jan 22",
                  "+ \$29,00",
                  true,
                ),
                _buildTransactionItem(
                  "Idlix",
                  "Sunday, 8 Jan 22",
                  "+ \$29,00",
                  true,
                  subtitle: "Subscribe",
                ),
                _buildTransactionItem(
                  "Melia Purwanti",
                  "Friday, 26 Dec 21",
                  "- \$14,37",
                  false,
                ),
                _buildTransactionItem(
                  "Robin Swan",
                  "Friday, 16 Dec 21",
                  "- \$71,57",
                  false,
                ),
                const SizedBox(height: 80), // Bottom padding
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    String iconPath,
    String label, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E), // Dark grey
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: CommonImageView(svgPath: iconPath),
            ),
          ),
          const SizedBox(height: 8),
          MyText(
            text: label,
            size: 12,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(
    String name,
    String date,
    String amount,
    bool isIncome, {
    String? subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: name,
                size: 16,
                weight: FontWeight.w500,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
              const SizedBox(height: 4),
              MyText(
                text: date,
                size: 12,
                color: Colors.grey,
                fontFamily: "SFPRODISPLAY",
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              MyText(
                text: amount,
                size: 16,
                weight: FontWeight.w600,
                color: isIncome
                    ? const Color(0xFF2ECC71)
                    : const Color(0xFFE74C3C),
                fontFamily: "SFPRODISPLAY",
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                MyText(
                  text: subtitle,
                  size: 12,
                  color: Colors.grey,
                  fontFamily: "SFPRODISPLAY",
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  bool _isBalanceVisible = true;

  String _formatBalance(dynamic balance) {
    if (balance == null) return "0.00";
    final numBalance = balance is num ? balance : double.tryParse(balance.toString()) ?? 0;
    return numBalance.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  Widget _buildVirtualBalance() {
    final currentCard = widget.cardList[_currentIndex];
    final cardBalance = currentCard['cardBalance'] ?? 0;
    final cardCurrency = currentCard['cardCurrency'] ?? 'USD';
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            text: "VIRTUAL CARD BALANCE",
            size: 10,
            color: Colors.grey,
            fontFamily: "SFPRODISPLAY",
            weight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MyText(
                text: _isBalanceVisible ? _formatBalance(cardBalance) : "••••••••",
                size: 32,
                weight: FontWeight.w600,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),
              const SizedBox(width: 8),
              if (_isBalanceVisible)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: MyText(
                    text: cardCurrency,
                    size: 14,
                    color: Colors.grey,
                    weight: FontWeight.w600,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isBalanceVisible = !_isBalanceVisible;
                  });
                },
                child: Icon(
                  _isBalanceVisible
                      ? Icons.remove_red_eye_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.grey,
                  size: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
