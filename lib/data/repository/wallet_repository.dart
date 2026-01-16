import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';

class WalletRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> getWallet(String token) async {
    try {
      final response = await _apiService.get(
        ApiConstant.wallet,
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

  Future<dynamic> withdraw({
    required String token,
    required String toAddress,
    required String amount,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstant.withdraw,
        {
          'toAddress': toAddress,
          'amount': amount,
        },
        options: Options(
          headers: {
            'Cookie': 'blonixcard-token=$token',
          },
        ),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
