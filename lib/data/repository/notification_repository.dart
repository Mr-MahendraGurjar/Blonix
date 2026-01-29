import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/data/network/api_service.dart';
import 'package:dio/dio.dart';

class NotificationRepository {
  final ApiService _apiService = ApiService();

  /// Get all notifications
  Future<dynamic> getNotifications({
    required String token,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstant.notifications,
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

  /// Get unread notification count
  Future<dynamic> getUnreadCount({
    required String token,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstant.notificationsUnreadCount,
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

  /// Get notification statistics
  Future<dynamic> getStats({
    required String token,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstant.notificationsStats,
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

  /// Mark a notification as read
  Future<dynamic> markAsRead({
    required String token,
    required String notificationId,
  }) async {
    try {
      final endpoint = ApiConstant.notificationRead.replaceAll(':id', notificationId);
      final response = await _apiService.patch(
        endpoint,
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

  /// Mark all notifications as read
  Future<dynamic> markAllAsRead({
    required String token,
  }) async {
    try {
      final response = await _apiService.patch(
        ApiConstant.notificationsReadAll,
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

  /// Delete a notification
  Future<dynamic> deleteNotification({
    required String token,
    required String notificationId,
  }) async {
    try {
      final endpoint = '${ApiConstant.notifications}/$notificationId';
      final response = await _apiService.delete(
        endpoint,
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
