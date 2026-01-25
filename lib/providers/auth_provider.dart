import 'dart:convert';
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/services/socket_service.dart';
import 'package:blonix/services/fcm_helper.dart';
import 'package:dio/dio.dart';
import 'package:blonix/data/repository/auth_repository.dart';
import 'package:blonix/view/screens/auth/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/i18n/strings.g.dart';

class AuthState {
  final bool isLoading;
  final bool isObscure;
  final bool isRepeatObscure;
  final bool isOldPasswordObscure;
  final bool isEmailChecked;
  final bool isEmailExists;
  final String? tempEmail; // Store email for OTP verification
  final String? tempPhoneNumber; // Store phone number for OTP verification
  final Map<String, dynamic>? userProfile;

  AuthState({
    this.isLoading = false,
    this.isObscure = true,
    this.isRepeatObscure = true,
    this.isOldPasswordObscure = true,
    this.isEmailChecked = false,
    this.isEmailExists = false,
    this.tempEmail,
    this.tempPhoneNumber,
    this.userProfile,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isObscure,
    bool? isRepeatObscure,
    bool? isOldPasswordObscure,
    bool? isEmailChecked,
    bool? isEmailExists,
    String? tempEmail,
    String? tempPhoneNumber,
    Map<String, dynamic>? userProfile,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isObscure: isObscure ?? this.isObscure,
      isRepeatObscure: isRepeatObscure ?? this.isRepeatObscure,
      isOldPasswordObscure: isOldPasswordObscure ?? this.isOldPasswordObscure,
      isEmailChecked: isEmailChecked ?? this.isEmailChecked,
      isEmailExists: isEmailExists ?? this.isEmailExists,
      tempEmail: tempEmail ?? this.tempEmail,
      tempPhoneNumber: tempPhoneNumber ?? this.tempPhoneNumber,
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

  void toggleOldPasswordVisibility() {
    state = state.copyWith(isOldPasswordObscure: !state.isOldPasswordObscure);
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
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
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
    String otp, {
    String? referralCode,
  }) async {
    if (state.tempEmail == null) {
      CustomSnackBar.showError(context, message: t.common.email_not_found);
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.register(
        state.tempEmail!,
        password,
        otp,
        referralCode: referralCode,
      );

      final prefs = await SharedPreferences.getInstance();
      final token = response['data']['token'];
      await prefs.setString('token', token);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      // Initialize socket connection after successful registration
      _initializeSocket(token);

      // Register FCM token with backend
      _registerFcmToken();

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Registration Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> checkEmail(BuildContext context, String email) async {
    if (email.isEmpty) {
      CustomSnackBar.showError(context, message: t.common.please_enter_email);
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
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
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
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          // ApiService throws Exception with the actual error message
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }

        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: kLightBlockColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            title: Text(t.common.error, style: TextStyle(color: kAppTextColor)),
            content: Text(
              errorMessage,
              style: TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.common.ok, style: TextStyle(color: kAppTextColor)),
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
      CustomSnackBar.showError(context, message: t.common.email_session_lost);
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.loginVerify(state.tempEmail!, otp);

      final prefs = await SharedPreferences.getInstance();
      final token = response['data']['token'];
      await prefs.setString('token', token);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      // Initialize socket connection after successful login
      _initializeSocket(token);

      // Register FCM token with backend
      _registerFcmToken();

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Login Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          // ApiService throws Exception with the actual error message
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: kLightBlockColor,
            title: Text(t.common.error, style: TextStyle(color: kAppTextColor)),
            content: Text(
              errorMessage,
              style: TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.common.ok, style: TextStyle(color: kAppTextColor)),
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

  Future<bool> loginWithPhoneSendOtp(BuildContext context, String phoneNumber) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.phoneLoginSendOtp(phoneNumber);
      state = state.copyWith(tempPhoneNumber: phoneNumber);

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'OTP Sent Successfully',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> verifyPhoneLoginOtp(BuildContext context, String otp) async {
    if (state.tempPhoneNumber == null) {
      CustomSnackBar.showError(context, message: 'Phone number session lost');
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final response = await _authRepository.phoneLoginVerify(state.tempPhoneNumber!, otp);

      final prefs = await SharedPreferences.getInstance();
      final token = response['data']['token'];
      await prefs.setString('token', token);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      // Initialize socket connection after successful phone login
      _initializeSocket(token);

      // Register FCM token with backend
      _registerFcmToken();

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Login Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: kLightBlockColor,
            title: Text(t.common.error, style: TextStyle(color: kAppTextColor)),
            content: Text(
              errorMessage,
              style: TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.common.ok, style: TextStyle(color: kAppTextColor)),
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

    // Disconnect socket on logout
    SocketService().disconnect();

    // Delete FCM token on logout
    try {
      debugPrint('🔔 [Auth Provider] Deleting FCM token on logout');
      await FcmHelper().unregisterOnLogout();
    } catch (e) {
      debugPrint('⚠️ [Auth Provider] Failed to delete FCM token: $e');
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

  /// Initialize socket connection with authentication token
  void _initializeSocket(String token) {
    try {
      debugPrint('🔌 [Auth Provider] Initializing socket connection');
      SocketService().connect(token: token);
    } catch (e) {
      debugPrint('❌ [Auth Provider] Failed to initialize socket: $e');
    }
  }

  /// Register FCM token with backend for push notifications
  void _registerFcmToken() {
    try {
      debugPrint('🔔 [Auth Provider] Registering FCM token');
      FcmHelper().registerAfterLogin().then((success) {
        if (success) {
          debugPrint('✅ [Auth Provider] FCM token registered successfully');
        } else {
          debugPrint('⚠️ [Auth Provider] FCM token registration failed');
        }
      }).catchError((error) {
        debugPrint('❌ [Auth Provider] FCM token registration error: $error');
      });
    } catch (e) {
      debugPrint('❌ [Auth Provider] Failed to register FCM token: $e');
    }
  }

  String? _resetToken;

  Future<bool> sendForgotPasswordOtp(BuildContext context, String email) async {
    if (email.isEmpty) {
      CustomSnackBar.showError(context, message: t.common.please_enter_email);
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
        String errorMessage = t.apply_card.something_went_wrong;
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
            title: Text(t.common.error, style: TextStyle(color: kAppTextColor)),
            content: Text(
              errorMessage,
              style: TextStyle(color: kAppTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.common.ok, style: TextStyle(color: kAppTextColor)),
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
      CustomSnackBar.showError(context, message: t.common.email_session_lost);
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
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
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
      final token = response['data']['token'];
      await prefs.setString('token', token);
      await prefs.setString('user', jsonEncode(response['data']['user']));

      // Initialize socket connection after password reset
      _initializeSocket(token);

      // Register FCM token with backend
      _registerFcmToken();

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Password Reset Successful',
        );
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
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
          String errorMessage = t.apply_card.something_went_wrong;
          if (e is DioException && e.response?.data != null) {
            errorMessage = e.response?.data['message'] ?? errorMessage;
          } else if (e is Exception) {
            errorMessage = e.toString().replaceAll('Exception: ', '');
          }
          CustomSnackBar.showError(context, message: errorMessage);
        }
      }
    }
    state = state.copyWith(isLoading: false);
  }

  Future<bool> changePassword(
    BuildContext context,
    String currentPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    if (newPassword.length < 6) {
      CustomSnackBar.showError(
        context,
        message: 'New password must be at least 6 characters',
      );
      return false;
    }
    if (newPassword != confirmPassword) {
      CustomSnackBar.showError(context, message: t.common.passwords_do_not_match);
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: t.common.session_expired);
        }
        return false;
      }

      final response = await _authRepository.changePassword(
        token,
        currentPassword,
        newPassword,
        confirmPassword,
      );

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: response['message'] ?? 'Password Changed Successfully',
        );
        Navigator.pop(context);
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
          // Handle specific field errors if struct is different
          if (e.response?.data['errors'] != null) {
            final errors = e.response?.data['errors'] as List;
            if (errors.isNotEmpty) {
              errorMessage = errors.first['message'];
            }
          }
        } else {
          // Fallback for generic exceptions (API service throws Exception with message)
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> updateNickname(BuildContext context, String nickname) async {
    if (nickname.isEmpty) {
      CustomSnackBar.showError(context, message: t.common.nickname_cannot_be_empty);
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: t.common.session_expired);
        }
        return false;
      }

      final response = await _authRepository.updateProfile(token, {
        'nickname': nickname,
      });

      if (response['status'] == 'success') {
        state = state.copyWith(userProfile: response['data']);

        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: response['message'] ?? 'Profile updated successfully',
          );
          return true;
        }
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> changeEmailSendOtp(BuildContext context, String newEmail) async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: t.common.session_expired);
        }
        return false;
      }

      final response = await _authRepository.changeEmailSendOtp(
        token,
        newEmail,
      );

      if (response['status'] == 'success') {
        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: response['message'] ?? 'OTP sent successfully',
          );
        }
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> changeEmailVerify(
    BuildContext context,
    String newEmail,
    String otp,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: t.common.session_expired);
        }
        return false;
      }

      final response = await _authRepository.changeEmailVerify(
        token,
        newEmail,
        otp,
      );

      if (response['status'] == 'success') {
        final data = response['data'];
        final newToken = data['token'];
        final updatedEmail = data['email'];

        // Update token in SharedPreferences
        if (newToken != null) {
          await prefs.setString('token', newToken);
        }

        // Update state
        final currentUserProfile = Map<String, dynamic>.from(
          state.userProfile ?? {},
        );
        currentUserProfile['email'] = updatedEmail;
        state = state.copyWith(userProfile: currentUserProfile);

        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: response['message'] ?? 'Email changed successfully',
          );
        }
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<bool> deleteAccount(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: t.common.session_expired);
        }
        return false;
      }

      await _authRepository.deleteAccount(token);

      // Clear all user data including token and user object
      await prefs.clear();

      state = AuthState(); // Reset state

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: 'Account deleted successfully',
        );
      }
      return true;
    } catch (e) {
      if (context.mounted) {
        String errorMessage = t.apply_card.something_went_wrong;
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        // Even if delete fails (e.g., already deleted), we might want to log user out?
        // For now, let's just show error.
        CustomSnackBar.showError(context, message: errorMessage);
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<void> updateProfilePicture(
    BuildContext context,
    String filePath,
  ) async {
    // We can use a different loading state or the global one. Using global for now.
    // Ideally, for image upload, we might want a specific loading indicator on the image.
    // Here we'll just show loader.
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: t.common.session_expired);
        }
        return;
      }

      final response = await _authRepository.uploadProfilePicture(
        token,
        filePath,
      );

      // Response format from user:
      // { "status": "success", "message": "...", "data": { "profilePic": "url", "publicId": "..." } }

      if (response != null && response['status'] == 'success') {
        final newPicUrl = response['data']['profilePic'];
        final currentProfile = Map<String, dynamic>.from(
          state.userProfile ?? {},
        );
        currentProfile['profilePic'] = newPicUrl;

        state = state.copyWith(userProfile: currentProfile);

        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: 'Profile picture updated successfully',
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        String errorMessage = 'Failed to upload image';
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<Map<String, dynamic>?> getPhoneAuthStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        return null;
      }

      final response = await _authRepository.getPhoneAuthStatus(token);
      if (response['status'] == 'success' && response['data'] != null) {
        return response['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> phoneAuthSendOtp(BuildContext context, String newPhoneNumber) async {
    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: 'Authentication token missing');
        }
        return false;
      }

      final response = await _authRepository.phoneAuthSendOtp(token, newPhoneNumber);
      
      if (context.mounted) {
        if (response['status'] == 'success') {
          CustomSnackBar.showSuccess(
            context,
            message: response['message'] ?? 'OTP sent successfully',
          );
          return true;
        } else {
          CustomSnackBar.showError(
            context,
            message: response['message'] ?? 'Failed to send OTP',
          );
        }
      }
      return false;
    } catch (e) {
      if (context.mounted) {
        String errorMessage = 'Failed to send OTP';
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> phoneAuthVerify(BuildContext context, String newPhoneNumber, String otp) async {
    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (context.mounted) {
          CustomSnackBar.showError(context, message: 'Authentication token missing');
        }
        return false;
      }

      final response = await _authRepository.phoneAuthVerify(token, newPhoneNumber, otp);
      
      if (context.mounted) {
        if (response['status'] == 'success') {
          CustomSnackBar.showSuccess(
            context,
            message: response['message'] ?? 'Phone number updated successfully',
          );
          return true;
        } else {
          CustomSnackBar.showError(
            context,
            message: response['message'] ?? 'Failed to verify OTP',
          );
        }
      }
      return false;
    } catch (e) {
      if (context.mounted) {
        String errorMessage = 'Failed to verify OTP';
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        CustomSnackBar.showError(context, message: errorMessage);
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
