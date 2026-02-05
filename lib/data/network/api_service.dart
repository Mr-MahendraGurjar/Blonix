import 'dart:io';
import 'package:blonix/constant/api_constant.dart';
import 'package:blonix/main.dart';
import 'package:blonix/services/socket_service.dart';
import 'package:blonix/view/screens/auth/sign_in.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global flag to prevent multiple 401 handlers from navigating at once.
bool _isHandling401 = false;

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.baseUrl,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // Add 401 interceptor first so it runs before the logger when an error occurs.
    // Use QueuedInterceptor so async session-clear and navigation are awaited.
    _dio.interceptors.add(
      QueuedInterceptorsWrapper(
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          if (error.response?.statusCode == 401) {
            await _handle401Unauthorized();
          }
          handler.next(error);
        },
      ),
    );

    // Only enable logging in debug mode to avoid performance overhead in release
    if (kDebugMode) {
      _dio.interceptors.add(_UnauthorizedAwareLogger());
    }
  }

  /// Handles 401 Unauthorized in one place: clear session, disconnect socket, go to sign-in.
  static Future<void> _handle401Unauthorized() async {
    if (_isHandling401) return;
    _isHandling401 = true;

    try {
      if (kDebugMode) {
        debugPrint('🔐 Session expired (401 Unauthorized). Signing out and redirecting to login.');
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      SocketService().disconnect();

      if (navigatorKey.currentContext != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final context = navigatorKey.currentContext;
          if (context != null && context.mounted) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const SignIn()),
              (route) => false,
            );
          }
        });
      }
    } finally {
      // Allow handling again after a short delay (e.g. if user logs in again and gets 401)
      Future.delayed(const Duration(seconds: 2), () {
        _isHandling401 = false;
      });
    }
  }

  Future<dynamic> post(
    String endpoint,
    dynamic data, {
    Options? options,
  }) async {
    try {
      final response = await _dio.post(endpoint, data: data, options: options);
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        final responseData = e.response?.data;
        String errorMessage = 'Something went wrong';
        
        // Check for error field first (some APIs use 'error' instead of 'message')
        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['error'] ?? 
                        responseData['message'] ?? 
                        errorMessage;
        }
        
        // Extract nested error message if available
        if (responseData is Map<String, dynamic> && 
            responseData['errors'] != null &&
            responseData['errors'] is List) {
          final errors = responseData['errors'] as List;
          if (errors.isNotEmpty &&
              errors.first is Map &&
              errors.first['message'] != null) {
            errorMessage = errors.first['message'];
          }
        }
        throw Exception(errorMessage);
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> patch(
    String endpoint,
    Map<String, dynamic> data, {
    Options? options,
  }) async {
    try {
      final response = await _dio.patch(endpoint, data: data, options: options);
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        String errorMessage =
            e.response?.data['message'] ?? 'Something went wrong';
        // Extract nested error message if available
        if (e.response?.data['errors'] != null &&
            e.response?.data['errors'] is List) {
          final errors = e.response?.data['errors'] as List;
          if (errors.isNotEmpty &&
              errors.first is Map &&
              errors.first['message'] != null) {
            errorMessage = errors.first['message'];
          }
        }
        throw Exception(errorMessage);
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> delete(
    String endpoint, {
    Map<String, dynamic>? data,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: data,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        String errorMessage =
            e.response?.data['message'] ?? 'Something went wrong';
        // Extract nested error message if available
        if (e.response?.data['errors'] != null &&
            e.response?.data['errors'] is List) {
          final errors = e.response?.data['errors'] as List;
          if (errors.isNotEmpty &&
              errors.first is Map &&
              errors.first['message'] != null) {
            errorMessage = errors.first['message'];
          }
        }
        throw Exception(errorMessage);
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Something went wrong');
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> forgotPasswordSendOtp(String email) async {
    return await post(ApiConstant.forgotPasswordSendOtp, {'email': email});
  }

  Future<dynamic> forgotPasswordVerifyOtp(String email, String otp) async {
    return await post(ApiConstant.forgotPasswordVerifyOtp, {
      'email': email,
      'otp': otp,
    });
  }

  Future<dynamic> forgotPasswordReset(String password, String token) async {
    debugPrint('🔐 [API Service] Forgot Password Reset - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.forgotPasswordReset,
        data: {'password': password},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Something went wrong');
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> checkEmail(String email) async {
    return await post(ApiConstant.checkEmail, {'email': email});
  }

  Future<dynamic> loginSendOtp(String email, String password) async {
    return await post(ApiConstant.loginSendOtp, {
      'email': email,
      'password': password,
    });
  }

  Future<dynamic> loginVerify(String email, String otp) async {
    return await post(ApiConstant.loginVerify, {'email': email, 'otp': otp});
  }

  Future<dynamic> logout(String token) async {
    debugPrint('🔐 [API Service] Logout - Cookie Token: blonixcard-token=$token');
    return await post(
      ApiConstant.logout,
      {},
      options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
    );
  }

  Future<dynamic> getProfile(String token) async {
    debugPrint('🔐 [API Service] Get Profile - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.get(
        ApiConstant.profile,
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Something went wrong');
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> submitKyc(
    String token,
    Map<String, dynamic> data,
    File frontImage,
    File? backImage,
  ) async {
    debugPrint('🔐 [API Service] Submit KYC - Cookie Token: blonixcard-token=$token');
    try {
      final formData = FormData.fromMap({
        ...data,
        'frontImage': await MultipartFile.fromFile(frontImage.path),
        if (backImage != null)
          'backImage': await MultipartFile.fromFile(backImage.path),
      });

      final response = await _dio.post(
        ApiConstant.kycSubmit,
        queryParameters: {'countryArea': data['countryArea']},
        data: formData,
        options: Options(
          headers: {'Cookie': 'blonixcard-token=$token'},
          contentType: Headers.multipartFormDataContentType,
        ),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Something went wrong');
      } else {
        throw Exception('Failed to connect to server: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<dynamic> getLivenessUrl(String token) async {
    debugPrint('🔐 [API Service] Get Liveness URL - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.get(
        ApiConstant.livenessUrl,
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Failed to get URL');
      }
      throw Exception('Failed to get URL: ${e.message}');
    }
  }

  Future<dynamic> getLivenessStatus(String token) async {
    debugPrint('🔐 [API Service] Get Liveness Status - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.get(
        ApiConstant.livenessStatus,
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Failed to get status');
      }
      throw Exception('Failed to get status: ${e.message}');
    }
  }

  Future<dynamic> getKycStatus(String token) async {
    debugPrint('🔐 [API Service] Get KYC Status - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.get(
        ApiConstant.kycStatus,
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to get KYC status',
        );
      }
      throw Exception('Failed to get KYC status: ${e.message}');
    }
  }

  Future<dynamic> getCardDetail(String token, String cardId) async {
    debugPrint('🔐 [API Service] Get Card Detail - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.cardDetail,
        data: {'cardId': cardId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to get card detail',
        );
      }
      throw Exception('Failed to get card detail: ${e.message}');
    }
  }

  Future<dynamic> getCardPanHtml(String token, String cardId) async {
    debugPrint('🔐 [API Service] Get Card PAN HTML - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.cardPanHtml,
        data: {'cardId': cardId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to get card PAN HTML',
        );
      }
      throw Exception('Failed to get card PAN HTML: ${e.message}');
    }
  }

  Future<dynamic> freezeCard(String token, String cardId) async {
    debugPrint('🔐 [API Service] Freeze Card - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.freezeCard,
        data: {'cardId': cardId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Failed to freeze card');
      }
      throw Exception('Failed to freeze card: ${e.message}');
    }
  }

  Future<dynamic> unfreezeCard(String token, String cardId) async {
    debugPrint('🔐 [API Service] Unfreeze Card - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.unfreezeCard,
        data: {'cardId': cardId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to unfreeze card',
        );
      }
      throw Exception('Failed to unfreeze card: ${e.message}');
    }
  }

  Future<dynamic> rechargeCard(
    String token,
    String cardId,
    String amount,
  ) async {
    debugPrint('🔐 [API Service] Recharge Card - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.rechargeCard,
        data: {'cardId': cardId, 'tradAmount': amount},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to recharge card',
        );
      }
      throw Exception('Failed to recharge card: ${e.message}');
    }
  }

  Future<dynamic> destroyCard(String token, String cardId) async {
    debugPrint('🔐 [API Service] Destroy Card - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.destroyCard,
        data: {'cardId': cardId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to destroy card',
        );
      }
      throw Exception('Failed to destroy card: ${e.message}');
    }
  }

  Future<dynamic> getCardLimitList(String token, String cardId) async {
    debugPrint('🔐 [API Service] Get Card Limit List - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.cardLimitList,
        data: {'cardId': cardId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to get card limits',
        );
      }
      throw Exception('Failed to get card limits: ${e.message}');
    }
  }

  Future<dynamic> getBillDetail(String token, String orderId) async {
    debugPrint('🔐 [API Service] Get Bill Detail - Cookie Token: blonixcard-token=$token');
    try {
      final response = await _dio.post(
        ApiConstant.billDetail,
        data: {'orderId': orderId},
        options: Options(headers: {'Cookie': 'blonixcard-token=$token'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to get transaction detail',
        );
      }
      throw Exception('Failed to get transaction detail: ${e.message}');
    }
  }

  /// Register FCM token with the backend
  Future<dynamic> registerFcmToken(
    String authToken,
    String fcmToken, {
    String? deviceId,
    String? deviceName,
    String? platform,
  }) async {
    debugPrint('🔔 [API Service] Register FCM Token - Cookie Token: blonixcard-token=$authToken');
    try {
      final data = {
        'token': fcmToken,
        if (deviceId != null) 'deviceId': deviceId,
        if (deviceName != null) 'deviceName': deviceName,
        if (platform != null) 'platform': platform,
      };

      final response = await _dio.post(
        ApiConstant.registerFcmToken,
        data: data,
        options: Options(headers: {'Cookie': 'blonixcard-token=$authToken'}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
          e.response?.data['message'] ?? 'Failed to register FCM token',
        );
      }
      throw Exception('Failed to register FCM token: ${e.message}');
    }
  }
}

/// Logger that delegates to PrettyDioLogger but skips logging 401 errors
/// (handled centrally; avoids noisy DioError output for session expiry).
class _UnauthorizedAwareLogger extends Interceptor {
  late final PrettyDioLogger _logger = PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    responseHeader: false,
    error: true,
    compact: true,
    maxWidth: 90,
  );

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    if (response.statusCode == 401) return handler.next(response);
    _logger.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      handler.next(err);
      return;
    }
    _logger.onError(err, handler);
  }
}
