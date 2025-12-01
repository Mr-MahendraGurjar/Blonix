import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/apply_card/card_application_order.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/my_text_widget.dart';

class ChooseCard extends StatefulWidget {
  const ChooseCard({super.key});

  @override
  State<ChooseCard> createState() => _ChooseCardState();
}

class _ChooseCardState extends State<ChooseCard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final PageController _pageController = PageController(
    viewportFraction: 0.7, // Show more of upcoming cards
    initialPage: 0,
  );
  int _currentCardIndex = 0;

  final List<Map<String, String>> cards = [
    {
      'image': Assets.imagesVirtualCard,
      'title': 'Virtual Card',
      'subtitle': 'Pay contactless online or in-store )))',
    },
    {
      'image': Assets.imagesPhysical,
      'title': 'Physical Card',
      'subtitle': 'Traditional card for in-store purchases',
    },
    {
      'image': Assets.imagesVirtualCard,
      'title': 'Premium Card',
      'subtitle': 'Exclusive benefits and cashback rewards',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentCardIndex != next) {
        setState(() {
          _currentCardIndex = next;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get current card data
    final currentCard = cards[_currentCardIndex];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.imagesPaymentBg),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),

              // Title
              MyText(
                text: "Choose Card",
                size: 18,
                weight: FontWeight.w700,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),

              SizedBox(height: 30),

              // Tab Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Container(
                  height: 38,
                  decoration: BoxDecoration(
                    color: kWhiteColor.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xffB8FFED).withValues(alpha: 0.1),
                            Color(0xffBFB9FF).withValues(alpha: 0.1),
                            Color(0xffFFA5FC).withValues(alpha: 0.1),
                            Color(0xffF6F6F6).withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
                      labelStyle: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      unselectedLabelStyle: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      tabs: [
                        Tab(text: 'Virtual Card'),
                        Tab(text: 'Physical Card'),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),

              // Card Carousel with visible upcoming cards
              Column(
                children: [
                  // Cards
                  SizedBox(
                    height: 350,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: cards.length,
                      itemBuilder: (context, index) {
                        return AnimatedBuilder(
                          animation: _pageController,
                          builder: (context, child) {
                            double value = 1.0;
                            if (_pageController.position.haveDimensions) {
                              value = _pageController.page! - index;
                              // Scale down side cards more to show depth
                              value = (1 - (value.abs() * 0.2)).clamp(0.8, 1.0);
                            }

                            return Center(
                              child: Transform.scale(
                                scale: Curves.easeInOut.transform(value),
                                child: Opacity(
                                  // Add opacity to side cards for depth effect
                                  opacity: value < 0.9 ? 0.6 : 1.0,
                                  child: child,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            width: 240,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CommonImageView(
                                imagePath: cards[index]['image']!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20),

                  // Indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      cards.length,
                      (index) => AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 2),
                        height: 4,
                        width: _currentCardIndex == index ? 15 : 4,
                        decoration: BoxDecoration(
                          color: _currentCardIndex == index
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              MyText(
                text: currentCard['title']!,
                size: 28,
                weight: FontWeight.w600,
                color: Colors.white,
                fontFamily: "SFPRODISPLAY",
              ),

              SizedBox(height: 8),

              MyText(
                text: currentCard['subtitle']!,
                size: 14,
                weight: FontWeight.w400,
                color: kAppGreyColor,
                fontFamily: "SFPRODISPLAY",
              ),

              SizedBox(height: 30),

              // Apply Button with correct color #85858545
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Container(
                  height: 38,
                  decoration: BoxDecoration(
                    color: _currentCardIndex == 0
                        ? Color(0x45858585)
                        : Color(0xffF760D6).withValues(alpha: 0.2), // #85858545
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: kAppTextColor.withValues(alpha: 0.1),
                      width: 1.5,
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CardApplicationOrder(),
                          ),
                        );
                        // Handle apply card action
                      },
                      borderRadius: BorderRadius.circular(28),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MyText(
                              text: "Apply Card •  ",
                              size: 10,
                              weight: FontWeight.w500,
                              color: Colors.white,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            MyText(
                              text: "10 USD",
                              size: 10,
                              weight: FontWeight.w500,
                              color: kAppGreyColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
