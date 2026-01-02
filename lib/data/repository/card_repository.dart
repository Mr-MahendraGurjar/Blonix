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
    required Map<String, dynamic> address,
    required bool isVirtual,
  }) async {
    final data = {
      "cardCode": cardCode,
      "dialCode": dialCode,
      "phoneNumber": phoneNumber,
      "email": email,
      if (isVirtual)
        "billingAddress": address
      else
        "postalAddress": address,
    };

    return await _apiService.post(
      '/card/apply-card',
      data,
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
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

  Future<dynamic> getTransactionHistory({
    required String token,
    required String cardId,
    required int page,
    required int limit,
    String? createTimeStart,
    String? createTimeEnd,
  }) async {
    final now = DateTime.now();
    final startOfYear = DateTime(now.year, 1, 1);
    final endOfYear = DateTime(now.year, 12, 31, 23, 59, 59);

    final data = {
      "cardId": cardId,
      "page": page,
      "limit": limit,
      "createTimeStart": createTimeStart ??
          "${startOfYear.year}-${startOfYear.month.toString().padLeft(2, '0')}-${startOfYear.day.toString().padLeft(2, '0')} 00:00:00",
      "createTimeEnd": createTimeEnd ??
          "${endOfYear.year}-${endOfYear.month.toString().padLeft(2, '0')}-${endOfYear.day.toString().padLeft(2, '0')} 23:59:59",
    };

    return await _apiService.post(
      '/card/bill-page',
      data,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> bindCard({
    required String token,
    required String activeCode,
    required String cardNumber,
    required String address,
    required String countryArea,
    required String city,
    required String postCode,
    required String dialCode,
    required String phoneNumber,
    required String email,
  }) async {
    final data = {
      "activeCode": activeCode,
      "cardNumber": cardNumber,
      "address": address,
      "countryArea": countryArea,
      "city": city,
      "postCode": postCode,
      "dialCode": int.tryParse(dialCode) ?? dialCode,
      "phoneNumber": phoneNumber,
      "email": email,
    };

    return await _apiService.post(
      '/card/bind-card',
      data,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }
}
