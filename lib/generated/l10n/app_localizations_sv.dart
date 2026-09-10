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
  String get privacyAlwaysPrivate => 'Alltid privat';

  @override
  String get privacyAskEveryTime => 'Fråga varje gång';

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
  String get viewPrisma => 'Visa Prisma';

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
  String get alleycatMyRunAbandoned => 'Carrera abandonada';

  @override
  String get alleycatGoHome => 'Volver';

  @override
  String get alleycatManifest => 'Manifiesto del rally';

  @override
  String get alleycatRankTitle => 'Clasificación';

  @override
  String get alleycatJoin => 'Registrarme (estoy en la salida)';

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
  String get alleycatAbandon => 'Abandonar';

  @override
  String get alleycatAbandonTitle => '¿Abandonar la carrera?';

  @override
  String get alleycatAbandonMsg =>
      'Perderás el tiempo acumulado y no saldrás en la clasificación.';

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
}
