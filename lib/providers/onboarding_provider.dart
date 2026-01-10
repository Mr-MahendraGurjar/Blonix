import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../generated/assets.dart';
import '../i18n/strings.g.dart';

final onboardingIndexProvider = NotifierProvider<OnboardingIndexNotifier, int>(
  OnboardingIndexNotifier.new,
);

class OnboardingIndexNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void setIndex(int index) {
    state = index;
  }
}

final onboardingControllerProvider = Provider(
  (ref) => OnboardingController(ref),
);

class OnboardingController {
  final Ref ref;
  final PageController pageController = PageController();

  OnboardingController(this.ref);

  List<OnboardingData> get onboardingPages => [
    OnboardingData(
      imagePath: Assets.imagesOnb,
      title: t.onboarding.page1.title,
      description: t.onboarding.page1.description,
    ),
    OnboardingData(
      imagePath: "assets/images/onb_one.png",
      title: t.onboarding.page2.title,
      description: t.onboarding.page2.description,
    ),
    OnboardingData(
      imagePath: Assets.imagesOnb,
      title: t.onboarding.page3.title,
      description: t.onboarding.page3.description,
    ),
  ];

  void onPageChanged(int index) {
    ref.read(onboardingIndexProvider.notifier).setIndex(index);
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_intro_seen', true);
  }

  void dispose() {
    pageController.dispose();
  }
}

class OnboardingData {
  final String imagePath;
  final String title;
  final String description;

  OnboardingData({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}
