/// Card type codes used for apply-card API and card list filtering.
/// API may return [cardCode] as int or string depending on endpoint.
class CardConstant {
  CardConstant._();

//// prod - 1303, 2100
//// staging - 1100, 2100


  /// Virtual card code (apply-card API and comparisons).
  static const int virtualCardCode = 1303;

  /// Physical card code (apply-card API and comparisons).
  static const int physicalCardCode = 2100;

  /// Virtual card code as string (when API returns cardCode as string).
  static const String virtualCardCodeStr = '1303';

  /// Physical card code as string (when API returns cardCode as string).
  static const String physicalCardCodeStr = '2100';
}
