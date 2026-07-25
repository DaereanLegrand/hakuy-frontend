// ignore_for_file: invalid_annotation_target

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../generated/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';

part 'feed_item.freezed.dart';
part 'feed_item.g.dart';

@freezed
// [FEED-001]
class FeedItem with _$FeedItem {
  const factory FeedItem({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @Default('ride_complete') String type,
    @JsonKey(fromJson: _parsePayload, name: 'payload') @Default({}) Map<String, dynamic> payload,
    @JsonKey(name: 'is_public') @Default(true) bool isPublic,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _FeedItem;
  const FeedItem._();

  factory FeedItem.fromJson(Map<String, dynamic> json) =>
      _$FeedItemFromJson(json);

  /// [S-SOC-003] Safe JSONB payload parser: handles string, array, null, or
  /// scalar payload values without crashing. Returns empty map on non-object types.
  static Map<String, dynamic> _parsePayload(dynamic v) {
    if (v is Map<String, dynamic>) return v;
    if (v is Map) return v.cast<String, dynamic>();
    return {};
  }

  String buildActionText(AppLocalizations l10n) {
    switch (type) {
      case 'prisma_earned':
        final rarity = payload['rarity'] as String? ?? 'common';
        return l10n.feedFoundPrisma(rarity.toUpperCase());
      case 'ride_complete':
      default:
        final distanceM = (payload['distance_m'] as num?)?.toDouble() ?? 0;
        final distanceKm = distanceM / 1000;
        return l10n.feedCompletedRoute(distanceKm.toStringAsFixed(1));
    }
  }

  String get emoji {
    switch (type) {
      case 'prisma_earned':
        return '💎';
      case 'ride_complete':
      default:
        return '🚴';
    }
  }

  Color get accentColor {
    switch (type) {
      case 'prisma_earned':
        final rarity = payload['rarity'] as String? ?? 'common';
        switch (rarity) {
          case 'rare': return JuegaColors.feedAccentRare;
          case 'epic': return JuegaColors.feedAccentEpic;
          case 'legendary': return JuegaColors.prismaLegendary;
          default: return JuegaColors.feedAccentCommon;
        }
      case 'ride_complete':
      default:
        return JuegaColors.lightAccent;
    }
  }
}
