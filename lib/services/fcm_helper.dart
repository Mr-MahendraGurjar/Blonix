import 'dart:developer';
import 'package:blonix/data/repository/fcm_repository.dart';
import 'package:blonix/services/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Simple helper class for FCM operations
/// Provides easy-to-use methods for common FCM tasks
class FcmHelper {
  static final FcmHelper _instance = FcmHelper._internal();
  factory FcmHelper() => _instance;
  FcmHelper._internal();

  final NotificationService _notificationService = NotificationService();
  final FcmRepository _fcmRepository = FcmRepository();

  /// Initialize FCM (call in main.dart)
  /// This is already called in your main.dart
  Future<void> initialize() async {
    try {
      await _notificationService.init();
      log('✅ [FCM Helper] Initialized successfully');
    } catch (e) {
      log('❌ [FCM Helper] Initialization failed: $e');
    }
  }

  /// Register FCM token after login
  /// Call this after successful login/OTP verification
  ///
  /// Example:
  /// ```dart
  /// await FcmHelper().registerAfterLogin();
  /// ```
  Future<bool> registerAfterLogin() async {
    try {
      log('📤 [FCM Helper] Registering token after login...');
      final success = await _notificationService.registerToken();

      if (success) {
        log('✅ [FCM Helper] Token registered successfully');
      } else {
        log('⚠️ [FCM Helper] Token registration failed');
      }

      return success;
    } catch (e) {
      log('❌ [FCM Helper] Registration error: $e');
      return false;
    }
  }

  /// Delete FCM token before logout
  /// Call this when user logs out
  ///
  /// Example:
  /// ```dart
  /// await FcmHelper().unregisterOnLogout();
  /// ```
  Future<void> unregisterOnLogout() async {
    try {
      log('🗑️ [FCM Helper] Deleting token on logout...');
      await _notificationService.deleteToken();
      log('✅ [FCM Helper] Token deleted successfully');
    } catch (e) {
      log('❌ [FCM Helper] Token deletion error: $e');
    }
  }

  /// Get current FCM token
  /// Useful for debugging or manual operations
  ///
  /// Example:
  /// ```dart
  /// final token = await FcmHelper().getToken();
  /// print('Current FCM Token: $token');
  /// ```
  Future<String?> getToken() async {
    try {
      final token = await _fcmRepository.getFcmToken();
      if (token != null) {
        log('📱 [FCM Helper] Token retrieved: ${token.substring(0, 20)}...');
      }
      return token;
    } catch (e) {
      log('❌ [FCM Helper] Error getting token: $e');
      return null;
    }
  }

  /// Check if user has granted notification permissions
  ///
  /// Example:
  /// ```dart
  /// final hasPermission = await FcmHelper().hasNotificationPermission();
  /// if (!hasPermission) {
  ///   // Show permission request UI
  /// }
  /// ```
  Future<bool> hasNotificationPermission() async {
    try {
      final settings = await FirebaseMessaging.instance.getNotificationSettings();
      final hasPermission = settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      log('🔔 [FCM Helper] Notification permission: $hasPermission');
      return hasPermission;
    } catch (e) {
      log('❌ [FCM Helper] Error checking permission: $e');
      return false;
    }
  }

  /// Request notification permissions
  /// Call this if permissions are not granted
  ///
  /// Example:
  /// ```dart
  /// final granted = await FcmHelper().requestPermission();
  /// if (granted) {
  ///   // Proceed with FCM registration
  /// }
  /// ```
  Future<bool> requestPermission() async {
    try {
      final settings = await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      final granted = settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      log('🔔 [FCM Helper] Permission ${granted ? "granted" : "denied"}');
      return granted;
    } catch (e) {
      log('❌ [FCM Helper] Error requesting permission: $e');
      return false;
    }
  }

  /// Force re-register FCM token
  /// Useful if registration fails or needs to be updated
  ///
  /// Example:
  /// ```dart
  /// await FcmHelper().forceReregister();
  /// ```
  Future<bool> forceReregister() async {
    try {
      log('🔄 [FCM Helper] Force re-registering token...');

      final prefs = await SharedPreferences.getInstance();
      final authToken = prefs.getString('token');

      if (authToken == null || authToken.isEmpty) {
        log('⚠️ [FCM Helper] No auth token available');
        return false;
      }

      final success = await _fcmRepository.forceReregisterToken(authToken);

      if (success) {
        log('✅ [FCM Helper] Token re-registered successfully');
      } else {
        log('❌ [FCM Helper] Token re-registration failed');
      }

      return success;
    } catch (e) {
      log('❌ [FCM Helper] Re-registration error: $e');
      return false;
    }
  }

  /// Get device information
  /// Returns device ID, name, and platform
  ///
  /// Example:
  /// ```dart
  /// final deviceInfo = await FcmHelper().getDeviceInfo();
  /// print('Device: ${deviceInfo['deviceName']} (${deviceInfo['platform']})');
  /// ```
  Future<Map<String, String>> getDeviceInfo() async {
    try {
      final deviceInfo = await _fcmRepository.getDeviceInfo();
      log('📱 [FCM Helper] Device: ${deviceInfo['deviceName']} (${deviceInfo['platform']})');
      return deviceInfo;
    } catch (e) {
      log('❌ [FCM Helper] Error getting device info: $e');
      return {
        'deviceId': 'unknown',
        'deviceName': 'Unknown Device',
        'platform': 'unknown',
      };
    }
  }

  /// Print FCM status for debugging
  /// Shows token, permission status, and device info
  ///
  /// Example:
  /// ```dart
  /// await FcmHelper().printStatus();
  /// ```
  Future<void> printStatus() async {
    log('📊 [FCM Helper] ===== FCM STATUS =====');

    try {
      // Check permission
      final hasPermission = await hasNotificationPermission();
      log('   Permission: ${hasPermission ? "✅ Granted" : "❌ Denied"}');

      // Get token
      final token = await getToken();
      if (token != null) {
        log('   Token: ${token.substring(0, 30)}...');
      } else {
        log('   Token: ❌ Not available');
      }

      // Get device info
      final deviceInfo = await getDeviceInfo();
      log('   Device: ${deviceInfo['deviceName']}');
      log('   Platform: ${deviceInfo['platform']}');
      log('   Device ID: ${deviceInfo['deviceId']}');

      // Check auth status
      final prefs = await SharedPreferences.getInstance();
      final authToken = prefs.getString('token');
      log('   Auth Token: ${authToken != null ? "✅ Available" : "❌ Not available"}');

      log('===========================');
    } catch (e) {
      log('❌ [FCM Helper] Error printing status: $e');
    }
  }

  /// Setup notification tap handler
  /// Call this in main.dart to handle notification taps
  ///
  /// Example:
  /// ```dart
  /// FcmHelper().setupNotificationTapHandler(
  ///   onNotificationTap: (data) {
  ///     // Handle notification tap
  ///     print('Notification tapped: $data');
  ///   },
  /// );
  /// ```
  void setupNotificationTapHandler({
    required Function(Map<String, dynamic> data) onNotificationTap,
  }) {
    // Handle notification when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log('📬 [FCM Helper] Notification tapped (background)');
      onNotificationTap(message.data);
    });

    // Handle notification when app is terminated
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        log('📬 [FCM Helper] Notification tapped (terminated)');
        onNotificationTap(message.data);
      }
    });

    log('✅ [FCM Helper] Notification tap handler setup complete');
  }

  /// Setup foreground notification handler
  /// Call this in main.dart to handle notifications when app is in foreground
  ///
  /// Example:
  /// ```dart
  /// FcmHelper().setupForegroundNotificationHandler(
  ///   onNotificationReceived: (notification, data) {
  ///     print('Received: ${notification.title}');
  ///   },
  /// );
  /// ```
  void setupForegroundNotificationHandler({
    required Function(RemoteNotification? notification, Map<String, dynamic> data)
        onNotificationReceived,
  }) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('📬 [FCM Helper] Notification received in foreground');
      log('   Title: ${message.notification?.title}');
      log('   Body: ${message.notification?.body}');
      log('   Data: ${message.data}');

      onNotificationReceived(message.notification, message.data);
    });

    log('✅ [FCM Helper] Foreground notification handler setup complete');
  }
}
