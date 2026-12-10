// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Brenn deine Spur.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Zeichne deine Route auf...';

  @override
  String get welcomeBack => 'Willkommen zurück.';

  @override
  String get createAccount => 'Erstelle dein Konto.';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Ungültige E-Mail';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get passwordMinLength => 'Mindestens 6 Zeichen';

  @override
  String get confirmPasswordLabel => 'Passwort wiederholen';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein';

  @override
  String get rateLimitError =>
      'Du hast dich kürzlich registriert. Versuche es in ein paar Minuten erneut.';

  @override
  String get invalidCredentials => 'Ungültige Anmeldedaten.';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signUp => 'Registrieren';

  @override
  String get toggleSignUp => 'Kein Konto? Registrieren';

  @override
  String get toggleSignIn => 'Bereits ein Konto? Anmelden';

  @override
  String get orDivider => 'oder';

  @override
  String get continueWithGoogle => 'Mit Google fortfahren';

  @override
  String get continueWithApple => 'Mit Apple fortfahren';

  @override
  String get verifyEmailTitle => 'E-Mail bestätigen';

  @override
  String get otpSentMessage => 'Wir haben einen 6-stelligen Code gesendet an';

  @override
  String get otpExpiresIn => 'Code läuft in 1 Stunde ab';

  @override
  String get verify => 'Bestätigen';

  @override
  String get resendCode => 'Code erneut senden';

  @override
  String get backToLogin => 'Zurück zum Login';

  @override
  String get otpRequired => 'Gib den 6-stelligen Code ein';

  @override
  String get otpIncorrect => 'Falscher Code.';

  @override
  String get otpResent => 'Neuer Code an deine E-Mail gesendet';

  @override
  String otpResendLimit(String cooldown) {
    return 'Sendelimit erreicht.\nWarte $cooldown und versuche es erneut.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Zu viele Versuche. Versuche es in $time erneut.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count Versuch übrig';
  }

  @override
  String get onboardingStep1Title => 'Was ist deine Hauptaktivität?';

  @override
  String get onboardingStep1Desc =>
      'Deine Hauptaktivität hilft uns, dein Erlebnis zu personalisieren.';

  @override
  String get activityCyclist => 'Radfahrer';

  @override
  String get activityRunner => 'Läufer';

  @override
  String get activityBoth => 'Beides';

  @override
  String get onboardingStep2Title => 'Was ist dein visueller Stil?';

  @override
  String get onboardingStep2Desc =>
      'Du kannst ihn jederzeit in den Einstellungen ändern.';

  @override
  String get themeAuto => 'Auto (Tag/Nacht)';

  @override
  String get themeLight => 'Klassisch (Hell)';

  @override
  String get themeDark => 'Dunkel (Dracula)';

  @override
  String get onboardingStep3Title => 'Sollen deine Routen öffentlich sein?';

  @override
  String get onboardingStep3Desc =>
      'Standardmäßig bist du unsichtbar. Nur du siehst deine Spuren.';

  @override
  String get privacyOnlyMe => 'Nur ich';

  @override
  String get privacyFriends => 'Freunde';

  @override
  String get privacyPublicByDefault => 'Standardmäßig öffentlich';

  @override
  String get onboardingStep4Title =>
      'Wie stark sollen deine Zeiten verschleiert werden?';

  @override
  String get onboardingStep4Desc =>
      'Schütze deine Privatsphäre durch ungefähre Zeitangaben.';

  @override
  String get obfuscation15min => '±15 Minuten';

  @override
  String get obfuscation30min => '±30 Minuten';

  @override
  String get obfuscation1hour => '±1 Stunde';

  @override
  String get next => 'Weiter';

  @override
  String get startPlaying => 'Loslegen!';

  @override
  String get onboardingSaveError =>
      'Dein Profil konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get sectionVisual => 'Visuelles';

  @override
  String get themeSetting => 'Design';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Immer Klassisch';

  @override
  String get themeDarkShort => 'Immer Dunkel';

  @override
  String get sectionPrivacy => 'Privatsphäre';

  @override
  String get publicRoutesDefault => 'Routen standardmäßig öffentlich';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get timeObfuscation => 'Zeiten verschleiern';

  @override
  String get timeObfuscationValue => '±30 Min.';

  @override
  String get privacyZones => 'Privatzonen';

  @override
  String get manage => 'Verwalten';

  @override
  String get sectionAccount => 'Konto';

  @override
  String get team => 'Team';

  @override
  String get noTeam => 'Kein Team';

  @override
  String get signOut => 'Abmelden';

  @override
  String get sectionLegal => 'Rechtliches';

  @override
  String get termsOfUse => 'Nutzungsbedingungen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get sectionDebug => 'Debug';

  @override
  String get debugLog => 'Debug-Log';

  @override
  String get view => 'Anzeigen';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Spieler';

  @override
  String get activityBike => 'Radfahrer';

  @override
  String get activityRun => 'Läufer';

  @override
  String get activityMulti => 'Multisport';

  @override
  String get statsKmPerMonth => 'km / Monat';

  @override
  String get statsShards => 'Shards';

  @override
  String get statsRides => 'Fahrten';

  @override
  String get prismaCollection => 'Prisma-Sammlung';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Noch keine Prismas';

  @override
  String get noPrismasHint =>
      'Schließe Fahrten ab, um sie auf der Karte zu entdecken.';

  @override
  String get plannedRoutes => 'Geplante Routen';

  @override
  String get noPlannedRoutes => 'Keine geplanten Routen';

  @override
  String get noPlannedRoutesHint =>
      'Plane deine Routen im Voraus,\num sie immer griffbereit zu haben.';

  @override
  String get recentActivity => 'Letzte Aktivität';

  @override
  String get noRecentActivity => 'Keine letzte Aktivität';

  @override
  String get noRecentActivityHint =>
      'Deine kommenden Fahrten werden hier angezeigt.';

  @override
  String get editName => 'Namen bearbeiten';

  @override
  String get yourPlayerName => 'Dein Spielername';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get imageReadError => 'Das Bild konnte nicht gelesen werden.';

  @override
  String avatarUploadError(String error) {
    return 'Fehler beim Ändern des Avatars: $error';
  }

  @override
  String get deleteRoute => 'Route löschen';

  @override
  String confirmDeleteRoute(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get routeDeleted => 'Route gelöscht';

  @override
  String get routeDeleteError => 'Fehler beim Löschen der Route';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rang V';
  }

  @override
  String get newRoute => 'Neue Route';

  @override
  String get editRoute => 'Route bearbeiten';

  @override
  String get routeNeedsStartEnd =>
      'Du benötigst mindestens einen Start- und Endpunkt';

  @override
  String get unnamedRoute => 'Unbenannte Route';

  @override
  String get routeSaved => 'Route gespeichert';

  @override
  String get routeSaveError => 'Fehler beim Speichern der Route';

  @override
  String get saveRoute => 'Route speichern';

  @override
  String get routeName => 'Routenname';

  @override
  String get descriptionOptional => 'Beschreibung (optional)';

  @override
  String get tapMapToAddPoints => 'Tippe auf die Karte, um Punkte hinzuzufügen';

  @override
  String get routeInstructions =>
      'Erster Tipp = Startpunkt\nWeitere Tipps = Wegpunkte\nDrücke „Ende setzen“ für den Zielpunkt';

  @override
  String get undo => 'Rückgängig';

  @override
  String get setEnd => 'Ende setzen';

  @override
  String get endPoint => 'Ende';

  @override
  String get editRouteTitle => 'Route bearbeiten';

  @override
  String get unnamedRide => 'Unbenannte Fahrt';

  @override
  String get statDistance => 'Strecke';

  @override
  String get statDuration => 'Dauer';

  @override
  String get statAvgSpeed => 'Ø Geschwindigkeit';

  @override
  String get statMaxSpeed => 'Max. Geschwindigkeit';

  @override
  String get statElevation => 'Höhenmeter';

  @override
  String get statBeastMode => 'Bestienmodus';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get confirmDeleteRide => 'Fahrt löschen?';

  @override
  String get deletePermanentWarning => 'Sie wird endgültig gelöscht.';

  @override
  String get close => 'Schließen';

  @override
  String get retry => 'Wiederholen';

  @override
  String get rideNotFound => 'Fahrt nicht gefunden';

  @override
  String get editRideTitle => 'Fahrt bearbeiten';

  @override
  String get rideName => 'Name';

  @override
  String get rideDescription => 'Beschreibung';

  @override
  String get altitude => 'HÖHE';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'STRECKE';

  @override
  String get slope => 'STEIGUNG';

  @override
  String get intensity => 'INTENSITÄT';

  @override
  String get finishing => 'BEENDE...';

  @override
  String get finishRoute => 'FAHRT BEENDEN';

  @override
  String get retryLabel => 'WIEDERHOLEN';

  @override
  String get noRideToShow => 'Keine Fahrt zum Anzeigen';

  @override
  String get goBack => 'Zurück';

  @override
  String get rideCompleted => 'FAHRT ABGESCHLOSSEN!';

  @override
  String get rideNameOptional => 'Fahrtname (optional)';

  @override
  String get rideDescOptional => 'Beschreibung (optional)';

  @override
  String get photos => 'Fotos';

  @override
  String get add => 'Hinzufügen';

  @override
  String get uploadingPhotos => 'Fotos werden hochgeladen...';

  @override
  String get publish => 'Veröffentlichen';

  @override
  String get saveForMe => 'Für mich speichern';

  @override
  String get discard => 'Verwerfen';

  @override
  String get confirmDiscardRide => 'Fahrt verwerfen?';

  @override
  String get discardWarning =>
      'Die Fahrt wird endgültig gelöscht und kann nicht wiederhergestellt werden.';

  @override
  String gpsError(String error) {
    return 'GPS-Fehler: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Aufzeichnung konnte nicht gestartet werden: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Fahrt konnte nicht veröffentlicht werden: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Fahrt konnte nicht gespeichert werden: $error';
  }

  @override
  String get privacyZonesTitle => 'Privatzonen';

  @override
  String get locationRequired => 'Standortzugriff erforderlich';

  @override
  String get locationFetchError => 'Standort konnte nicht ermittelt werden';

  @override
  String get defaultZoneName => 'Meine Zone';

  @override
  String get newZoneTitle => 'Neue Privatzone';

  @override
  String get zoneName => 'Name';

  @override
  String get radiusMeters => 'Radius (Meter)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Privatzone erstellt';

  @override
  String get zoneCreateError => 'Fehler beim Erstellen der Zone';

  @override
  String get noZones => 'Keine Privatzonen';

  @override
  String get noZonesHint =>
      'Füge Zonen um dein Zuhause, deine Arbeitsstelle\noder andere sensible Orte hinzu, um deine\nRouten auf der öffentlichen Karte zu verbergen.';

  @override
  String get addZone => 'Zone hinzufügen';

  @override
  String get deleteZone => 'Zone löschen';

  @override
  String confirmDeleteZone(String name) {
    return '„$name“ löschen?\nRoutenabschnitte in dieser Zone werden auf der öffentlichen Karte wieder sichtbar.';
  }

  @override
  String get zoneDeleted => 'Zone gelöscht';

  @override
  String get zoneDeleteError => 'Fehler beim Löschen der Zone';

  @override
  String get noLogs => 'Noch keine Logs.';

  @override
  String get logCopied => 'Log in die Zwischenablage kopiert';

  @override
  String logExportError(String error) {
    return 'Exportfehler: $error';
  }

  @override
  String get clearLog => 'Log leeren';

  @override
  String get confirmClearLog => 'Gesamten Debug-Verlauf löschen?';

  @override
  String get logCleared => 'Log geleert.';

  @override
  String logClearError(String error) {
    return 'Fehler beim Leeren: $error';
  }

  @override
  String get debugLogTitle => 'Debug-Log';

  @override
  String get exportLog => 'Exportieren';

  @override
  String get clear => 'Leeren';

  @override
  String get eulaTitle => 'Nutzungsbedingungen';

  @override
  String get eulaLoadError =>
      'Nutzungsbedingungen konnten nicht geladen werden.';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get privacyPolicyLoadError =>
      'Datenschutzerklärung konnte nicht geladen werden.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Community-Aktivität';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Freunde';

  @override
  String get tabGroups => 'Teams';

  @override
  String get noActivity => 'Noch keine Aktivität';

  @override
  String feedError(String error) {
    return 'Fehler: $error';
  }

  @override
  String get anonymous => 'Anonym';

  @override
  String timeAgoDays(String d) {
    return 'Vor $d T';
  }

  @override
  String timeAgoHours(String h) {
    return 'Vor $h Std.';
  }

  @override
  String timeAgoMinutes(String m) {
    return 'Vor $m Min.';
  }

  @override
  String get timeAgoNow => 'Gerade eben';

  @override
  String get search => 'Suchen';

  @override
  String get requests => 'Anfragen';

  @override
  String get blocked => 'Blockiert';

  @override
  String get noFriends => 'Noch keine Freunde';

  @override
  String get noFriendsHint => 'Suche nach Benutzernamen und sende eine Anfrage';

  @override
  String get user => 'Benutzer';

  @override
  String get removeFriend => 'Freund entfernen';

  @override
  String get noGroups => 'Du bist noch in keinem Team.';

  @override
  String get noGroupsHint =>
      'Erstelle oder tritt einem Team bei und spielt zusammen.';

  @override
  String get createTeam => 'Team erstellen';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Mitglied';

  @override
  String get searchFriends => 'Freunde suchen';

  @override
  String get searchHint => 'Benutzername eingeben...';

  @override
  String get noUsersFound => 'Keine Benutzer gefunden';

  @override
  String get addFriend => 'Hinzufügen';

  @override
  String get pendingStatus => 'Ausstehend';

  @override
  String get friendsStatus => 'Freunde';

  @override
  String get blockedStatus => 'Blockiert';

  @override
  String get inviteMembers => 'Mitglieder einladen';

  @override
  String inviteButton(String count) {
    return 'Einladen ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count Mitglieder eingeladen';
  }

  @override
  String inviteFailure(String count) {
    return '$count Einladungen konnten nicht gesendet werden';
  }

  @override
  String get requestsTitle => 'Anfragen';

  @override
  String get tabReceived => 'Erhalten';

  @override
  String get tabSent => 'Gesendet';

  @override
  String get tabInvitations => 'Einladungen';

  @override
  String get noPendingRequests => 'Keine ausstehenden Anfragen';

  @override
  String get noSentRequests => 'Keine gesendeten Anfragen';

  @override
  String get noInvitations => 'Keine Einladungen';

  @override
  String get pendingDot => 'Ausstehend...';

  @override
  String get blockedUsersTitle => 'Blockierte Benutzer';

  @override
  String get noBlockedUsers => 'Keine blockierten Benutzer';

  @override
  String get unblock => 'Entblocken';

  @override
  String get alreadyFriends => 'Bereits Freunde';

  @override
  String get blockUser => 'Blockieren';

  @override
  String get addFriendLabel => 'Freund hinzufügen';

  @override
  String get userNotFound => 'Benutzer nicht gefunden';

  @override
  String get confirmLeaveTeam => 'Team verlassen?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Möchtest du das Team wirklich verlassen: $name?';
  }

  @override
  String get leaveTeam => 'Team verlassen';

  @override
  String get leave => 'Verlassen';

  @override
  String get invitedStatus => 'Eingeladen';

  @override
  String get kickMember => 'Entfernen';

  @override
  String get demoteToMember => 'Zum Mitglied herabstufen';

  @override
  String get promoteToCoAdmin => 'Zum Co-Admin befördern';

  @override
  String get transferAdmin => 'Admin übertragen';

  @override
  String get teamName => 'Teamname';

  @override
  String get leaderboardTitle => 'Rangliste';

  @override
  String get categorySpeed => 'Geschwindigkeit';

  @override
  String get categoryDistance => 'Strecke';

  @override
  String get categoryScore => 'Punktzahl';

  @override
  String get noRankings => 'Noch keine Platzierungen in diesem Monat';

  @override
  String leaderboardError(String error) {
    return 'Fehler: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'Pkt.';

  @override
  String get monthJanuary => 'Januar';

  @override
  String get monthFebruary => 'Februar';

  @override
  String get monthMarch => 'März';

  @override
  String get monthApril => 'April';

  @override
  String get monthMay => 'Mai';

  @override
  String get monthJune => 'Juni';

  @override
  String get monthJuly => 'Juli';

  @override
  String get monthAugust => 'August';

  @override
  String get monthSeptember => 'September';

  @override
  String get monthOctober => 'Oktober';

  @override
  String get monthNovember => 'November';

  @override
  String get monthDecember => 'Dezember';

  @override
  String get seedErrorTitle => 'Fehler';

  @override
  String get seedErrorMessage =>
      'Shards konnten nicht geladen werden. Interner Fehler.';

  @override
  String get understood => 'Verstanden';

  @override
  String get recoveryPaused => 'Fahrt pausiert';

  @override
  String get recoveryInProgress => 'Fahrt läuft';

  @override
  String get recoveryPausedMsg =>
      'Du hast eine pausierte Fahrt. Möchtest du fortfahren?';

  @override
  String get recoveryInProgressMsg =>
      'Du hast eine unvollständige Fahrt. Möchtest du fortfahren?';

  @override
  String get continueAction => 'Fortfahren';

  @override
  String get locationRequiredTitle => 'Standortzugriff erforderlich';

  @override
  String get locationRequiredMsg =>
      'Um Routen aufzuzeichnen, benötigen wir Zugriff auf deinen Standort. Gehe zu den Einstellungen, um ihn zu aktivieren.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get backgroundLocationTitle => 'Standort im Hintergrund';

  @override
  String get backgroundLocationMsg =>
      'Um Routen aufzuzeichnen während die App im Hintergrund läuft, benötigen wir jederzeit Standortzugriff. Gehe zu den Einstellungen, um dies zu ändern.';

  @override
  String get beastBadge => '⚡ BIEST';

  @override
  String get prismaGold => 'Gold';

  @override
  String get prismaSilver => 'Silber';

  @override
  String get prismaBronze => 'Bronze';

  @override
  String get prismaCollected => 'Bereits eingesammelt';

  @override
  String get prismaAvailable => 'Verfügbar zum Einsammeln';

  @override
  String get distanceLabel => 'Strecke:';

  @override
  String get availableIn => 'Verfügbar in:';

  @override
  String get pitStopCompetitive => 'Wettkampf-Pitstop';

  @override
  String get pitStopCasual => 'Lässiger Pitstop';

  @override
  String get challengeLabel => 'Herausforderung:';

  @override
  String radiusLabel(String radius) {
    return 'Radius: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Kurze';

  @override
  String get rideTitleMedium => 'Fahrt';

  @override
  String get rideTitleLong => 'Episch';

  @override
  String get timeMidnight => 'um Mitternacht';

  @override
  String get timeEarlyMorning => 'im Morgengrauen';

  @override
  String get timeMorning => 'am Morgen';

  @override
  String get timeNoon => 'mittags';

  @override
  String get timeAfternoon => 'am Nachmittag';

  @override
  String get timeEvening => 'in der Abenddämmerung';

  @override
  String get timeNight => 'in der Nacht';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase in $place';
  }

  @override
  String get placeEarth => 'der Welt';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get forgotPasswordTitle => 'Passwort zurücksetzen';

  @override
  String get forgotPasswordMessage =>
      'Gib deine E-Mail ein und wir senden dir einen Link zum Zurücksetzen deines Passworts.';

  @override
  String get sendResetLink => 'Link senden';

  @override
  String get resetLinkSent =>
      'Wir haben einen Wiederherstellungslink an deine E-Mail gesendet.';

  @override
  String get resetPasswordTitle => 'Neues Passwort';

  @override
  String get newPasswordLabel => 'Neues Passwort';

  @override
  String get confirmNewPasswordLabel => 'Neues Passwort wiederholen';

  @override
  String get passwordUpdated => 'Passwort erfolgreich aktualisiert.';

  @override
  String get updatePassword => 'Passwort aktualisieren';

  @override
  String get passwordResetSuccess => 'Dein Passwort wurde aktualisiert.';

  @override
  String routeDistance(String distance) {
    return 'Strecke: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Voraussichtliche Zeit: $time';
  }

  @override
  String get speedLabel => 'Geschwindigkeit';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'hat $distance km Fahrt abgeschlossen';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'hat ein $rarity Prisma gefunden';
  }

  @override
  String memberCount(String count) {
    return '$count Mitglieder';
  }

  @override
  String get saving => 'Speichern...';

  @override
  String get errorSavingRide => 'Fehler beim Speichern der Fahrt';

  @override
  String get ridePublished => 'Fahrt veröffentlicht';

  @override
  String get rideSavedPrivate => 'Fahrt als privat gespeichert';

  @override
  String errorReadingLog(String error) {
    return 'Fehler beim Lesen des Logs: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Server nicht erreichbar.\nBitte versuchen Sie es später erneut.';

  @override
  String get friendRequestMutualTitle => 'Freundschaftsanfrage gefunden!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name hat dir bereits eine Anfrage gesendet. Ihr seid jetzt Freunde!';
  }

  @override
  String get friendRequestSent => 'Freundschaftsanfrage gesendet!';

  @override
  String get friendRequestError =>
      'Freundschaftsanfrage konnte nicht gesendet werden';

  @override
  String get mutualRequestAccept => 'Akzeptieren';

  @override
  String get dataNotLoaded =>
      'Einige Daten konnten aufgrund eines Serverfehlers nicht geladen werden.';

  @override
  String get friendRequestsNotLoaded =>
      'Einige Freundschaftsanfragen konnten aufgrund eines Serverfehlers nicht geladen werden.';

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
  String get alleycatJoinPrimary => 'Register';

  @override
  String get alleycatJoinSecondary => '(I\'m at the start)';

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
  String get alleycatInicioMeta => 'Start / Finish';

  @override
  String get alleycatInicio => 'Start';

  @override
  String get alleycatMeta => 'Finish';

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
  String get feedPrivateRoute => 'Route verborgen — nur für den Autor sichtbar';

  @override
  String get profileVisibility => 'Profilsichtbarkeit';

  @override
  String get handleLabel => 'Benutzername';

  @override
  String get trailStyleSetting => 'Spur';

  @override
  String get trailStyleFire => 'Glut';

  @override
  String get trailStyleSaber => 'Klinge';

  @override
  String get trailStylePulse => 'Puls';

  @override
  String get tailPackLocked =>
      'Kaufe das Kosmetikpaket, um diese Spur freizuschalten';

  @override
  String get tailPackUnlock => 'Spurenpaket freischalten';

  @override
  String get tailPackOwned => 'Spurenpaket gekauft';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get alleycatTitle => 'AlleyCat';

  @override
  String get alleycatTagline =>
      'GPS stamp hunt: visit every station and come back to the start. Fastest wins!';

  @override
  String get alleycatLoadError => 'Couldn\'t load the AlleyCat events.';

  @override
  String get alleycatNoEvents => 'No AlleyCat events yet. Check back soon!';

  @override
  String get alleycatLive => 'Live';

  @override
  String get alleycatFinished => 'Finished';

  @override
  String get alleycatNotOpen => 'Not open';

  @override
  String get alleycatCompleted => 'Completed';

  @override
  String alleycatStations(int count) {
    return '$count stations';
  }

  @override
  String get alleycatMyRunActive => 'My run in progress';

  @override
  String alleycatMyRunFinished(String time) {
    return 'My best time: $time';
  }

  @override
  String get alleycatGoHome => 'Back';

  @override
  String get alleycatManifest => 'Rally manifest';

  @override
  String get alleycatRankTitle => 'Leaderboard';

  @override
  String get alleycatJoin => 'Register (I\'m at the start)';

  @override
  String get alleycatJoinHint =>
      'You must be physically at the start station to begin.';

  @override
  String get alleycatContinue => 'Continue my run';

  @override
  String alleycatNotNearStart(String meters) {
    return 'You are $meters km from the start. Get closer to the start area.';
  }

  @override
  String alleycatStartFailed(String error) {
    return 'Couldn\'t register the start: $error';
  }

  @override
  String get alleycatLocationDenied =>
      'Location access is required to take part in the rally.';

  @override
  String get alleycatStationsShort => 'Stamps:';

  @override
  String get alleycatBackToStart =>
      'You stamped everything! Head back to the start to finish.';

  @override
  String get alleycatRemainingStations => 'You still have stations to stamp.';

  @override
  String get alleycatBackToStartHint =>
      'The clock is running. Return to the start line when you are done.';

  @override
  String get alleycatRideSavedNote => 'Ride saved. Good rally!';

  @override
  String get alleycatRunStarted =>
      'Rally started! Follow the map and stamp every station.';

  @override
  String get alleycatRunResumed =>
      'Resuming your rally. The clock is still running.';

  @override
  String get alleycatMockBlocked =>
      'Rally unavailable: mock location or an untrusted device was detected. Disable fake GPS to take part.';

  @override
  String get alleycatResultTitle => 'Rally finished!';

  @override
  String alleycatStampDone(String name) {
    return 'Stamp: $name';
  }

  @override
  String get alleycatStampTooSoon =>
      'Too fast between stamps. Keep going and try again.';

  @override
  String get alleycatStampTooFast => 'Implausible movement detected.';

  @override
  String get alleycatStampOutside => 'Keep getting closer to the station.';

  @override
  String get alleycatStampAccuracy => 'Imprecise GPS signal. Get closer.';

  @override
  String get alleycatStampError => 'Couldn\'t verify the stamp. Retrying…';

  @override
  String alleycatStats(int participants, int finished) {
    return '$participants participants · $finished finishers';
  }

  @override
  String get alleycatNoFinishers => 'No finishers in this rally yet.';

  @override
  String get alleycatPartida => 'START';

  @override
  String get alleycatStationsListTitle => 'Rally stations';

  @override
  String get alleycatLocationUnavailable =>
      'Couldn\'t get your position. Check your GPS and try again.';

  @override
  String get alleycatCannotLeave =>
      'You can\'t leave mid-rally: finish the route or wait for the event to close.';

  @override
  String get alleycatEventEnded =>
      'The rally has ended. Your ride no longer counts for the leaderboard, but you can save it.';

  @override
  String get alleycatSaveAndExit => 'Save ride and exit';
}
