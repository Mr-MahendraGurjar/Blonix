import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/app_lock_model.dart';
import 'package:blonix/providers/app_lock_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

class AppLockScreen extends ConsumerStatefulWidget {
  const AppLockScreen({super.key});

  @override
  ConsumerState<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends ConsumerState<AppLockScreen> {
  @override
  void initState() {
    super.initState();
    // Load settings when screen opens
    Future.microtask(() {
      ref.read(appLockProvider.notifier).loadSettings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final appLockState = ref.watch(appLockProvider);

    // Listen for errors
    ref.listen<AppLockState>(appLockProvider, (previous, next) {
      if (next.error != null && next.error!.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!), backgroundColor: Colors.red),
        );
        ref.read(appLockProvider.notifier).clearError();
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
          text: context.t.security.advanced_security.app_lock,
          size: 15,
          weight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          // Info Banner
          NoteWidget(
            title: context.t.security.advanced_security.app_lock_desc,
          ),

          // Biometrics Toggle
          Builder(
            builder: (context) {
              String label = context.t.auth.biometric.types.biometric;
              if (appLockState.availableBiometrics.contains(
                BiometricType.face,
              )) {
                label = context.t.auth.biometric.types.face_id;
              } else if (appLockState.availableBiometrics.contains(
                BiometricType.fingerprint,
              )) {
                label = context.t.auth.biometric.types.fingerprint;
              }

              return _buildToggleItem(
                title: label,
                value: appLockState.biometricsEnabled,
                onChanged: (value) {
                  ref.read(appLockProvider.notifier).toggleBiometrics(value);
                },
              );
            },
          ),

          const SizedBox(height: 1),
        ],
      ),
    );
  }

  Widget _buildToggleItem({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: kLightBlockColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyText(
            text: title,
            size: 15,
            color: Colors.white,
            weight: FontWeight.w600,
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: kAppGreenColor,
            activeTrackColor: kAppGreenColor.withValues(alpha: 0.5),
            inactiveThumbColor: const Color(0xff4A4A4A),
            inactiveTrackColor: const Color(0xff2A2A2A),
          ),
        ],
      ),
    );
  }
}
