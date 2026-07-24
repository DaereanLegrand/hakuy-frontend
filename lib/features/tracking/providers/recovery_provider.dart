import 'package:flutter_riverpod/flutter_riverpod.dart';

// [TRACK-024] pendingRecoveryRideIdProvider — holds a ride ID if the previous
// session crashed mid-ride. On mount, MapScreen._checkRecovery() [MAPS-022]
// shows a dialog offering to continue or discard.
class RecoveryRideIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;
}

final pendingRecoveryRideIdProvider =
    NotifierProvider<RecoveryRideIdNotifier, String?>(RecoveryRideIdNotifier.new);
