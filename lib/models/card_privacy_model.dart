class CardPrivacyState {
  final bool useDeviceBiometrics;
  final bool identityVerification;
  final bool isLoading;
  final String? error;

  CardPrivacyState({
    required this.useDeviceBiometrics,
    required this.identityVerification,
    this.isLoading = false,
    this.error,
  });

  CardPrivacyState copyWith({
    bool? useDeviceBiometrics,
    bool? identityVerification,
    bool? isLoading,
    String? error,
  }) {
    return CardPrivacyState(
      useDeviceBiometrics: useDeviceBiometrics ?? this.useDeviceBiometrics,
      identityVerification: identityVerification ?? this.identityVerification,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}
