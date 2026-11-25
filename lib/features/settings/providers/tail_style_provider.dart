import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/shared_prefs_keys.dart';
import '../../../core/services/billing_service.dart';
import '../../map/tail/trail_style.dart';

/// Which cosmetic tail style the rider has selected, persisted in
/// SharedPreferences. Defaults to the free [TrailStyle.fire].
///
/// Selection is not gated here; the UI is responsible for only offering a
/// premium style once [tailPackOwnedProvider] is true. A rider who somehow
/// stored a premium style without the pack still falls back to [fire] at render
/// time because [effectiveTailStyleProvider] checks ownership — the cosmetic is
/// never a paid-only code path that can crash.
class TailStyleNotifier extends AsyncNotifier<TrailStyle> {
  @override
  Future<TrailStyle> build() async {
    final prefs = await SharedPreferences.getInstance();
    return TrailStyle.fromStorageKey(prefs.getString(SharedPrefsKeys.trailStyle));
  }

  Future<void> select(TrailStyle style) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(SharedPrefsKeys.trailStyle, style.storageKey);
    state = AsyncData(style);
  }
}

final tailStyleProvider = AsyncNotifierProvider<TailStyleNotifier, TrailStyle>(
  TailStyleNotifier.new,
);

/// Free styles always render; premium styles render only when the cosmetic pack
/// is owned. This is the single place the gate is applied, so the map never has
/// to know about billing.
bool isTailStyleUnlocked(TrailStyle style, {required bool ownsPack}) =>
    style == TrailStyle.fire || ownsPack;

/// The style the map should actually draw: the selected style when unlocked,
/// otherwise the free fallback. Resolves to [TrailStyle.fire] while either
/// provider is still loading.
final effectiveTailStyleProvider = Provider<TrailStyle>((ref) {
  final selected = ref.watch(tailStyleProvider).asData?.value;
  final ownsPack = ref.watch(tailPackOwnedProvider).asData?.value ?? false;
  if (selected == null) return TrailStyle.fire;
  return isTailStyleUnlocked(selected, ownsPack: ownsPack)
      ? selected
      : TrailStyle.fire;
});
