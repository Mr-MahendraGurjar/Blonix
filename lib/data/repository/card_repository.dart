import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';

class CardRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> applyCard({
    required String token,
    required int cardCode,
    required String dialCode,
    required String phoneNumber,
    required String email,
    required Map<String, dynamic> billingAddress,
  }) async {
    final data = {
      "cardCode": cardCode,
      "dialCode": dialCode,
      "phoneNumber": phoneNumber,
      "email": email,
      "billingAddress": billingAddress,
    };

    return await _apiService.post(
      '/card/apply-card',
      data,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ),
    );
  }

  Future<dynamic> getCardPanHtml({
    required String token,
    required String cardId,
  }) async {
    return await _apiService.getCardPanHtml(token, cardId);
  }

  Future<Response> getCardList({
    required String token,
    int page = 1,
    int limit = 10,
  }) async {
    return await _apiService.get(
      '/card/card-list',
      queryParameters: {'page': page, 'limit': limit},
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> freezeCard({
    required String token,
    required String cardId,
  }) async {
    return await _apiService.freezeCard(token, cardId);
  }

  Future<dynamic> unfreezeCard({
    required String token,
    required String cardId,
  }) async {
    return await _apiService.unfreezeCard(token, cardId);
  }

  Future<dynamic> rechargeCard({
    required String token,
    required String cardId,
    required String amount,
  }) async {
    return await _apiService.rechargeCard(token, cardId, amount);
  }

  Future<dynamic> destroyCard({
    required String token,
    required String cardId,
  }) async {
    return await _apiService.destroyCard(token, cardId);
  }

  Future<dynamic> getCardLimitList({
    required String token,
    required String cardId,
  }) async {
    return await _apiService.getCardLimitList(token, cardId);
  }
}
