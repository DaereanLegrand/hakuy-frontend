class AppConfig {
  AppConfig._();

  static const int otpResendCooldownSec = 120;
  static const int otpRateLimitMaxAttempts = 1;
  static const int otpRateLimitCooldownSec = 300;
  static const int otpExpirySec = 3600;
}
