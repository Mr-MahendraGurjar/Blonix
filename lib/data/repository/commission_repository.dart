import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';

class CommissionRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> getCommissionBalance(String token) async {
    try {
      final response = await _apiService.get(
        ApiConstant.commissionBalance,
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

  Future<dynamic> claimCommission({
    required String token,
    required double amount,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstant.commissionClaim,
        {'amount': amount},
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
}
