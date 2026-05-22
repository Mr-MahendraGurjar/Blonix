import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class VerificationStatus extends StatelessWidget {
  final String status;
  final VoidCallback onDone;
  final VoidCallback? onStartOver;
  final VoidCallback? onGoToHome;

  const VerificationStatus({
    super.key,
    required this.status,
    required this.onDone,
    this.onStartOver,
    this.onGoToHome,
  });

  @override
  @override
  Widget build(BuildContext context) {
    // Determine status
    // User said "show inprogress or success".
    // "step=finish" means hosted liveness finished; backend review status can follow later.
    // The design shows "In Progress".

    bool isSuccess =
        status.toLowerCase().contains('success') ||
        status.toLowerCase().contains('approved');
    bool isRejected = status.toLowerCase().contains('rejected');
    bool isPending =
        status.toLowerCase().contains('inprogress') ||
        status.toLowerCase().contains('pending') ||
        status.toLowerCase().contains('submitted') || // fallback
        status.toLowerCase().contains('review'); // fallback

    // Default to pending style if status is unknown/waiting
    if (!isSuccess && !isPending && !isRejected) {
      isPending = true;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          SizedBox(height: 40),
          // Icon
          if (isSuccess)
            Icon(Icons.check_circle, size: 80, color: Colors.green)
          else if (isRejected)
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.cancel, size: 50, color: Colors.red),
            )
          else
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Color(
                  0xFF6B4EFF,
                ).withValues(alpha: 0.2), // Light purple bg
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.access_time_filled,
                size: 40,
                color: Color(0xFFD482FF),
              ),
            ),

          SizedBox(height: 24),

          // Title
          MyText(
            text: isSuccess
                ? context.t.verification.steps.verified
                : isRejected
                ? context.t.verification.steps.rejected
                : context.t.verification.steps.in_progress,
            size: 28,
            weight: FontWeight.w700,
            textAlign: TextAlign.center,
            color: kWhiteColor,
          ),

          SizedBox(height: 12),

          // Description
          MyText(
            text: isSuccess
                ? context.t.verification.steps.verified_success
                : isRejected
                ? context.t.verification.steps.verification_rejected
                : context.t.verification.steps.verification_under_process,
            size: 14,
            color: kAppGreyColor,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 40),

          Spacer(),

          // Buttons
          if (isRejected && onStartOver != null) ...[
            MyButton.filled(
              buttonText: context.t.verification.steps.start_over,
              onTap: onStartOver!,
              backgroundColor: kWhiteColor,
              textColor: Colors.black,
            ),
            SizedBox(height: 16),
            MyButton.outline(
              buttonText: context.t.verification.steps.go_to_home,
              onTap: onGoToHome ?? onDone,
              outlineColor: Colors.white.withValues(alpha: 0.8),
            ),
          ] else
            MyButton.filled(
              buttonText: context.t.verification.steps.continue_action,
              onTap: onDone,
              backgroundColor: kWhiteColor,
              textColor: Colors.black,
            ),
        ],
      ),
    );
  }
}
