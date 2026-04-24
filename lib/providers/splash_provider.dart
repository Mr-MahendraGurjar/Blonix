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



// import 'package:blonix/providers/mpin_provider.dart';
// import 'package:blonix/services/app_update_service.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// enum SplashStatus {
//   loading,
//   introSeen,
//   introNotSeen,
//   loggedIn,
//   loggedInButNoMpin,
//   maintenance,
//   forceUpdate,
// }
//
// final splashProvider = FutureProvider<SplashStatus>((ref) async {
//   // Run Remote Config init and splash animation delay in parallel.
//   // If Remote Config takes longer than the splash delay it will still complete,
//   // but we cap it at 5 s so a slow network never blocks the user indefinitely.
//   await Future.wait([
//     AppUpdateService().initialize().timeout(
//           const Duration(seconds: 5),
//           onTimeout: () {
//             debugPrint('[Splash] Remote Config timed out – using safe defaults');
//           },
//         ),
//     Future.delayed(const Duration(seconds: 3)),
//   ]);
//
//   // ── 1. Maintenance mode (highest priority) ──
//   if (AppUpdateService().isMaintenanceMode) {
//     return SplashStatus.maintenance;
//   }
//
//   // ── 2. Force update ──
//   if (await AppUpdateService().requiresForceUpdate()) {
//     return SplashStatus.forceUpdate;
//   }
//
//   // ── 3. Normal auth / onboarding flow ──
//   final prefs = await SharedPreferences.getInstance();
//   final token = prefs.getString('token');
//
//   if (token != null && token.isNotEmpty) {
//     try {
//       final mpinNotifier = ref.read(mpinProvider.notifier);
//       final pinEnabled = await mpinNotifier.checkPinStatus();
//       if (!pinEnabled) return SplashStatus.loggedInButNoMpin;
//       return SplashStatus.loggedIn;
//     } catch (e) {
//       return SplashStatus.loggedInButNoMpin;
//     }
//   }
//
//   final isIntroSeen = prefs.getBool('is_intro_seen') ?? false;
//   return isIntroSeen ? SplashStatus.introSeen : SplashStatus.introNotSeen;
// });
