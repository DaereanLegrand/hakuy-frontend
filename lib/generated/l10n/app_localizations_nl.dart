// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Brand je spoor.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Je route wordt opgenomen...';

  @override
  String get welcomeBack => 'Welkom terug.';

  @override
  String get createAccount => 'Maak je account aan.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Ongeldig e-mailadres';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get passwordMinLength => 'Minimaal 6 tekens';

  @override
  String get confirmPasswordLabel => 'Herhaal wachtwoord';

  @override
  String get passwordsDoNotMatch => 'Wachtwoorden komen niet overeen';

  @override
  String get rateLimitError =>
      'Je hebt onlangs geprobeerd je aan te melden. Probeer het over een paar minuten opnieuw.';

  @override
  String get invalidCredentials => 'Ongeldige inloggegevens.';

  @override
  String get signIn => 'Inloggen';

  @override
  String get signUp => 'Registreren';

  @override
  String get toggleSignUp => 'Geen account? Registreer';

  @override
  String get toggleSignIn => 'Heb je al een account? Log in';

  @override
  String get orDivider => 'of';

  @override
  String get continueWithGoogle => 'Doorgaan met Google';

  @override
  String get continueWithApple => 'Doorgaan met Apple';

  @override
  String get verifyEmailTitle => 'Verifieer je e-mail';

  @override
  String get otpSentMessage => 'We hebben een 6-cijferige code gestuurd naar';

  @override
  String get otpExpiresIn => 'Code verloopt over 1 uur';

  @override
  String get verify => 'Verifiëren';

  @override
  String get resendCode => 'Code opnieuw versturen';

  @override
  String get backToLogin => 'Terug naar inloggen';

  @override
  String get otpRequired => 'Voer de 6-cijferige code in';

  @override
  String get otpIncorrect => 'Code is onjuist.';

  @override
  String get otpResent => 'Nieuwe code gestuurd naar je e-mail';

  @override
  String otpResendLimit(String cooldown) {
    return 'Verzendlimiet bereikt.\nWacht $cooldown en probeer het opnieuw.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Te veel pogingen. Probeer het over $time opnieuw.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count poging over';
  }

  @override
  String get onboardingStep1Title => 'Wat is je hoofdactiviteit?';

  @override
  String get onboardingStep1Desc =>
      'Je hoofdactiviteit helpt ons je ervaring te personaliseren.';

  @override
  String get activityCyclist => 'Wielrenner';

  @override
  String get activityRunner => 'Hardloper';

  @override
  String get activityBoth => 'Beide';

  @override
  String get onboardingStep2Title => 'Wat is je visuele stijl?';

  @override
  String get onboardingStep2Desc =>
      'Je kunt het altijd wijzigen in de instellingen.';

  @override
  String get themeAuto => 'Auto (dag/nacht)';

  @override
  String get themeLight => 'Klassiek (licht)';

  @override
  String get themeDark => 'Donker (Dracula)';

  @override
  String get onboardingStep3Title => 'Wil je dat je routes openbaar zijn?';

  @override
  String get onboardingStep3Desc =>
      'Je bent standaard onzichtbaar. Alleen jij ziet je sporen.';

  @override
  String get privacyOnlyMe => 'Alleen ik';

  @override
  String get privacyFriends => 'Vrienden';

  @override
  String get privacyPublicByDefault => 'Standaard openbaar';

  @override
  String get onboardingStep4Title => 'Hoeveel wil je je tijden vervagen?';

  @override
  String get onboardingStep4Desc =>
      'Bescherm je privacy door geschatte tijden te tonen.';

  @override
  String get obfuscation15min => '±15 minuten';

  @override
  String get obfuscation30min => '±30 minuten';

  @override
  String get obfuscation1hour => '±1 uur';

  @override
  String get next => 'Volgende';

  @override
  String get startPlaying => 'Start met spelen!';

  @override
  String get onboardingSaveError =>
      'Je profiel kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get sectionVisual => 'Visueel';

  @override
  String get themeSetting => 'Thema';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Altijd Klassiek';

  @override
  String get themeDarkShort => 'Altijd Donker';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get publicRoutesDefault => 'Standaard openbare routes';

  @override
  String get disabled => 'Uitgeschakeld';

  @override
  String get timeObfuscation => 'Tijden vervagen';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Privacyzones';

  @override
  String get manage => 'Beheren';

  @override
  String get sectionAccount => 'Account';

  @override
  String get team => 'Team';

  @override
  String get noTeam => 'Geen team';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get sectionLegal => 'Juridisch';

  @override
  String get termsOfUse => 'Gebruiksvoorwaarden';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get sectionDebug => 'Debug';

  @override
  String get debugLog => 'Debuglogboek';

  @override
  String get view => 'Bekijken';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Speler';

  @override
  String get activityBike => 'Wielrenner';

  @override
  String get activityRun => 'Hardloper';

  @override
  String get activityMulti => 'Multisport';

  @override
  String get statsKmPerMonth => 'km / maand';

  @override
  String get statsShards => 'Scherven';

  @override
  String get statsRides => 'Ritten';

  @override
  String get prismaCollection => 'Prismacollectie';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Nog geen prisma\'s';

  @override
  String get noPrismasHint => 'Voltooi ritten om ze te ontdekken op de kaart.';

  @override
  String get plannedRoutes => 'Geplande routes';

  @override
  String get noPlannedRoutes => 'Geen geplande routes';

  @override
  String get noPlannedRoutesHint =>
      'Plan je routes van tevoren\nom ze altijd bij de hand te hebben.';

  @override
  String get recentActivity => 'Recente activiteit';

  @override
  String get noRecentActivity => 'Geen recente activiteit';

  @override
  String get noRecentActivityHint => 'Je aanstaande ritten verschijnen hier.';

  @override
  String get editName => 'Naam bewerken';

  @override
  String get yourPlayerName => 'Je spelersnaam';

  @override
  String get cancel => 'Annuleren';

  @override
  String get save => 'Opslaan';

  @override
  String get imageReadError => 'De afbeelding kon niet worden gelezen.';

  @override
  String avatarUploadError(String error) {
    return 'Fout bij het wijzigen van avatar: $error';
  }

  @override
  String get deleteRoute => 'Route verwijderen';

  @override
  String confirmDeleteRoute(String name) {
    return '\"$name\" verwijderen?';
  }

  @override
  String get routeDeleted => 'Route verwijderd';

  @override
  String get routeDeleteError => 'Fout bij het verwijderen van de route';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rang V';
  }

  @override
  String get newRoute => 'Nieuwe route';

  @override
  String get editRoute => 'Route bewerken';

  @override
  String get routeNeedsStartEnd =>
      'Je hebt minimaal een start- en eindpunt nodig';

  @override
  String get unnamedRoute => 'Naamloze route';

  @override
  String get routeSaved => 'Route opgeslagen';

  @override
  String get routeSaveError => 'Fout bij het opslaan van de route';

  @override
  String get saveRoute => 'Route opslaan';

  @override
  String get routeName => 'Routenaam';

  @override
  String get descriptionOptional => 'Beschrijving (optioneel)';

  @override
  String get tapMapToAddPoints => 'Tik op de kaart om punten toe te voegen';

  @override
  String get routeInstructions =>
      'Eerste tik = startpunt\nVolgende tikken = waypoints\nDruk op \"Einde\" voor het eindpunt';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get setEnd => 'Einde';

  @override
  String get endPoint => 'Eindpunt';

  @override
  String get editRouteTitle => 'Route bewerken';

  @override
  String get unnamedRide => 'Naamloze rit';

  @override
  String get statDistance => 'Afstand';

  @override
  String get statDuration => 'Duur';

  @override
  String get statAvgSpeed => 'Gem. snelheid';

  @override
  String get statMaxSpeed => 'Max. snelheid';

  @override
  String get statElevation => 'Hoogte';

  @override
  String get statBeastMode => 'Beast-modus';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get edit => 'Bewerken';

  @override
  String get delete => 'Verwijderen';

  @override
  String get confirmDeleteRide => 'Rit verwijderen?';

  @override
  String get deletePermanentWarning => 'Het wordt permanent verwijderd.';

  @override
  String get close => 'Sluiten';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get rideNotFound => 'Rit niet gevonden';

  @override
  String get editRideTitle => 'Rit bewerken';

  @override
  String get rideName => 'Naam';

  @override
  String get rideDescription => 'Beschrijving';

  @override
  String get altitude => 'HOOGTE';

  @override
  String get speedUnit => 'KM/U';

  @override
  String get distance => 'AFSTAND';

  @override
  String get slope => 'HELLING';

  @override
  String get intensity => 'INTENSITEIT';

  @override
  String get finishing => 'AFRONDEN...';

  @override
  String get finishRoute => 'RIT AFRONDEN';

  @override
  String get retryLabel => 'OPNIEUW';

  @override
  String get noRideToShow => 'Geen rit om te tonen';

  @override
  String get goBack => 'Ga terug';

  @override
  String get rideCompleted => 'RIT VOLTOOID!';

  @override
  String get rideNameOptional => 'Ritnaam (optioneel)';

  @override
  String get rideDescOptional => 'Beschrijving (optioneel)';

  @override
  String get photos => 'Foto\'s';

  @override
  String get add => 'Toevoegen';

  @override
  String get uploadingPhotos => 'Foto\'s worden geüpload...';

  @override
  String get publish => 'Publiceren';

  @override
  String get saveForMe => 'Voor mij opslaan';

  @override
  String get discard => 'Verwerpen';

  @override
  String get confirmDiscardRide => 'Rit verwerpen?';

  @override
  String get discardWarning =>
      'De rit wordt permanent verwijderd en kan niet worden hersteld.';

  @override
  String gpsError(String error) {
    return 'GPS-fout: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Kan tracking niet starten: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Kan rit niet publiceren: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Kan rit niet opslaan: $error';
  }

  @override
  String get privacyZonesTitle => 'Privacyzones';

  @override
  String get locationRequired => 'Locatietoegang vereist';

  @override
  String get locationFetchError => 'Kan locatie niet ophalen';

  @override
  String get defaultZoneName => 'Mijn zone';

  @override
  String get newZoneTitle => 'Nieuwe privacyzone';

  @override
  String get zoneName => 'Naam';

  @override
  String get radiusMeters => 'Straal (meter)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Privacyzone gemaakt';

  @override
  String get zoneCreateError => 'Fout bij het maken van zone';

  @override
  String get noZones => 'Geen privacyzones';

  @override
  String get noZonesHint =>
      'Voeg zones toe rond je huis, werk\nof andere gevoelige plekken om\nje routes te verbergen op de openbare kaart.';

  @override
  String get addZone => 'Zone toevoegen';

  @override
  String get deleteZone => 'Zone verwijderen';

  @override
  String confirmDeleteZone(String name) {
    return '\"$name\" verwijderen?\nRoutesegmenten in deze zone worden weer zichtbaar op de openbare kaart.';
  }

  @override
  String get zoneDeleted => 'Zone verwijderd';

  @override
  String get zoneDeleteError => 'Fout bij het verwijderen van zone';

  @override
  String get noLogs => 'Nog geen logboek.';

  @override
  String get logCopied => 'Logboek gekopieerd naar klembord';

  @override
  String logExportError(String error) {
    return 'Exportfout: $error';
  }

  @override
  String get clearLog => 'Logboek wissen';

  @override
  String get confirmClearLog => 'Alle debughistorie verwijderen?';

  @override
  String get logCleared => 'Logboek gewist.';

  @override
  String logClearError(String error) {
    return 'Wis fout: $error';
  }

  @override
  String get debugLogTitle => 'Debuglogboek';

  @override
  String get exportLog => 'Exporteren';

  @override
  String get clear => 'Wissen';

  @override
  String get eulaTitle => 'Gebruiksvoorwaarden';

  @override
  String get eulaLoadError => 'Kon de gebruiksvoorwaarden niet laden.';

  @override
  String get privacyPolicyTitle => 'Privacybeleid';

  @override
  String get privacyPolicyLoadError => 'Kon het privacybeleid niet laden.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Community-activiteit';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Vrienden';

  @override
  String get tabGroups => 'Teams';

  @override
  String get noActivity => 'Nog geen activiteit';

  @override
  String feedError(String error) {
    return 'Fout: $error';
  }

  @override
  String get anonymous => 'Anoniem';

  @override
  String timeAgoDays(String d) {
    return '${d}d geleden';
  }

  @override
  String timeAgoHours(String h) {
    return '${h}u geleden';
  }

  @override
  String timeAgoMinutes(String m) {
    return '${m}m geleden';
  }

  @override
  String get timeAgoNow => 'Zojuist';

  @override
  String get search => 'Zoeken';

  @override
  String get requests => 'Verzoeken';

  @override
  String get blocked => 'Geblokkeerd';

  @override
  String get noFriends => 'Nog geen vrienden';

  @override
  String get noFriendsHint => 'Zoek op gebruikersnaam en stuur een verzoek';

  @override
  String get user => 'Gebruiker';

  @override
  String get removeFriend => 'Vriend verwijderen';

  @override
  String get noGroups => 'Je zit nog in geen team.';

  @override
  String get noGroupsHint =>
      'Maak een team aan of sluit je aan en speel samen.';

  @override
  String get createTeam => 'Team aanmaken';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Lid';

  @override
  String get searchFriends => 'Vrienden zoeken';

  @override
  String get searchHint => 'Voer gebruikersnaam in...';

  @override
  String get noUsersFound => 'Geen gebruikers gevonden';

  @override
  String get addFriend => 'Toevoegen';

  @override
  String get pendingStatus => 'In afwachting';

  @override
  String get friendsStatus => 'Vrienden';

  @override
  String get blockedStatus => 'Geblokkeerd';

  @override
  String get inviteMembers => 'Leden uitnodigen';

  @override
  String inviteButton(String count) {
    return 'Uitnodigen ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count leden uitgenodigd';
  }

  @override
  String inviteFailure(String count) {
    return '$count uitnodigingen konden niet worden verzonden';
  }

  @override
  String get requestsTitle => 'Verzoeken';

  @override
  String get tabReceived => 'Ontvangen';

  @override
  String get tabSent => 'Verzonden';

  @override
  String get tabInvitations => 'Uitnodigingen';

  @override
  String get noPendingRequests => 'Geen openstaande verzoeken';

  @override
  String get noSentRequests => 'Geen verzonden verzoeken';

  @override
  String get noInvitations => 'Geen uitnodigingen';

  @override
  String get pendingDot => 'Bezig...';

  @override
  String get blockedUsersTitle => 'Geblokkeerde gebruikers';

  @override
  String get noBlockedUsers => 'Geen geblokkeerde gebruikers';

  @override
  String get unblock => 'Deblokkeren';

  @override
  String get alreadyFriends => 'Al vrienden';

  @override
  String get blockUser => 'Blokkeren';

  @override
  String get addFriendLabel => 'Vriend toevoegen';

  @override
  String get userNotFound => 'Gebruiker niet gevonden';

  @override
  String get confirmLeaveTeam => 'Team verlaten?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Weet je zeker dat je het team $name wilt verlaten?';
  }

  @override
  String get leaveTeam => 'Team verlaten';

  @override
  String get leave => 'Verlaten';

  @override
  String get invitedStatus => 'Uitgenodigd';

  @override
  String get kickMember => 'Verwijderen';

  @override
  String get demoteToMember => 'Degraderen tot lid';

  @override
  String get promoteToCoAdmin => 'Bevorderen tot co-admin';

  @override
  String get transferAdmin => 'Admin overdragen';

  @override
  String get teamName => 'Teamnaam';

  @override
  String get leaderboardTitle => 'Klassement';

  @override
  String get categorySpeed => 'Snelheid';

  @override
  String get categoryDistance => 'Afstand';

  @override
  String get categoryScore => 'Score';

  @override
  String get noRankings => 'Nog geen ranglijst deze maand';

  @override
  String leaderboardError(String error) {
    return 'Fout: $error';
  }

  @override
  String get unitSpeed => 'km/u';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'ptn';

  @override
  String get monthJanuary => 'Januari';

  @override
  String get monthFebruary => 'Februari';

  @override
  String get monthMarch => 'Maart';

  @override
  String get monthApril => 'April';

  @override
  String get monthMay => 'Mei';

  @override
  String get monthJune => 'Juni';

  @override
  String get monthJuly => 'Juli';

  @override
  String get monthAugust => 'Augustus';

  @override
  String get monthSeptember => 'September';

  @override
  String get monthOctober => 'Oktober';

  @override
  String get monthNovember => 'November';

  @override
  String get monthDecember => 'December';

  @override
  String get seedErrorTitle => 'Fout';

  @override
  String get seedErrorMessage =>
      'Scherven konden niet worden geladen. Interne fout.';

  @override
  String get understood => 'Begrepen';

  @override
  String get recoveryPaused => 'Rit gepauzeerd';

  @override
  String get recoveryInProgress => 'Rit bezig';

  @override
  String get recoveryPausedMsg =>
      'Je hebt een gepauzeerde rit. Wil je doorgaan?';

  @override
  String get recoveryInProgressMsg =>
      'Je hebt een onvoltooide rit. Wil je doorgaan?';

  @override
  String get continueAction => 'Doorgaan';

  @override
  String get locationRequiredTitle => 'Locatietoegang vereist';

  @override
  String get locationRequiredMsg =>
      'Om routes op te nemen hebben we toegang tot je locatie nodig. Ga naar Instellingen om dit in te schakelen.';

  @override
  String get openSettings => 'Open Instellingen';

  @override
  String get backgroundLocationTitle => 'Achtergrondlocatie';

  @override
  String get backgroundLocationMsg =>
      'Om routes op te nemen terwijl de app op de achtergrond draait, hebben we altijd toegang tot je locatie nodig. Ga naar Instellingen om dit te wijzigen.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Goud';

  @override
  String get prismaSilver => 'Zilver';

  @override
  String get prismaBronze => 'Brons';

  @override
  String get prismaCollected => 'Al verzameld';

  @override
  String get prismaAvailable => 'Beschikbaar om te verzamelen';

  @override
  String get distanceLabel => 'Afstand:';

  @override
  String get availableIn => 'Beschikbaar over:';

  @override
  String get pitStopCompetitive => 'Competitieve Pit Stop';

  @override
  String get pitStopCasual => 'Casual Pit Stop';

  @override
  String get challengeLabel => 'Uitdaging:';

  @override
  String radiusLabel(String radius) {
    return 'Straal: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Kort';

  @override
  String get rideTitleMedium => 'Rit';

  @override
  String get rideTitleLong => 'Episch';

  @override
  String get timeMidnight => 'om middernacht';

  @override
  String get timeEarlyMorning => 'in de vroege ochtend';

  @override
  String get timeMorning => '\'s ochtends';

  @override
  String get timeNoon => '\'s middags';

  @override
  String get timeAfternoon => '\'s middags';

  @override
  String get timeEvening => 'in de schemering';

  @override
  String get timeNight => '\'s nachts';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase in $place';
  }

  @override
  String get placeEarth => 'de wereld';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get forgotPasswordTitle => 'Wachtwoord resetten';

  @override
  String get forgotPasswordMessage =>
      'Voer je e-mail in en we sturen je een link om je wachtwoord te resetten.';

  @override
  String get sendResetLink => 'Link versturen';

  @override
  String get resetLinkSent =>
      'We hebben een herstellink naar je e-mail gestuurd.';

  @override
  String get resetPasswordTitle => 'Nieuw wachtwoord';

  @override
  String get newPasswordLabel => 'Nieuw wachtwoord';

  @override
  String get confirmNewPasswordLabel => 'Herhaal nieuw wachtwoord';

  @override
  String get passwordUpdated => 'Wachtwoord succesvol bijgewerkt.';

  @override
  String get updatePassword => 'Wachtwoord bijwerken';

  @override
  String get passwordResetSuccess => 'Je wachtwoord is bijgewerkt.';

  @override
  String routeDistance(String distance) {
    return 'Afstand: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Geschatte tijd: $time';
  }

  @override
  String get speedLabel => 'Snelheid';

  @override
  String get unitKmh => 'km/u';

  @override
  String feedCompletedRoute(String distance) {
    return 'heeft $distance km rit voltooid';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'heeft een $rarity Prisma gevonden';
  }

  @override
  String memberCount(String count) {
    return '$count leden';
  }

  @override
  String get saving => 'Opslaan...';

  @override
  String get errorSavingRide => 'Fout bij opslaan van rit';

  @override
  String get ridePublished => 'Rit gepubliceerd';

  @override
  String get rideSavedPrivate => 'Rit opgeslagen als privé';

  @override
  String errorReadingLog(String error) {
    return 'Fout bij lezen van logboek: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Server niet beschikbaar.\nProbeer het later opnieuw.';

  @override
  String get friendRequestMutualTitle => 'Vriendschapsverzoek gematcht!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name heeft je al een vriendschapsverzoek gestuurd. Jullie zijn nu vrienden!';
  }

  @override
  String get friendRequestSent => 'Vriendschapsverzoek verzonden!';

  @override
  String get friendRequestError => 'Kon vriendschapsverzoek niet verzenden';

  @override
  String get mutualRequestAccept => 'Accepteren';

  @override
  String get dataNotLoaded =>
      'Sommige gegevens konden niet worden geladen vanwege een serverfout.';

  @override
  String get friendRequestsNotLoaded =>
      'Sommige vriendschapsverzoeken konden niet worden geladen vanwege een serverfout.';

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
  String get feedPrivateRoute =>
      'Route verborgen — alleen zichtbaar voor de auteur';

  @override
  String get profileVisibility => 'Profielzichtbaarheid';

  @override
  String get handleLabel => 'Gebruikersnaam';

  @override
  String get trailStyleSetting => 'Spoor';

  @override
  String get trailStyleFire => 'Sintel';

  @override
  String get trailStyleSaber => 'Sabel';

  @override
  String get trailStylePulse => 'Puls';

  @override
  String get tailPackLocked =>
      'Koop het cosmetische pakket om dit spoor te ontgrendelen';

  @override
  String get tailPackUnlock => 'Sporenpakket ontgrendelen';

  @override
  String get tailPackOwned => 'Sporenpakket gekocht';

  @override
  String get restorePurchases => 'Aankopen herstellen';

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
