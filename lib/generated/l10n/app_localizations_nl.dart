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
}
