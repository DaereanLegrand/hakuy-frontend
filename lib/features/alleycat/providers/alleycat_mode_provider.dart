import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/event.dart';

// [EVT-SHELL] Generic event-mode state, owned by the home shell. When [event]
// is non-null the home map becomes that event's surface: the stock NavBar is
// replaced by the event's panel, prismas shrink, and the map renders the
// event's overlays. `X` clears it and the home screen returns to normal. AlleyCat
// is the current instantiation ([AlleyCatEvent] implements [Event]).
class EventModeState {
  final Event? event;
  final int selected;
  final bool expanded;

  const EventModeState({
    this.event,
    this.selected = 0,
    this.expanded = false,
  });

  bool get active => event != null;
  String? get eventId => event?.id;

  EventModeState copyWith({
    Event? event,
    bool clearEvent = false,
    int? selected,
    bool? expanded,
  }) =>
      EventModeState(
        event: clearEvent ? null : (event ?? this.event),
        selected: selected ?? this.selected,
        expanded: expanded ?? this.expanded,
      );
}

class EventModeController extends Notifier<EventModeState> {
  @override
  EventModeState build() => const EventModeState();

  void enter(Event event) {
    debugPrint('[EventMode] enter id=${event.id} name="${event.name}"');
    state = EventModeState(event: event);
  }

  void exit() {
    debugPrint('[EventMode] exit (was ${state.event?.id})');
    state = const EventModeState();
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

final eventModeProvider =
    NotifierProvider<EventModeController, EventModeState>(
  EventModeController.new,
);
