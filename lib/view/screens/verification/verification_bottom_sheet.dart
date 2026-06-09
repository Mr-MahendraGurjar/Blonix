import 'dart:ui'; // Add import for ImageFilter

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/verification_id_types.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import 'steps/verification_form.dart';
import 'steps/verification_intro.dart';
import 'steps/verification_liveness.dart';
import 'steps/verification_scan.dart';
import 'steps/verification_status.dart';

class VerificationBottomSheet extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialStatus;
  final bool isEmbedded;
  final VoidCallback? onDone;

  const VerificationBottomSheet({
    super.key,
    this.initialStatus,
    this.isEmbedded = false,
    this.onDone,
  });

  @override
  ConsumerState<VerificationBottomSheet> createState() =>
      _VerificationBottomSheetState();
}

class _VerificationBottomSheetState
    extends ConsumerState<VerificationBottomSheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(verificationProvider.notifier)
          .checkExistingStatus(context, initialData: widget.initialStatus);
    });
  }

  @override
  Widget build(BuildContext context) {
    final verificationState = ref.watch(verificationProvider);
    final currentStep = verificationState.currentStep;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref.invalidate(verificationProvider);
        }
      },
      child: ClipRRect(
        borderRadius: widget.isEmbedded
            ? BorderRadius.zero
            : const BorderRadius.vertical(top: Radius.circular(24)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: widget.isEmbedded
                ? double.infinity
                : MediaQuery.of(context).size.height * 0.9,
            decoration: BoxDecoration(
              color: kAppBGColor.withValues(
                alpha: 0.8,
              ), // Semi-transparent for glass effect
              borderRadius: widget.isEmbedded
                  ? BorderRadius.zero
                  : const BorderRadius.vertical(top: Radius.circular(24)),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withValues(
                    alpha: 0.5,
                  ), // Black with 50% opacity
                  width: 1.5,
                ),
              ),
            ),
            padding: EdgeInsets.only(
              top: 8,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Stack(
              children: [
                if (!verificationState.isLoading)
                  Column(
                    children: [
                      // Handle Bar (Hidden if embedded)
                      if (!widget.isEmbedded)
                        Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: kAppGreyColor.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      SizedBox(height: 20),

                      // Header
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (currentStep == 0) {
                                  // First screen: close bottom sheet
                                  Navigator.pop(context);
                                } else if (currentStep == 5 ||
                                    currentStep == 4) {
                                  if (widget.onDone != null) {
                                    widget.onDone!();
                                  } else {
                                    Navigator.pop(context);
                                  }
                                } else {
                                  ref
                                      .read(verificationProvider.notifier)
                                      .previousStep();
                                }
                              },
                              child: Icon(
                                Icons.arrow_back_ios,
                                size: 20,
                                color: kWhiteColor,
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: MyText(
                                  text: currentStep == 5
                                      ? "" // Hide title on status screen matched
                                      : context.t.verification.title,
                                  size: 13,
                                  weight: FontWeight.w600,
                                  color: kAppGreyColor,
                                ),
                              ),
                            ),
                            SizedBox(width: 20), // Balance the back button
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      // Content Area
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: Duration(milliseconds: 300),
                          child: _buildCurrentStep(currentStep),
                        ),
                      ),
                    ],
                  ),
                if (verificationState.isLoading)
                  Center(
                    child: LottieBuilder.asset(
                      'assets/lottie/loading_animation.json',
                      width: 150,
                      height: 150,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep(int currentStep) {
    switch (currentStep) {
      case 0:
        return VerificationIntro(
          onNext: () => ref.read(verificationProvider.notifier).nextStep(),
        );
      case 1:
        return VerificationForm(
          onNext: () => ref.read(verificationProvider.notifier).nextStep(),
        );
      case 2:
        return VerificationScan(
          key: ValueKey(currentStep),
          title: context.t.verification.scan.title_id,
          description: context.t.verification.scan.desc_id,
          stepName: context.t.verification.scan.step_front,
          onNext: () {
            // Tevau type 2 (Passport) only needs the front image.
            final isPassport = VerificationIdTypes.isPassport(
              ref.read(verificationProvider).idType,
            );
            if (isPassport) {
              ref.read(verificationProvider.notifier).submitKyc(context);
            } else {
              ref.read(verificationProvider.notifier).nextStep();
            }
          },
        );
      case 3:
        // Back Side Scan (Was Face Scan)
        return VerificationScan(
          key: ValueKey(currentStep),
          title: context
              .t
              .verification
              .scan
              .title_id, // Reuse ID title or add back title
          description: context.t.verification.scan.desc_id,
          stepName: context.t.verification.scan.step_back,
          isBackScan: true,
          onNext: () async {
            // This triggers submitKyc, which will then trigger fetchLivenessUrl
            // and move to Step 4 (Liveness) on success.
            await ref.read(verificationProvider.notifier).submitKyc(context);
            // Navigation is handled by provider state change
          },
        );
      case 4:
        final url = ref.watch(verificationProvider).livenessUrl;
        if (url == null || url.isEmpty) {
          return Center(
            child: CircularProgressIndicator(color: kAppPrimaryColor),
          );
        }
        return VerificationLiveness(
          url: url,
          onNext: () {
            ref
                .read(verificationProvider.notifier)
                .completeLivenessFlow(context);
          },
        );
      case 5:
        final verificationState = ref.watch(verificationProvider);
        return VerificationStatus(
          status: verificationState.verificationStatus ?? 'Unknown',
          displayName: verificationState.kycStatusName,
          onDone: () {
            if (widget.onDone != null) {
              widget.onDone!();
            } else {
              Navigator.pop(context);
            }
          },
          onStartOver: () {
            // Reset verification state and go to form page (step 1)
            ref.read(verificationProvider.notifier).reset();
            ref
                .read(verificationProvider.notifier)
                .nextStep(); // Move to step 1 (form)
          },
          onGoToHome: () {
            Navigator.pop(context); // Close bottom sheet first
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const BottomNavBar(currentIndex: 0),
              ),
              (route) => false,
            );
          },
        );
      default:
        return Center(
          child: MyText(
            text: context.t.verification.steps.step_coming_soon.replaceAll(
              '{currentStep}',
              currentStep.toString(),
            ),
          ),
        );
    }
  }
}
