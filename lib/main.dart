import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/services.dart';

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
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(TranslationProvider(child: const ProviderScope(child: MyApp())));
  });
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
