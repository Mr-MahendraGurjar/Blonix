import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ThreeDSRepository {
  final ApiService _apiService;

  ThreeDSRepository(this._apiService);

  /// Submit 3DS verification response (approve or reject)
  Future<Map<String, dynamic>> submit3DSVerification({
    required String authId,
    required bool approve,
    required String token,
  }) async {
    try {
      debugPrint('🔐 [3DS Repository] Submitting verification - authId: $authId, approve: $approve');
      
      final response = await _apiService.post(
        ApiConstant.threeDSVerification,
        {
          'authId': authId,
          'approve': approve,
        },
        options: Options(
          headers: {
            'Cookie': 'blonixcard-token=$token',
          },
        ),
      );

      debugPrint('✅ [3DS Repository] Verification submitted successfully');
      return response;
    } catch (e) {
      debugPrint('❌ [3DS Repository] Verification error: $e');
      rethrow;
    }
  }
}
