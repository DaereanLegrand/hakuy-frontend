// [OPT-016] Centralized Supabase schema constants
// Do NOT use raw strings for table/column/RPC names in queries.
// Import this file and use the constants for IDE autocomplete + compile-time safety.

abstract class SupabaseSchema {
  // ── Tables ──────────────────────────────────────────────────────────────────

  static const String profiles = 'profiles';
  static const String rides = 'rides';
  static const String trailSegments = 'trail_segments';
  static const String privacyZones = 'privacy_zones';
  static const String businesses = 'businesses';
  static const String pitStops = 'pit_stops';
  static const String dailyPrismaSeeds = 'daily_prisma_seeds';
  static const String userPrismaCollections = 'user_prisma_collections';
  static const String socialFeed = 'social_feed';
  static const String ridePhotos = 'ride_photos';
  static const String plannedRoutes = 'planned_routes';
  static const String friendships = 'friendships';
  static const String groups = 'groups';
  static const String groupMembers = 'group_members';
  static const String monthlyLeaderboard = 'monthly_leaderboard';
  // [ALLC-001] AlleyCat events (GPS scavenger-hunt time trials)
  static const String alleycatEvents = 'alleycat_events';
  static const String alleycatCheckpoints = 'alleycat_checkpoints';
  static const String alleycatRuns = 'alleycat_runs';
  static const String alleycatVisits = 'alleycat_visits';
  // [ALLC-ROLE] RBAC + per-event staff + QR check-in tables.
  static const String userRoles = 'user_roles';
  static const String adminAuditLog = 'admin_audit_log';
  static const String alleycatEventStaff = 'alleycat_event_staff';
  static const String alleycatArrivals = 'alleycat_arrivals';
  static const String alleycatQrKeys = 'alleycat_qr_keys';
  // [ALLC-QR] General tuning store: holds `qr.*` / `code.*`
  // keys such as `qr.activation_minutes_before`. anon/authenticated SELECT.
  static const String appConfig = 'app_config';

  // ── Views ───────────────────────────────────────────────────────────────────

  static const String publicTrails = 'public_trails';
  static const String userSearchView = 'user_search_view';
  static const String businessesPublic = 'businesses_public';
  // [S-SOC-006] Public feed view with blocklist anti-join (feed reads only —
  // inserts still target social_feed).
  static const String socialFeedSafe = 'social_feed_safe';
  // [E2EE-C] Per-device public identity keys + opaque wrapped content keys.
  static const String e2eeIdentityKeys = 'e2ee_identity_keys';
  static const String e2eeWrappedKeys = 'e2ee_wrapped_keys';

  // ── RPC Functions ───────────────────────────────────────────────────────────

  static const String getMonthlyLeaderboard = 'get_monthly_leaderboard';
  static const String updateDailyPrismaSeed = 'update_daily_prisma_seed';
  static const String incrementPrismaShards = 'increment_prisma_shards';
  static const String collectPrisma = 'collect_prisma';
  static const String createGroupAtomic = 'create_group_atomic';
  static const String getGroupMembers = 'get_group_members';
  static const String inviteMember = 'invite_member';
  static const String kickMember = 'kick_member';
  static const String transferAdmin = 'transfer_admin';
  static const String setMemberRole = 'set_member_role';
  static const String leaveGroup = 'leave_group';
  static const String promoteNextAdmin = 'promote_next_admin';
  // [S-SOC-007] Rate-limited user search RPC (server-side fixed-window limit)
  static const String searchUsers = 'search_users';
  // [ALLC-002] AlleyCat server-authoritative RPCs
  static const String alleycatStart = 'alleycat_start';
  static const String alleycatCheckIn = 'alleycat_check_in';
  static const String alleycatFinish = 'alleycat_finish';
  static const String alleycatAbandon = 'alleycat_abandon';
  static const String alleycatLinkRide = 'alleycat_link_ride';
  // [ALLC-ROLE] Admin event/checkpoint/staff RPCs.
  static const String alleycatCreateEvent = 'alleycat_create_event';
  static const String alleycatUpdateEvent = 'alleycat_update_event';
  static const String alleycatPublishEvent = 'alleycat_publish_event';
  static const String alleycatUpsertCheckpoint = 'alleycat_upsert_checkpoint';
  static const String alleycatDeleteCheckpoint = 'alleycat_delete_checkpoint';
  static const String alleycatAssignStaff = 'alleycat_assign_staff';
  static const String alleycatRemoveStaff = 'alleycat_remove_staff';
  // [ALLC-009] Admin read-only detail stats (event + checkpoints + staff +
  // registered + standings) in a single call.
  static const String alleycatEventStats = 'alleycat_event_stats';
  // [ALLC-QR] Arrival + rotating QR check-in RPCs.
  // [ALLC-036] App-start recovery probe for the caller's active rally run.
  static const String alleycatActiveRun = 'alleycat_active_run';
  static const String alleycatArrive = 'alleycat_arrive';
  static const String alleycatGetCheckpointCode =
      'alleycat_get_checkpoint_code';
  static const String alleycatScanCheckpoint = 'alleycat_scan_checkpoint';

  // [ALLC-SEC-005] Authoritative clock for client offset calibration.
  static const String serverTime = 'server_time';

  // [E2EE-C] Content-key wrapping + friend key-exchange helpers.
  static const String wrapContentKey = 'wrap_content_key';
  static const String unfriend = 'unfriend';
  static const String friendsContentToBackfill = 'friends_content_to_backfill';

  // ── Columns (profiles) ──────────────────────────────────────────────────────

  static const String colId = 'id';
  static const String colUserId = 'user_id';
  static const String colDisplayName = 'display_name';
  static const String colAvatarUrl = 'avatar_url';
  static const String colActivityType = 'activity_type';
  static const String colNationId = 'nation_id';
  static const String colTeamId = 'team_id';
  static const String colPrismaShards = 'prisma_shards';
  static const String colThemePreference = 'theme_preference';
  static const String colTimeObfuscationMinutes = 'time_obfuscation_minutes';
  static const String colDefaultVisibility = 'default_visibility';
  static const String colHandle = 'handle';
  static const String colProfileVisibility = 'profile_visibility';
  static const String colDisplayNameCt = 'display_name_ct';
  static const String colUsername = 'username';
  static const String colOnboardingComplete = 'onboarding_complete';
  static const String colCreatedAt = 'created_at';
  static const String colUpdatedAt = 'updated_at';

  // ── Columns (rides) ─────────────────────────────────────────────────────────

  static const String colRoute = 'route';
  static const String colRouteCt = 'route_ct';
  static const String colStartedAt = 'started_at';
  static const String colEndedAt = 'ended_at';
  static const String colDistanceM = 'distance_m';
  static const String colDurationS = 'duration_s';
  static const String colVisibility = 'visibility';
  static const String colIsPublic = 'is_public';
  static const String colIsCompetition = 'is_competition';
  static const String colAvgSpeedKmh = 'avg_speed_kmh';
  static const String colMaxSpeedKmh = 'max_speed_kmh';
  static const String colElevationGainM = 'elevation_gain_m';
  static const String colBeastModeTriggered = 'beast_mode_triggered';
  static const String colName = 'name';
  static const String colDescription = 'description';
  static const String colExpiresAt = 'expires_at';
  static const String colRideId = 'ride_id';

  // ── Columns (trail_segments) ────────────────────────────────────────────────

  static const String colSegmentIndex = 'segment_index';
  static const String colPoint = 'point';
  static const String colPointCt = 'point_ct';
  static const String colSpeedKmh = 'speed_kmh';
  static const String colSlopePct = 'slope_pct';
  static const String colIntensity = 'intensity';
  static const String colRecordedAt = 'recorded_at';

  // ── Columns (privacy_zones) ────────────────────────────────────────────────

  static const String colLocation = 'location';
  static const String colRadiusM = 'radius_m';
  static const String colIsActive = 'is_active';

  // ── Columns (businesses) ────────────────────────────────────────────────────

  static const String colContactEmail = 'contact_email';
  static const String colContactPhone = 'contact_phone';
  static const String colSubscriptionPlan = 'subscription_plan';
  static const String colCulqiSubscriptionId = 'culqi_subscription_id';
  static const String colSubscriptionActive = 'subscription_active';
  static const String colSubscriptionExpiresAt = 'subscription_expires_at';
  static const String colDashboardPasswordHash = 'dashboard_password_hash';

  // ── Columns (pit_stops) ────────────────────────────────────────────────────

  static const String colBusinessId = 'business_id';
  static const String colType = 'type';
  static const String colIsAdminPlaced = 'is_admin_placed';
  static const String colChallengeDescription = 'challenge_description';

  // ── Columns (social_feed) ──────────────────────────────────────────────────

  static const String colFeedType = 'type';
  static const String colPayload = 'payload';
  static const String checkSocialFeedPayload = 'social_feed_payload_check';

  // ── Columns (ride_photos) ──────────────────────────────────────────────────

  static const String colPhotoUrl = 'photo_url';

  // ── Columns (friendships) ───────────────────────────────────────────────────

  static const String colRequesterId = 'requester_id';
  static const String colAddresseeId = 'addressee_id';
  static const String colFriendshipStatus = 'status';

  // ── Columns (groups) ────────────────────────────────────────────────────────

  static const String colGroupId = 'group_id';
  static const String colCoverUrl = 'cover_url';
  static const String colCreatedByUserId = 'created_by_user_id';

  // ── Columns (group_members) ─────────────────────────────────────────────────

  static const String colRole = 'role';
  static const String colMemberStatus = 'status';
  static const String colJoinedAt = 'joined_at';

  // ── Columns (daily_prisma_seeds) ───────────────────────────────────────────

  static const String colSeed = 'seed';

  // ── Columns (user_prisma_collections) ───────────────────────────────────────

  static const String colPrismaId = 'prisma_id';
  static const String colCollectedAt = 'collected_at';
  static const String colShardValue = 'shard_value';
  static const String colRespawnHours = 'respawn_hours';

  // ── Columns (monthly_leaderboard) ──────────────────────────────────────────

  static const String colYearMonth = 'year_month';
  static const String colPrismaCount = 'prisma_count';
  static const String colShardTotal = 'shard_total';
  static const String colRank = 'rank';
  static const String colComputedAt = 'computed_at';

  // ── Storage Buckets ─────────────────────────────────────────────────────────

  static const String bucketAvatars = 'avatars';
  static const String bucketRidePhotos = 'ride_photos';

  // ── Columns (alleycat_events) ──────────────────────────────────────────────

  static const String colStartsAt = 'starts_at';
  static const String colEndsAt = 'ends_at';
  // [ALLC-QR] Event-level switch: true = EVERY checkpoint (start/finish
  // included) requires a staff QR scan to confirm; false = none ever does.
  static const String colQrEnabled = 'qr_enabled';

  // ── Columns (alleycat_checkpoints) ─────────────────────────────────────────

  static const String colEventId = 'event_id';
  static const String colSortOrder = 'sort_order';
  static const String colIsStart = 'is_start';

  // ── Columns (alleycat_event_staff) ─────────────────────────────────────────

  static const String colScope = 'scope';
  static const String colGrantedBy = 'granted_by';
  static const String colGrantedAt = 'granted_at';

  // ── Columns (alleycat_runs) ────────────────────────────────────────────────

  static const String colRunId = 'run_id';
  static const String colFinishedAt = 'finished_at';
  static const String colTotalSeconds = 'total_seconds';

  // ── Columns (alleycat_visits) ──────────────────────────────────────────────

  static const String colCheckpointId = 'checkpoint_id';
  static const String colLatitude = 'latitude';
  static const String colLongitude = 'longitude';
  static const String colAccuracyM = 'accuracy_m';
  static const String colDistanceToTargetM = 'distance_to_target_m';
  static const String colIsFinish = 'is_finish';
  static const String colVerifiedAt = 'verified_at';
  // [ALLC-QR] Arrival (GPS) vs confirmation (staff scan) split.
  static const String colArrivedAt = 'arrived_at';
  static const String colConfirmedByUserId = 'confirmed_by_user_id';

  // ── Columns (e2ee_identity_keys / e2ee_wrapped_keys) ───────────────────────

  static const String colDeviceId = 'device_id';
  static const String colIkDhPublic = 'ik_dh_public';
  static const String colIkSigPublic = 'ik_sig_public';
  static const String colContentType = 'content_type';
  static const String colContentId = 'content_id';
  static const String colRecipientUserId = 'recipient_user_id';
  static const String colWrappedKey = 'wrapped_key';
  static const String colNonce = 'nonce';
  static const String colEphemeralPublic = 'ephemeral_public';

  // ── Content types (e2ee_wrapped_keys.content_type) ─────────────────────────

  static const String contentTypeRide = 'ride';
  static const String contentTypeTrailSegment = 'trail_segment';
  static const String contentTypeProfile = 'profile';

  // ── Columns (app_config) ───────────────────────────────────────────────────

  static const String colConfigKey = 'key';
  static const String colConfigValue = 'value';

  // ── Visibility values (public.visibility enum) ──────────────────────────────

  static const String visibilityOnlyMe = 'only_me';
  static const String visibilityFriends = 'friends';
  static const String visibilityPublic = 'public';
}

