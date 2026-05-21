import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_theme.dart';

// ── Keys ─────────────────────────────────────────────────────────────────────
const _kThemePreferenceKey = 'theme_preference';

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
class ThemeNotifier extends StateNotifier<ThemeState> {
  ThemeNotifier()
      : super(const ThemeState(
          userPreference: JuegaThemeMode.auto,
          beastModeActive: false,
        )) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kThemePreferenceKey) ?? 'auto';
    final pref = JuegaThemeMode.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => JuegaThemeMode.auto,
    );
    state = state.copyWith(userPreference: pref);
  }

  Future<void> setPreference(JuegaThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kThemePreferenceKey, mode.name);
    state = state.copyWith(userPreference: mode);
  }

  /// Called by tracking engine when intensity threshold is crossed
  void setBeastMode(bool active) {
    if (state.beastModeActive == active) return;
    state = state.copyWith(beastModeActive: active);
  }

  /// Cycles through auto → light → dark → auto.
  /// Beast mode is only activated by the tracking engine; it cannot
  /// be selected manually through the toggle.
  void togglePreference() {
    final next = switch (state.userPreference) {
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
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>(
  (ref) => ThemeNotifier(),
);

/// Convenience — resolves to the active ThemeData
// [THEME-004]
final activeThemeDataProvider = Provider((ref) {
  final state = ref.watch(themeProvider);
  return switch (state.effectiveTheme) {
    JuegaThemeMode.light => AppTheme.light,
    JuegaThemeMode.dark  => AppTheme.dark,
    JuegaThemeMode.beast => AppTheme.beast,
    JuegaThemeMode.auto  => AppTheme.light,
  };
});
