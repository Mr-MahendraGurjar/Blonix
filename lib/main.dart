import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/providers/three_ds_provider.dart';
import 'package:blonix/services/socket_service.dart';
import 'package:blonix/view/screens/three_ds_verification/three_ds_screen.dart';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upgrader/upgrader.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

import 'firebase_options.dart';
import 'i18n/strings.g.dart';
import 'services/notification_service.dart';
import 'view/screens/launch/splash_screen.dart';

// Global navigator key for navigation from anywhere in the app
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  try {
    await NotificationService().init();
  } on Exception catch (e) {
    debugPrint(e.toString());
  }

  // Load saved locale before running the app
  await _loadSavedLocale();

  // Global fix for Android 15/16 edge-to-edge: respect system insets so content
  // is not drawn under status bar, navigation bar, or display cutouts.
  await _setupEdgeToEdge();

  // Initialize Socket.IO service for 3DS verification
  _initializeSocketService();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(TranslationProvider(child: const ProviderScope(child: MyApp())));
  });
}

/// Configures edge-to-edge display and transparent system UI so that a single
/// global [SafeArea] in [MaterialApp.builder] correctly insets content on
/// Android 15/16 (and other devices with notches/gesture bars).
Future<void> _setupEdgeToEdge() async {
  if (!Platform.isAndroid) return;
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );
}

Future<void> _loadSavedLocale() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString('selected_locale');
    debugPrint('Loading saved locale: $savedLocale');

    if (savedLocale != null && savedLocale.isNotEmpty) {
      // Map string to AppLocale
      AppLocale? locale;
      switch (savedLocale) {
        case 'en':
          locale = AppLocale.en;
          break;
        case 'ar':
          locale = AppLocale.ar;
          break;
        case 'es':
          locale = AppLocale.es;
          break;
        case 'fr':
          locale = AppLocale.fr;
          break;
        case 'hi':
          locale = AppLocale.hi;
          break;
        case 'ja':
          locale = AppLocale.ja;
          break;
        case 'ko':
          locale = AppLocale.ko;
          break;
        case 'pl':
          locale = AppLocale.pl;
          break;
        case 'pt':
          locale = AppLocale.pt;
          break;
        case 'ro':
          locale = AppLocale.ro;
          break;
        case 'th':
          locale = AppLocale.th;
          break;
        case 'tr':
          locale = AppLocale.tr;
          break;
      }
      if (locale != null) {
        // Use async setLocale to ensure deferred libraries are loaded
        await LocaleSettings.setLocale(locale);
        debugPrint('Locale set to: ${locale.languageCode}');
      } else {
        debugPrint('Locale not found for: $savedLocale, defaulting to English');
        await LocaleSettings.setLocale(AppLocale.en);
      }
    } else {
      debugPrint('No saved locale found, defaulting to English');
      // Default to English if no saved preference (don't use device locale to avoid conflicts)
      await LocaleSettings.setLocale(AppLocale.en);
    }
  } catch (e) {
    debugPrint('Error loading saved locale: $e');
    // Fallback to English
    await LocaleSettings.setLocale(AppLocale.en);
  }
}

/// Initialize Socket.IO service
void _initializeSocketService() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      debugPrint('🔌 [Main] Initializing Socket.IO service');

      // Connect to socket
      await SocketService().connect(token: token);

      // Note: 3DS event listener is setup in MyApp._setupSocketListener()
      // to have access to the provider ref and proper context

      debugPrint('✅ [Main] Socket.IO service initialized successfully');
    } else {
      debugPrint(
        '⚠️ [Main] No authentication token found, skipping socket initialization',
      );
    }
  } catch (e) {
    debugPrint('❌ [Main] Failed to initialize Socket.IO service: $e');
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  // Forces every detected store update without maintaining a remote min version.
  // Upgrader still skips the dialog when the installed version matches the store.
  static const _forceUpdateMinVersion = '9999.0.0';

  late final Upgrader _forceUpdateUpgrader;

  // Track if socket listener is already setup to prevent duplicate registration
  bool _socketListenerSetup = false;

  // Store the callback reference so we can check for duplicates
  late final Function _socket3DSCallback;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _forceUpdateUpgrader = Upgrader(
      durationUntilAlertAgain: Duration.zero,
      minAppVersion: _forceUpdateMinVersion,
    );

    // Initialize callback once
    _socket3DSCallback = (data) {
      if (mounted) {
        _handle3DSVerificationWithContext(data);
      }
    };

    _setupSocketListener();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _forceUpdateUpgrader.dispose();
    // Remove the listener on dispose to prevent memory leaks
    SocketService().off('3ds_verification_required', _socket3DSCallback);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Handle app lifecycle changes for socket connection
    if (state == AppLifecycleState.resumed) {
      // Reconnect socket when app comes to foreground
      _reconnectSocketIfNeeded();
    }
  }

  void _setupSocketListener() {
    // Prevent duplicate listener registration
    // This is critical to fix the issue where 3DS screen appears 2-3 times
    if (_socketListenerSetup) {
      debugPrint('⚠️ [MyApp] Socket listener already setup, skipping');
      return;
    }
    _socketListenerSetup = true;

    // Setup 3DS event listener with context reference
    // Using the stored callback reference ensures we can check for duplicates
    SocketService().on('3ds_verification_required', _socket3DSCallback);
    debugPrint('✅ [MyApp] Socket 3DS listener setup complete');
  }

  void _handle3DSVerificationWithContext(dynamic data) {
    try {
      final verification = ThreeDSModel.fromJson(data);

      // Update provider state
      ref.read(threeDSProvider.notifier).setVerification(verification);

      // Show the 3DS verification screen using navigatorKey
      if (mounted && navigatorKey.currentState != null) {
        navigatorKey.currentState!.push(
          MaterialPageRoute(
            builder: (context) => ThreeDSScreen(verification: verification),
            fullscreenDialog: true,
          ),
        );

        debugPrint('✅ [MyApp] 3DS verification screen displayed');
      } else {
        debugPrint(
          '⚠️ [MyApp] Cannot show 3DS screen - Navigator not available',
        );
      }
    } catch (e) {
      debugPrint('❌ [MyApp] Error handling 3DS verification: $e');
    }
  }

  Future<void> _reconnectSocketIfNeeded() async {
    try {
      if (!SocketService().isConnected) {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');

        if (token != null && token.isNotEmpty) {
          debugPrint('🔄 [MyApp] Reconnecting socket...');
          await SocketService().connect(token: token);
        }
      }
    } catch (e) {
      debugPrint('❌ [MyApp] Error reconnecting socket: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      locale: TranslationProvider.of(context).flutterLocale, // use provider
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      title: 'Blonix',
      theme: ThemeData(
        scaffoldBackgroundColor: kAppBGColor,
        fontFamily: 'SFPRODISPLAY',
        useMaterial3: true,
        // Dark dialog styling so upgrader's AlertDialog matches the app theme
        dialogTheme: DialogThemeData(
          backgroundColor: kLightBlockColor,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          titleTextStyle: const TextStyle(
            color: kWhiteColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'SFPRODISPLAY',
          ),
          contentTextStyle: const TextStyle(
            color: kAppInfoTextColor,
            fontSize: 14,
            fontFamily: 'SFPRODISPLAY',
            height: 1.5,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: kAppPrimaryColor,
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: 'SFPRODISPLAY',
            ),
          ),
        ),
      ),
      // Global safe area for Android 15/16 edge-to-edge: insets content once
      // and overrides MediaQuery so per-screen SafeArea does not double-pad.
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        final appContent = SafeArea(
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(padding: EdgeInsets.zero, viewPadding: EdgeInsets.zero),
            child: child,
          ),
        );

        if (!kReleaseMode) return appContent;

        return UpgradeAlert(
          upgrader: _forceUpdateUpgrader,
          barrierDismissible: false,
          navigatorKey: navigatorKey,
          shouldPopScope: () => false,
          showIgnore: false,
          showLater: false,
          showReleaseNotes: false,
          child: appContent,
        );
      },
      home: const SplashScreen(),
    );
  }
}
