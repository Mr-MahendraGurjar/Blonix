import 'package:blonix/providers/mpin_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shared_preferences/shared_preferences.dart';

enum SplashStatus { loading, introSeen, introNotSeen, loggedIn, loggedInButNoMpin }

final splashProvider = FutureProvider<SplashStatus>((ref) async {
  // Wait for 3 seconds to show splash
  await Future.delayed(const Duration(seconds: 3));

  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');
  if (token != null && token.isNotEmpty) {
    // Check mPIN status
    try {
      final mpinNotifier = ref.read(mpinProvider.notifier);
      final pinEnabled = await mpinNotifier.checkPinStatus();
      if (!pinEnabled) {
        return SplashStatus.loggedInButNoMpin;
      }
      return SplashStatus.loggedIn;
    } catch (e) {
      // If check fails, assume PIN is not set and show mPIN screen
      return SplashStatus.loggedInButNoMpin;
    }
  }

  final isIntroSeen = prefs.getBool('is_intro_seen') ?? false;

  return isIntroSeen ? SplashStatus.introSeen : SplashStatus.introNotSeen;
});
