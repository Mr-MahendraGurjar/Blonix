import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';

class DeviceRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> getDevices(String token) async {
    try {
      final response = await _apiService.get(
        ApiConstant.devices,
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

  Future<dynamic> removeDevice(String token, String deviceId) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstant.devices}/$deviceId',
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

  Future<dynamic> logoutAllDevices(String token) async {
    try {
      final response = await _apiService.post(
        '${ApiConstant.devices}/logout-all',
        {},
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

