import 'dart:ui';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/services/app_update_service.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// -----------------------------------------------------------------------------
// Force Update Dialog – non-dismissible, "Update Now" opens the store
// -----------------------------------------------------------------------------
class ForceUpdateDialog extends StatelessWidget {
  const ForceUpdateDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final message = AppUpdateService().forceUpdateMessage;

    return PopScope(
      canPop: false,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 32),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: kLightBlockColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: kAppRedColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.system_update_rounded,
                    color: kAppRedColor,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 24),
                const MyText(
                  text: 'Update Required',
                  size: 22,
                  weight: FontWeight.bold,
                  color: kWhiteColor,
                ),
                const SizedBox(height: 12),
                MyText(
                  text: message.isNotEmpty
                      ? message
                      : 'A critical update is available.\nPlease update to continue using the app.',
                  size: 14,
                  color: kAppInfoTextColor,
                  textAlign: TextAlign.center,
                  lineHeight: 1.5,
                ),
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: _openStore,
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFBFB9FF), Color(0xFFFFA5FC)],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    alignment: Alignment.center,
                    child: const MyText(
                      text: 'Update Now',
                      size: 16,
                      weight: FontWeight.w600,
                      color: kAppBGColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Future<void> _openStore() async {
    final url = await AppUpdateService().getStoreUrl();
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

// -----------------------------------------------------------------------------
// Maintenance Dialog – non-dismissible, "Retry" re-fetches Remote Config
// -----------------------------------------------------------------------------
class MaintenanceDialog extends StatefulWidget {
  final VoidCallback onRetry;

  const MaintenanceDialog({super.key, required this.onRetry});

  @override
  State<MaintenanceDialog> createState() => _MaintenanceDialogState();
}

class _MaintenanceDialogState extends State<MaintenanceDialog> {
  bool _isRetrying = false;

  @override
  Widget build(BuildContext context) {
    final message = AppUpdateService().maintenanceMessage;

    return PopScope(
      canPop: false,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 32),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: kLightBlockColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: kAppPrimaryColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.construction_rounded,
                    color: kAppPrimaryColor,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 24),
                const MyText(
                  text: 'Under Maintenance',
                  size: 22,
                  weight: FontWeight.bold,
                  color: kWhiteColor,
                ),
                const SizedBox(height: 12),
                MyText(
                  text: message.isNotEmpty
                      ? message
                      : 'We are performing scheduled maintenance.\nPlease try again later.',
                  size: 14,
                  color: kAppInfoTextColor,
                  textAlign: TextAlign.center,
                  lineHeight: 1.5,
                ),
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: _isRetrying ? null : _retry,
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _isRetrying
                            ? const [
                                kAppDiableButtonColor,
                                kAppDiableButtonColor
                              ]
                            : const [Color(0xFFBFB9FF), Color(0xFFFFA5FC)],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    alignment: Alignment.center,
                    child: _isRetrying
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: kAppBGColor,
                            ),
                          )
                        : const MyText(
                            text: 'Retry',
                            size: 16,
                            weight: FontWeight.w600,
                            color: kAppBGColor,
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _retry() async {
    setState(() => _isRetrying = true);
    await AppUpdateService().fetchLatest();
    if (!mounted) return;
    setState(() => _isRetrying = false);

    if (!AppUpdateService().isMaintenanceMode) {
      Navigator.of(context).pop();
      widget.onRetry();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Still under maintenance. Please try later.'),
          backgroundColor: kLightBlockColor,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }
}
