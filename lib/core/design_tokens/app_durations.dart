abstract class AppDurations {
  AppDurations._();

  static const Duration instant = Duration(milliseconds: 50);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration shimmer = Duration(seconds: 2);
  static const Duration splash = Duration(milliseconds: 2200);

  static const Duration pageTransition = normal;
  static const Duration buttonPress = fast;
  static const Duration modalOpen = normal;
  static const Duration snackbar = Duration(seconds: 3);
  static const Duration shimmerDelay = Duration(seconds: 3);

  // [CONST-007]
  static const int prismaCooldownBronceHours = 6;
  static const int prismaCooldownPlataHours = 12;
  static const int prismaCooldownOroHours = 24;
}
