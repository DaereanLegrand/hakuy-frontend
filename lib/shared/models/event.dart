// [EVT-000] The basic shape every event-mode surface is built on. The map's
// event shell is generic over this; a concrete event (today: AlleyCat) is one
// instantiation that adds its own domain data and behaviour.
abstract interface class Event {
  /// Stable identifier for the event.
  String get id;

  /// Human-readable name shown in the map HUD.
  String get name;
}
