class AppLockState {
  final bool biometricsEnabled;
  final bool patternPasswordEnabled;
  final bool isLoading;
  final String? error;

  AppLockState({
    required this.biometricsEnabled,
    required this.patternPasswordEnabled,
    this.isLoading = false,
    this.error,
  });

  AppLockState copyWith({
    bool? biometricsEnabled,
    bool? patternPasswordEnabled,
    bool? isLoading,
    String? error,
  }) {
    return AppLockState(
      biometricsEnabled: biometricsEnabled ?? this.biometricsEnabled,
      patternPasswordEnabled:
          patternPasswordEnabled ?? this.patternPasswordEnabled,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}
