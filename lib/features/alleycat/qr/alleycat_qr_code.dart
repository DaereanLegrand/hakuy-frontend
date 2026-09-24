import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

/// AlleyCat rotating checkpoint-code domain (ported from the reference app's attendance
/// code, `060_events/07_code.sql` + `logic/code.dart`).
///
/// A participant who has GPS-arrived at a checkpoint displays a plain QR
/// encoding a 24-hex, authenticator-style (TOTP-like) code derived from a
/// per-(run, checkpoint) secret and the current time window:
///
///   code = left(hex(hmac_sha256("hakuy.alleycat.v1:{checkpoint_id}:{counter}",
///                               secret)), 24)
///
/// This MUST byte-match the server derivation in the AlleyCat QR migration —
/// the server is authoritative at scan validation, so both sides must agree.
/// The domain prefix is per-checkpoint so a code can never be replayed across
/// checkpoints. Rotation is anchored to the server's clock via `serverNowMs`
/// (see [AlleyCatCodeSession]) so a skewed device clock cannot pick a wrong
/// window.
const String alleycatCodeDomainPrefix = 'hakuy.alleycat.v1:';

/// Number of hex digits each code carries (matches the server contract).
const int alleycatCodeDigitCount = 24;

/// A fresh fetch of a checkpoint code for one (run, checkpoint), as the server
/// returns it (`alleycat_get_checkpoint_code`): the current window's code plus
/// everything the device needs to derive later windows locally.
@immutable
class AlleyCatCodeSession {
  const AlleyCatCodeSession({
    required this.checkpointId,
    required this.code,
    required this.secret,
    required this.counter,
    required this.windowSeconds,
    required this.windowStart,
    required this.windowEnd,
    required this.serverNowMs,
  });

  final String checkpointId;
  final String code;

  /// 64-hex per-(run, checkpoint) HMAC secret. In memory only — never
  /// persisted, never logged.
  final String secret;

  final int counter;
  final int windowSeconds;
  final int windowStart;
  final int windowEnd;

  /// The SERVER's UTC epoch milliseconds when this session was issued. The
  /// device anchors its (possibly skewed) wall clock to this so rotation
  /// agrees with the server's lattice.
  final int serverNowMs;

  factory AlleyCatCodeSession.fromJson(Map<String, dynamic> json) {
    return AlleyCatCodeSession(
      checkpointId: json['checkpointId'] as String? ?? '',
      code: json['code'] as String,
      secret: json['secret'] as String,
      counter: (json['counter'] as num).toInt(),
      windowSeconds: (json['windowSeconds'] as num).toInt(),
      windowStart: (json['windowStart'] as num).toInt(),
      windowEnd: (json['windowEnd'] as num).toInt(),
      serverNowMs: (json['serverNowMs'] as num).toInt(),
    );
  }

  /// Derives the 24-hex code for [targetCounter] from [secret].
  Future<String> codeFor(int targetCounter) =>
      deriveAlleyCatCode(secret, checkpointId, targetCounter);
}

/// Outcome of an `alleycat_get_checkpoint_code` fetch (mirrors RPC statuses).
enum AlleyCatCodeFetchStatus {
  ok,
  notArrived,
  alreadyConfirmed,
  eventClosed,
  qrDisabled,
  // [ALLC-FINISH] The rider completed the rally (distinct from the event being
  // closed): the finish celebration replaces the "event closed" message.
  finished,
  // [ALLC-QR-004] The rider abandoned the rally: no code is ever issued.
  abandoned,
  // [ALLC-QR-004] The current fix is outside the checkpoint radius (or missing),
  // so the location-gated code is refused until the rider is back.
  outsideRadius,
  // [ALLC-QR-004] The current fix is too imprecise to trust for the gate.
  accuracyLow,
}

/// A code fetch as the QR sheet needs it: a session when [ok], or a non-fatal
/// state otherwise.
@immutable
class AlleyCatCodeFetch {
  const AlleyCatCodeFetch.ok(this.session, this.serverOffsetMs)
      : status = AlleyCatCodeFetchStatus.ok;
  const AlleyCatCodeFetch.notArrived()
      : status = AlleyCatCodeFetchStatus.notArrived,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.alreadyConfirmed()
      : status = AlleyCatCodeFetchStatus.alreadyConfirmed,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.eventClosed()
      : status = AlleyCatCodeFetchStatus.eventClosed,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.qrDisabled()
      : status = AlleyCatCodeFetchStatus.qrDisabled,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.finished()
      : status = AlleyCatCodeFetchStatus.finished,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.abandoned()
      : status = AlleyCatCodeFetchStatus.abandoned,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.outsideRadius()
      : status = AlleyCatCodeFetchStatus.outsideRadius,
        session = null,
        serverOffsetMs = 0;
  const AlleyCatCodeFetch.accuracyLow()
      : status = AlleyCatCodeFetchStatus.accuracyLow,
        session = null,
        serverOffsetMs = 0;

  final AlleyCatCodeFetchStatus status;
  final AlleyCatCodeSession? session;

  /// Server-clock minus device-wall-clock at fetch time, in milliseconds.
  final int serverOffsetMs;

  factory AlleyCatCodeFetch.fromRpc(Map<String, dynamic>? json, int offsetMs) {
    final status = json?['status'] as String? ?? 'event_closed';
    return switch (status) {
      'ok' => AlleyCatCodeFetch.ok(
          AlleyCatCodeSession.fromJson(json!),
          offsetMs,
        ),
      'not_arrived' => const AlleyCatCodeFetch.notArrived(),
      'already_confirmed' => const AlleyCatCodeFetch.alreadyConfirmed(),
      'qr_disabled' => const AlleyCatCodeFetch.qrDisabled(),
      'finished' => const AlleyCatCodeFetch.finished(),
      'abandoned' => const AlleyCatCodeFetch.abandoned(),
      'outside_radius' => const AlleyCatCodeFetch.outsideRadius(),
      'accuracy_low' => const AlleyCatCodeFetch.accuracyLow(),
      _ => const AlleyCatCodeFetch.eventClosed(),
    };
  }
}

/// Derives a 24-hex code for [secret] at [counter] (HMAC-SHA256, domain
/// separated by checkpoint). Byte-identical to the server's derivation.
Future<String> deriveAlleyCatCode(
  String secretHex,
  String checkpointId,
  int counter,
) async {
  final mac = Hmac(sha256, _hexToBytes(secretHex)).convert(
    utf8.encode('$alleycatCodeDomainPrefix$checkpointId:$counter'),
  );
  final full = mac.toString();
  return full.substring(0, alleycatCodeDigitCount);
}

List<int> _hexToBytes(String hex) {
  if (hex.length.isOdd) {
    throw const FormatException('Odd-length hex secret');
  }
  return List<int>.generate(
    hex.length ~/ 2,
    (i) => int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16),
  );
}
