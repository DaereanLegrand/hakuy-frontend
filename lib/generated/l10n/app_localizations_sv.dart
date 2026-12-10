// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Bränn ditt spår.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Spelar in din rutt...';

  @override
  String get welcomeBack => 'Välkommen tillbaka.';

  @override
  String get createAccount => 'Skapa ditt konto.';

  @override
  String get emailLabel => 'E-post';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Ogiltig e-post';

  @override
  String get passwordLabel => 'Lösenord';

  @override
  String get passwordMinLength => 'Minst 6 tecken';

  @override
  String get confirmPasswordLabel => 'Upprepa lösenord';

  @override
  String get passwordsDoNotMatch => 'Lösenorden matchar inte';

  @override
  String get rateLimitError =>
      'Du försökte registrera dig nyss. Försök igen om ett par minuter.';

  @override
  String get invalidCredentials => 'Ogiltiga inloggningsuppgifter.';

  @override
  String get signIn => 'Logga in';

  @override
  String get signUp => 'Registrera dig';

  @override
  String get toggleSignUp => 'Inget konto? Registrera dig';

  @override
  String get toggleSignIn => 'Har du redan ett konto? Logga in';

  @override
  String get orDivider => 'eller';

  @override
  String get continueWithGoogle => 'Fortsätt med Google';

  @override
  String get continueWithApple => 'Fortsätt med Apple';

  @override
  String get verifyEmailTitle => 'Verifiera din e-post';

  @override
  String get otpSentMessage => 'Vi skickade en 6-siffrig kod till';

  @override
  String get otpExpiresIn => 'Koden upphör om 1 timme';

  @override
  String get verify => 'Verifiera';

  @override
  String get resendCode => 'Skicka koden igen';

  @override
  String get backToLogin => 'Tillbaka till inloggning';

  @override
  String get otpRequired => 'Ange den 6-siffriga koden';

  @override
  String get otpIncorrect => 'Fel kod.';

  @override
  String get otpResent => 'Ny kod skickad till din e-post';

  @override
  String otpResendLimit(String cooldown) {
    return 'Gränsen för återsändning är nådd.\nVänta $cooldown och försök igen.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'För många försök. Försök igen om $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count försök kvar';
  }

  @override
  String get onboardingStep1Title => 'Vad är din huvudaktivitet?';

  @override
  String get onboardingStep1Desc =>
      'Din huvudaktivitet hjälper oss att anpassa din upplevelse.';

  @override
  String get activityCyclist => 'Cyklist';

  @override
  String get activityRunner => 'Löpare';

  @override
  String get activityBoth => 'Båda';

  @override
  String get onboardingStep2Title => 'Vad är din visuella stil?';

  @override
  String get onboardingStep2Desc =>
      'Du kan ändra det när som helst i inställningarna.';

  @override
  String get themeAuto => 'Auto (dag/natt)';

  @override
  String get themeLight => 'Klassisk (ljus)';

  @override
  String get themeDark => 'Mörk (Dracula)';

  @override
  String get onboardingStep3Title =>
      'Vill du att dina rutter ska vara offentliga?';

  @override
  String get onboardingStep3Desc =>
      'Du är osynlig som standard. Bara du ser dina spår.';

  @override
  String get privacyOnlyMe => 'Endast jag';

  @override
  String get privacyFriends => 'Vänner';

  @override
  String get privacyPublicByDefault => 'Offentlig som standard';

  @override
  String get onboardingStep4Title => 'Hur mycket vill du sudda dina tider?';

  @override
  String get onboardingStep4Desc =>
      'Skydda din integritet genom att visa ungefärliga tider.';

  @override
  String get obfuscation15min => '±15 minuter';

  @override
  String get obfuscation30min => '±30 minuter';

  @override
  String get obfuscation1hour => '±1 timme';

  @override
  String get next => 'Nästa';

  @override
  String get startPlaying => 'Börja spela!';

  @override
  String get onboardingSaveError => 'Kunde inte spara profilen. Försök igen.';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get sectionVisual => 'Visuellt';

  @override
  String get themeSetting => 'Tema';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Alltid Klassisk';

  @override
  String get themeDarkShort => 'Alltid Mörk';

  @override
  String get sectionPrivacy => 'Integritet';

  @override
  String get publicRoutesDefault => 'Offentliga rutter som standard';

  @override
  String get disabled => 'Inaktiverad';

  @override
  String get timeObfuscation => 'Sudda tider';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Integritetszoner';

  @override
  String get manage => 'Hantera';

  @override
  String get sectionAccount => 'Konto';

  @override
  String get team => 'Lag';

  @override
  String get noTeam => 'Inget lag';

  @override
  String get signOut => 'Logga ut';

  @override
  String get sectionLegal => 'Juridiskt';

  @override
  String get termsOfUse => 'Användarvillkor';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get sectionDebug => 'Felsökning';

  @override
  String get debugLog => 'Felsökningslogg';

  @override
  String get view => 'Visa';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Spelare';

  @override
  String get activityBike => 'Cyklist';

  @override
  String get activityRun => 'Löpare';

  @override
  String get activityMulti => 'Multisport';

  @override
  String get statsKmPerMonth => 'km / månad';

  @override
  String get statsShards => 'Skärvor';

  @override
  String get statsRides => 'Turer';

  @override
  String get prismaCollection => 'Prisma-samling';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Inga prismas än';

  @override
  String get noPrismasHint => 'Genomför turer för att upptäcka dem på kartan.';

  @override
  String get plannedRoutes => 'Planerade rutter';

  @override
  String get noPlannedRoutes => 'Inga planerade rutter';

  @override
  String get noPlannedRoutesHint =>
      'Planera dina rutter i förväg\nså att du alltid har dem redo.';

  @override
  String get recentActivity => 'Senaste aktivitet';

  @override
  String get noRecentActivity => 'Ingen senaste aktivitet';

  @override
  String get noRecentActivityHint => 'Dina kommande turer dyker upp här.';

  @override
  String get editName => 'Redigera namn';

  @override
  String get yourPlayerName => 'Ditt spelarnamn';

  @override
  String get cancel => 'Avbryt';

  @override
  String get save => 'Spara';

  @override
  String get imageReadError => 'Kunde inte läsa bilden.';

  @override
  String avatarUploadError(String error) {
    return 'Fel vid byte av avatar: $error';
  }

  @override
  String get deleteRoute => 'Ta bort rutt';

  @override
  String confirmDeleteRoute(String name) {
    return 'Ta bort \"$name\"?';
  }

  @override
  String get routeDeleted => 'Rutten borttagen';

  @override
  String get routeDeleteError => 'Fel vid borttagning av rutt';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rank V';
  }

  @override
  String get newRoute => 'Ny rutt';

  @override
  String get editRoute => 'Redigera rutt';

  @override
  String get routeNeedsStartEnd => 'Du behöver minst en start- och slutpunkt';

  @override
  String get unnamedRoute => 'Namnlös rutt';

  @override
  String get routeSaved => 'Rutten sparad';

  @override
  String get routeSaveError => 'Fel vid sparande av rutt';

  @override
  String get saveRoute => 'Spara rutt';

  @override
  String get routeName => 'Ruttens namn';

  @override
  String get descriptionOptional => 'Beskrivning (valfritt)';

  @override
  String get tapMapToAddPoints => 'Tryck på kartan för att lägga till punkter';

  @override
  String get routeInstructions =>
      'Första tryck = startpunkt\nNästa tryck = waypoints\nTryck \"Sätt slut\" för slutpunkten';

  @override
  String get undo => 'Ångra';

  @override
  String get setEnd => 'Sätt slut';

  @override
  String get endPoint => 'Slut';

  @override
  String get editRouteTitle => 'Redigera rutt';

  @override
  String get unnamedRide => 'Namnlös tur';

  @override
  String get statDistance => 'Sträcka';

  @override
  String get statDuration => 'Tid';

  @override
  String get statAvgSpeed => 'Snitthast';

  @override
  String get statMaxSpeed => 'Max hast';

  @override
  String get statElevation => 'Höjd';

  @override
  String get statBeastMode => 'Odjursläge';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get edit => 'Redigera';

  @override
  String get delete => 'Ta bort';

  @override
  String get confirmDeleteRide => 'Ta bort tur?';

  @override
  String get deletePermanentWarning => 'Den kommer att tas bort permanent.';

  @override
  String get close => 'Stäng';

  @override
  String get retry => 'Försök igen';

  @override
  String get rideNotFound => 'Turen hittades inte';

  @override
  String get editRideTitle => 'Redigera tur';

  @override
  String get rideName => 'Namn';

  @override
  String get rideDescription => 'Beskrivning';

  @override
  String get altitude => 'HÖJD';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'STRÄCKA';

  @override
  String get slope => 'LUTNING';

  @override
  String get intensity => 'INTENSITET';

  @override
  String get finishing => 'SLUTFÖR...';

  @override
  String get finishRoute => 'SLUTFÖR TUR';

  @override
  String get retryLabel => 'FÖRSÖK IGEN';

  @override
  String get noRideToShow => 'Ingen tur att visa';

  @override
  String get goBack => 'Gå tillbaka';

  @override
  String get rideCompleted => 'TUR SLUTFÖRD!';

  @override
  String get rideNameOptional => 'Turens namn (valfritt)';

  @override
  String get rideDescOptional => 'Beskrivning (valfritt)';

  @override
  String get photos => 'Foton';

  @override
  String get add => 'Lägg till';

  @override
  String get uploadingPhotos => 'Laddar upp foton...';

  @override
  String get publish => 'Publicera';

  @override
  String get saveForMe => 'Spara för mig';

  @override
  String get discard => 'Släng';

  @override
  String get confirmDiscardRide => 'Släng turen?';

  @override
  String get discardWarning =>
      'Turen kommer att tas bort permanent och kan inte återställas.';

  @override
  String gpsError(String error) {
    return 'GPS-fel: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Kunde inte starta spårning: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Kunde inte publicera turen: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Kunde inte spara turen: $error';
  }

  @override
  String get privacyZonesTitle => 'Integritetszoner';

  @override
  String get locationRequired => 'Platsåtkomst krävs';

  @override
  String get locationFetchError => 'Kunde inte hämta plats';

  @override
  String get defaultZoneName => 'Min zon';

  @override
  String get newZoneTitle => 'Ny integritetszon';

  @override
  String get zoneName => 'Namn';

  @override
  String get radiusMeters => 'Radie (meter)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Integritetszon skapad';

  @override
  String get zoneCreateError => 'Fel vid skapande av zon';

  @override
  String get noZones => 'Inga integritetszoner';

  @override
  String get noZonesHint =>
      'Lägg till zoner runt hem, jobb\neller andra känsliga platser för att\ndölja dina rutter från den offentliga kartan.';

  @override
  String get addZone => 'Lägg till zon';

  @override
  String get deleteZone => 'Ta bort zon';

  @override
  String confirmDeleteZone(String name) {
    return 'Ta bort \"$name\"?\nRuttsegment i denna zon kommer att bli synliga på den offentliga kartan igen.';
  }

  @override
  String get zoneDeleted => 'Zon borttagen';

  @override
  String get zoneDeleteError => 'Fel vid borttagning av zon';

  @override
  String get noLogs => 'Inga loggar än.';

  @override
  String get logCopied => 'Logg kopierad till urklipp';

  @override
  String logExportError(String error) {
    return 'Exportfel: $error';
  }

  @override
  String get clearLog => 'Rensa logg';

  @override
  String get confirmClearLog => 'Ta bort all felsökningshistorik?';

  @override
  String get logCleared => 'Loggen rensad.';

  @override
  String logClearError(String error) {
    return 'Rensningsfel: $error';
  }

  @override
  String get debugLogTitle => 'Felsökningslogg';

  @override
  String get exportLog => 'Exportera';

  @override
  String get clear => 'Rensa';

  @override
  String get eulaTitle => 'Användarvillkor';

  @override
  String get eulaLoadError => 'Kunde inte ladda användarvillkoren.';

  @override
  String get privacyPolicyTitle => 'Integritetspolicy';

  @override
  String get privacyPolicyLoadError => 'Kunde inte ladda integritetspolicyn.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Communityaktivitet';

  @override
  String get tabFeed => 'Flöde';

  @override
  String get tabFriends => 'Vänner';

  @override
  String get tabGroups => 'Lag';

  @override
  String get noActivity => 'Ingen aktivitet än';

  @override
  String feedError(String error) {
    return 'Fel: $error';
  }

  @override
  String get anonymous => 'Anonym';

  @override
  String timeAgoDays(String d) {
    return '$d d sedan';
  }

  @override
  String timeAgoHours(String h) {
    return '$h h sedan';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m m sedan';
  }

  @override
  String get timeAgoNow => 'Just nu';

  @override
  String get search => 'Sök';

  @override
  String get requests => 'Förfrågningar';

  @override
  String get blocked => 'Blockerade';

  @override
  String get noFriends => 'Inga vänner än';

  @override
  String get noFriendsHint => 'Sök efter användarnamn och skicka en förfrågan';

  @override
  String get user => 'Användare';

  @override
  String get removeFriend => 'Ta bort vän';

  @override
  String get noGroups => 'Du är inte med i ett lag än.';

  @override
  String get noGroupsHint =>
      'Skapa eller gå med i ett lag och spela tillsammans.';

  @override
  String get createTeam => 'Skapa lag';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Medlem';

  @override
  String get searchFriends => 'Sök vänner';

  @override
  String get searchHint => 'Ange användarnamn...';

  @override
  String get noUsersFound => 'Inga användare hittades';

  @override
  String get addFriend => 'Lägg till';

  @override
  String get pendingStatus => 'Väntar';

  @override
  String get friendsStatus => 'Vänner';

  @override
  String get blockedStatus => 'Blockerad';

  @override
  String get inviteMembers => 'Bjud in medlemmar';

  @override
  String inviteButton(String count) {
    return 'Bjud in ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count medlemmar inbjudna';
  }

  @override
  String inviteFailure(String count) {
    return 'Kunde inte skicka $count inbjudningar';
  }

  @override
  String get requestsTitle => 'Förfrågningar';

  @override
  String get tabReceived => 'Mottagna';

  @override
  String get tabSent => 'Skickade';

  @override
  String get tabInvitations => 'Inbjudningar';

  @override
  String get noPendingRequests => 'Inga väntande förfrågningar';

  @override
  String get noSentRequests => 'Inga skickade förfrågningar';

  @override
  String get noInvitations => 'Inga inbjudningar';

  @override
  String get pendingDot => 'Väntar...';

  @override
  String get blockedUsersTitle => 'Blockerade användare';

  @override
  String get noBlockedUsers => 'Inga blockerade användare';

  @override
  String get unblock => 'Avblockera';

  @override
  String get alreadyFriends => 'Redan vänner';

  @override
  String get blockUser => 'Blockera';

  @override
  String get addFriendLabel => 'Lägg till vän';

  @override
  String get userNotFound => 'Användaren hittades inte';

  @override
  String get confirmLeaveTeam => 'Lämna laget?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Är du säker på att du vill lämna laget: $name?';
  }

  @override
  String get leaveTeam => 'Lämna laget';

  @override
  String get leave => 'Lämna';

  @override
  String get invitedStatus => 'Inbjuden';

  @override
  String get kickMember => 'Ta bort';

  @override
  String get demoteToMember => 'Nedgradera till medlem';

  @override
  String get promoteToCoAdmin => 'Befordra till co-admin';

  @override
  String get transferAdmin => 'Överför admin';

  @override
  String get teamName => 'Lagnamn';

  @override
  String get leaderboardTitle => 'Topplista';

  @override
  String get categorySpeed => 'Hastighet';

  @override
  String get categoryDistance => 'Sträcka';

  @override
  String get categoryScore => 'Poäng';

  @override
  String get noRankings => 'Inga rankingar denna månad än';

  @override
  String leaderboardError(String error) {
    return 'Fel: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'p';

  @override
  String get monthJanuary => 'Januari';

  @override
  String get monthFebruary => 'Februari';

  @override
  String get monthMarch => 'Mars';

  @override
  String get monthApril => 'April';

  @override
  String get monthMay => 'Maj';

  @override
  String get monthJune => 'Juni';

  @override
  String get monthJuly => 'Juli';

  @override
  String get monthAugust => 'Augusti';

  @override
  String get monthSeptember => 'September';

  @override
  String get monthOctober => 'Oktober';

  @override
  String get monthNovember => 'November';

  @override
  String get monthDecember => 'December';

  @override
  String get seedErrorTitle => 'Fel';

  @override
  String get seedErrorMessage => 'Kunde inte ladda skärvor. Internt fel.';

  @override
  String get understood => 'Uppfattat';

  @override
  String get recoveryPaused => 'Turen pausad';

  @override
  String get recoveryInProgress => 'Turen pågår';

  @override
  String get recoveryPausedMsg => 'Du har en pausad tur. Vill du fortsätta?';

  @override
  String get recoveryInProgressMsg =>
      'Du har en oavslutad tur. Vill du fortsätta?';

  @override
  String get continueAction => 'Fortsätt';

  @override
  String get locationRequiredTitle => 'Platsåtkomst krävs';

  @override
  String get locationRequiredMsg =>
      'För att spela in rutter behöver vi åtkomst till din plats. Gå till Inställningar för att aktivera det.';

  @override
  String get openSettings => 'Öppna inställningar';

  @override
  String get backgroundLocationTitle => 'Plats i bakgrunden';

  @override
  String get backgroundLocationMsg =>
      'För att spela in rutter medan appen är i bakgrunden behöver vi platsåtkomst hela tiden. Gå till Inställningar för att ändra det.';

  @override
  String get beastBadge => '⚡ ODJUR';

  @override
  String get prismaGold => 'Guld';

  @override
  String get prismaSilver => 'Silver';

  @override
  String get prismaBronze => 'Brons';

  @override
  String get prismaCollected => 'Redan samlad';

  @override
  String get prismaAvailable => 'Tillgänglig att samla';

  @override
  String get distanceLabel => 'Sträcka:';

  @override
  String get availableIn => 'Tillgänglig om:';

  @override
  String get pitStopCompetitive => 'Tävlings-Pit Stop';

  @override
  String get pitStopCasual => 'Casual Pit Stop';

  @override
  String get challengeLabel => 'Utmaning:';

  @override
  String radiusLabel(String radius) {
    return 'Radie: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Kortis';

  @override
  String get rideTitleMedium => 'Tur';

  @override
  String get rideTitleLong => 'Episk';

  @override
  String get timeMidnight => 'vid midnatt';

  @override
  String get timeEarlyMorning => 'i gryningen';

  @override
  String get timeMorning => 'på morgonen';

  @override
  String get timeNoon => 'vid middagstid';

  @override
  String get timeAfternoon => 'på eftermiddagen';

  @override
  String get timeEvening => 'i skymningen';

  @override
  String get timeNight => 'på natten';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase i $place';
  }

  @override
  String get placeEarth => 'världen';

  @override
  String get forgotPassword => 'Glömt ditt lösenord?';

  @override
  String get forgotPasswordTitle => 'Återställ lösenord';

  @override
  String get forgotPasswordMessage =>
      'Ange din e-post så skickar vi en länk för att återställa ditt lösenord.';

  @override
  String get sendResetLink => 'Skicka länk';

  @override
  String get resetLinkSent =>
      'Vi har skickat en återställningslänk till din e-post.';

  @override
  String get resetPasswordTitle => 'Nytt lösenord';

  @override
  String get newPasswordLabel => 'Nytt lösenord';

  @override
  String get confirmNewPasswordLabel => 'Upprepa nytt lösenord';

  @override
  String get passwordUpdated => 'Lösenordet har uppdaterats.';

  @override
  String get updatePassword => 'Uppdatera lösenord';

  @override
  String get passwordResetSuccess => 'Ditt lösenord har uppdaterats.';

  @override
  String routeDistance(String distance) {
    return 'Sträcka: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Beräknad tid: $time';
  }

  @override
  String get speedLabel => 'Hastighet';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'slutförde $distance km tur';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'hittade ett $rarity Prisma';
  }

  @override
  String memberCount(String count) {
    return '$count medlemmar';
  }

  @override
  String get saving => 'Sparar...';

  @override
  String get errorSavingRide => 'Fel vid sparande af tur';

  @override
  String get ridePublished => 'Turen publicerad';

  @override
  String get rideSavedPrivate => 'Turen sparad som privat';

  @override
  String errorReadingLog(String error) {
    return 'Fel vid läsning av logg: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Servern är inte tillgänglig.\nFörsök igen senare.';

  @override
  String get friendRequestMutualTitle => 'Vänförfrågan matchade!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name har redan skickat en vänförfrågan till dig. Ni är nu vänner!';
  }

  @override
  String get friendRequestSent => 'Vänförfrågan skickad!';

  @override
  String get friendRequestError => 'Kunde inte skicka vänförfrågan';

  @override
  String get mutualRequestAccept => 'Acceptera';

  @override
  String get dataNotLoaded =>
      'Vissa data kunde inte laddas på grund av ett serverfel.';

  @override
  String get friendRequestsNotLoaded =>
      'Vissa vänförfrågningar kunde inte laddas på grund av ett serverfel.';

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
  String get feedPrivateRoute => 'Rutt dold — endast synlig för författaren';

  @override
  String get profileVisibility => 'Profilens synlighet';

  @override
  String get handleLabel => 'Användarnamn';

  @override
  String get trailStyleSetting => 'Spår';

  @override
  String get trailStyleFire => 'Glöd';

  @override
  String get trailStyleSaber => 'Sabel';

  @override
  String get trailStylePulse => 'Puls';

  @override
  String get tailPackLocked =>
      'Köp kosmetikapaketet för att låsa upp detta spår';

  @override
  String get tailPackUnlock => 'Lås upp spårpaketet';

  @override
  String get tailPackOwned => 'Spårpaket köpt';

  @override
  String get restorePurchases => 'Återställ köp';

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
