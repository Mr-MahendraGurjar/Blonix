import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ExchangeRateRepository {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.coingecko.com/api/v3',
      headers: {'Content-Type': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  /// Fetch USDT price in USD using CoinGecko API
  /// Returns the price as a double
  Future<double> getUsdtToUsdRate() async {
    try {
      final response = await _dio.get(
        '/simple/price',
        queryParameters: {
          'ids': 'tether',
          'vs_currencies': 'usd',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final tetherData = data['tether'] as Map<String, dynamic>;
        final usdPrice = tetherData['usd'] as num;
        return usdPrice.toDouble();
      } else {
        throw Exception('Failed to fetch exchange rate');
      }
    } catch (e) {
      // If API fails, return 1.0 as USDT is typically pegged to USD
      if (e is DioException) {
        debugPrint('⚠️ [ExchangeRate] Failed to fetch USDT rate: ${e.message}');
      }
      return 1.0; // Default to 1:1 ratio
    }
  }

  /// Fetch USDC price in USD using CoinGecko API
  /// Returns the price as a double
  Future<double> getUsdcToUsdRate() async {
    try {
      final response = await _dio.get(
        '/simple/price',
        queryParameters: {
          'ids': 'usd-coin',
          'vs_currencies': 'usd',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final usdcData = data['usd-coin'] as Map<String, dynamic>;
        final usdPrice = usdcData['usd'] as num;
        return usdPrice.toDouble();
      } else {
        throw Exception('Failed to fetch exchange rate');
      }
    } catch (e) {
      // If API fails, return 1.0 as USDC is typically pegged to USD
      if (e is DioException) {
        debugPrint('⚠️ [ExchangeRate] Failed to fetch USDC rate: ${e.message}');
      }
      return 1.0; // Default to 1:1 ratio
    }
  }
}
