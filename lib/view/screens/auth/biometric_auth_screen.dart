import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/app_lock_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

class BiometricAuthScreen extends ConsumerStatefulWidget {
  final Widget child;

  const BiometricAuthScreen({super.key, required this.child});

  @override
  ConsumerState<BiometricAuthScreen> createState() =>
      _BiometricAuthScreenState();
}

class _BiometricAuthScreenState extends ConsumerState<BiometricAuthScreen>
    with WidgetsBindingObserver {
  bool _isAuthenticated = false;
  bool _isAuthenticating = false;
  String? _errorMessage;
  bool _didPauseApp = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkAndAuthenticate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Track when app goes to background (not just inactive from biometric dialog)
    if (state == AppLifecycleState.paused) {
      _didPauseApp = true;
    }

    // Only re-authenticate if app truly went to background and came back
    // Don't re-authenticate if we're currently authenticating (biometric dialog showing)
    if (state == AppLifecycleState.resumed &&
        _isAuthenticated &&
        _didPauseApp &&
        !_isAuthenticating) {
      _didPauseApp = false;
      setState(() {
        _isAuthenticated = false;
        _errorMessage = null;
      });
      _checkAndAuthenticate();
    }
  }

  Future<void> _checkAndAuthenticate() async {
    // Check if biometric auth is required
    final isRequired = await ref
        .read(appLockProvider.notifier)
        .isBiometricAuthRequired();

    if (!isRequired) {
      if (mounted) {
        setState(() {
          _isAuthenticated = true;
        });
      }
      return;
    }

    // Load settings to get available biometrics
    await ref.read(appLockProvider.notifier).loadSettings();

    // Perform authentication automatically
    await _authenticate();
  }

  Future<void> _authenticate() async {
    if (_isAuthenticating) return;

    if (mounted) {
      setState(() {
        _isAuthenticating = true;
        _errorMessage = null;
      });
    }

    try {
      final authenticated = await ref
          .read(appLockProvider.notifier)
          .authenticate();

      if (mounted) {
        if (authenticated) {
          setState(() {
            _isAuthenticated = true;
            _isAuthenticating = false;
          });
        } else {
          setState(() {
            _errorMessage = t.auth.biometric.error_auth;
            _isAuthenticating = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = t.auth.biometric.error_generic;
          _isAuthenticating = false;
        });
      }
    }
  }

  String _getBiometricLabel() {
    final appLockState = ref.watch(appLockProvider);
    if (appLockState.availableBiometrics.contains(BiometricType.face)) {
      return t.auth.biometric.types.face_id;
    } else if (appLockState.availableBiometrics.contains(
      BiometricType.fingerprint,
    )) {
      return t.auth.biometric.types.fingerprint;
    }
    return t.auth.biometric.types.biometric;
  }

  IconData _getBiometricIcon() {
    final appLockState = ref.watch(appLockProvider);
    if (appLockState.availableBiometrics.contains(BiometricType.face)) {
      return Icons.face;
    } else if (appLockState.availableBiometrics.contains(
      BiometricType.fingerprint,
    )) {
      return Icons.fingerprint;
    }
    return Icons.lock;
  }

  @override
  Widget build(BuildContext context) {
    if (_isAuthenticated) {
      return widget.child;
    }

    return Scaffold(
      backgroundColor: kAppBGColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Biometric Icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: kAppGreyColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getBiometricIcon(),
                    size: 60,
                    color: kAppGreenColor,
                  ),
                ),
                const SizedBox(height: 40),

                // Title
                MyText(
                  text: t.auth.biometric.title,
                  size: 24,
                  weight: FontWeight.bold,
                  color: Colors.white,
                ),
                const SizedBox(height: 12),

                // Subtitle
                MyText(
                  text: t.auth.biometric.subtitle(
                    biometricType: _getBiometricLabel(),
                  ),
                  size: 15,
                  color: kAppTextColor,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Show loading indicator when authenticating
                if (_isAuthenticating)
                  const Column(
                    children: [
                      CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          kAppGreenColor,
                        ),
                      ),
                      SizedBox(height: 16),
                    ],
                  ),

                // Error Message
                if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.red.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: MyText(
                              text: _errorMessage!,
                              size: 14,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Show retry button only after error
                if (_errorMessage != null && !_isAuthenticating)
                  GestureDetector(
                    onTap: _authenticate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: kAppGreenColor,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getBiometricIcon(),
                            color: Colors.white,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          MyText(
                            text: t.auth.biometric.try_again,
                            size: 16,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ],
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
}
