// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Burn your trail.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Recording your route...';

  @override
  String get welcomeBack => 'Welcome back.';

  @override
  String get createAccount => 'Create your account.';

  @override
  String get emailLabel => 'Email';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Invalid email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordMinLength => 'Minimum 6 characters';

  @override
  String get confirmPasswordLabel => 'Repeat password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get rateLimitError =>
      'You recently tried to sign up. Try again in a couple of minutes.';

  @override
  String get invalidCredentials => 'Invalid credentials.';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get toggleSignUp => 'No account? Sign up';

  @override
  String get toggleSignIn => 'Already have an account? Sign in';

  @override
  String get orDivider => 'or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String get otpSentMessage => 'We sent a 6-digit code to';

  @override
  String get otpExpiresIn => 'Code expires in 1 hour';

  @override
  String get verify => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get otpRequired => 'Enter the 6-digit code';

  @override
  String get otpIncorrect => 'Incorrect code.';

  @override
  String get otpResent => 'New code sent to your email';

  @override
  String otpResendLimit(String cooldown) {
    return 'Resend limit reached.\nWait $cooldown and try again.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Too many attempts. Try again in $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count attempt remaining';
  }

  @override
  String get onboardingStep1Title => 'What\'s your main activity?';

  @override
  String get onboardingStep1Desc =>
      'Your main activity helps us personalize your experience.';

  @override
  String get activityCyclist => 'Cyclist';

  @override
  String get activityRunner => 'Runner';

  @override
  String get activityBoth => 'Both';

  @override
  String get onboardingStep2Title => 'What\'s your visual style?';

  @override
  String get onboardingStep2Desc => 'You can change it anytime in settings.';

  @override
  String get themeAuto => 'Auto (day/night)';

  @override
  String get themeLight => 'Classic (light)';

  @override
  String get themeDark => 'Dark (Dracula)';

  @override
  String get onboardingStep3Title => 'Do you want your routes to be public?';

  @override
  String get onboardingStep3Desc =>
      'You\'re invisible by default. Only you see your trails.';

  @override
  String get privacyOnlyMe => 'Only me';

  @override
  String get privacyFriends => 'Friends';

  @override
  String get privacyPublicByDefault => 'Public by default';

  @override
  String get onboardingStep4Title => 'How much to blur your times?';

  @override
  String get onboardingStep4Desc =>
      'Protect your privacy by showing approximate times.';

  @override
  String get obfuscation15min => '±15 minutes';

  @override
  String get obfuscation30min => '±30 minutes';

  @override
  String get obfuscation1hour => '±1 hour';

  @override
  String get next => 'Next';

  @override
  String get startPlaying => 'Start Playing!';

  @override
  String get onboardingSaveError => 'Couldn\'t save your profile. Try again.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionVisual => 'Visual';

  @override
  String get themeSetting => 'Theme';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Always Classic';

  @override
  String get themeDarkShort => 'Always Dark';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get publicRoutesDefault => 'Public routes by default';

  @override
  String get disabled => 'Disabled';

  @override
  String get timeObfuscation => 'Blur times';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Privacy zones';

  @override
  String get manage => 'Manage';

  @override
  String get sectionAccount => 'Account';

  @override
  String get team => 'Team';

  @override
  String get noTeam => 'No team';

  @override
  String get signOut => 'Sign out';

  @override
  String get sectionLegal => 'Legal';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get sectionDebug => 'Debug';

  @override
  String get debugLog => 'Debug log';

  @override
  String get view => 'View';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Player';

  @override
  String get activityBike => 'Cyclist';

  @override
  String get activityRun => 'Runner';

  @override
  String get activityMulti => 'Multisport';

  @override
  String get statsKmPerMonth => 'km / month';

  @override
  String get statsShards => 'Shards';

  @override
  String get statsRides => 'Rides';

  @override
  String get prismaCollection => 'Prisma Collection';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'No prismas yet';

  @override
  String get noPrismasHint => 'Complete rides to discover them on the map.';

  @override
  String get plannedRoutes => 'Planned routes';

  @override
  String get noPlannedRoutes => 'No planned routes';

  @override
  String get noPlannedRoutesHint =>
      'Plan your routes ahead of time\nto always have them ready.';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get noRecentActivity => 'No recent activity';

  @override
  String get noRecentActivityHint => 'Your upcoming rides will show up here.';

  @override
  String get editName => 'Edit name';

  @override
  String get yourPlayerName => 'Your player name';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get imageReadError => 'Could not read the image.';

  @override
  String avatarUploadError(String error) {
    return 'Error changing avatar: $error';
  }

  @override
  String get deleteRoute => 'Delete route';

  @override
  String confirmDeleteRoute(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get routeDeleted => 'Route deleted';

  @override
  String get routeDeleteError => 'Error deleting route';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rank V';
  }

  @override
  String get newRoute => 'New route';

  @override
  String get editRoute => 'Edit route';

  @override
  String get routeNeedsStartEnd => 'You need at least a start and end point';

  @override
  String get unnamedRoute => 'Unnamed route';

  @override
  String get routeSaved => 'Route saved';

  @override
  String get routeSaveError => 'Error saving route';

  @override
  String get saveRoute => 'Save route';

  @override
  String get routeName => 'Route name';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get tapMapToAddPoints => 'Tap the map to add points';

  @override
  String get routeInstructions =>
      'First tap = start point\nNext taps = waypoints\nPress \"Set End\" for the finish point';

  @override
  String get undo => 'Undo';

  @override
  String get setEnd => 'Set End';

  @override
  String get endPoint => 'End';

  @override
  String get editRouteTitle => 'Edit route';

  @override
  String get unnamedRide => 'Unnamed ride';

  @override
  String get statDistance => 'Distance';

  @override
  String get statDuration => 'Duration';

  @override
  String get statAvgSpeed => 'Avg speed';

  @override
  String get statMaxSpeed => 'Max speed';

  @override
  String get statElevation => 'Elevation';

  @override
  String get statBeastMode => 'Beast mode';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get confirmDeleteRide => 'Delete ride?';

  @override
  String get deletePermanentWarning => 'It will be permanently deleted.';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get rideNotFound => 'Ride not found';

  @override
  String get editRideTitle => 'Edit ride';

  @override
  String get rideName => 'Name';

  @override
  String get rideDescription => 'Description';

  @override
  String get altitude => 'ALTITUDE';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'DISTANCE';

  @override
  String get slope => 'SLOPE';

  @override
  String get intensity => 'INTENSITY';

  @override
  String get finishing => 'FINISHING...';

  @override
  String get finishRoute => 'FINISH RIDE';

  @override
  String get retryLabel => 'RETRY';

  @override
  String get noRideToShow => 'No ride to show';

  @override
  String get goBack => 'Go back';

  @override
  String get rideCompleted => 'RIDE COMPLETE!';

  @override
  String get rideNameOptional => 'Ride name (optional)';

  @override
  String get rideDescOptional => 'Description (optional)';

  @override
  String get photos => 'Photos';

  @override
  String get add => 'Add';

  @override
  String get uploadingPhotos => 'Uploading photos...';

  @override
  String get publish => 'Publish';

  @override
  String get saveForMe => 'Save for me';

  @override
  String get discard => 'Discard';

  @override
  String get confirmDiscardRide => 'Discard ride?';

  @override
  String get discardWarning =>
      'The ride will be permanently deleted and cannot be recovered.';

  @override
  String gpsError(String error) {
    return 'GPS error: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Could not start tracking: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Could not publish ride: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Could not save ride: $error';
  }

  @override
  String get privacyZonesTitle => 'Privacy zones';

  @override
  String get locationRequired => 'Location access required';

  @override
  String get locationFetchError => 'Could not get location';

  @override
  String get defaultZoneName => 'My zone';

  @override
  String get newZoneTitle => 'New privacy zone';

  @override
  String get zoneName => 'Name';

  @override
  String get radiusMeters => 'Radius (meters)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Privacy zone created';

  @override
  String get zoneCreateError => 'Error creating zone';

  @override
  String get noZones => 'No privacy zones';

  @override
  String get noZonesHint =>
      'Add zones around your home, work,\nor any sensitive place to hide\nyour routes from the public map.';

  @override
  String get addZone => 'Add zone';

  @override
  String get deleteZone => 'Delete zone';

  @override
  String confirmDeleteZone(String name) {
    return 'Delete \"$name\"?\nRoute segments in this zone will become visible on the public map again.';
  }

  @override
  String get zoneDeleted => 'Zone deleted';

  @override
  String get zoneDeleteError => 'Error deleting zone';

  @override
  String get noLogs => 'No logs yet.';

  @override
  String get logCopied => 'Log copied to clipboard';

  @override
  String logExportError(String error) {
    return 'Export error: $error';
  }

  @override
  String get clearLog => 'Clear log';

  @override
  String get confirmClearLog => 'Delete all debug history?';

  @override
  String get logCleared => 'Log cleared.';

  @override
  String logClearError(String error) {
    return 'Clear error: $error';
  }

  @override
  String get debugLogTitle => 'Debug log';

  @override
  String get exportLog => 'Export';

  @override
  String get clear => 'Clear';

  @override
  String get eulaTitle => 'Terms of Use';

  @override
  String get eulaLoadError => 'Could not load terms of use.';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get privacyPolicyLoadError => 'Could not load privacy policy.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Community activity';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Friends';

  @override
  String get tabGroups => 'Teams';

  @override
  String get noActivity => 'No activity yet';

  @override
  String feedError(String error) {
    return 'Error: $error';
  }

  @override
  String get anonymous => 'Anonymous';

  @override
  String timeAgoDays(String d) {
    return '${d}d ago';
  }

  @override
  String timeAgoHours(String h) {
    return '${h}h ago';
  }

  @override
  String timeAgoMinutes(String m) {
    return '${m}m ago';
  }

  @override
  String get timeAgoNow => 'Just now';

  @override
  String get search => 'Search';

  @override
  String get requests => 'Requests';

  @override
  String get blocked => 'Blocked';

  @override
  String get noFriends => 'No friends yet';

  @override
  String get noFriendsHint => 'Search by username and send a request';

  @override
  String get user => 'User';

  @override
  String get removeFriend => 'Remove friend';

  @override
  String get noGroups => 'You\'re not in a team yet.';

  @override
  String get noGroupsHint => 'Create or join a team and play together.';

  @override
  String get createTeam => 'Create team';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Member';

  @override
  String get searchFriends => 'Search friends';

  @override
  String get searchHint => 'Enter username...';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get addFriend => 'Add';

  @override
  String get pendingStatus => 'Pending';

  @override
  String get friendsStatus => 'Friends';

  @override
  String get blockedStatus => 'Blocked';

  @override
  String get inviteMembers => 'Invite members';

  @override
  String inviteButton(String count) {
    return 'Invite ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'Invited $count members';
  }

  @override
  String inviteFailure(String count) {
    return 'Could not send $count invitations';
  }

  @override
  String get requestsTitle => 'Requests';

  @override
  String get tabReceived => 'Received';

  @override
  String get tabSent => 'Sent';

  @override
  String get tabInvitations => 'Invitations';

  @override
  String get noPendingRequests => 'No pending requests';

  @override
  String get noSentRequests => 'No sent requests';

  @override
  String get noInvitations => 'No invitations';

  @override
  String get pendingDot => 'Pending...';

  @override
  String get blockedUsersTitle => 'Blocked users';

  @override
  String get noBlockedUsers => 'No blocked users';

  @override
  String get unblock => 'Unblock';

  @override
  String get alreadyFriends => 'Already friends';

  @override
  String get blockUser => 'Block';

  @override
  String get addFriendLabel => 'Add friend';

  @override
  String get userNotFound => 'User not found';

  @override
  String get confirmLeaveTeam => 'Leave team?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Are you sure you want to leave the team: $name?';
  }

  @override
  String get leaveTeam => 'Leave team';

  @override
  String get leave => 'Leave';

  @override
  String get invitedStatus => 'Invited';

  @override
  String get kickMember => 'Remove';

  @override
  String get demoteToMember => 'Demote to member';

  @override
  String get promoteToCoAdmin => 'Promote to co-admin';

  @override
  String get transferAdmin => 'Transfer admin';

  @override
  String get teamName => 'Team name';

  @override
  String get leaderboardTitle => 'Leaderboard';

  @override
  String get categorySpeed => 'Speed';

  @override
  String get categoryDistance => 'Distance';

  @override
  String get categoryScore => 'Score';

  @override
  String get noRankings => 'No rankings this month yet';

  @override
  String leaderboardError(String error) {
    return 'Error: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pts';

  @override
  String get monthJanuary => 'January';

  @override
  String get monthFebruary => 'February';

  @override
  String get monthMarch => 'March';

  @override
  String get monthApril => 'April';

  @override
  String get monthMay => 'May';

  @override
  String get monthJune => 'June';

  @override
  String get monthJuly => 'July';

  @override
  String get monthAugust => 'August';

  @override
  String get monthSeptember => 'September';

  @override
  String get monthOctober => 'October';

  @override
  String get monthNovember => 'November';

  @override
  String get monthDecember => 'December';

  @override
  String get seedErrorTitle => 'Error';

  @override
  String get seedErrorMessage => 'Could not load shards. Internal error.';

  @override
  String get understood => 'Got it';

  @override
  String get recoveryPaused => 'Ride paused';

  @override
  String get recoveryInProgress => 'Ride in progress';

  @override
  String get recoveryPausedMsg =>
      'You have a paused ride. Would you like to continue?';

  @override
  String get recoveryInProgressMsg =>
      'You have an unfinished ride. Would you like to continue?';

  @override
  String get continueAction => 'Continue';

  @override
  String get locationRequiredTitle => 'Location access required';

  @override
  String get locationRequiredMsg =>
      'To record routes, we need access to your location. Go to Settings to enable it.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get backgroundLocationTitle => 'Background location';

  @override
  String get backgroundLocationMsg =>
      'To record routes while the app is in the background, we need location access at all times. Go to Settings to change it.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Gold';

  @override
  String get prismaSilver => 'Silver';

  @override
  String get prismaBronze => 'Bronze';

  @override
  String get prismaCollected => 'Already collected';

  @override
  String get prismaAvailable => 'Available to collect';

  @override
  String get distanceLabel => 'Distance:';

  @override
  String get availableIn => 'Available in:';

  @override
  String get pitStopCompetitive => 'Competitive Pit Stop';

  @override
  String get pitStopCasual => 'Casual Pit Stop';

  @override
  String get challengeLabel => 'Challenge:';

  @override
  String radiusLabel(String radius) {
    return 'Radius: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Shortie';

  @override
  String get rideTitleMedium => 'Ride';

  @override
  String get rideTitleLong => 'Epic';

  @override
  String get timeMidnight => 'at midnight';

  @override
  String get timeEarlyMorning => 'at dawn';

  @override
  String get timeMorning => 'in the morning';

  @override
  String get timeNoon => 'at noon';

  @override
  String get timeAfternoon => 'in the afternoon';

  @override
  String get timeEvening => 'at dusk';

  @override
  String get timeNight => 'at night';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase in $place';
  }

  @override
  String get placeEarth => 'the world';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get forgotPasswordTitle => 'Reset password';

  @override
  String get forgotPasswordMessage =>
      'Enter your email and we\'ll send you a link to reset your password.';

  @override
  String get sendResetLink => 'Send link';

  @override
  String get resetLinkSent => 'We\'ve sent a recovery link to your email.';

  @override
  String get resetPasswordTitle => 'New password';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmNewPasswordLabel => 'Repeat new password';

  @override
  String get passwordUpdated => 'Password updated successfully.';

  @override
  String get updatePassword => 'Update password';

  @override
  String get passwordResetSuccess => 'Your password has been updated.';

  @override
  String routeDistance(String distance) {
    return 'Distance: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Estimated time: $time';
  }

  @override
  String get speedLabel => 'Speed';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'completed a $distance km ride';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'found a $rarity Prisma';
  }

  @override
  String memberCount(String count) {
    return '$count members';
  }

  @override
  String get saving => 'Saving...';

  @override
  String get errorSavingRide => 'Error saving ride';

  @override
  String get ridePublished => 'Ride published';

  @override
  String get rideSavedPrivate => 'Ride saved as private';

  @override
  String errorReadingLog(String error) {
    return 'Error reading log: $error';
  }

  @override
  String get fatalErrorServerDown => 'Server is down.\nPlease try again later.';

  @override
  String get friendRequestMutualTitle => 'Friend request matched!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name already sent you a friend request. You are now friends!';
  }

  @override
  String get friendRequestSent => 'Friend request sent!';

  @override
  String get friendRequestError => 'Could not send friend request';

  @override
  String get mutualRequestAccept => 'Accept';

  @override
  String get dataNotLoaded =>
      'Some data could not be loaded due to a server error.';

  @override
  String get friendRequestsNotLoaded =>
      'Some friend requests could not be loaded due to a server error.';

  @override
  String get alleycatTitle => 'AlleyCat';

  @override
  String get alleycatTagline =>
      'Carrera de sellos GPS: visita todas las estaciones y vuelve al inicio. ¡El más rápido gana!';

  @override
  String get alleycatLoadError => 'No se pudieron cargar los eventos AlleyCat.';

  @override
  String get alleycatNoEvents => 'Aún no hay eventos AlleyCat. ¡Vuelve pronto!';

  @override
  String get alleycatLive => 'En vivo';

  @override
  String get alleycatFinished => 'Finalizado';

  @override
  String get alleycatNotOpen => 'No abierto';

  @override
  String get alleycatCompleted => 'Completado';

  @override
  String alleycatStations(int count) {
    return '$count estaciones';
  }

  @override
  String get alleycatMyRunActive => 'Mi carrera en curso';

  @override
  String alleycatMyRunFinished(String time) {
    return 'Mi mejor tiempo: $time';
  }

  @override
  String get alleycatGoHome => 'Volver';

  @override
  String get alleycatManifest => 'Manifiesto del rally';

  @override
  String get alleycatRankTitle => 'Clasificación';

  @override
  String get alleycatJoin => 'Registrarme (estoy en la salida)';

  @override
  String get alleycatJoinPrimary => 'Register';

  @override
  String get alleycatJoinSecondary => '(I\'m at the start)';

  @override
  String get alleycatJoinHint =>
      'Debes estar físicamente en la estación de salida para comenzar.';

  @override
  String get alleycatContinue => 'Continuar mi carrera';

  @override
  String alleycatNotNearStart(String meters) {
    return 'Estás a $meters km de la salida. Acércate a la zona de salida.';
  }

  @override
  String alleycatStartFailed(String error) {
    return 'No se pudo registrar la salida: $error';
  }

  @override
  String get alleycatLocationDenied =>
      'Se necesita acceso a tu ubicación para participar en el rally.';

  @override
  String get alleycatStationsShort => 'Sellos:';

  @override
  String get alleycatBackToStart =>
      '¡Ya sellaste todo! Vuelve al inicio para terminar.';

  @override
  String get alleycatRemainingStations => 'Te faltan estaciones por sellar.';

  @override
  String get alleycatBackToStartHint =>
      'El reloj corre. Vuelve al punto de salida al terminar.';

  @override
  String get alleycatRideSavedNote => 'Recorrido guardado. ¡Buen rally!';

  @override
  String get alleycatRunStarted =>
      '¡Rally iniciado! Sigue el mapa y sella todas las estaciones.';

  @override
  String get alleycatRunResumed =>
      'Retomando tu rally. El reloj sigue corriendo.';

  @override
  String get alleycatMockBlocked =>
      'Rally no disponible: se detectó ubicación simulada o un dispositivo no confiable. Desactiva el GPS falso para participar.';

  @override
  String get alleycatResultTitle => '¡Rally terminado!';

  @override
  String alleycatStampDone(String name) {
    return 'Sello: $name';
  }

  @override
  String get alleycatStampTooSoon =>
      'Muy rápido entre sellos. Sigue y reintenta.';

  @override
  String get alleycatStampTooFast => 'Movimiento no plausible detectado.';

  @override
  String get alleycatStampOutside => 'Sigue acercándote a la estación.';

  @override
  String get alleycatStampAccuracy => 'Señal GPS imprecisa. Acércate más.';

  @override
  String get alleycatStampError =>
      'No se pudo verificar el sello. Reintentando…';

  @override
  String alleycatStats(int participants, int finished) {
    return '$participants participantes · $finished finalistas';
  }

  @override
  String get alleycatNoFinishers => 'Aún no hay finalistas en este rally.';

  @override
  String get alleycatInicioMeta => 'Start / Finish';

  @override
  String get alleycatInicio => 'Start';

  @override
  String get alleycatMeta => 'Finish';

  @override
  String get alleycatPartida => 'PARTIDA';

  @override
  String get alleycatStationsListTitle => 'Estaciones del rally';

  @override
  String get alleycatLocationUnavailable =>
      'No se pudo obtener tu posición. Verifica tu GPS e inténtalo de nuevo.';

  @override
  String get alleycatCannotLeave =>
      'No puedes salir a mitad del rally: termina el recorrido o espera a que cierre el evento.';

  @override
  String get alleycatEventEnded =>
      'El rally ha terminado. Tu recorrido ya no cuenta para la clasificación, pero puedes guardarlo.';

  @override
  String get alleycatSaveAndExit => 'Guardar recorrido y salir';

  @override
  String get alleycatAbandonTitle => 'BEWARE';

  @override
  String get alleycatAbandonMessage =>
      'This counts as abandoning the AlleyCat. Go at your rhythm, chill.';

  @override
  String get alleycatAbandonConfirm => 'Continue anyway?';

  @override
  String get alleycatAbandonStay => 'Stay';

  @override
  String get alleycatAbandonButton => 'ABANDON';

  @override
  String get alleycatAbandoned => 'YOU ABANDONED';

  @override
  String get alleycatAbandonFailed => 'Could not abandon the race. Try again.';

  @override
  String get alleycatFinishedTitle => 'Congrats on finishing!';

  @override
  String get alleycatFinishedMessage => 'Thanks for participating.';

  @override
  String get alleycatJoinConditionsTitle => 'Participation conditions';

  @override
  String get alleycatJoinConditionsMessage =>
      'Your ride will be public by default. If you quit mid-race, the ride is deleted and you are marked ABANDON. The stations you already visited are kept. Check-in locations are validated server-side for anti-cheat; participation is therefore not end-to-end encrypted.';

  @override
  String get alleycatJoinConditionsConfirm => 'Register';

  @override
  String get alleycatFinishRouteTitle => 'You are in an AlleyCat';

  @override
  String get alleycatFinishRouteMessage =>
      'Finishing the route here quits the race: the ride is deleted and you are marked ABANDON. Visited stations are kept.';

  @override
  String get alleycatRideActiveTitle => 'Ride in progress';

  @override
  String get alleycatRideActiveMessage =>
      'You have a ride in progress. Finish, trash, or cancel it before entering an AlleyCat.';

  @override
  String get alleycatAdminStatusAbandoned => 'ABANDON';

  @override
  String get alleycatAdminTitle => 'AlleyCat · Admin';

  @override
  String get alleycatAdminCreateEvent => 'Create event';

  @override
  String alleycatAdminEventsLoadError(String error) {
    return 'Could not load events.\n$error';
  }

  @override
  String get alleycatAdminNoEvents => 'No events yet.';

  @override
  String get alleycatAdminQrActive => 'QR on';

  @override
  String get alleycatAdminStatusLive => 'LIVE';

  @override
  String get alleycatAdminStatusFinished => 'Finished';

  @override
  String get alleycatAdminStatusCancelled => 'Cancelled';

  @override
  String get alleycatAdminStatusDraft => 'Draft';

  @override
  String get alleycatAdminNameRequired => 'Name is required.';

  @override
  String get alleycatAdminNameTooLong => 'Name exceeds 80 characters.';

  @override
  String get alleycatAdminDescriptionTooLong =>
      'Description exceeds 250 characters.';

  @override
  String get alleycatAdminDatesRequired => 'Set a start and end date.';

  @override
  String get alleycatAdminEndAfterStart => 'End must be after the start.';

  @override
  String get alleycatAdminCreateFailed =>
      'Could not create the event. Check the data.';

  @override
  String get alleycatAdminSaveFailed => 'Could not save the event.';

  @override
  String get alleycatAdminPublishTitle => 'Publish event';

  @override
  String get alleycatAdminPublishMessage =>
      'The event will go LIVE. QR will be locked.';

  @override
  String get alleycatAdminPublish => 'Publish';

  @override
  String get alleycatAdminDeleteCheckpointTitle => 'Delete checkpoint';

  @override
  String alleycatAdminDeleteCheckpointMessage(String name) {
    return 'Delete \"$name\"? This action cannot be undone.';
  }

  @override
  String get alleycatAdminDeleteCheckpointFailed =>
      'Could not delete the checkpoint.';

  @override
  String get alleycatAdminRemoveStaffTitle => 'Remove staff';

  @override
  String alleycatAdminRemoveStaffMessage(String name) {
    return 'Remove $name from the event?';
  }

  @override
  String get alleycatAdminRemove => 'Remove';

  @override
  String get alleycatAdminRemoveStaffFailed =>
      'Could not remove the staff member.';

  @override
  String alleycatEventLoadError(String error) {
    return 'Could not load the event.\n$error';
  }

  @override
  String get alleycatEventNotFound => 'Event not found.';

  @override
  String get alleycatCameraRecenter => 'Recenter on my location';

  @override
  String get alleycatAdminNewEvent => 'New event';

  @override
  String get alleycatAdminEditEvent => 'Edit event';

  @override
  String get alleycatScanTitle => 'Scan';

  @override
  String get alleycatAdminNameLabel => 'Name';

  @override
  String get alleycatAdminDescriptionLabel => 'Description (optional)';

  @override
  String get alleycatAdminStartLabel => 'Start';

  @override
  String get alleycatAdminEndLabel => 'End';

  @override
  String get alleycatAdminQrStaffScanHint => 'Riders need a staff scan.';

  @override
  String get alleycatAdminQrLockedHint =>
      'Locked: the event is no longer a draft.';

  @override
  String get alleycatAdminQrLockedNote =>
      'QR is set when the event is created or while it is a draft.';

  @override
  String get alleycatAdminRouteType => 'Route type';

  @override
  String get alleycatAdminRouteLoop => 'Loop';

  @override
  String get alleycatAdminRoutePointToPoint => 'Point-to-point';

  @override
  String get alleycatAdminRouteHint =>
      'Loop: finish is the start. Point-to-point: finish is a distinct checkpoint.';

  @override
  String get alleycatAdminRouteLockedHint =>
      'Locked: the event is no longer a draft.';

  @override
  String get alleycatAdminSaveChanges => 'Save changes';

  @override
  String get alleycatAdminSaveEventHint =>
      'Save the event to add checkpoints and staff.';

  @override
  String get alleycatAdminStationsSection => 'Checkpoints';

  @override
  String alleycatCheckpointsLoadError(String error) {
    return 'Could not load checkpoints.\n$error';
  }

  @override
  String get alleycatAdminNoStations => 'No checkpoints yet.';

  @override
  String get alleycatAdminStaffSection => 'Staff';

  @override
  String alleycatAdminStaffLoadError(String error) {
    return 'Could not load staff: $error';
  }

  @override
  String get alleycatAdminNoStaff => 'No staff assigned.';

  @override
  String get alleycatAdminAdd => 'Add';

  @override
  String get alleycatAdminNoDate => 'Not set';

  @override
  String alleycatAdminCheckpointMeta(int radius, int order, String qr) {
    return 'Radius $radius m · order $order · $qr';
  }

  @override
  String get alleycatQrInheritInline => 'inherits QR';

  @override
  String get alleycatQrRequireInline => 'requires QR';

  @override
  String get alleycatQrDisableInline => 'no QR';

  @override
  String get alleycatAdminScopeAll => 'Whole event';

  @override
  String get alleycatAdminScopeStation => 'Checkpoint';

  @override
  String alleycatAdminScopeStationNamed(String name) {
    return 'Checkpoint: $name';
  }

  @override
  String get alleycatAdminEventPublished => 'Event published.';

  @override
  String get alleycatAdminPublishFailed => 'Could not publish the event.';

  @override
  String get alleycatAdminEditStation => 'Edit checkpoint';

  @override
  String get alleycatAdminNewStation => 'New checkpoint';

  @override
  String get alleycatAdminStationLocationRequired =>
      'Choose a location for the checkpoint.';

  @override
  String get alleycatAdminStationOrderInvalid => 'Order must be a number.';

  @override
  String get alleycatAdminStationSaveFailed =>
      'Could not save the checkpoint. Check the data.';

  @override
  String alleycatAdminRadiusLabel(int meters) {
    return 'Radius: $meters m';
  }

  @override
  String get alleycatAdminOrderLabel => 'Order';

  @override
  String get alleycatAdminIsStart => 'Is the start / finish';

  @override
  String get alleycatAdminIsFinish => 'Is the finish';

  @override
  String get alleycatAdminQrOnStation => 'QR at this checkpoint';

  @override
  String get alleycatAdminSaveStation => 'Save checkpoint';

  @override
  String get alleycatAdminNoLocation => 'No location';

  @override
  String get alleycatQrInheritShort => 'Inherit';

  @override
  String get alleycatQrRequired => 'Requires QR';

  @override
  String get alleycatQrDisabled => 'No QR';

  @override
  String get alleycatQrInherited => 'Inherited QR';

  @override
  String get alleycatAdminPickLocation => 'Choose location';

  @override
  String get alleycatAdminLinkTab => 'Link';

  @override
  String get alleycatAdminCoordsTab => 'lat,lng';

  @override
  String get alleycatAdminMapTab => 'Map';

  @override
  String get alleycatAdminLinkHint =>
      'Paste a Google Maps link or coordinates.';

  @override
  String get alleycatAdminCoordsHint =>
      'Enter coordinates separated by a comma.';

  @override
  String get alleycatAdminPastePrompt => 'Paste a link or coordinates.';

  @override
  String get alleycatAdminResolveFailed => 'Could not read the coordinates.';

  @override
  String get alleycatAdminLocationDenied => 'Location permission denied.';

  @override
  String get alleycatAdminLocationUnavailable => 'Could not get your location.';

  @override
  String alleycatAdminCoordinates(String coords) {
    return 'Coordinates: $coords';
  }

  @override
  String get alleycatAdminResolve => 'Resolve';

  @override
  String get alleycatAdminUse => 'Use';

  @override
  String get alleycatAdminMapHint =>
      'Center the map under the crosshair and confirm.';

  @override
  String get alleycatAdminUseThisLocation => 'Use this location';

  @override
  String get alleycatAdminAssignStaffFailed =>
      'Could not assign the staff member.';

  @override
  String alleycatAdminScopeDialogTitle(String username) {
    return 'Scope for $username';
  }

  @override
  String get alleycatAdminScopeOneStation => 'One checkpoint';

  @override
  String get alleycatAdminAssign => 'Assign';

  @override
  String get alleycatAdminAddStaff => 'Add staff';

  @override
  String get alleycatAdminSearchUserHint => 'Search by user…';

  @override
  String get alleycatAdminSearchUserPrompt =>
      'Search for a user to assign to the event.';

  @override
  String get alleycatScanCameraRationale =>
      'We need camera access to scan the rider\'s QR code.';

  @override
  String get alleycatScanCameraSettingsTitle => 'Camera permission';

  @override
  String get alleycatScanCameraSettingsBody =>
      'The camera is blocked. Open it in Settings to scan QR codes.';

  @override
  String get alleycatScanCameraSettingsAction => 'Open Settings';

  @override
  String get alleycatScanLocationError =>
      'Could not get your location. Try again.';

  @override
  String get alleycatScanNetworkError => 'Connection error. Try again.';

  @override
  String get alleycatScanCameraUnavailable => 'Camera unavailable';

  @override
  String get alleycatScanCameraDenied => 'Camera permission denied';

  @override
  String get alleycatScanTorchOn => 'Turn on flashlight';

  @override
  String get alleycatScanTorchOff => 'Turn off flashlight';

  @override
  String get alleycatScanPrompt => 'Scan the QR code';

  @override
  String get alleycatScanHint => 'Point at the rider\'s arrival QR code.';

  @override
  String get alleycatScanProcessing => 'Processing…';

  @override
  String get alleycatCheckInConfirmed => 'Check-in confirmed';

  @override
  String get alleycatScanAlreadyConfirmed => 'Already confirmed';

  @override
  String get alleycatScanNotArrived =>
      'The rider has not arrived at this checkpoint';

  @override
  String get alleycatScanInvalidCode => 'Invalid code';

  @override
  String get alleycatScanNotStaff => 'You are not staff for this event';

  @override
  String get alleycatScanOwnRun => 'You cannot scan your own QR';

  @override
  String get alleycatScanEventClosed => 'The event is closed';

  @override
  String get alleycatScanNotInWindow => 'The code is outside the window';

  @override
  String get alleycatStaffNotStaff => 'You are not staff for this event.';

  @override
  String get alleycatStaffQrDisabledTitle => 'This event does not use QR';

  @override
  String get alleycatStaffQrDisabledBody =>
      'Checkpoints are confirmed by GPS; no scan is needed.';

  @override
  String get alleycatScanNoCheckpoints => 'There are no checkpoints to scan.';

  @override
  String alleycatCheckpointMeta(int radius, String qr) {
    return 'Radius $radius m · $qr';
  }

  @override
  String get alleycatQrMustArrive => 'You must arrive first';

  @override
  String alleycatQrApproach(String checkpoint) {
    return 'Get closer to $checkpoint to generate your check-in code.';
  }

  @override
  String get alleycatQrEventClosedCaption =>
      'Checkpoints can no longer be confirmed.';

  @override
  String get alleycatQrDisabledTitle => 'QR check-in disabled';

  @override
  String get alleycatQrDisabledCaption =>
      'This checkpoint does not require a QR scan.';

  @override
  String get alleycatQrShowStaff =>
      'Show this code to staff to confirm your arrival.';

  @override
  String get alleycatQrCheckIn => 'Check-in';

  @override
  String get alleycatQrRegisterCheckIn => 'Register and Check In';

  @override
  String get alleycatQrAbandonedTitle => 'Abandoned';

  @override
  String get alleycatQrAbandonedCaption =>
      'You abandoned the rally. The code can no longer be shown.';

  @override
  String get alleycatQrOutsideRadiusTitle => 'Move to the station';

  @override
  String get alleycatQrOutsideRadiusCaption =>
      'Return to the checkpoint to show your code.';

  @override
  String get alleycatQrAccuracyLowTitle => 'Weak GPS signal';

  @override
  String get alleycatQrAccuracyLowCaption =>
      'Wait for a better signal to show the code.';

  @override
  String get alleycatQrFinishShort => 'Finish QR';

  @override
  String get alleycatQrFinish => 'Show finish QR';

  @override
  String get alleycatQrPending => 'QR check-in pending';

  @override
  String alleycatQrArrivalWithTime(String time) {
    return 'Arrival $time · QR check-in';
  }

  @override
  String get alleycatAdminEntry => 'Admin';

  @override
  String get alleycatStaffEntry => 'Staff';

  @override
  String get alleycatStaffEvents => 'Staff events';

  @override
  String get alleycatEventFallback => 'Event';

  @override
  String get alleycatAdminThisUser => 'this user';

  @override
  String get alleycatAdminEventDetailTitle => 'Event detail';

  @override
  String get alleycatAdminRegisteredSection => 'Registered';

  @override
  String get alleycatAdminNoRegistered => 'No registered players yet.';

  @override
  String get alleycatAdminInProgress => 'In progress';

  @override
  String get alleycatAdminQrInactive => 'QR inactive';

  @override
  String get alleycatAdminSaveDraftTitle => 'Save as draft';

  @override
  String get alleycatAdminSaveDraftMessage =>
      'You have unsaved changes. Save the event as a draft before leaving?';

  @override
  String get alleycatAdminSaveDraftConfirm => 'Save as draft';

  @override
  String get alleycatAdminSaveDraftDiscard => 'Discard';

  @override
  String get feedPrivateRoute => 'Route hidden — visible to the author only';

  @override
  String get profileVisibility => 'Profile visibility';

  @override
  String get handleLabel => 'Handle';

  @override
  String get trailStyleSetting => 'Trail';

  @override
  String get trailStyleFire => 'Ember';

  @override
  String get trailStyleSaber => 'Saber';

  @override
  String get trailStylePulse => 'Pulse';

  @override
  String get tailPackLocked => 'Buy the cosmetic pack to unlock this trail';

  @override
  String get tailPackUnlock => 'Unlock trail pack';

  @override
  String get tailPackOwned => 'Trail pack owned';

  @override
  String get restorePurchases => 'Restore purchases';
}
