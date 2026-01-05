import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/apply_card/card_application_order.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/my_text_widget.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

class ChooseCard extends ConsumerStatefulWidget {
  const ChooseCard({
    super.key,
    this.controller,
    this.initialIndex = 0,
    this.onTabChange,
  });

  final ScrollController? controller;
  final int initialIndex;
  final ValueChanged<int>? onTabChange;

  @override
  ConsumerState<ChooseCard> createState() => _ChooseCardState();
}

class _ChooseCardState extends ConsumerState<ChooseCard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Map<String, String>> virtualCardList = [
    {
      'image': Assets.imagesPhysical,
      'title': 'Virtual Card',
      'subtitle': 'Pay contactless online or in-store',
    },
  ];

  final List<Map<String, String>> physicalCardList = [
    {
      'image': Assets.imagesVirtualCard,
      'title': 'Physical Card',
      'subtitle': 'Tap & Pay • ATM withdrawal ',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialIndex,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch the card list provider to ensure data is loaded
    final cardListAsync = ref.watch(cardListProvider);
    
    return Scaffold(
      body: Container(
        height: double.infinity,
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // GestureDetector(
                    //   onTap: () {
                    //     if (widget.onTabChange != null) {
                    //       widget.onTabChange!(0);
                    //     } else {
                    //       Navigator.pop(context);
                    //     }
                    //   },
                    //   child: Container(
                    //     height: 40,
                    //     width: 40,
                    //     decoration: BoxDecoration(
                    //       color: kWhiteColor.withValues(alpha: 0.1),
                    //       shape: BoxShape.circle,
                    //     ),
                    //     child: const Icon(
                    //       Icons.arrow_back,
                    //       color: Colors.white,
                    //       size: 20,
                    //     ),
                    //   ),
                    // ),
                    MyText(
                      text: "Choose Card",
                      size: 19,
                      weight: FontWeight.w700,
                      color: kWhiteColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    // const SizedBox(width: 40), // Balance the row
                  ],
                ),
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

              // Tab View Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildCardView(virtualCardList[0], isVirtual: true, cardListAsync: cardListAsync),
                    _buildCardView(physicalCardList[0], isVirtual: false, cardListAsync: cardListAsync),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardView(
    Map<String, String> card, {
    required bool isVirtual,
    required AsyncValue<List<dynamic>> cardListAsync,
  }) {
    return SingleChildScrollView(
      controller: widget.controller, // Use the provided scroll controller
      child: Column(
        children: [
          // Card Image
          Container(
            margin: EdgeInsets.symmetric(horizontal: 50),
            height: MediaQuery.sizeOf(context).height * 0.5,
            width: double.infinity,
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
              borderRadius: BorderRadius.circular(16),
              child: CommonImageView(
                imagePath: card['image']!,
                fit: BoxFit.fill,
              ),
            ),
          ),

          SizedBox(height: 30),

          MyText(
            text: card['title']!,
            size: 28,
            weight: FontWeight.w600,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),

          SizedBox(height: 8),

          MyText(
            text: card['subtitle']!,
            size: 14,
            weight: FontWeight.w400,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),

          SizedBox(height: 20),

          // Apply Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Container(
              height: 38,
              decoration: BoxDecoration(
                color: isVirtual
                    ? kWhiteColor
                    : Color(0xffF760D6).withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: kAppTextColor.withValues(alpha: 0.1),
                  width: 1.5,
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: cardListAsync.isLoading
                      ? null
                      : () {
                          // Get card list from the async value
                          final cardList = cardListAsync.asData?.value ?? [];
                          
                          // Check for card limit based on card type
                      if (isVirtual) {
                            // Count virtual cards (cardCode: "1100")
                        final virtualCardCount = cardList
                            .where((card) => card['cardCode'] == "1100")
                            .length;

                        if (virtualCardCount >= 5) {
                          CustomSnackBar.showError(
                            context,
                            message: "You can only have up to 5 virtual cards.",
                          );
                          return;
                        }
                          } else {
                            // Count physical cards (cardCode: "2100")
                            final physicalCardCount = cardList
                                .where((card) => card['cardCode'] == "2100")
                                .length;

                            if (physicalCardCount >= 5) {
                              CustomSnackBar.showError(
                                context,
                                message: "You can only have up to 5 physical cards.",
                              );
                              return;
                            }
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CardApplicationOrder(
                            isVirtual: isVirtual,
                          ),
                        ),
                      );
                  },
                  borderRadius: BorderRadius.circular(28),
                  child: Center(
                    child: cardListAsync.isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: isVirtual ? kAppBGColor : kWhiteColor,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyText(
                          text: "Apply Card •  ",
                          size: 10,
                          weight: FontWeight.w500,
                                color: isVirtual ? kAppBGColor : kWhiteColor,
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
          SizedBox(height: 80),
        ],
      ),
    );
  }
}
