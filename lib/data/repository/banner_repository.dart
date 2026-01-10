import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';

class BannerRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> getBanners(String token, String bannerType) async {
    try {
      final response = await _apiService.get(
        ApiConstant.banners,
        queryParameters: {'bannerType': bannerType},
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
