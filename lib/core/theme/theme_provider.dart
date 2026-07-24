import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/shared_prefs_keys.dart';
import 'app_theme.dart';

// ── Keys ─────────────────────────────────────────────────────────────────────
const _kThemePreferenceKey = SharedPrefsKeys.themePreference;

// ── State ─────────────────────────────────────────────────────────────────────
// [THEME-001]
class ThemeState {
  final JuegaThemeMode userPreference;
  final bool beastModeActive;

  const ThemeState({
    required this.userPreference,
    required this.beastModeActive,
  });

  /// Effective theme considering Beast Mode override
  JuegaThemeMode get effectiveTheme {
    if (beastModeActive) return JuegaThemeMode.beast;
    if (userPreference == JuegaThemeMode.auto) {
      final hour = DateTime.now().hour;
      // Day: 6am → 7pm, Night otherwise
      return (hour >= 6 && hour < 19) ? JuegaThemeMode.light : JuegaThemeMode.dark;
    }
    return userPreference;
  }

  ThemeState copyWith({
    JuegaThemeMode? userPreference,
    bool? beastModeActive,
  }) =>
      ThemeState(
        userPreference: userPreference ?? this.userPreference,
        beastModeActive: beastModeActive ?? this.beastModeActive,
      );
}

// ── Notifier ──────────────────────────────────────────────────────────────────
// [THEME-002]
class ThemeNotifier extends AsyncNotifier<ThemeState> {
  @override
  Future<ThemeState> build() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kThemePreferenceKey) ?? 'auto';
    final pref = JuegaThemeMode.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => JuegaThemeMode.auto,
    );
    return ThemeState(userPreference: pref, beastModeActive: false);
  }

  Future<void> setPreference(JuegaThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kThemePreferenceKey, mode.name);
    state = AsyncData(ThemeState(
      userPreference: mode,
      beastModeActive: state.asData?.value?.beastModeActive ?? false,
    ));
  }

  /// Called by tracking engine when intensity threshold is crossed
  void setBeastMode(bool active) {
    final current = state.asData?.value;
    if (current == null || current.beastModeActive == active) return;
    state = AsyncData(current.copyWith(beastModeActive: active));
  }

  /// Cycles through auto → light → dark → auto.
  /// Beast mode is only activated by the tracking engine; it cannot
  /// be selected manually through the toggle.
  void togglePreference() {
    final current = state.asData?.value;
    if (current == null) return;
    final next = switch (current.userPreference) {
      JuegaThemeMode.auto  => JuegaThemeMode.light,
      JuegaThemeMode.light => JuegaThemeMode.dark,
      JuegaThemeMode.dark  => JuegaThemeMode.auto,
      JuegaThemeMode.beast => JuegaThemeMode.auto, // unreachable via toggle
    };
    setPreference(next);
  }
}

// ── Providers ─────────────────────────────────────────────────────────────────
// [THEME-003]
final themeProvider = AsyncNotifierProvider<ThemeNotifier, ThemeState>(
  ThemeNotifier.new,
);

/// Convenience — resolves to the active ThemeData
// [THEME-004]
final activeThemeDataProvider = Provider((ref) {
  final state = ref.watch(themeProvider).asData?.value;
  if (state == null) return AppTheme.light;
  return switch (state.effectiveTheme) {
    JuegaThemeMode.light => AppTheme.light,
    JuegaThemeMode.dark  => AppTheme.dark,
    JuegaThemeMode.beast => AppTheme.beast,
    JuegaThemeMode.auto  => AppTheme.light,
  };
});
