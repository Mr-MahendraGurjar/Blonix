import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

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
    String? promoCode,
  }) async {
    final data = {
      "cardCode": cardCode,
      "dialCode": dialCode,
      "phoneNumber": phoneNumber,
      "email": email,
      if (isVirtual) "billingAddress": address else "postalAddress": address,
      if (promoCode != null && promoCode.isNotEmpty) "promoCode": promoCode,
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
    // Dynamic: Start from a very early date to capture ALL transactions
    final startDate = DateTime(
      2020,
      1,
      1,
    ); // Start from 2020 to capture all historical data
    final endDate = DateTime(
      now.year + 1,
      12,
      31,
      23,
      59,
      59,
    ); // Extend to next year

    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    debugPrint('📅 [Transaction History] Date Range: $startDateStr to $endDateStr');

    final data = {
      "cardId": cardId,
      "page": page,
      "limit": limit,
      "createTimeStart": createTimeStart ?? startDateStr,
      "createTimeEnd": createTimeEnd ?? endDateStr,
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

  Future<dynamic> activateCard({
    required String token,
    required String cardId,
    required String activeCode,
  }) async {
    final data = {"cardId": cardId, "activeCode": activeCode};

    return await _apiService.post(
      '/card/activate-card',
      data,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> getCardPin({
    required String token,
    required String cardId,
  }) async {
    final data = {"cardId": cardId};

    return await _apiService.post(
      '/card/card-pin',
      data,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> getCardPricing(String token) async {
    try {
      final response = await _apiService.get(
        ApiConstant.cardPricing,
        options: Options(
          headers: {
            'Cookie': 'blonixcard-token=$token',
          },
        ),
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> calculateRechargeFee({
    required String token,
    required String cardId,
    required double amount,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstant.calculateRechargeFee,
        {
          'cardId': cardId,
          'amount': amount,
        },
        options: Options(
          headers: {
            'Cookie': 'blonixcard-token=$token',
            'Content-Type': 'application/json',
          },
        ),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> previewPromoCode({
    required String token,
    required String promoCode,
    required String cardType,
  }) async {
    final data = {
      "promoCode": promoCode,
      "cardType": cardType,
    };

    return await _apiService.post(
      ApiConstant.previewPromoCode,
      data,
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
          'Content-Type': 'application/json',
        },
      ),
    );
  }
}
