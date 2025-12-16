import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VerificationStatus extends StatelessWidget {
  final String status;
  final VoidCallback onDone;

  const VerificationStatus({super.key, required this.status, required this.onDone});

  @override
  @override
  Widget build(BuildContext context) {
    // Determine status
    // User said "show inprogress or success".
    // "step=finish" -> checkLivenessStatus -> likely "inprogress" if manual review or "approved" if auto.
    // The design shows "In Progress".

    bool isSuccess = status.toLowerCase().contains('success') || status.toLowerCase().contains('approved');
    bool isPending =
        status.toLowerCase().contains('inprogress') ||
        status.toLowerCase().contains('pending') ||
        status.toLowerCase().contains('submitted') || // fallback
        status.toLowerCase().contains('review'); // fallback

    // Default to pending style if status is unknown/waiting
    if (!isSuccess && !isPending) {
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
          else
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Color(0xFF6B4EFF).withValues(alpha: 0.2), // Light purple bg
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.access_time_filled, size: 40, color: Color(0xFFD482FF)),
            ),

          SizedBox(height: 24),

          // Title
          MyText(
            text: isSuccess ? "Verified" : "In Progress",
            size: 28,
            weight: FontWeight.w700,
            textAlign: TextAlign.center,
            color: kWhiteColor,
          ),

          SizedBox(height: 12),

          // Description
          MyText(
            text: isSuccess
                ? "Your identity has been verified successfully."
                : "Verification is under process, we'll notify you soon",
            size: 14,
            color: kAppGreyColor,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 40),

          // Steps Card
          if (!isSuccess)
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(text: "Follow the steps to verify your account", size: 14, color: kAppGreyColor),
                  SizedBox(height: 20),
                  _buildStepRow(
                    icon: Icons.assignment_outlined,
                    text: "Personal information",
                    subWidget: Container(
                      margin: EdgeInsets.only(top: 4),
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.flag, size: 12, color: Colors.orange), // Placeholder flag
                          SizedBox(width: 4),
                          MyText(text: "India", size: 12, color: kAppGreyColor), // Dynamic?
                        ],
                      ),
                    ),
                    isCompleted: true,
                  ),
                  SizedBox(height: 20),
                  _buildStepRow(
                    icon: Icons.face_retouching_natural,
                    text: "Facial Recognition",
                    isCompleted: true, // Since we are in status screen
                  ),
                ],
              ),
            ),

          isSuccess ? Spacer() : SizedBox(height: 60),

          // Buttons
          MyButton.filled(
            buttonText: "Continue",
            onTap: onDone,
            backgroundColor: kWhiteColor,
            textColor: Colors.black,
          ),

          // if (!isSuccess) ...[
          //   SizedBox(height: 16),
          //   MyButton.outline(
          //     buttonText: "Start Over",
          //     onTap: () {
          //       // Logic to restart? Usually status means done.
          //       // If user wants to restart, maybe close or reset provider.
          //       // For now, same as Done/Close or maybe reset provider.
          //       onDone();
          //     },
          //     outlineColor: Colors.white.withValues(alpha: 0.2),
          //     textColor: kWhiteColor,
          //   ),
          // ],
          // SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildStepRow({
    required IconData icon,
    required String text,
    Widget? subWidget,
    bool isCompleted = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: kAppGreyColor, size: 24),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(text: text, size: 16, weight: FontWeight.w500),
              if (subWidget != null) subWidget,
            ],
          ),
        ),
      ],
    );
  }
}
