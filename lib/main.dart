import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
  
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(TranslationProvider(child: const ProviderScope(child: MyApp())));
  });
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

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
      ),
      home: SplashScreen(),
    );
  }
}
