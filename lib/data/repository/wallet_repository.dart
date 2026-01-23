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

  Future<dynamic> getWithdrawals({
    required String token,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstant.withdrawals,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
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

  Future<dynamic> getDeposits({
    required String token,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstant.deposits,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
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

  Future<dynamic> transfer({
    required String token,
    required String toUniqueId,
    required String amount,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstant.transfer,
        {
          'recipientIdentifier': toUniqueId,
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

  Future<dynamic> getTransfers({
    required String token,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstant.transfers,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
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
}
