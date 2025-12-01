import 'package:blonix/constant/app_colors.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'view/screens/launch/splash_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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
