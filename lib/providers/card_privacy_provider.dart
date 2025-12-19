import 'package:blonix/models/card_privacy_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardPrivacyNotifier extends Notifier<CardPrivacyState> {
  @override
  CardPrivacyState build() {
    return CardPrivacyState(
      useDeviceBiometrics: false,
      identityVerification: false,
    );
  }

  /// Toggle device biometrics
  Future<void> toggleDeviceBiometrics(bool value) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Add your API call or local storage here
      // await yourApiService.updateDeviceBiometrics(value);

      state = state.copyWith(
        useDeviceBiometrics: value,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to update device biometrics: ${e.toString()}',
      );
    }
  }

  /// Toggle identity verification
  Future<void> toggleIdentityVerification(bool value) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Add your API call or local storage here
      // await yourApiService.updateIdentityVerification(value);

      state = state.copyWith(
        identityVerification: value,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to update identity verification: ${e.toString()}',
      );
    }
  }

  /// Load settings
  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Load from API or local storage
      // final settings = await yourApiService.getCardPrivacySettings();

      state = state.copyWith(isLoading: false, error: null);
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

/// Provider for card privacy settings
final cardPrivacyProvider =
    NotifierProvider<CardPrivacyNotifier, CardPrivacyState>(() {
      return CardPrivacyNotifier();
    });
