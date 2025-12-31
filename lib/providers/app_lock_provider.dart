import 'package:blonix/models/app_lock_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLockNotifier extends Notifier<AppLockState> {
  final LocalAuthentication auth = LocalAuthentication();
  static const String _biometricsEnabledKey = 'biometrics_enabled';
  static const String _patternPasswordEnabledKey = 'pattern_password_enabled';

  @override
  AppLockState build() {
    return AppLockState(
      biometricsEnabled: false,
      patternPasswordEnabled: false,
    );
  }

  /// Toggle biometrics
  Future<void> toggleBiometrics(bool value) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      if (value) {
        final bool canAuthenticateWithBiometrics =
            await auth.canCheckBiometrics;
        final bool canAuthenticate =
            canAuthenticateWithBiometrics || await auth.isDeviceSupported();

        if (!canAuthenticate) {
          throw Exception('Biometrics not supported on this device');
        }

        // Authenticate before enabling
        final bool authenticated = await authenticate();
        if (!authenticated) {
          throw Exception('Biometric authentication failed');
        }
      }

      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_biometricsEnabledKey, value);

      state = state.copyWith(
        biometricsEnabled: value,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to update biometrics: ${e.toString()}',
      );
    }
  }

  /// Authenticate with biometrics
  Future<bool> authenticate() async {
    try {
      final bool canAuthenticateWithBiometrics =
          await auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await auth.isDeviceSupported();

      if (!canAuthenticate) {
        return false;
      }

      final List<BiometricType> availableBiometrics =
          await auth.getAvailableBiometrics();

      if (availableBiometrics.isEmpty) {
        return false;
      }

      String authMessage = 'Authenticate to access your account';
      if (availableBiometrics.contains(BiometricType.face)) {
        authMessage = 'Use Face ID to unlock';
      } else if (availableBiometrics.contains(BiometricType.fingerprint)) {
        authMessage = 'Use Fingerprint to unlock';
      }

      final bool authenticated = await auth.authenticate(
        localizedReason: authMessage,
      );

      return authenticated;
    } catch (e) {
      return false;
    }
  }

  /// Toggle pattern password
  Future<void> togglePatternPassword(bool value) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_patternPasswordEnabledKey, value);

      state = state.copyWith(
        patternPasswordEnabled: value,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to update pattern password: ${e.toString()}',
      );
    }
  }

  /// Load settings
  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final biometricsEnabled =
          prefs.getBool(_biometricsEnabledKey) ?? false;
      final patternPasswordEnabled =
          prefs.getBool(_patternPasswordEnabledKey) ?? false;

      final List<BiometricType> availableBiometrics =
          await auth.getAvailableBiometrics();

      state = state.copyWith(
        isLoading: false,
        error: null,
        biometricsEnabled: biometricsEnabled,
        patternPasswordEnabled: patternPasswordEnabled,
        availableBiometrics: availableBiometrics,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load settings: ${e.toString()}',
      );
    }
  }

  /// Check if biometric authentication is required
  Future<bool> isBiometricAuthRequired() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final biometricsEnabled = prefs.getBool(_biometricsEnabledKey) ?? false;

    // Return true if user is logged in and biometrics is enabled
    return token != null && token.isNotEmpty && biometricsEnabled;
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

/// Provider for app lock settings
final appLockProvider = NotifierProvider<AppLockNotifier, AppLockState>(() {
  return AppLockNotifier();
});
