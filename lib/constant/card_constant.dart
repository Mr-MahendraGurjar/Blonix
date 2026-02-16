/// Card type codes used for identifying virtual vs physical from card-list API.
/// API returns [cardType]: 2 = virtual, 1 = physical.
class CardConstant {
  CardConstant._();

  /// Virtual card type (card-list API: cardType field).
  static const int virtualCardType = 2;

  /// Physical card type (card-list API: cardType field).
  static const int physicalCardType = 1;

  /// Returns cardType as int from a card map (handles int or string from API).
  static int? cardTypeValue(Map<String, dynamic>? card) {
    if (card == null) return null;
    final v = card['cardType'];
    if (v == null) return null;
    if (v is int) return v;
    if (v is String) return int.tryParse(v);
    return null;
  }

  /// True if card is virtual (cardType == 2).
  static bool isVirtualCard(Map<String, dynamic>? card) =>
      cardTypeValue(card) == virtualCardType;

  /// True if card is physical (cardType == 1).
  static bool isPhysicalCard(Map<String, dynamic>? card) =>
      cardTypeValue(card) == physicalCardType;
}
