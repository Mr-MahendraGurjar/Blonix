import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/screens/dashboard/cards/cards_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

class CardRoot extends ConsumerStatefulWidget {
  const CardRoot({super.key, this.controller});
  final ScrollController? controller;

  @override
  ConsumerState<CardRoot> createState() => _CardRootState();
}

class _CardRootState extends ConsumerState<CardRoot> {
  @override
  Widget build(BuildContext context) {
    final cardListAsync = ref.watch(cardListProvider);

    return cardListAsync.when(
      data: (cardList) {
        if (cardList.isNotEmpty) {
          return CardsScreen(cardList: cardList);
        }
        return ChooseCard(controller: widget.controller);
      },
      loading: () => Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Lottie.asset(Assets.lottieLoadingAnimation, height: 100),
        ),
      ),
      error: (error, stack) => ChooseCard(controller: widget.controller),
    );
  }
}
