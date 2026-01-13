import 'dart:developer';
import 'dart:io';

import 'package:blonix/data/network/api_service.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Repository for managing FCM (Firebase Cloud Messaging) operations
/// Handles token registration, refresh, and device management
class FcmRepository {
  final ApiService _apiService = ApiService();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  // Keys for SharedPreferences
  static const String _fcmTokenKey = 'fcm_token';
  static const String _lastTokenRegistrationKey = 'last_token_registration';

  /// Get current FCM token
  Future<String?> getFcmToken() async {
    try {
      final token = await _firebaseMessaging.getToken();
      if (token != null) {
        log('🔔 [FCM Repository] Token retrieved: ${token.substring(0, 20)}...');
      }
      return token;
    } catch (e) {
      log('❌ [FCM Repository] Error getting token: $e');
      return null;
    }
  }

  /// Get device information based on platform
  Future<Map<String, String>> getDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        return {
          'deviceId': androidInfo.id,
          'deviceName': '${androidInfo.brand} ${androidInfo.model}',
          'platform': 'android',
        };
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        return {
          'deviceId': iosInfo.identifierForVendor ?? 'unknown',
          'deviceName': '${iosInfo.name} ${iosInfo.model}',
          'platform': 'ios',
        };
      } else {
        return {
          'deviceId': 'web',
          'deviceName': 'Web Browser',
          'platform': 'web',
        };
      }
    } catch (e) {
      log('⚠️ [FCM Repository] Error getting device info: $e');
      return {
        'deviceId': 'unknown',
        'deviceName': 'Unknown Device',
        'platform': Platform.isAndroid
            ? 'android'
            : Platform.isIOS
                ? 'ios'
                : 'web',
      };
    }
  }

  /// Register FCM token with backend
  /// Returns true if registration was successful
  Future<bool> registerFcmToken({
    required String authToken,
    String? fcmToken,
  }) async {
    try {
      // Get FCM token if not provided
      final token = fcmToken ?? await getFcmToken();
      if (token == null) {
        log('⚠️ [FCM Repository] No FCM token available');
        return false;
      }

      // Check if token was recently registered (avoid duplicate registrations)
      if (await _isTokenRecentlyRegistered(token)) {
        log('✅ [FCM Repository] Token was recently registered, skipping');
        return true;
      }

      // Get device information
      final deviceInfo = await getDeviceInfo();

      log('📤 [FCM Repository] Registering token with backend...');
      log('   Device ID: ${deviceInfo['deviceId']}');
      log('   Device Name: ${deviceInfo['deviceName']}');
      log('   Platform: ${deviceInfo['platform']}');

      // Register token with backend
      final response = await _apiService.registerFcmToken(
        authToken,
        token,
        deviceId: deviceInfo['deviceId'],
        deviceName: deviceInfo['deviceName'],
        platform: deviceInfo['platform'],
      );

      log('✅ [FCM Repository] Token registered successfully');
      log('   Response: $response');

      // Save token and registration timestamp locally
      await _saveTokenLocally(token);
      await _saveRegistrationTimestamp();

      return true;
    } catch (e) {
      log('❌ [FCM Repository] Failed to register token: $e');
      return false;
    }
  }

  /// Handle FCM token refresh
  Future<void> handleTokenRefresh(String newToken) async {
    try {
      log('🔄 [FCM Repository] Handling token refresh');

      // Save new token locally
      await _saveTokenLocally(newToken);

      // Get auth token
      final prefs = await SharedPreferences.getInstance();
      final authToken = prefs.getString('token');

      if (authToken == null || authToken.isEmpty) {
        log('⚠️ [FCM Repository] User not authenticated, skipping registration');
        return;
      }

      // Register new token with backend
      await registerFcmToken(
        authToken: authToken,
        fcmToken: newToken,
      );
    } catch (e) {
      log('❌ [FCM Repository] Error handling token refresh: $e');
    }
  }

  /// Delete FCM token (call on logout)
  Future<void> deleteFcmToken() async {
    try {
      await _firebaseMessaging.deleteToken();

      // Clear local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_fcmTokenKey);
      await prefs.remove(_lastTokenRegistrationKey);

      log('🗑️ [FCM Repository] Token deleted successfully');
    } catch (e) {
      log('❌ [FCM Repository] Error deleting token: $e');
    }
  }

  /// Check if token needs to be re-registered
  /// Returns true if token was recently registered (within 24 hours)
  Future<bool> _isTokenRecentlyRegistered(String currentToken) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastRegistration = prefs.getString(_lastTokenRegistrationKey);
      final savedToken = prefs.getString(_fcmTokenKey);

      // Check if it's the same token and was registered recently
      if (lastRegistration != null && savedToken == currentToken) {
        final lastTime = DateTime.tryParse(lastRegistration);
        if (lastTime != null &&
            DateTime.now().difference(lastTime).inHours < 24) {
          return true;
        }
      }

      return false;
    } catch (e) {
      log('⚠️ [FCM Repository] Error checking token registration: $e');
      return false;
    }
  }

  /// Save FCM token to local storage
  Future<void> _saveTokenLocally(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fcmTokenKey, token);
      log('💾 [FCM Repository] Token saved locally');
    } catch (e) {
      log('❌ [FCM Repository] Error saving token locally: $e');
    }
  }

  /// Save registration timestamp to local storage
  Future<void> _saveRegistrationTimestamp() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _lastTokenRegistrationKey,
        DateTime.now().toIso8601String(),
      );
      log('💾 [FCM Repository] Registration timestamp saved');
    } catch (e) {
      log('❌ [FCM Repository] Error saving registration timestamp: $e');
    }
  }

  /// Get saved FCM token from local storage
  Future<String?> getSavedToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_fcmTokenKey);
    } catch (e) {
      log('❌ [FCM Repository] Error getting saved token: $e');
      return null;
    }
  }

  /// Force re-registration of FCM token
  /// Useful when token registration fails or needs to be updated
  Future<bool> forceReregisterToken(String authToken) async {
    try {
      // Clear last registration timestamp
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_lastTokenRegistrationKey);

      // Register token
      return await registerFcmToken(authToken: authToken);
    } catch (e) {
      log('❌ [FCM Repository] Error force re-registering token: $e');
      return false;
    }
  }
}
