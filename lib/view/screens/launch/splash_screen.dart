import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/splash_provider.dart';
import 'package:blonix/view/screens/auth/biometric_auth_screen.dart';
import 'package:blonix/view/screens/auth/mpin_screen.dart';
import 'package:blonix/view/screens/auth/sign_in.dart';
import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
import 'package:blonix/view/screens/onboarding/onboarding.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashProvider, (previous, next) {
      next.whenData((status) {
        if (status == SplashStatus.introSeen) {
          Navigator.of(
            context,
          ).pushReplacement(MaterialPageRoute(builder: (_) => const SignIn()));
        } else if (status == SplashStatus.introNotSeen) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const Onboarding()),
          );
        } else if (status == SplashStatus.loggedInButNoMpin) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const MpinScreen(canSkip: true)),
          );
        } else if (status == SplashStatus.loggedIn) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => const BiometricAuthScreen(
                child: BottomNavBar(),
              ),
            ),
          );
        }
      });
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Your logo with attractive animations
            CommonImageView(imagePath: kAppLogo, height: 90)
                .animate()
                .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                .scale(
              begin: Offset(0.5, 0.5),
              end: Offset(1.0, 1.0),
              duration: 800.ms,
              curve: Curves.elasticOut,
            )
                .then(delay: 200.ms)
                .shimmer(
              duration: 1200.ms,
              color: kWhiteColor.withValues(alpha: 0.3),
            )
                .animate(onPlay: (controller) => controller.repeat())
                .fadeIn(duration: 1500.ms)
                .then()
                .fadeOut(duration: 1500.ms),
          ],
        ),
      ),
    );
  }
}


// import 'package:blonix/constant/app_colors.dart';
// import 'package:blonix/providers/splash_provider.dart';
// import 'package:blonix/services/app_update_service.dart';
// import 'package:blonix/view/screens/auth/biometric_auth_screen.dart';
// import 'package:blonix/view/screens/auth/mpin_screen.dart';
// import 'package:blonix/view/screens/auth/sign_in.dart';
// import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
// import 'package:blonix/view/screens/onboarding/onboarding.dart';
// import 'package:blonix/view/widgets/app_update_dialogs.dart';
// import 'package:blonix/view/widgets/common_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:upgrader/upgrader.dart';
//
// class SplashScreen extends ConsumerWidget {
//   const SplashScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     ref.listen(splashProvider, (previous, next) {
//       next.whenData((status) {
//         switch (status) {
//           case SplashStatus.maintenance:
//             _showMaintenanceDialog(context, ref);
//             break;
//
//           case SplashStatus.forceUpdate:
//             _showForceUpdateDialog(context);
//             break;
//
//           case SplashStatus.introSeen:
//             _navigateTo(context, const SignIn());
//             break;
//
//           case SplashStatus.introNotSeen:
//             _navigateTo(context, const Onboarding());
//             break;
//
//           case SplashStatus.loggedInButNoMpin:
//             _navigateTo(context, const MpinScreen(canSkip: true));
//             break;
//
//           case SplashStatus.loggedIn:
//             _navigateTo(
//               context,
//               const BiometricAuthScreen(child: BottomNavBar()),
//             );
//             break;
//
//           case SplashStatus.loading:
//             break;
//         }
//       });
//     });
//
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CommonImageView(imagePath: kAppLogo, height: 90)
//                 .animate()
//                 .fadeIn(duration: 600.ms, curve: Curves.easeOut)
//                 .scale(
//                   begin: Offset(0.5, 0.5),
//                   end: Offset(1.0, 1.0),
//                   duration: 800.ms,
//                   curve: Curves.elasticOut,
//                 )
//                 .then(delay: 200.ms)
//                 .shimmer(
//                   duration: 1200.ms,
//                   color: kWhiteColor.withValues(alpha: 0.3),
//                 )
//                 .animate(onPlay: (controller) => controller.repeat())
//                 .fadeIn(duration: 1500.ms)
//                 .then()
//                 .fadeOut(duration: 1500.ms),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ---------------------------------------------------------------------------
//   // Navigation helper – wraps destination with UpgradeAlert for soft updates
//   // ---------------------------------------------------------------------------
//
//   void _navigateTo(BuildContext context, Widget destination) {
//     Navigator.of(context).pushReplacement(
//       MaterialPageRoute(
//         builder: (_) => _SoftUpdateWrapper(child: destination),
//       ),
//     );
//   }
//
//   // ---------------------------------------------------------------------------
//   // Blocking dialogs (shown on top of the splash screen)
//   // ---------------------------------------------------------------------------
//
//   void _showMaintenanceDialog(BuildContext context, WidgetRef ref) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       barrierColor: Colors.black.withValues(alpha: 0.7),
//       builder: (_) => MaintenanceDialog(
//         onRetry: () => ref.invalidate(splashProvider),
//       ),
//     );
//   }
//
//   void _showForceUpdateDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       barrierColor: Colors.black.withValues(alpha: 0.7),
//       builder: (_) => const ForceUpdateDialog(),
//     );
//   }
// }
//
// // -----------------------------------------------------------------------------
// // Wrapper that adds upgrader's soft-update check to any destination screen.
// // The upgrader automatically queries the App Store / Play Store.
// //
// // • If installed version < minAppVersion → non-dismissible dialog (force)
// //   (safety net in case Remote Config check was somehow skipped)
// // • If installed version < store version → dismissible dialog (soft update)
// // • Otherwise → nothing shown
// // -----------------------------------------------------------------------------
// class _SoftUpdateWrapper extends StatelessWidget {
//   final Widget child;
//   const _SoftUpdateWrapper({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return UpgradeAlert(
//       upgrader: Upgrader(
//         minAppVersion: AppUpdateService().forceUpdateVersion,
//         durationUntilAlertAgain: Duration(days: 1),
//         debugDisplayAlways: false, // SET TO true TO TEST SOFT UPDATE DIALOG
//       ),
//       showIgnore: false,
//       showReleaseNotes: AppUpdateService().showReleaseNotes,
//       child: child,
//     );
//   }
// }
