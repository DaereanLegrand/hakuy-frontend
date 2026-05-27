import 'package:flutter_riverpod/flutter_riverpod.dart';

// [TRACK-024] pendingRecoveryRideIdProvider — holds a ride ID if the previous
// session crashed mid-ride. On mount, MapScreen._checkRecovery() [MAPS-022]
// shows a dialog offering to continue or discard.
final pendingRecoveryRideIdProvider = StateProvider<String?>((ref) => null);
