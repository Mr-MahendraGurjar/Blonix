import 'package:blonix/data/repository/auth_repository.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MpinState {
  final bool isLoading;
  final bool? pinEnabled; // null = not checked, true = enabled, false = disabled
  final String? error;

  MpinState({
    this.isLoading = false,
    this.pinEnabled,
    this.error,
  });

  MpinState copyWith({
    bool? isLoading,
    bool? pinEnabled,
    String? error,
  }) {
    return MpinState(
      isLoading: isLoading ?? this.isLoading,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      error: error,
    );
  }
}

class MpinNotifier extends Notifier<MpinState> {
  final AuthRepository _authRepository = AuthRepository();

  @override
  MpinState build() {
    return MpinState();
  }

  Future<bool> checkPinStatus() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          error: 'User not authenticated',
          pinEnabled: false,
        );
        return false;
      }

      final response = await _authRepository.getSecurityPinStatus(token);
      final enabled = response['data']['enabled'] as bool;

      state = state.copyWith(
        isLoading: false,
        pinEnabled: enabled,
        error: null,
      );
      return enabled;
    } catch (e) {
      String errorMessage = 'Failed to check PIN status';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
        pinEnabled: false,
      );
      return false;
    }
  }

  Future<bool> setPin(BuildContext context, String pin) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (context.mounted) {
          CustomSnackBar.showError(
            context,
            message: 'User not authenticated',
          );
        }
        state = state.copyWith(isLoading: false);
        return false;
      }

      final response = await _authRepository.setSecurityPin(token, pin);

      state = state.copyWith(
        isLoading: false,
        pinEnabled: true,
        error: null,
      );

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'PIN set successfully',
        );
      }
      return true;
    } catch (e) {
      String errorMessage = t.apply_card.something_went_wrong;
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );

      if (context.mounted) {
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    }
  }

  Future<bool> verifyPin(BuildContext context, String pin) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (context.mounted) {
          CustomSnackBar.showError(
            context,
            message: 'User not authenticated',
          );
        }
        state = state.copyWith(isLoading: false);
        return false;
      }

      await _authRepository.verifySecurityPin(token, pin);

      state = state.copyWith(
        isLoading: false,
        error: null,
      );

      // Don't show success snackbar here as we're navigating immediately
      return true;
    } catch (e) {
      String errorMessage = t.apply_card.something_went_wrong;
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );

      if (context.mounted) {
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    }
  }

  Future<bool> forgotPinSendOtp(BuildContext context) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (context.mounted) {
          CustomSnackBar.showError(
            context,
            message: 'User not authenticated',
          );
        }
        state = state.copyWith(isLoading: false);
        return false;
      }

      final response = await _authRepository.forgotSecurityPinSendOtp(token);

      state = state.copyWith(
        isLoading: false,
        error: null,
      );

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'OTP sent successfully',
        );
      }
      return true;
    } catch (e) {
      String errorMessage = t.apply_card.something_went_wrong;
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );

      if (context.mounted) {
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    }
  }

  Future<bool> forgotPinReset(BuildContext context, String otp, String newPin) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (context.mounted) {
          CustomSnackBar.showError(
            context,
            message: 'User not authenticated',
          );
        }
        state = state.copyWith(isLoading: false);
        return false;
      }

      final response = await _authRepository.forgotSecurityPinReset(token, otp, newPin);

      state = state.copyWith(
        isLoading: false,
        pinEnabled: true,
        error: null,
      );

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'PIN reset successfully',
        );
      }
      return true;
    } catch (e) {
      String errorMessage = t.apply_card.something_went_wrong;
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );

      if (context.mounted) {
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    }
  }
}

final mpinProvider = NotifierProvider<MpinNotifier, MpinState>(() {
  return MpinNotifier();
});
