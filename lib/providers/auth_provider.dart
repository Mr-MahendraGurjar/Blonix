import 'dart:convert';
import 'package:blonix/constant/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:blonix/data/repository/auth_repository.dart';
import 'package:blonix/view/screens/auth/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';

class AuthState {
  final bool isLoading;
  final bool isObscure;
  final bool isRepeatObscure;
  final bool isEmailChecked;
  final bool isEmailExists;
  final String? tempEmail; // Store email for OTP verification
  final Map<String, dynamic>? userProfile;

  AuthState({
    this.isLoading = false,
    this.isObscure = true,
    this.isRepeatObscure = true,
    this.isEmailChecked = false,
    this.isEmailExists = false,
    this.tempEmail,
    this.userProfile,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isObscure,
    bool? isRepeatObscure,
    bool? isEmailChecked,
    bool? isEmailExists,
    String? tempEmail,
    Map<String, dynamic>? userProfile,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isObscure: isObscure ?? this.isObscure,
      isRepeatObscure: isRepeatObscure ?? this.isRepeatObscure,
      isEmailChecked: isEmailChecked ?? this.isEmailChecked,
      isEmailExists: isEmailExists ?? this.isEmailExists,
      tempEmail: tempEmail ?? this.tempEmail,
      userProfile: userProfile ?? this.userProfile,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  final AuthRepository _authRepository = AuthRepository();

  @override
  AuthState build() {
    return AuthState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isObscure: !state.isObscure);
  }

  void toggleRepeatPasswordVisibility() {
    state = state.copyWith(isRepeatObscure: !state.isRepeatObscure);
  }

  Future<bool> sendRegisterOtp(BuildContext context, String email) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.sendRegisterOtp(email);
      state = state.copyWith(tempEmail: email); // Store email for registration

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'OTP Sent Successfully',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> register(
    BuildContext context,
    String password,
    String otp,
  ) async {
    if (state.tempEmail == null) {
      CustomSnackBar.showError(context, message: 'Email not found');
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.register(
        state.tempEmail!,
        password,
        otp,
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', response['data']['token']);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Registration Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> checkEmail(BuildContext context, String email) async {
    if (email.isEmpty) {
      CustomSnackBar.showError(context, message: 'Please enter your email');
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.checkEmail(email);
      final exists = response['data']['exists'] as bool;

      if (exists) {
        state = state.copyWith(
          isEmailChecked: true,
          isEmailExists: true,
          tempEmail: email,
        );
        return true;
      } else {
        state = state.copyWith(isEmailChecked: true, isEmailExists: false);
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: kLightBlockColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              title: const Text(
                'Alert',
                style: TextStyle(color: kAppTextColor),
              ),
              content: Text(
                response['message'] ?? 'Email not registered',
                style: const TextStyle(color: kAppTextColor),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'OK',
                    style: TextStyle(color: kAppTextColor),
                  ),
                ),
              ],
            ),
          );
        }
        return false;
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void resetEmailCheck() {
    state = state.copyWith(
      isEmailChecked: false,
      isEmailExists: false,
      tempEmail: null,
    );
  }

  Future<bool> login(
    BuildContext context,
    String email,
    String password,
  ) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.loginSendOtp(email, password);

      if (response['status'] == 'success') {
        state = state.copyWith(tempEmail: email);
        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: response['message'] ?? 'OTP sent for login verification',
          );
          return true;
        }
      } else {
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: kLightBlockColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              title: const Text(
                'Error',
                style: TextStyle(color: kAppTextColor),
              ),
              content: Text(
                response['message'] ?? 'Incorrect password',
                style: const TextStyle(color: kAppTextColor),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'OK',
                    style: TextStyle(color: kAppTextColor),
                  ),
                ),
              ],
            ),
          );
        }
        return false;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = e.toString().replaceAll('Exception: ', '');
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        }

        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: kLightBlockColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            title: const Text('Error', style: TextStyle(color: kAppTextColor)),
            content: Text(
              errorMessage,
              style: const TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK', style: TextStyle(color: kAppTextColor)),
              ),
            ],
          ),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> verifyLoginOtp(BuildContext context, String otp) async {
    if (state.tempEmail == null) {
      CustomSnackBar.showError(context, message: 'Email session lost');
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.loginVerify(state.tempEmail!, otp);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', response['data']['token']);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Login Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: kLightBlockColor,
            title: const Text('Error', style: TextStyle(color: kAppTextColor)),
            content: Text(
              e.toString().replaceAll('Exception: ', ''),
              style: const TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK', style: TextStyle(color: kAppTextColor)),
              ),
            ],
          ),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<void> logout(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null) {
      try {
        await _authRepository.logout(token);
      } catch (e) {
        // Ignore logout errors and proceed to clear local session
      }
    }

    await prefs.clear();
    state = AuthState(); // Reset state
    state = state.copyWith(isLoading: false);

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const SignIn()),
        (route) => false,
      );
    }
  }

  String? _resetToken;

  Future<bool> sendForgotPasswordOtp(BuildContext context, String email) async {
    if (email.isEmpty) {
      CustomSnackBar.showError(context, message: 'Please enter your email');
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.forgotPasswordSendOtp(email);
      state = state.copyWith(tempEmail: email);

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'OTP Sent Successfully',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = e.toString().replaceAll('Exception: ', '');
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        }

        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: kLightBlockColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            title: const Text('Error', style: TextStyle(color: kAppTextColor)),
            content: Text(
              errorMessage,
              style: const TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK', style: TextStyle(color: kAppTextColor)),
              ),
            ],
          ),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> verifyForgotPasswordOtp(BuildContext context, String otp) async {
    if (state.tempEmail == null) {
      CustomSnackBar.showError(context, message: 'Email session lost');
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.forgotPasswordVerifyOtp(
        state.tempEmail!,
        otp,
      );

      _resetToken = response['data']['resetToken'];

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'OTP Verified Successfully',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> resetPassword(BuildContext context, String password) async {
    if (_resetToken == null) {
      CustomSnackBar.showError(
        context,
        message: 'Reset token is missing. Please verify OTP again.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.forgotPasswordReset(
        password,
        _resetToken!,
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', response['data']['token']);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Password Reset Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: e.toString().replaceAll('Exception: ', ''),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<void> fetchProfile(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null) {
      try {
        final response = await _authRepository.getProfile(token);
        if (response['status'] == 'success') {
          state = state.copyWith(userProfile: response['data']);
        }
      } catch (e) {
        if (context.mounted) {
          CustomSnackBar.showError(
            context,
            message: e.toString().replaceAll('Exception: ', ''),
          );
        }
      }
    }
    state = state.copyWith(isLoading: false);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
