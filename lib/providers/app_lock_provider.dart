import 'package:blonix/models/app_lock_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

class AppLockNotifier extends Notifier<AppLockState> {
  final LocalAuthentication auth = LocalAuthentication();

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
      }

      // TODO: Add your API call or local storage here
      // await yourApiService.updateBiometrics(value);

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

  /// Toggle pattern password
  Future<void> togglePatternPassword(bool value) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // await yourApiService.updatePatternPassword(value);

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
      final List<BiometricType> availableBiometrics = await auth
          .getAvailableBiometrics();

      // final settings = await yourApiService.getAppLockSettings();

      state = state.copyWith(
        isLoading: false,
        error: null,
        availableBiometrics: availableBiometrics,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load settings: ${e.toString()}',
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

/// Provider for app lock settings
final appLockProvider = NotifierProvider<AppLockNotifier, AppLockState>(() {
  return AppLockNotifier();
});
