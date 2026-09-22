import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/alleycat_event.dart';

// [ALLC-SHELL] The active AlleyCat mode, owned by the home shell. When
// [event] is non-null the home map becomes the rally surface: the stock HUD and
// NavBar are replaced by the AlleyCat chrome, prismas shrink, and the shared
// map renders the checkpoint overlays. `X` clears it and the home screen
// returns to normal. The run clock stays server-anchored; mode is presentation
// only.
class AlleyCatModeState {
  final AlleyCatEvent? event;
  final int selected;
  final bool expanded;

  const AlleyCatModeState({
    this.event,
    this.selected = 0,
    this.expanded = false,
  });

  bool get active => event != null;
  String? get eventId => event?.id;

  AlleyCatModeState copyWith({
    AlleyCatEvent? event,
    bool clearEvent = false,
    int? selected,
    bool? expanded,
  }) =>
      AlleyCatModeState(
        event: clearEvent ? null : (event ?? this.event),
        selected: selected ?? this.selected,
        expanded: expanded ?? this.expanded,
      );
}

class AlleyCatModeController extends Notifier<AlleyCatModeState> {
  @override
  AlleyCatModeState build() => const AlleyCatModeState();

  void enter(AlleyCatEvent event) {
    state = AlleyCatModeState(event: event);
  }

  void exit() {
    state = const AlleyCatModeState();
  }

  void select(int index) {
    if (!state.active) return;
    state = state.copyWith(selected: index);
  }

  void setExpanded(bool expanded) {
    if (!state.active) return;
    state = state.copyWith(expanded: expanded);
  }

  void toggleExpanded() => setExpanded(!state.expanded);
}

final alleycatModeProvider =
    NotifierProvider<AlleyCatModeController, AlleyCatModeState>(
  AlleyCatModeController.new,
);
