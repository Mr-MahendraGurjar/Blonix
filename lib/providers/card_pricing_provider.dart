import 'package:blonix/data/repository/card_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CardPricing {
  final String name;
  final String description;
  final int price;

  CardPricing({
    required this.name,
    required this.description,
    required this.price,
  });

  factory CardPricing.fromJson(Map<String, dynamic> json) {
    return CardPricing(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
    );
  }
}

class CardPricingState {
  final CardPricing? virtualCard;
  final CardPricing? physicalCard;
  final bool isLoading;
  final String? error;

  CardPricingState({
    this.virtualCard,
    this.physicalCard,
    this.isLoading = false,
    this.error,
  });

  CardPricingState copyWith({
    CardPricing? virtualCard,
    CardPricing? physicalCard,
    bool? isLoading,
    String? error,
  }) {
    return CardPricingState(
      virtualCard: virtualCard ?? this.virtualCard,
      physicalCard: physicalCard ?? this.physicalCard,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class CardPricingNotifier extends Notifier<CardPricingState> {
  final CardRepository _cardRepository = CardRepository();

  @override
  CardPricingState build() {
    return CardPricingState();
  }

  Future<void> fetchCardPricing() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          error: 'User not authenticated',
        );
        return;
      }

      final response = await _cardRepository.getCardPricing(token);
      final data = response['data'];

      final virtualCard = CardPricing.fromJson(data['virtualCard']);
      final physicalCard = CardPricing.fromJson(data['physicalCard']);

      state = state.copyWith(
        virtualCard: virtualCard,
        physicalCard: physicalCard,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      String errorMessage = 'Failed to fetch card pricing';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );
    }
  }
}

final cardPricingProvider = NotifierProvider<CardPricingNotifier, CardPricingState>(() {
  return CardPricingNotifier();
});
