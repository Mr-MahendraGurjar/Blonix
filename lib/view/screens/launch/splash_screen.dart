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
