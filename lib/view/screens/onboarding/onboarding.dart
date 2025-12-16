import 'package:blonix/providers/onboarding_provider.dart';
import 'package:blonix/view/screens/auth/sign_in.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../constant/app_colors.dart';
import '../../widgets/my_button.dart';
import '../../widgets/my_text_widget.dart';
import '../../../i18n/strings.g.dart';

class Onboarding extends ConsumerWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(onboardingControllerProvider);
    final currentPage = ref.watch(onboardingIndexProvider);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              itemCount: controller.onboardingPages.length,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    // Background Image
                    Padding(
                      padding: const EdgeInsets.only(top: 48.0),
                      child: Image.asset(
                        width: MediaQuery.of(context).size.width,
                        controller.onboardingPages[index].imagePath,
                        fit: BoxFit.fill,
                      ),
                    ),

                    Animate(
                      effects: [
                        FadeEffect(duration: Duration(milliseconds: 600)),
                      ],
                      child: Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                kAppBGColor.withAlpha(0),
                                kAppBGColor.withValues(alpha: 0.8),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(
                                      text: controller
                                          .onboardingPages[index]
                                          .title,
                                      size: 24,
                                      fontFamily: "Raleway",
                                      weight: FontWeight.w500,
                                      lineHeight: 1.2,
                                    ),
                                    const SizedBox(height: 11),
                                    // Description
                                    MyText(
                                      text: controller
                                          .onboardingPages[index]
                                          .description,
                                      fontFamily: "Raleway",
                                      color: kAppGreyColor,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _buildPageIndicator(controller, currentPage),
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 5.6,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Page indicator dots (fixed at bottom)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: MyButton.filled(
              buttonText: t.buttons.get_started,
              onTap: () async {
                await controller.completeOnboarding();
                if (context.mounted) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const SignIn()),
                  );
                }
              },
            ),
          ),
          SizedBox(height: 28),
        ],
      ),
    );
  }

  Widget _buildPageIndicator(OnboardingController controller, int currentPage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        controller.onboardingPages.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: currentPage == index ? 15 : 8,
          height: 5,
          decoration: BoxDecoration(
            color: currentPage == index ? kWhiteColor : Colors.grey[600],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

// Model class for onboarding data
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
