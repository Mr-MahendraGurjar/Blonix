import 'dart:io';
import 'package:blonix/data/network/api_service.dart';

class VerificationRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> submitKyc({
    required String token,
    required String countryArea,
    required String firstNameEn,
    required String lastNameEn,
    required String birthday,
    required String identityCardType,
    required String identityCard,
    required bool cardHasNoExpiry,
    String? identityCardValidityTime,
    required File frontImage,
    File? backImage,
  }) async {
    final data = {
      'countryArea': countryArea,
      'firstNameEn': firstNameEn,
      'lastNameEn': lastNameEn,
      'birthday': birthday,
      'identityCardType': identityCardType,
      'identityCard': identityCard,
      'cardHasNoExpiry': cardHasNoExpiry,
      if (!cardHasNoExpiry)
        'identityCardValidityTime': identityCardValidityTime ?? '',
    };

    return await _apiService.submitKyc(token, data, frontImage, backImage);
  }

  Future<dynamic> getLivenessUrl(String token) async {
    return await _apiService.getLivenessUrl(token);
  }

  Future<dynamic> getLivenessStatus(String token) async {
    return await _apiService.getLivenessStatus(token);
  }

  Future<dynamic> getKycStatus(String token) async {
    return await _apiService.getKycStatus(token);
  }
}
