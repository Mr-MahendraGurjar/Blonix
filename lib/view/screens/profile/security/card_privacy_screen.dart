import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/card_privacy_model.dart';
import 'package:blonix/providers/card_privacy_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardPrivacyScreen extends ConsumerStatefulWidget {
  const CardPrivacyScreen({super.key});

  @override
  ConsumerState<CardPrivacyScreen> createState() => _CardPrivacyScreenState();
}

class _CardPrivacyScreenState extends ConsumerState<CardPrivacyScreen> {
  @override
  void initState() {
    super.initState();
    // Load settings when screen opens
    Future.microtask(() {
      ref.read(cardPrivacyProvider.notifier).loadSettings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cardPrivacyState = ref.watch(cardPrivacyProvider);

    // Listen for errors
    ref.listen<CardPrivacyState>(cardPrivacyProvider, (previous, next) {
      if (next.error != null && next.error!.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!), backgroundColor: Colors.red),
        );
        ref.read(cardPrivacyProvider.notifier).clearError();
      }
    });

    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
        ),
        title: MyText(
          text: 'Card Privacy',
          size: 15,
          weight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          // Info Banner
          NoteWidget(
            title:
                'You can choose which method to use as the security verification.',
          ),
          // Use Device Biometrics Checkbox
          _buildCheckboxItem(
            title: 'Use Device Biometrics',
            subtitle:
                'Verification is skipped if device biometrics are unsupported.',
            value: cardPrivacyState.useDeviceBiometrics,
            onChanged: (value) {
              if (value != null) {
                ref
                    .read(cardPrivacyProvider.notifier)
                    .toggleDeviceBiometrics(value);
              }
            },
          ),

          const SizedBox(height: 1),

          // Identity Verification Checkbox
          _buildCheckboxItem(
            title: 'Identity Verification',
            subtitle: 'Use a Passkey, Google Authenticator, Email or SMS.',
            value: cardPrivacyState.identityVerification,
            onChanged: (value) {
              if (value != null) {
                ref
                    .read(cardPrivacyProvider.notifier)
                    .toggleIdentityVerification(value);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxItem({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: kWhiteColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Custom Square Checkbox
          GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value ? kWhiteColor : Colors.transparent,
                border: Border.all(
                  color: value ? kWhiteColor : kAppGreyColor,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: value
                  ? const Icon(Icons.check, size: 14, color: Colors.black)
                  : null,
            ),
          ),
          const SizedBox(width: 12),

          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: title,
                  size: 15,
                  color: kWhiteColor,
                  weight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                MyText(
                  text: subtitle,
                  size: 12,
                  color: kWhiteColor.withValues(alpha: 0.6),
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
