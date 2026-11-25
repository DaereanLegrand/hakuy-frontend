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
  String get alleycatJoinPrimary => 'Registrarme';

  @override
  String get alleycatJoinSecondary => '(estoy en la salida)';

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
  String get alleycatInicioMeta => 'Inicio / Meta';

  @override
  String get alleycatInicio => 'Inicio';

  @override
  String get alleycatMeta => 'Meta';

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
  String get alleycatAbandonTitle => '¡AVISO!';

  @override
  String get alleycatAbandonMessage =>
      'Esto cuenta como abandonar el AlleyCat. Ve a tu ritmo, tranquilo.';

  @override
  String get alleycatAbandonConfirm => '¿Continuar igual?';

  @override
  String get alleycatAbandonStay => 'Quedarme';

  @override
  String get alleycatAbandonButton => 'ABANDONAR';

  @override
  String get alleycatAbandoned => 'ABANDONASTE';

  @override
  String get alleycatAbandonFailed =>
      'No se pudo abandonar la carrera. Inténtalo de nuevo.';

  @override
  String get alleycatFinishedTitle => '¡Felicidades por terminar!';

  @override
  String get alleycatFinishedMessage => 'Gracias por participar.';

  @override
  String get alleycatJoinConditionsTitle => 'Condiciones de participación';

  @override
  String get alleycatJoinConditionsMessage =>
      'Tu recorrido será público por defecto. Si abandonas a mitad de carrera, el recorrido se elimina y quedarás marcado como ABANDON. Las estaciones que ya visitaste se conservan. Las ubicaciones de los puntos de control se validan en el servidor para evitar trampas; por eso la participación no está cifrada de extremo a extremo.';

  @override
  String get alleycatJoinConditionsConfirm => 'Registrarme';

  @override
  String get alleycatFinishRouteTitle => 'Estás en un AlleyCat';

  @override
  String get alleycatFinishRouteMessage =>
      'Finalizar la ruta aquí abandona la carrera: el recorrido se elimina y quedarás como ABANDON. Las estaciones visitadas se conservan.';

  @override
  String get alleycatRideActiveTitle => 'Ruta en curso';

  @override
  String get alleycatRideActiveMessage =>
      'Tienes una ruta en curso. Finalízala, descártala o cancélala antes de entrar a un AlleyCat.';

  @override
  String get alleycatAdminStatusAbandoned => 'ABANDON';

  @override
  String get alleycatAdminTitle => 'AlleyCat · Admin';

  @override
  String get alleycatAdminCreateEvent => 'Crear evento';

  @override
  String alleycatAdminEventsLoadError(String error) {
    return 'Error al cargar los eventos.\n$error';
  }

  @override
  String get alleycatAdminNoEvents => 'Aún no hay eventos.';

  @override
  String get alleycatAdminQrActive => 'QR activo';

  @override
  String get alleycatAdminStatusLive => 'EN VIVO';

  @override
  String get alleycatAdminStatusFinished => 'Finalizado';

  @override
  String get alleycatAdminStatusCancelled => 'Cancelado';

  @override
  String get alleycatAdminStatusDraft => 'Borrador';

  @override
  String get alleycatAdminNameRequired => 'El nombre es obligatorio.';

  @override
  String get alleycatAdminNameTooLong => 'El nombre supera los 80 caracteres.';

  @override
  String get alleycatAdminDescriptionTooLong =>
      'La descripción supera los 250 caracteres.';

  @override
  String get alleycatAdminDatesRequired => 'Define la fecha de inicio y fin.';

  @override
  String get alleycatAdminEndAfterStart =>
      'El fin debe ser después del inicio.';

  @override
  String get alleycatAdminCreateFailed =>
      'No se pudo crear el evento. Revisa los datos.';

  @override
  String get alleycatAdminSaveFailed => 'No se pudo guardar el evento.';

  @override
  String get alleycatAdminPublishTitle => 'Publicar evento';

  @override
  String get alleycatAdminPublishMessage =>
      'El evento pasará a estado EN VIVO. El QR quedará bloqueado.';

  @override
  String get alleycatAdminPublish => 'Publicar';

  @override
  String get alleycatAdminDeleteCheckpointTitle => 'Eliminar estación';

  @override
  String alleycatAdminDeleteCheckpointMessage(String name) {
    return '¿Eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String get alleycatAdminDeleteCheckpointFailed =>
      'No se pudo eliminar la estación.';

  @override
  String get alleycatAdminRemoveStaffTitle => 'Quitar staff';

  @override
  String alleycatAdminRemoveStaffMessage(String name) {
    return '¿Quitar a $name del evento?';
  }

  @override
  String get alleycatAdminRemove => 'Quitar';

  @override
  String get alleycatAdminRemoveStaffFailed => 'No se pudo quitar al staff.';

  @override
  String alleycatEventLoadError(String error) {
    return 'Error al cargar el evento.\n$error';
  }

  @override
  String get alleycatEventNotFound => 'Evento no encontrado.';

  @override
  String get alleycatCameraRecenter => 'Centrar en mi ubicación';

  @override
  String get alleycatAdminNewEvent => 'Nuevo evento';

  @override
  String get alleycatAdminEditEvent => 'Editar evento';

  @override
  String get alleycatScanTitle => 'Escanear';

  @override
  String get alleycatAdminNameLabel => 'Nombre';

  @override
  String get alleycatAdminDescriptionLabel => 'Descripción (opcional)';

  @override
  String get alleycatAdminStartLabel => 'Inicio';

  @override
  String get alleycatAdminEndLabel => 'Fin';

  @override
  String get alleycatAdminQrStaffScanHint =>
      'Los corredores necesitan un escaneo de staff.';

  @override
  String get alleycatAdminQrLockedHint =>
      'Bloqueado: el evento ya no es borrador.';

  @override
  String get alleycatAdminQrLockedNote =>
      'El QR se define al crear el evento o mientras está en borrador.';

  @override
  String get alleycatAdminRouteType => 'Tipo de ruta';

  @override
  String get alleycatAdminRouteLoop => 'Circuito';

  @override
  String get alleycatAdminRoutePointToPoint => 'Punto a punto';

  @override
  String get alleycatAdminRouteHint =>
      'Circuito: la meta es la salida. Punto a punto: la meta es una estación distinta.';

  @override
  String get alleycatAdminRouteLockedHint =>
      'Bloqueado: el evento ya no es un borrador.';

  @override
  String get alleycatAdminSaveChanges => 'Guardar cambios';

  @override
  String get alleycatAdminSaveEventHint =>
      'Guarda el evento para poder agregar estaciones y staff.';

  @override
  String get alleycatAdminStationsSection => 'Estaciones';

  @override
  String alleycatCheckpointsLoadError(String error) {
    return 'Error al cargar estaciones.\n$error';
  }

  @override
  String get alleycatAdminNoStations => 'Sin estaciones todavía.';

  @override
  String get alleycatAdminStaffSection => 'Staff';

  @override
  String alleycatAdminStaffLoadError(String error) {
    return 'Error al cargar staff: $error';
  }

  @override
  String get alleycatAdminNoStaff => 'Sin staff asignado.';

  @override
  String get alleycatAdminAdd => 'Agregar';

  @override
  String get alleycatAdminNoDate => 'Sin definir';

  @override
  String alleycatAdminCheckpointMeta(int radius, int order, String qr) {
    return 'Radio $radius m · orden $order · $qr';
  }

  @override
  String get alleycatQrInheritInline => 'QR hereda';

  @override
  String get alleycatQrRequireInline => 'requiere QR';

  @override
  String get alleycatQrDisableInline => 'sin QR';

  @override
  String get alleycatAdminScopeAll => 'Toda la prueba';

  @override
  String get alleycatAdminScopeStation => 'Estación';

  @override
  String alleycatAdminScopeStationNamed(String name) {
    return 'Estación: $name';
  }

  @override
  String get alleycatAdminEventPublished => 'Evento publicado.';

  @override
  String get alleycatAdminPublishFailed => 'No se pudo publicar el evento.';

  @override
  String get alleycatAdminEditStation => 'Editar estación';

  @override
  String get alleycatAdminNewStation => 'Nueva estación';

  @override
  String get alleycatAdminStationLocationRequired =>
      'Elige una ubicación para la estación.';

  @override
  String get alleycatAdminStationOrderInvalid => 'El orden debe ser un número.';

  @override
  String get alleycatAdminStationSaveFailed =>
      'No se pudo guardar la estación. Revisa los datos.';

  @override
  String alleycatAdminRadiusLabel(int meters) {
    return 'Radio: $meters m';
  }

  @override
  String get alleycatAdminOrderLabel => 'Orden';

  @override
  String get alleycatAdminIsStart => 'Es la salida / meta';

  @override
  String get alleycatAdminIsFinish => 'Es la meta';

  @override
  String get alleycatAdminQrOnStation => 'QR en esta estación';

  @override
  String get alleycatAdminSaveStation => 'Guardar estación';

  @override
  String get alleycatAdminNoLocation => 'Sin ubicación';

  @override
  String get alleycatQrInheritShort => 'Hereda';

  @override
  String get alleycatQrRequired => 'Requiere QR';

  @override
  String get alleycatQrDisabled => 'Sin QR';

  @override
  String get alleycatQrInherited => 'QR heredado';

  @override
  String get alleycatAdminPickLocation => 'Elegir ubicación';

  @override
  String get alleycatAdminLinkTab => 'Enlace';

  @override
  String get alleycatAdminCoordsTab => 'lat,lng';

  @override
  String get alleycatAdminMapTab => 'Mapa';

  @override
  String get alleycatAdminLinkHint =>
      'Pega un enlace de Google Maps o unas coordenadas.';

  @override
  String get alleycatAdminCoordsHint =>
      'Escribe las coordenadas separadas por coma.';

  @override
  String get alleycatAdminPastePrompt => 'Pega un enlace o unas coordenadas.';

  @override
  String get alleycatAdminResolveFailed =>
      'No se pudieron leer las coordenadas.';

  @override
  String get alleycatAdminLocationDenied => 'Permiso de ubicación denegado.';

  @override
  String get alleycatAdminLocationUnavailable =>
      'No se pudo obtener tu ubicación.';

  @override
  String alleycatAdminCoordinates(String coords) {
    return 'Coordenadas: $coords';
  }

  @override
  String get alleycatAdminResolve => 'Resolver';

  @override
  String get alleycatAdminUse => 'Usar';

  @override
  String get alleycatAdminMapHint => 'Centra el mapa bajo la cruz y confirma.';

  @override
  String get alleycatAdminUseThisLocation => 'Usar esta ubicación';

  @override
  String get alleycatAdminAssignStaffFailed => 'No se pudo asignar al staff.';

  @override
  String alleycatAdminScopeDialogTitle(String username) {
    return 'Alcance para $username';
  }

  @override
  String get alleycatAdminScopeOneStation => 'Una estación';

  @override
  String get alleycatAdminAssign => 'Asignar';

  @override
  String get alleycatAdminAddStaff => 'Agregar staff';

  @override
  String get alleycatAdminSearchUserHint => 'Buscar por usuario…';

  @override
  String get alleycatAdminSearchUserPrompt =>
      'Busca un usuario para asignarlo al evento.';

  @override
  String get alleycatScanCameraRationale =>
      'Necesitamos acceso a la cámara para escanear el código QR del corredor.';

  @override
  String get alleycatScanCameraSettingsTitle => 'Permiso de cámara';

  @override
  String get alleycatScanCameraSettingsBody =>
      'La cámara está bloqueada. Ábrela en Ajustes para escanear códigos QR.';

  @override
  String get alleycatScanCameraSettingsAction => 'Abrir Ajustes';

  @override
  String get alleycatScanLocationError =>
      'No se pudo obtener tu ubicación. Intenta de nuevo.';

  @override
  String get alleycatScanNetworkError => 'Error de conexión. Intenta de nuevo.';

  @override
  String get alleycatScanCameraUnavailable => 'Cámara no disponible';

  @override
  String get alleycatScanCameraDenied => 'Permiso de cámara denegado';

  @override
  String get alleycatScanTorchOn => 'Encender linterna';

  @override
  String get alleycatScanTorchOff => 'Apagar linterna';

  @override
  String get alleycatScanPrompt => 'Escanea el código QR';

  @override
  String get alleycatScanHint =>
      'Apunta al código QR de la llegada del corredor.';

  @override
  String get alleycatScanProcessing => 'Procesando…';

  @override
  String get alleycatCheckInConfirmed => 'Check-in confirmado';

  @override
  String get alleycatScanAlreadyConfirmed => 'Ya estaba confirmado';

  @override
  String get alleycatScanNotArrived =>
      'El corredor no ha llegado a esta estación';

  @override
  String get alleycatScanInvalidCode => 'Código inválido';

  @override
  String get alleycatScanNotStaff => 'No eres staff de este evento';

  @override
  String get alleycatScanOwnRun => 'No puedes escanear tu propio QR';

  @override
  String get alleycatScanEventClosed => 'El evento está cerrado';

  @override
  String get alleycatScanNotInWindow => 'El código está fuera de ventana';

  @override
  String get alleycatStaffNotStaff => 'No eres staff de este evento.';

  @override
  String get alleycatStaffQrDisabledTitle => 'Este evento no usa QR';

  @override
  String get alleycatStaffQrDisabledBody =>
      'Las estaciones se confirman por GPS, no hace falta escanear.';

  @override
  String get alleycatScanNoCheckpoints => 'No hay estaciones para escanear.';

  @override
  String alleycatCheckpointMeta(int radius, String qr) {
    return 'Radio $radius m · $qr';
  }

  @override
  String get alleycatQrMustArrive => 'Debes llegar primero';

  @override
  String alleycatQrApproach(String checkpoint) {
    return 'Acércate a $checkpoint para generar tu código de check-in.';
  }

  @override
  String get alleycatQrEventClosedCaption =>
      'Ya no se pueden confirmar estaciones.';

  @override
  String get alleycatQrDisabledTitle => 'Check-in QR desactivado';

  @override
  String get alleycatQrDisabledCaption =>
      'Esta estación no requiere escaneo QR.';

  @override
  String get alleycatQrShowStaff =>
      'Muestra este código al staff para confirmar tu llegada.';

  @override
  String get alleycatQrCheckIn => 'Check-in';

  @override
  String get alleycatQrRegisterCheckIn => 'Registrarme y Check-in';

  @override
  String get alleycatQrAbandonedTitle => 'Abandonado';

  @override
  String get alleycatQrAbandonedCaption =>
      'Abandonaste el rally. Ya no se puede mostrar el código.';

  @override
  String get alleycatQrOutsideRadiusTitle => 'Acércate a la estación';

  @override
  String get alleycatQrOutsideRadiusCaption =>
      'Vuelve al punto para mostrar tu código.';

  @override
  String get alleycatQrAccuracyLowTitle => 'Señal GPS débil';

  @override
  String get alleycatQrAccuracyLowCaption =>
      'Espera una mejor señal para mostrar el código.';

  @override
  String get alleycatQrFinishShort => 'QR meta';

  @override
  String get alleycatQrFinish => 'Mostrar QR de meta';

  @override
  String get alleycatQrPending => 'Check-in QR pendiente';

  @override
  String alleycatQrArrivalWithTime(String time) {
    return 'Llegada $time · Check-in QR';
  }

  @override
  String get alleycatAdminEntry => 'Admin';

  @override
  String get alleycatStaffEntry => 'Staff';

  @override
  String get alleycatStaffEvents => 'Eventos de staff';

  @override
  String get alleycatEventFallback => 'Evento';

  @override
  String get alleycatAdminThisUser => 'este usuario';

  @override
  String get alleycatAdminEventDetailTitle => 'Detalle del evento';

  @override
  String get alleycatAdminRegisteredSection => 'Inscritos';

  @override
  String get alleycatAdminNoRegistered => 'Sin inscritos todavía.';

  @override
  String get alleycatAdminInProgress => 'En progreso';

  @override
  String get alleycatAdminQrInactive => 'QR inactivo';

  @override
  String get alleycatAdminSaveDraftTitle => 'Guardar como borrador';

  @override
  String get alleycatAdminSaveDraftMessage =>
      'Tienes cambios sin guardar. ¿Quieres guardar el evento como borrador antes de salir?';

  @override
  String get alleycatAdminSaveDraftConfirm => 'Guardar como borrador';

  @override
  String get alleycatAdminSaveDraftDiscard => 'Descartar';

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
}
