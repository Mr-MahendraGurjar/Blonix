import 'package:blonix/constant/api_constant.dart';
import '../network/api_service.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  Future<dynamic> sendRegisterOtp(String email) async {
    return await _apiService.post(ApiConstant.sendRegisterOtp, {
      'email': email,
    });
  }

  Future<dynamic> register(String email, String password, String otp) async {
    return await _apiService.post(ApiConstant.register, {
      'email': email,
      'password': password,
      'otp': otp,
    });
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

  Future<dynamic> logout(String token) async {
    return await _apiService.logout(token);
  }

  Future<dynamic> getProfile(String token) async {
    return await _apiService.getProfile(token);
  }
}
