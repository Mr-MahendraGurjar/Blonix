class ApiConstant {
  static const String baseUrl = 'https://api.blonix.io/api/v1';

  // Auth Endpoints
  static const String register = '/user/auth/register';
  static const String sendRegisterOtp = '/user/send-register-otp';
  static const String login = '/user/auth/login';
  static const String forgotPasswordSendOtp =
      '/user/auth/forgot-password/send-otp';
  static const String forgotPasswordVerifyOtp =
      '/user/auth/forgot-password/verify';
  static const String forgotPasswordReset = '/user/auth/forgot-password/reset';
  static const String checkEmail = '/user/auth/check-email';
  static const String loginSendOtp = '/user/auth/login/send-otp';
  static const String loginVerify = '/user/auth/login/verify';
  static const String logout = '/user/auth/logout';
  static const String profile = '/user/profile';

  // KYC Endpoints
  static const String kycSubmit = '/kyc/submit';
  static const String livenessUrl = '/kyc/liveness-url';
  static const String livenessStatus = '/kyc/liveness-status';
  static const String kycStatus = '/kyc/status';

  // Card Endpoints
  static const String cardDetail = '/card/card-detail';
  static const String cardPanHtml = '/card/card-pan-html';
  static const String freezeCard = '/card/freeze-card';
  static const String unfreezeCard = '/card/unfreeze-card';
  static const String rechargeCard = '/card/recharge-card';
  static const String destroyCard = '/card/destroy-card';
}
