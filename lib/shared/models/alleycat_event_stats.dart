// [ALLC-009] Plain immutable view-model of the `alleycat_event_stats` RPC.
//
// The backend owns this flat shape (event meta + checkpoints + staff +
// registered + standings) so the admin detail screen needs exactly one call.
// Deliberately NOT freezed: the RPC payload is a transient read model, not a
// persisted table row, and the nested classes live in this one file.

class AlleyCatEventStats {
  const AlleyCatEventStats({
    required this.status,
    this.event,
    this.checkpoints = const [],
    this.staff = const [],
    this.registered = const [],
    this.standings = const [],
  });

  final String status;
  final AlleyCatStatsEvent? event;
  final List<AlleyCatStatsCheckpoint> checkpoints;
  final List<AlleyCatStatsStaff> staff;
  final List<AlleyCatStatsPlayer> registered;
  final List<AlleyCatStatsStanding> standings;

  bool get isOk => status == 'ok';

  factory AlleyCatEventStats.fromJson(Map<String, dynamic> json) {
    return AlleyCatEventStats(
      status: json['status'] as String? ?? 'error',
      event: _map(json['event'], AlleyCatStatsEvent.fromJson),
      checkpoints: _list(json['checkpoints'], AlleyCatStatsCheckpoint.fromJson),
      staff: _list(json['staff'], AlleyCatStatsStaff.fromJson),
      registered: _list(json['registered'], AlleyCatStatsPlayer.fromJson),
      standings: _list(json['standings'], AlleyCatStatsStanding.fromJson),
    );
  }
}

class AlleyCatStatsEvent {
  const AlleyCatStatsEvent({
    required this.id,
    required this.name,
    this.description,
    this.startsAt,
    this.endsAt,
    required this.status,
    this.qrEnabled = false,
  });

  final String id;
  final String name;
  final String? description;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final String status;
  final bool qrEnabled;

  factory AlleyCatStatsEvent.fromJson(Map<String, dynamic> json) {
    return AlleyCatStatsEvent(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      startsAt: _dt(json['startsAt'] ?? json['starts_at']),
      endsAt: _dt(json['endsAt'] ?? json['ends_at']),
      status: json['status'] as String? ?? 'draft',
      qrEnabled: _bool(json['qrEnabled'] ?? json['qr_enabled']) ?? false,
    );
  }
}

class AlleyCatStatsCheckpoint {
  const AlleyCatStatsCheckpoint({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
    this.latitude,
    this.longitude,
    this.radiusM = 0,
    this.sortOrder = 0,
    this.isStart = false,
    this.isActive = true,
    this.qrRequired,
    this.qrOverride,
  });

  final String id;
  final String name;
  final String? description;
  final String? imageUrl;
  final double? latitude;
  final double? longitude;
  final double radiusM;
  final int sortOrder;
  final bool isStart;
  final bool isActive;
  // Resolved effective value (`private.alleycat_qr_required`). Non-null.
  final bool? qrRequired;
  // Raw `alleycat_checkpoints.qr_required`; null means "inherit the event
  // switch". Preserved so the admin editor round-trips the tri-state.
  final bool? qrOverride;

  factory AlleyCatStatsCheckpoint.fromJson(Map<String, dynamic> json) {
    return AlleyCatStatsCheckpoint(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String? ?? json['image_url'] as String?,
      latitude: _double(json['latitude']),
      longitude: _double(json['longitude']),
      radiusM: _double(json['radiusM'] ?? json['radius_m']) ?? 0,
      sortOrder: _int(json['sortOrder'] ?? json['sort_order']) ?? 0,
      isStart: _bool(json['isStart'] ?? json['is_start']) ?? false,
      isActive: _bool(json['isActive'] ?? json['is_active']) ?? true,
      qrRequired: _bool(json['qrRequired'] ?? json['qr_required']),
      qrOverride: _bool(json['qrOverride'] ?? json['qr_override']),
    );
  }
}

class AlleyCatStatsStaff {
  const AlleyCatStatsStaff({
    required this.userId,
    required this.scope,
    this.checkpointId,
    this.displayName,
    this.avatarUrl,
  });

  final String userId;
  final String scope;
  final String? checkpointId;
  final String? displayName;
  final String? avatarUrl;

  factory AlleyCatStatsStaff.fromJson(Map<String, dynamic> json) {
    return AlleyCatStatsStaff(
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      scope: json['scope'] as String? ?? 'all',
      checkpointId:
          json['checkpointId'] as String? ?? json['checkpoint_id'] as String?,
      displayName:
          json['displayName'] as String? ?? json['display_name'] as String?,
      avatarUrl: json['avatarUrl'] as String? ?? json['avatar_url'] as String?,
    );
  }
}

class AlleyCatStatsPlayer {
  const AlleyCatStatsPlayer({
    required this.userId,
    this.displayName,
    this.avatarUrl,
    required this.status,
    this.startedAt,
    this.totalSeconds,
  });

  final String userId;
  final String? displayName;
  final String? avatarUrl;
  final String status;
  final DateTime? startedAt;
  final int? totalSeconds;

  bool get isFinished => totalSeconds != null;

  factory AlleyCatStatsPlayer.fromJson(Map<String, dynamic> json) {
    return AlleyCatStatsPlayer(
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      displayName:
          json['displayName'] as String? ?? json['display_name'] as String?,
      avatarUrl: json['avatarUrl'] as String? ?? json['avatar_url'] as String?,
      status: json['status'] as String? ?? 'registered',
      startedAt: _dt(json['startedAt'] ?? json['started_at']),
      totalSeconds: _int(json['totalSeconds'] ?? json['total_seconds']),
    );
  }
}

class AlleyCatStatsStanding {
  const AlleyCatStatsStanding({
    this.rank = 0,
    required this.userId,
    this.displayName,
    this.avatarUrl,
    this.startedAt,
    this.finishedAt,
    this.totalSeconds,
  });

  final int rank;
  final String userId;
  final String? displayName;
  final String? avatarUrl;
  final DateTime? startedAt;
  final DateTime? finishedAt;
  final int? totalSeconds;

  bool get isFinished => finishedAt != null || totalSeconds != null;

  factory AlleyCatStatsStanding.fromJson(Map<String, dynamic> json) {
    return AlleyCatStatsStanding(
      rank: _int(json['rank']) ?? 0,
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      displayName:
          json['displayName'] as String? ?? json['display_name'] as String?,
      avatarUrl: json['avatarUrl'] as String? ?? json['avatar_url'] as String?,
      startedAt: _dt(json['startedAt'] ?? json['started_at']),
      finishedAt: _dt(json['finishedAt'] ?? json['finished_at']),
      totalSeconds: _int(json['totalSeconds'] ?? json['total_seconds']),
    );
  }
}

Map<String, dynamic>? _asMap(dynamic raw) =>
    raw is Map ? raw.cast<String, dynamic>() : null;

T? _map<T>(dynamic raw, T Function(Map<String, dynamic>) parse) {
  final map = _asMap(raw);
  return map == null ? null : parse(map);
}

List<T> _list<T>(dynamic raw, T Function(Map<String, dynamic>) parse) {
  if (raw is! List) return const [];
  final result = <T>[];
  for (final item in raw) {
    final map = _asMap(item);
    if (map != null) result.add(parse(map));
  }
  return result;
}

DateTime? _dt(dynamic raw) => raw is String ? DateTime.tryParse(raw) : null;

int? _int(dynamic raw) {
  if (raw is num) return raw.toInt();
  if (raw is String) return int.tryParse(raw);
  return null;
}

double? _double(dynamic raw) {
  if (raw is num) return raw.toDouble();
  if (raw is String) return double.tryParse(raw);
  return null;
}

bool? _bool(dynamic raw) {
  if (raw is bool) return raw;
  if (raw is String) return raw == 'true';
  return null;
}
