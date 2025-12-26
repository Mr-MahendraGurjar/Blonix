import 'package:local_auth/local_auth.dart';

class AppLockState {
  final bool biometricsEnabled;
  final bool patternPasswordEnabled;
  final bool isLoading;
  final String? error;
  final List<BiometricType> availableBiometrics;

  AppLockState({
    required this.biometricsEnabled,
    required this.patternPasswordEnabled,
    this.isLoading = false,
    this.error,
    this.availableBiometrics = const [],
  });

  AppLockState copyWith({
    bool? biometricsEnabled,
    bool? patternPasswordEnabled,
    bool? isLoading,
    String? error,
    List<BiometricType>? availableBiometrics,
  }) {
    return AppLockState(
      biometricsEnabled: biometricsEnabled ?? this.biometricsEnabled,
      patternPasswordEnabled:
          patternPasswordEnabled ?? this.patternPasswordEnabled,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      availableBiometrics: availableBiometrics ?? this.availableBiometrics,
    );
  }
}
