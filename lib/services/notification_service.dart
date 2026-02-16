import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:blonix/data/network/api_service.dart';
import 'package:blonix/main.dart';
import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/view/screens/dashboard/notifications_screen.dart';
import 'package:blonix/view/screens/three_ds_verification/three_ds_screen.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Top-level function for background handling
// Must be outside the class and annotated
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log('Handling a background message: ${message.messageId}');
}

class NotificationService {
  // Singleton pattern to ensure one instance management
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final ApiService _apiService = ApiService();
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  // Android channel definition
  static const AndroidNotificationChannel _androidChannel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: 'This channel is used for important notifications.', // description
    importance: Importance.high,
  );

  // Keys for SharedPreferences
  static const String _fcmTokenKey = 'fcm_token';
  static const String _lastTokenRegistrationKey = 'last_token_registration';

  /// Initialize the notification service
  /// Call this early in the app lifecycle (e.g. main.dart)
  Future<void> init() async {
    // 1. Request Permission
    await _requestPermission();

    // 2. Setup Local Notifications (essential for Foreground notifications on Android)
    await _setupLocalNotifications();

    // 3. Register Background Handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // 4. Handle Incoming Messages (Foreground, Background, Terminated)
    _setupMessageHandlers();

    // 5. Retrieve Token (for debugging or backend registration)
    final token = await _firebaseMessaging.getToken();
    log('🔔 [FCM] Token: $token');

    if (token != null) {
      // Save token locally
      await _saveTokenLocally(token);

      // Try to register with backend if user is authenticated
      await _registerTokenWithBackend(token);
    }

    // Listen to token refreshes
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      log('🔔 [FCM] Token Refreshed: $newToken');
      _handleTokenRefresh(newToken);
    });
  }

  /// Register or re-register FCM token with backend (call after login)
  Future<bool> registerToken() async {
    try {
      final token = await _firebaseMessaging.getToken();
      if (token == null) {
        log('⚠️ [FCM] No FCM token available');
        return false;
      }

      return await _registerTokenWithBackend(token);
    } catch (e) {
      log('❌ [FCM] Error registering token: $e');
      return false;
    }
  }

  /// Handle token refresh
  Future<void> _handleTokenRefresh(String newToken) async {
    try {
      // Save token locally
      await _saveTokenLocally(newToken);

      // Register new token with backend
      await _registerTokenWithBackend(newToken);
    } catch (e) {
      log('❌ [FCM] Error handling token refresh: $e');
    }
  }

  /// Save FCM token locally
  Future<void> _saveTokenLocally(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fcmTokenKey, token);
      log('💾 [FCM] Token saved locally');
    } catch (e) {
      log('❌ [FCM] Error saving token locally: $e');
    }
  }

  /// Get device information
  Future<Map<String, String>> _getDeviceInfo() async {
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
        return {'deviceId': 'web', 'deviceName': 'Web Browser', 'platform': 'web'};
      }
    } catch (e) {
      log('⚠️ [FCM] Error getting device info: $e');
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
  Future<bool> _registerTokenWithBackend(String fcmToken) async {
    try {
      // Check if user is authenticated
      final prefs = await SharedPreferences.getInstance();
      final authToken = prefs.getString('token');

      if (authToken == null || authToken.isEmpty) {
        log('⚠️ [FCM] User not authenticated, skipping token registration');
        return false;
      }

      // Check if token was recently registered (avoid duplicate registrations)
      final lastRegistration = prefs.getString(_lastTokenRegistrationKey);
      final savedToken = prefs.getString(_fcmTokenKey);

      if (lastRegistration != null && savedToken == fcmToken) {
        final lastTime = DateTime.tryParse(lastRegistration);
        if (lastTime != null && DateTime.now().difference(lastTime).inHours < 24) {
          log('✅ [FCM] Token was recently registered, skipping');
          return true;
        }
      }

      // Get device information
      final deviceInfo = await _getDeviceInfo();

      log('📤 [FCM] Registering token with backend...');
      log('   Device ID: ${deviceInfo['deviceId']}');
      log('   Device Name: ${deviceInfo['deviceName']}');
      log('   Platform: ${deviceInfo['platform']}');

      // Register token with backend
      final response = await _apiService.registerFcmToken(
        authToken,
        fcmToken,
        deviceId: deviceInfo['deviceId'],
        deviceName: deviceInfo['deviceName'],
        platform: deviceInfo['platform'],
      );

      log('✅ [FCM] Token registered successfully: $response');

      // Save registration timestamp
      await prefs.setString(_lastTokenRegistrationKey, DateTime.now().toIso8601String());

      return true;
    } catch (e) {
      log('❌ [FCM] Failed to register token with backend: $e');
      return false;
    }
  }

  /// Get current FCM token
  Future<String?> getToken() async {
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      log('❌ [FCM] Error getting token: $e');
      return null;
    }
  }

  /// Delete FCM token (call on logout)
  Future<void> deleteToken() async {
    try {
      await _firebaseMessaging.deleteToken();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_fcmTokenKey);
      await prefs.remove(_lastTokenRegistrationKey);
      log('🗑️ [FCM] Token deleted');
    } catch (e) {
      log('❌ [FCM] Error deleting token: $e');
    }
  }

  Future<void> _requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    log('User granted permission: ${settings.authorizationStatus}');
  }

  Future<void> _setupLocalNotifications() async {
    // Create Android Notification Channel
    if (Platform.isAndroid) {
      await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_androidChannel);
    }

    // Initialization Settings
    // NOTE: '@mipmap/ic_launcher' is the default icon. Change if you have a custom one.
    const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings(
      '@mipmap/launcher_icon',
    );

    const DarwinInitializationSettings initializationSettingsDarwin = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse notificationResponse) {
        log('Local notification tapped: ${notificationResponse.payload}');
        // Handle navigation here based on payload
      },
    );

    // Update iOS Foreground presentation options
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  void _setupMessageHandlers() {
    // 1. Foreground State
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Got a message whilst in the foreground!');
      log('Message data: ${message.data}');

      if (message.notification != null) {
        log('Message also contained a notification: ${message.notification}');
        _showLocalNotification(message);
      }
    });

    // 2. Background State (App Open but in background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log('A new onMessageOpenedApp event was published!');
      _handleMessageOpen(message);
    });

    // 3. Terminated State check
    _firebaseMessaging.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        log('App opened from terminated state: ${message.messageId}');
        _handleMessageOpen(message);
      }
    });
  }

  /// Triggered when a user taps a notification (from background or terminated)
  void _handleMessageOpen(RemoteMessage message) {
    try {
      log('📬 [FCM] Handling notification tap: ${message.data}');

      final type = message.data['type'];

      // Handle different notification types
      switch (type) {
        case '3ds_verification_required':
          _handle3DSVerificationNotification(message);
          break;

        case 'transaction':
          log('📬 [FCM] Transaction notification tapped');
          // TODO: Navigate to transaction detail screen
          break;

        case 'card_status':
          log('📬 [FCM] Card status notification tapped');
          // TODO: Navigate to card screen
          break;

        default:
          log('📬 [FCM] Unknown notification type: $type - navigating to notifications');
          _navigateToNotificationsScreen();
          break;
      }
    } catch (e) {
      log('❌ [FCM] Error handling notification tap: $e');
    }
  }

  /// Fallback: navigate to notifications screen when type is unknown or unhandled
  void _navigateToNotificationsScreen() {
    if (navigatorKey.currentState == null) return;
    navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
    log('✅ [FCM] Navigated to notifications screen');
  }

  /// Handle 3DS verification notification tap
  void _handle3DSVerificationNotification(RemoteMessage message) {
    try {
      final data = message.data;

      // Parse expiresInSeconds as int
      int expiresInSeconds = 0;
      if (data['expiresInSeconds'] != null) {
        expiresInSeconds = int.tryParse(data['expiresInSeconds'].toString()) ?? 0;
      }

      // Create ThreeDSModel from notification data
      final verification = ThreeDSModel(
        type: data['type'] ?? '3ds_verification_required',
        title: message.notification?.title ?? '3DS Verification Required',
        message: message.notification?.body ?? 'Please verify your transaction',
        authId: data['authId'] ?? '',
        cardId: data['cardId'] ?? '',
        transactionAmount: data['transactionAmount']?.toString() ?? '0',
        transactionCurrency: data['transactionCurrency'] ?? '',
        cardPan: data['cardPan'] ?? '**** ****',
        merchantName: data['merchantName'] ?? 'Merchant',
        expiresAt: data['expiresAt'] ?? '',
        expiresInSeconds: expiresInSeconds,
        createdAt: data['createdAt'] ?? DateTime.now().toIso8601String(),
        actionRequired: data['actionRequired'] ?? 'verify',
      );

      log('🔐 [FCM] Navigating to 3DS verification screen');
      log('   Auth ID: ${verification.authId}');
      log('   Amount: ${verification.transactionAmount} ${verification.transactionCurrency}');
      log('   Expires in: ${verification.expiresInSeconds}s');

      // Navigate to 3DS verification screen using navigatorKey
      // Only works for background state (app is already running)
      // For terminated state, dashboard will handle it via getInitialMessage()
      if (navigatorKey.currentState != null) {
        navigatorKey.currentState!.push(
          MaterialPageRoute(
            builder: (context) => ThreeDSScreen(verification: verification),
            fullscreenDialog: true,
          ),
        );
        log('✅ [FCM] 3DS verification screen opened from notification (background)');
      } else {
        log('⚠️ [FCM] Navigator not ready - will be handled by dashboard on startup');
      }
    } catch (e) {
      log('❌ [FCM] Error handling 3DS verification notification: $e');
    }
  }

  // Show a local notification using flutter_local_notifications
  void _showLocalNotification(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    // Only show local notification on Android
    // On iOS, we rely on setForegroundNotificationPresentationOptions to show the system alert
    if (Platform.isAndroid && notification != null && android != null) {
      _flutterLocalNotificationsPlugin.show(
        id: notification.hashCode,
        title: notification.title,
        body: notification.body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _androidChannel.id,
            _androidChannel.name,
            channelDescription: _androidChannel.description,
            icon: '@mipmap/launcher_icon', // Ensure this drawable exists
            priority: Priority.high,
            importance: Importance.high,
          ),
        ),
        payload: jsonEncode(message.data),
      );
    }
  }
}
