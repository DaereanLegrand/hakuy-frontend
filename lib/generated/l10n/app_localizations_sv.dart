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
}
