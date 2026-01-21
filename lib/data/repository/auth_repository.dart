import 'package:blonix/constant/api_constant.dart';
import 'package:dio/dio.dart';
import '../network/api_service.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> sendRegisterOtp(String email) async {
    return await _apiService.post(ApiConstant.sendRegisterOtp, {
      'email': email,
    });
  }

  Future<dynamic> register(String email, String password, String otp, {String? referralCode}) async {
    final Map<String, dynamic> body = {
      'email': email,
      'password': password,
      'otp': otp,
    };
    
    if (referralCode != null && referralCode.isNotEmpty) {
      body['referralCode'] = referralCode;
    }
    
    return await _apiService.post(ApiConstant.register, body);
  }

  Future<dynamic> login(String email, String password) async {
    return await _apiService.post(ApiConstant.login, {
      'email': email,
      'password': password,
    });
  }

  Future<dynamic> forgotPasswordSendOtp(String email) async {
    return await _apiService.forgotPasswordSendOtp(email);
  }

  Future<dynamic> forgotPasswordVerifyOtp(String email, String otp) async {
    return await _apiService.forgotPasswordVerifyOtp(email, otp);
  }

  Future<dynamic> forgotPasswordReset(String password, String token) async {
    return await _apiService.forgotPasswordReset(password, token);
  }

  Future<dynamic> checkEmail(String email) async {
    return await _apiService.checkEmail(email);
  }

  Future<dynamic> loginSendOtp(String email, String password) async {
    return await _apiService.loginSendOtp(email, password);
  }

  Future<dynamic> loginVerify(String email, String otp) async {
    return await _apiService.loginVerify(email, otp);
  }

  Future<dynamic> phoneLoginSendOtp(String phoneNumber) async {
    return await _apiService.post(ApiConstant.phoneLoginSendOtp, {
      'phoneNumber': phoneNumber,
    });
  }

  Future<dynamic> phoneLoginVerify(String phoneNumber, String otp) async {
    // For phone login verify, we might not have a token yet
    // The API might return a token in the response
    return await _apiService.post(ApiConstant.phoneLoginVerify, {
      'phoneNumber': phoneNumber,
      'otp': otp,
    });
  }

  Future<dynamic> logout(String token) async {
    return await _apiService.logout(token);
  }

  Future<dynamic> getProfile(String token) async {
    return await _apiService.getProfile(token);
  }

  Future<dynamic> changePassword(
    String token,
    String currentPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    return await _apiService.post(
      ApiConstant.changePassword,
      {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          // Keeping consistent with other requests that likely use this cookie pattern
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> updateProfile(String token, Map<String, dynamic> data) async {
    return await _apiService.patch(
      ApiConstant.profile,
      data,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> changeEmailSendOtp(String token, String newEmail) async {
    return await _apiService.post(
      ApiConstant.changeEmailSendOtp,
      {'newEmail': newEmail},
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> changeEmailVerify(
    String token,
    String newEmail,
    String otp,
  ) async {
    return await _apiService.post(
      ApiConstant.changeEmailVerify,
      {'newEmail': newEmail, 'otp': otp},
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> deleteAccount(String token) async {
    return await _apiService.delete(
      ApiConstant.deleteAccount,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> uploadProfilePicture(String token, String filePath) async {
    String fileName = filePath.split('/').last;
    FormData formData = FormData.fromMap({
      'profilePic': await MultipartFile.fromFile(filePath, filename: fileName),
    });

    return await _apiService.post(
      ApiConstant.updateProfilePicture,
      formData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Cookie': 'blonixcard-token=$token',
          'Content-Type': 'multipart/form-data',
        },
      ),
    );
  }

  Future<dynamic> getPhoneAuthStatus(String token) async {
    try {
      final response = await _apiService.get(
        ApiConstant.phoneAuthStatus,
        options: Options(
          headers: {
            'Cookie': 'blonixcard-token=$token',
          },
        ),
      );
      // The get method returns Response object, so we need to access .data
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> phoneAuthSendOtp(String token, String newPhoneNumber) async {
    return await _apiService.post(
      ApiConstant.phoneAuthSendOtp,
      {'newPhoneNumber': newPhoneNumber},
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> phoneAuthVerify(String token, String newPhoneNumber, String otp) async {
    return await _apiService.post(
      ApiConstant.phoneAuthVerify,
      {
        'newPhoneNumber': newPhoneNumber,
        'otp': otp,
      },
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> setSecurityPin(String token, String pin) async {
    return await _apiService.post(
      ApiConstant.setSecurityPin,
      {'pin': pin},
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> getSecurityPinStatus(String token) async {
    try {
      final response = await _apiService.get(
        ApiConstant.securityPinStatus,
        options: Options(
          headers: {
            'Cookie': 'blonixcard-token=$token',
          },
        ),
      );
      // The get method returns Response object, so we need to access .data
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> verifySecurityPin(String token, String pin) async {
    return await _apiService.post(
      ApiConstant.verifySecurityPin,
      {'pin': pin},
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> forgotSecurityPinSendOtp(String token) async {
    return await _apiService.post(
      ApiConstant.forgotSecurityPinSendOtp,
      {},
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }

  Future<dynamic> forgotSecurityPinReset(String token, String otp, String newPin) async {
    return await _apiService.post(
      ApiConstant.forgotSecurityPinReset,
      {
        'otp': otp,
        'newPin': newPin,
      },
      options: Options(
        headers: {
          'Cookie': 'blonixcard-token=$token',
        },
      ),
    );
  }
}
