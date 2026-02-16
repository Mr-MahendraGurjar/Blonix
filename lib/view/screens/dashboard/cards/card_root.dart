import 'package:blonix/constant/card_constant.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/card_pricing_provider.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/screens/dashboard/cards/cards_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

class CardRoot extends ConsumerStatefulWidget {
  const CardRoot({super.key, this.controller, this.onTabChange});
  final ScrollController? controller;
  final ValueChanged<int>? onTabChange;

  @override
  ConsumerState<CardRoot> createState() => _CardRootState();
}

class _CardRootState extends ConsumerState<CardRoot> {
  /// Same display filter as CardsScreen: virtual cards always; physical only if cardStatus == 4.
  static List<dynamic> _filterDisplayableCards(List<dynamic> cardList) {
    return cardList.where((card) {
      final cardStatus = card['cardStatus'];
      if (CardConstant.isVirtualCard(card)) return true;
      if (CardConstant.isPhysicalCard(card)) return cardStatus == 4;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cardListAsync = ref.watch(cardListProvider);
    final cardPricingState = ref.watch(cardPricingProvider);

    return cardListAsync.when(
      data: (cardList) {
        final displayableCards = _filterDisplayableCards(cardList);
        if (displayableCards.isNotEmpty) {
          final highlightId = ref.watch(cardIdToSelectProvider);
          return CardsScreen(
            cardList: cardList,
            highlightCardId: highlightId,
            onCardSelected: () {
              ref.read(cardIdToSelectProvider.notifier).selectCard(null);
            },
          );
        }

        return ChooseCard(
          controller: widget.controller,
          onTabChange: widget.onTabChange,
          cardListAsync: cardListAsync,
          cardPricingState: cardPricingState,
        );
      },
      loading: () => Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Lottie.asset(Assets.lottieLoadingAnimation, height: 100),
        ),
      ),
      error: (error, stack) => ChooseCard(
        controller: widget.controller,
        cardListAsync: cardListAsync,
        cardPricingState: cardPricingState,
      ),
    );
  }
}
