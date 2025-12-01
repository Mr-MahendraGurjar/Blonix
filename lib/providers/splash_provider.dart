import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shared_preferences/shared_preferences.dart';

enum SplashStatus { loading, introSeen, introNotSeen }

final splashProvider = FutureProvider<SplashStatus>((ref) async {
  // Wait for 3 seconds to show splash
  await Future.delayed(const Duration(seconds: 3));

  final prefs = await SharedPreferences.getInstance();
  final isIntroSeen = prefs.getBool('is_intro_seen') ?? false;

  return isIntroSeen ? SplashStatus.introSeen : SplashStatus.introNotSeen;
});
