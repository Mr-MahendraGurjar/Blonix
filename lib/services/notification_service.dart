import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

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
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Android channel definition
  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
        'high_importance_channel', // id
        'High Importance Notifications', // title
        description:
            'This channel is used for important notifications.', // description
        importance: Importance.high,
      );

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
    log('FCM Token: $token');

    // Listen to token refreshes
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      log('FCM Token Refreshed: $newToken');
      // TODO: Save new token to backend
    });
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
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_androidChannel);
    }

    // Initialization Settings
    // NOTE: '@mipmap/ic_launcher' is the default icon. Change if you have a custom one.
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
          requestSoundPermission: true,
          requestBadgePermission: true,
          requestAlertPermission: true,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsDarwin,
        );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse:
          (NotificationResponse notificationResponse) {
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
    // Navigate to specific screen based on message.data
    log('Handling message open: ${message.data}');
  }

  // Show a local notification using flutter_local_notifications
  void _showLocalNotification(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    // Only show local notification on Android
    // On iOS, we rely on setForegroundNotificationPresentationOptions to show the system alert
    if (Platform.isAndroid && notification != null && android != null) {
      _flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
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
