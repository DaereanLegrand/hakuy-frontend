// [OPT-016] Centralized SharedPreferences keys
// Do NOT use raw strings for preference keys.
// Import this file and use the constants for IDE autocomplete + compile-time safety.

abstract class SharedPrefsKeys {
  static const String themePreference = 'theme_preference';
  static const String cachedLat = 'cached_lat';
  static const String cachedLng = 'cached_lng';
  static const String trackingInProgress = 'tracking_in_progress';
  static const String trackingWasPaused = 'tracking_was_paused';
  static const String trackingStartedAt = 'tracking_started_at';
  static const String pendingRecoveryRideId = 'pending_recovery_ride_id';
  static const String otpAttemptsPrefix = 'otp_attempts_';
  static const String otpBlockedPrefix = 'otp_blocked_until_';
  static const String locationFgPrompted = 'loc_fg_prompted';
  static const String locationBgPrompted = 'loc_bg_prompted';
  static const String onboardingComplete = 'onboarding_complete';
}
