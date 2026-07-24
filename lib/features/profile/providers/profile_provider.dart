import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/profile.dart';
import '../../../shared/models/ride_item.dart';
import '../../../shared/models/ride_stats.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/utils/input_sanitizer.dart';
import '../../../shared/utils/upload_validator.dart';
import '../../auth/providers/auth_provider.dart';

// [PROF-002]
class ProfileScreenData {
  final Profile profile;
  final RideStats rideStats;
  final List<RideItem> rides;

  const ProfileScreenData({
    required this.profile,
    this.rideStats = const RideStats(),
    this.rides = const [],
  });

  ProfileScreenData copyWith({
    Profile? profile,
    RideStats? rideStats,
    List<RideItem>? rides,
  }) =>
      ProfileScreenData(
        profile: profile ?? this.profile,
        rideStats: rideStats ?? this.rideStats,
        rides: rides ?? this.rides,
      );
}

  // [PROF-003]
class ProfileNotifier extends AsyncNotifier<ProfileScreenData> {
  final _log = AppLogger('Profile');

  @override
  Future<ProfileScreenData> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) throw const UnauthorizedError();
    final results = await Future.wait([
      _fetchProfile(user.id),
      _fetchRidesAndStats(user.id),
    ]);
    final profile = results[0] as Profile;
    final (rides, stats) = results[1] as (List<RideItem>, RideStats);
    return ProfileScreenData(
      profile: profile,
      rideStats: stats,
      rides: rides,
    );
  }

  // [PROF-004]
  Future<Profile> _fetchProfile(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.profiles)
        .select()
        .eq(SupabaseSchema.colId, userId)
        .single();
    final profile = Profile.fromJson(res);
    if (profile.avatarUrl != null) {
      return profile.copyWith(
        avatarUrl: SupabaseConfig.normalizeStorageUrl(profile.avatarUrl!),
      );
    }
    return profile;
  }

  Future<(List<RideItem>, RideStats)> _fetchRidesAndStats(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.rides)
        .select('${SupabaseSchema.colId}, ${SupabaseSchema.colName}, ${SupabaseSchema.colDistanceM}, ${SupabaseSchema.colDurationS}, ${SupabaseSchema.colAvgSpeedKmh}, ${SupabaseSchema.colMaxSpeedKmh}, ${SupabaseSchema.colElevationGainM}, ${SupabaseSchema.colStartedAt}, ${SupabaseSchema.colIsPublic}, ${SupabaseSchema.colBeastModeTriggered}, ${SupabaseSchema.colDescription}')
        .eq(SupabaseSchema.colUserId, userId)
        .order(SupabaseSchema.colStartedAt, ascending: false)
        .limit(20);

    final countRes = await SupabaseConfig.client
        .from(SupabaseSchema.rides)
        .select(SupabaseSchema.colId)
        .eq(SupabaseSchema.colUserId, userId);

    final rows = res as List<dynamic>? ?? [];
    final rides = rows.map((r) => RideItem.fromJson(r as Map<String, dynamic>)).toList();
    final totalRides = (countRes as List<dynamic>?)?.length ?? rides.length;
    final totalDistanceM = rides.fold<double>(
      0.0,
      (sum, r) => sum + r.distanceM,
    );

    return (rides, RideStats(totalRides: totalRides, totalDistanceM: totalDistanceM));
  }

  // [PROF-005]
  void incrementLocalShards(int amount) {
    final current = state.asData?.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        profile: current.profile.copyWith(
          prismaShards: current.profile.prismaShards + amount,
        ),
      ),
    );
  }

  // [PROF-006]
  /// Updates the current user's profile in the DB and returns `true` on success.
  /// Performs the DB write even when the local provider state is still loading,
  /// avoiding the silent no-op that caused onboarding to be replayed.
  Future<bool> updateProfile(Map<String, dynamic> updates) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;

    final current = state.asData?.value;

    // [SEC-003] Sanitize user text input at the trust boundary
    if (updates.containsKey(SupabaseSchema.colDisplayName) && updates[SupabaseSchema.colDisplayName] is String) {
      updates[SupabaseSchema.colDisplayName] = InputSanitizer.sanitize(
        updates[SupabaseSchema.colDisplayName] as String,
        maxLength: 50,
      );
    }

    try {
      // If the provider hasn't finished loading yet, perform the DB update
      // without touching local state. The next read will fetch the updated row.
      if (current == null) {
        await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .update(updates)
            .eq(SupabaseSchema.colId, user.id);
        return true;
      }

      state = AsyncLoading<ProfileScreenData>();
      try {
        await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .update(updates)
            .eq(SupabaseSchema.colId, user.id);
        final updatedProfile = current.profile.copyWith(
          displayName: updates[SupabaseSchema.colDisplayName] as String?,
          avatarUrl: updates[SupabaseSchema.colAvatarUrl] as String?,
          activityType: updates[SupabaseSchema.colActivityType] as String? ?? current.profile.activityType,
          themePreference: updates[SupabaseSchema.colThemePreference] as String? ?? current.profile.themePreference,
          isPublicByDefault: updates[SupabaseSchema.colIsPublicByDefault] as String? ?? current.profile.isPublicByDefault,
          timeObfuscationMinutes: updates[SupabaseSchema.colTimeObfuscationMinutes] as int? ?? current.profile.timeObfuscationMinutes,
          onboardingComplete: updates[SupabaseSchema.colOnboardingComplete] as bool? ?? current.profile.onboardingComplete,
        );
        state = AsyncData(current.copyWith(profile: updatedProfile));
      } catch (e, st) {
        _log.error('updateProfile failed', e, st);
        state = AsyncError(e.toAppError(), st);
        return false;
      }

      return state is AsyncData;
    } catch (e, st) {
      _log.error('updateProfile failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }

  // [PROF-007]
  Future<void> fetchRideStats() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final current = state.asData?.value;
    if (current == null) return;
    try {
      final (rides, stats) = await _fetchRidesAndStats(user.id);
      state = AsyncData(current.copyWith(rideStats: stats, rides: rides));
    } catch (e, st) {
      _log.error('fetchRideStats failed', e, st);
    }
  }

  // [PROF-008]
  Future<void> deleteRide(String rideId) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      await SupabaseConfig.client
          .from(SupabaseSchema.socialFeed)
          .delete()
          .filter('payload->>ride_id', 'eq', rideId);
      await SupabaseConfig.client
          .from(SupabaseSchema.rides)
          .delete()
          .eq(SupabaseSchema.colId, rideId)
          .eq(SupabaseSchema.colUserId, user.id);
      await fetchRideStats();
    } catch (e, st) {
      _log.error('deleteRide failed', e, st);
      state = AsyncError(e.toAppError(), st);
    }
  }

  // [PROF-009]
  Future<void> updateRideMetadata(String rideId, String name, String description) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      final safeName = InputSanitizer.sanitize(name, maxLength: 100);
      final safeDesc = InputSanitizer.sanitize(description, maxLength: 250);
      await SupabaseConfig.client
          .from(SupabaseSchema.rides)
          .update({SupabaseSchema.colName: safeName, SupabaseSchema.colDescription: safeDesc})
          .eq(SupabaseSchema.colId, rideId)
          .eq(SupabaseSchema.colUserId, user.id);
      await fetchRideStats();
    } catch (e, st) {
      _log.error('updateRideMetadata failed', e, st);
      state = AsyncError(e.toAppError(), st);
    }
  }

  // [PROF-010]
  Future<void> uploadAvatar(String fileName, Uint8List bytes) async {
    final user = ref.read(currentUserProvider);
    if (user == null) {
      _log.warn('uploadAvatar: no authenticated user');
      return;
    }
    final current = state.asData?.value;
    if (current == null) {
      _log.warn('uploadAvatar: provider state not loaded yet');
      return;
    }

    _log.info('uploadAvatar: start file=$fileName size=${bytes.length}B');

    state = AsyncLoading<ProfileScreenData>();
    try {
      if (!UploadValidator.isValidImage(bytes)) {
        _log.error('uploadAvatar: rejected — invalid magic bytes');
        throw const ValidationError('image', 'Formato de imagen no válido. Selecciona JPEG, PNG, WebP o HEIC.');
      }

      Uint8List processedBytes = bytes;
      final ext = fileName.split('.').last.toLowerCase();
      final needsConvert = ext == 'heic' || bytes.length > 7 * 1024 * 1024;

      if (needsConvert) {
        _log.info('uploadAvatar: converting image ext=$ext size=${bytes.length}B');
        final codec = await ui.instantiateImageCodec(bytes);
        final frame = await codec.getNextFrame();
        final uiImage = frame.image;

        final rgba = await uiImage.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        );
        if (rgba != null) {
          final w = uiImage.width;
          final h = uiImage.height;
          const double maxW = 1920;
          const double maxH = 1080;
          double scale = 1.0;
          if (w > maxW) scale = maxW / w;
          if (h * scale > maxH) scale = maxH / h;

          img.Image decoded = img.Image.fromBytes(
            width: w,
            height: h,
            bytes: rgba.buffer,
            numChannels: 4,
          );

          if (scale < 1) {
            decoded = img.copyResize(decoded,
              width: (w * scale).round(),
              height: (h * scale).round(),
            );
            _log.info('uploadAvatar: resized ${w}x$h → ${decoded.width}x${decoded.height}');
          }

          processedBytes = Uint8List.fromList(img.encodeJpg(decoded, quality: 80));
          _log.info('uploadAvatar: encoded to ${processedBytes.length}B JPEG');
        }
      }

      final path = '${user.id}/avatar.jpg';
      await SupabaseConfig.client.storage
          .from(SupabaseSchema.bucketAvatars)
          .uploadBinary(path, processedBytes, fileOptions: const FileOptions(
            upsert: true,
            contentType: 'image/jpeg',
          ));
      _log.info('uploadAvatar: storage upload complete path=$path');

      final rawUrl = SupabaseConfig.client.storage.from(SupabaseSchema.bucketAvatars).getPublicUrl(path);
      final publicUrl = SupabaseConfig.normalizeStorageUrl(rawUrl);

      // Cache-bust: append timestamp so CachedNetworkImageProvider re-downloads
      final bustedUrl = '$publicUrl?t=${DateTime.now().millisecondsSinceEpoch}';

      await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .update({SupabaseSchema.colAvatarUrl: bustedUrl})
          .eq(SupabaseSchema.colId, user.id);
      _log.info('uploadAvatar: DB updated with cache-busted URL');

      state = AsyncData(current.copyWith(
        profile: current.profile.copyWith(avatarUrl: bustedUrl),
      ));
      _log.info('uploadAvatar: success');
    } catch (e, st) {
      _log.error('uploadAvatar: failed', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    }
  }
}

// [PROF-011]
final profileProvider = AsyncNotifierProvider<ProfileNotifier, ProfileScreenData>(
  ProfileNotifier.new,
);
