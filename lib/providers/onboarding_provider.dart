import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../generated/assets.dart';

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

  final List<OnboardingData> onboardingPages = [
    OnboardingData(
      imagePath: Assets.imagesOnb,
      title: 'Fast and easy crypto\npayment solution.',
      description:
          'Spending methods and financial management\nthrough digital banks',
    ),
    OnboardingData(
      imagePath: "assets/images/onb_one.png",
      title: 'Secure transactions\nat your fingertips',
      description:
          'Spending methods and financial management\nthrough digital banks',
    ),
    OnboardingData(
      imagePath: Assets.imagesOnb,
      title: 'Manage your crypto\nportfolio easily',
      description:
          'Spending methods and financial management\nthrough digital banks',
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
