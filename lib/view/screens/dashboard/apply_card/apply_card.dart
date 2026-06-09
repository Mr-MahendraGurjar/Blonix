import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/card_constant.dart';
import 'package:blonix/providers/card_pricing_provider.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/view/screens/dashboard/apply_card/card_application_order.dart';
import 'package:blonix/view/screens/dashboard/cards/card_action_popup.dart';
import 'package:blonix/view/screens/verification/verification_bottom_sheet.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../generated/assets.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/my_text_widget.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

class ChooseCard extends ConsumerStatefulWidget {
  const ChooseCard({
    super.key,
    this.controller,
    this.initialIndex = 0,
    this.onTabChange,
    this.cardListAsync,
    this.cardPricingState,
    this.showBackButton = false,
  });

  final ScrollController? controller;
  final int initialIndex;
  final ValueChanged<int>? onTabChange;

  /// When provided (e.g. from CardRoot), use instead of watching providers to avoid setState-during-build.
  final AsyncValue<List<dynamic>>? cardListAsync;
  final CardPricingState? cardPricingState;

  /// When true (e.g. when navigated from CardsScreen), show a back button in the app bar.
  final bool showBackButton;

  @override
  ConsumerState<ChooseCard> createState() => _ChooseCardState();
}

class _ChooseCardState extends ConsumerState<ChooseCard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isApplyCardLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialIndex,
    );
    // Fetch card pricing when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cardPricingProvider.notifier).fetchCardPricing();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Map<String, String> get _virtualCardData => {
    'image': Assets.imagesVirtualCard,
    'title': t.dashboard.apply_card.virtual_card.title,
    'subtitle': t.dashboard.apply_card.virtual_card.subtitle,
  };

  Map<String, String> get _physicalCardData => {
    'image': Assets.imagesVirtualCard,
    'title': t.dashboard.apply_card.physical_card.title,
    'subtitle': t.dashboard.apply_card.physical_card.subtitle,
  };

  void _showCardActionPopup() {
    showDialog<void>(
      context: context,
      builder: (context) => const CardActionPopup(showBindOnly: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isEmbeddedInBottomNav = !widget.showBackButton;
    // Use passed values from parent when available to avoid setState-during-build
    final AsyncValue<List<dynamic>> cardListAsync =
        widget.cardListAsync ?? ref.watch(cardListProvider);
    final CardPricingState cardPricingState =
        widget.cardPricingState ?? ref.watch(cardPricingProvider);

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
              SizedBox(height: isEmbeddedInBottomNav ? 12 : 20),

              // Title and optional back button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    if (widget.showBackButton)
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_ios_new),
                        color: kWhiteColor,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        style: IconButton.styleFrom(
                          minimumSize: const Size(44, 44),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      )
                    else
                      const SizedBox(width: 44),
                    Expanded(
                      child: Center(
                        child: MyText(
                          text: t.dashboard.apply_card.title,
                          size: 19,
                          weight: FontWeight.w700,
                          color: kWhiteColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _showCardActionPopup,
                      icon: const Icon(Icons.add_circle, color: Colors.grey),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      style: IconButton.styleFrom(
                        minimumSize: const Size(44, 44),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: isEmbeddedInBottomNav ? 20 : 30),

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
                        Tab(text: t.dashboard.apply_card.virtual_card.title),
                        Tab(text: t.dashboard.apply_card.physical_card.title),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: isEmbeddedInBottomNav ? 20 : 30),

              // Tab View Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildCardView(
                      _virtualCardData,
                      isVirtual: true,
                      cardListAsync: cardListAsync,
                      cardPricingState: cardPricingState,
                    ),
                    _buildCardView(
                      _physicalCardData,
                      isVirtual: false,
                      cardListAsync: cardListAsync,
                      cardPricingState: cardPricingState,
                    ),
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
    required CardPricingState cardPricingState,
  }) {
    const cardAspectRatio = 771 / 1223;
    const cardHorizontalPadding = 40.0;
    final bool isEmbeddedInBottomNav = !widget.showBackButton;
    final double contentBottomInset = _contentBottomInset(context);

    // Get the price for the current card type
    final pricing = isVirtual
        ? cardPricingState.virtualCard
        : cardPricingState.physicalCard;
    final price = pricing?.price ?? 0;
    return LayoutBuilder(
      builder: (context, viewportConstraints) {
        final double availableCardWidth =
            MediaQuery.sizeOf(context).width - (cardHorizontalPadding * 2);
        final double fullWidthCardHeight = availableCardWidth / cardAspectRatio;
        final double reservedContentHeight =
            (isEmbeddedInBottomNav ? 22 : 30) + // space below card
            34 + // title line height (28px text)
            8 + // space below title
            18 + // subtitle line height (14px text)
            (isEmbeddedInBottomNav ? 16 : 20) + // space above button
            38 + // button height
            contentBottomInset;
        final double availableCardHeightInViewport =
            viewportConstraints.maxHeight - reservedContentHeight;

        double cardHeight = fullWidthCardHeight;
        if (availableCardHeightInViewport.isFinite &&
            availableCardHeightInViewport > 0 &&
            availableCardHeightInViewport < cardHeight) {
          cardHeight = availableCardHeightInViewport;
        }
        if (cardHeight < 220) {
          cardHeight = 220;
        }
        final double cardWidth = cardHeight * cardAspectRatio;

        return SingleChildScrollView(
          controller: widget.controller, // Use the provided scroll controller
          padding: EdgeInsets.only(bottom: contentBottomInset),
          child: Column(
            children: [
              // Card Image
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: cardHorizontalPadding,
                ),
                child: Align(
                  child: Container(
                    width: cardWidth,
                    height: cardHeight,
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
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: isEmbeddedInBottomNav ? 22 : 30),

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

              SizedBox(height: isEmbeddedInBottomNav ? 16 : 20),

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
                      onTap: (cardListAsync.isLoading || _isApplyCardLoading)
                          ? null
                          : () async {
                              // Get card list from the async value
                              final cardList =
                                  cardListAsync.asData?.value ?? [];

                              // Check for card limit based on card type (max 2 virtual, max 3 physical)
                              if (isVirtual) {
                                // Count virtual cards
                                final virtualCardCount = cardList
                                    .where(
                                      (card) =>
                                          CardConstant.isVirtualCard(card),
                                    )
                                    .length;

                                if (virtualCardCount >= 2) {
                                  CustomSnackBar.showError(
                                    context,
                                    message: t
                                        .dashboard
                                        .apply_card
                                        .errors
                                        .virtual_limit,
                                  );
                                  return;
                                }
                              } else {
                                // Count physical cards
                                final physicalCardCount = cardList
                                    .where(
                                      (card) =>
                                          CardConstant.isPhysicalCard(card),
                                    )
                                    .length;

                                if (physicalCardCount >= 3) {
                                  CustomSnackBar.showError(
                                    context,
                                    message: t
                                        .dashboard
                                        .apply_card
                                        .errors
                                        .physical_limit,
                                  );
                                  return;
                                }
                              }

                              setState(() => _isApplyCardLoading = true);
                              try {
                                // Check KYC is completed before allowing card application
                                final isKycCompleted = await ref
                                    .read(verificationProvider.notifier)
                                    .isKycCompletedForCardApplication();
                                if (!context.mounted) return;
                                if (!isKycCompleted) {
                                  // Pass the cached KYC response to avoid a redundant
                                  // second API call that may return inconsistent data.
                                  final cachedKycData = ref
                                      .read(verificationProvider.notifier)
                                      .lastKycRawResponse;
                                  showModalBottomSheet<void>(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) =>
                                        VerificationBottomSheet(
                                      initialStatus: cachedKycData,
                                    ),
                                  );
                                  return;
                                }

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CardApplicationOrder(
                                      isVirtual: isVirtual,
                                    ),
                                  ),
                                );
                              } finally {
                                if (mounted) {
                                  setState(() => _isApplyCardLoading = false);
                                }
                              }
                            },
                      borderRadius: BorderRadius.circular(28),
                      child: Center(
                        child: (cardListAsync.isLoading || _isApplyCardLoading)
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      color: isVirtual
                                          ? kAppBGColor
                                          : kWhiteColor,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  MyText(
                                    text: t.profile.loading,
                                    size: 10,
                                    weight: FontWeight.w500,
                                    color: isVirtual
                                        ? kAppBGColor
                                        : kWhiteColor,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  MyText(
                                    text: t.dashboard.apply_card.apply_button,
                                    size: 10,
                                    weight: FontWeight.w500,
                                    color: isVirtual
                                        ? kAppBGColor
                                        : kWhiteColor,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                  MyText(
                                    text: " $price USD",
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
            ],
          ),
        );
      },
    );
  }

  double _contentBottomInset(BuildContext context) {
    final safeBottomInset = MediaQuery.viewPaddingOf(context).bottom;
    if (widget.showBackButton) {
      return safeBottomInset + 24;
    }
    final bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;
    final double bottomNavHeight = isIOS ? 75 : 72;
    // Bottom nav is positioned 10px above bottom edge. Keep extra space for clear visual separation.
    return safeBottomInset + bottomNavHeight + 10 + 20;
  }
}
