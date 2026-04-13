class ApiConstant {
  static const String baseUrl = 'https://30sl2l7n-8180.inc1.devtunnels.ms/api/v1';
    // static const String baseUrl = 'https://api.blonix.io/api/v1';

  // User Endpoints
  static const String checkUserExists = '/user/check-exists';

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
  static const String phoneLoginSendOtp = '/user/auth/phone/send-otp';
  static const String phoneLoginVerify = '/user/auth/phone/verify';
  static const String logout = '/user/auth/logout';
  static const String profile = '/user/profile';
  static const String changePassword = '/user/profile/change-password';
  static const String changeEmailSendOtp =
      '/user/profile/change-email/send-otp';
  static const String changeEmailVerify = '/user/profile/change-email/verify';
  static const String deleteAccount = '/user/profile';
  static const String updateProfilePicture = '/upload/profile-picture';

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
  static const String cardLimitList = '/card/card-limit-list';
  static const String billDetail = '/card/bill-detail';
  static const String bindCard = '/card/bind-card';
  static const String cardPricing = '/card/pricing';
  static const String calculateRechargeFee = '/card/calculate-recharge-fee';
  static const String previewPromoCode = '/card/preview-promo-code';

  // Device Endpoints
  static const String devices = '/devices';

  // Security PIN Endpoints
  static const String setSecurityPin = '/user/settings/security-pin/set';
  static const String securityPinStatus = '/user/settings/security-pin/status';
  static const String verifySecurityPin = '/user/settings/security-pin/verify';
  static const String forgotSecurityPinSendOtp = '/user/settings/security-pin/forgot/send-otp';
  static const String forgotSecurityPinReset = '/user/settings/security-pin/forgot/reset';
  
  // Phone Authentication Endpoints
  static const String phoneAuthStatus = '/user/settings/phone-auth';
  static const String phoneAuthSendOtp = '/user/settings/phone-auth/send-otp';
  static const String phoneAuthVerify = '/user/settings/phone-auth/verify';

  // Banner Endpoints
  static const String banners = '/upload/banners';

  // 3DS Verification Endpoints
  static const String threeDSVerification = '/card/3ds-verification';

  // Notification/FCM Endpoints
  static const String registerFcmToken = '/user/notifications/fcm-token';
  static const String notifications = '/user/notifications';
  static const String notificationsUnreadCount = '/user/notifications/unread-count';
  static const String notificationsStats = '/user/notifications/stats';
  static const String notificationRead = '/user/notifications/:id/read';
  static const String notificationsReadAll = '/user/notifications/read-all';

  // Transaction Endpoints (Crypto Base URL)
  static const String transactions = '/crypto/transactions';
  
  // Wallet Endpoints
  static const String wallet = '/crypto/wallet';
  /// Aggregated balances + per-network addresses (replaces wallet for main balance / TRON).
  static const String cryptoBalance = '/crypto/balance';
  static const String withdraw = '/crypto/withdraw';
  static const String withdrawals = '/crypto/withdrawals';
  static const String deposits = '/crypto/deposits';
  static const String transfer = '/crypto/transfer';
  static const String transfers = '/crypto/transfers';
  static const String withdrawalFee = '/crypto/withdrawal-fee';
  
  // Commission Endpoints
  static const String commissionBalance = '/user/commissions/balance';
  static const String commissionClaim = '/user/commissions/claim';
}
