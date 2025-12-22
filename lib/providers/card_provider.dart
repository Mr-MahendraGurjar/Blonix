import 'package:blonix/data/repository/card_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final cardListProvider = FutureProvider.autoDispose<List<dynamic>>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  if (token == null) {
    return [];
  }

  try {
    final repository = CardRepository();
    final response = await repository.getCardList(token: token);
    // Logic from previous CardRoot
    // response.data['data']['data']['list']
    final data = response.data['data'];
    return data['list'] ?? [];
  } catch (e) {
    // If error, return empty list or rethrow?
    // Rethrow to let UI handle error state if needed, or return empty list to show "Choose Card"
    // Usually better to return empty list if fetch fails or handle explicitly.
    // For now, let's rethrow to see errors in debug if any, or follow existing pattern.
    // Existing pattern was catch -> empty list implicitly (since _cardList was empty init).
    // Let's return empty list on error to fallback to ChooseCard safely.
    return [];
  }
});

class CardSelectionNotifier extends Notifier<String?> {
  @override
  String? build() {
    return null;
  }

  void selectCard(String? cardId) {
    state = cardId;
  }
}

final cardIdToSelectProvider = NotifierProvider<CardSelectionNotifier, String?>(
  () {
    return CardSelectionNotifier();
  },
);
