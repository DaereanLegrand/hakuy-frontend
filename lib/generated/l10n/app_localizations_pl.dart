// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Spal swój ślad.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Nagrywanie trasy...';

  @override
  String get welcomeBack => 'Witaj z powrotem.';

  @override
  String get createAccount => 'Utwórz konto.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Nieprawidłowy e-mail';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get passwordMinLength => 'Minimum 6 znaków';

  @override
  String get confirmPasswordLabel => 'Powtórz hasło';

  @override
  String get passwordsDoNotMatch => 'Hasła nie są zgodne';

  @override
  String get rateLimitError =>
      'Próbowałeś się zarejestrować niedawno. Spróbuj ponownie za kilka minut.';

  @override
  String get invalidCredentials => 'Nieprawidłowe dane logowania.';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get toggleSignUp => 'Nie masz konta? Zarejestruj się';

  @override
  String get toggleSignIn => 'Masz już konto? Zaloguj się';

  @override
  String get orDivider => 'lub';

  @override
  String get continueWithGoogle => 'Kontynuuj z Google';

  @override
  String get continueWithApple => 'Kontynuuj z Apple';

  @override
  String get verifyEmailTitle => 'Zweryfikuj swój e-mail';

  @override
  String get otpSentMessage => 'Wysłaliśmy 6-cyfrowy kod na';

  @override
  String get otpExpiresIn => 'Kod wygasa za 1 godzinę';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String get resendCode => 'Wyślij kod ponownie';

  @override
  String get backToLogin => 'Powrót do logowania';

  @override
  String get otpRequired => 'Wprowadź 6-cyfrowy kod';

  @override
  String get otpIncorrect => 'Nieprawidłowy kod.';

  @override
  String get otpResent => 'Nowy kod wysłany na twój e-mail';

  @override
  String otpResendLimit(String cooldown) {
    return 'Osiągnięto limit wysyłania.\nPoczekaj $cooldown i spróbuj ponownie.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Zbyt wiele prób. Spróbuj ponownie za $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return 'Pozostało $count prób';
  }

  @override
  String get onboardingStep1Title => 'Jaka jest twoja główna aktywność?';

  @override
  String get onboardingStep1Desc =>
      'Twoja główna aktywność pomaga nam spersonalizować twoje doświadczenie.';

  @override
  String get activityCyclist => 'Rowerzysta';

  @override
  String get activityRunner => 'Biegacz';

  @override
  String get activityBoth => 'Oba';

  @override
  String get onboardingStep2Title => 'Jaki jest twój styl wizualny?';

  @override
  String get onboardingStep2Desc =>
      'Możesz to zmienić w każdej chwili w ustawieniach.';

  @override
  String get themeAuto => 'Auto (dzień/noc)';

  @override
  String get themeLight => 'Klasyczny (jasny)';

  @override
  String get themeDark => 'Ciemny (Dracula)';

  @override
  String get onboardingStep3Title =>
      'Czy chcesz, aby twoje trasy były publiczne?';

  @override
  String get onboardingStep3Desc =>
      'Domyślnie jesteś niewidzialny. Tylko ty widzisz swoje trasy.';

  @override
  String get privacyOnlyMe => 'Tylko ja';

  @override
  String get privacyFriends => 'Znajomi';

  @override
  String get privacyPublicByDefault => 'Publiczny domyślnie';

  @override
  String get onboardingStep4Title => 'Jak bardzo zamazać twoje czasy?';

  @override
  String get onboardingStep4Desc =>
      'Chroń swoją prywatność, pokazując przybliżone czasy.';

  @override
  String get obfuscation15min => '±15 minut';

  @override
  String get obfuscation30min => '±30 minut';

  @override
  String get obfuscation1hour => '±1 godzina';

  @override
  String get next => 'Dalej';

  @override
  String get startPlaying => 'Zaczynajmy!';

  @override
  String get onboardingSaveError =>
      'Nie udało się zapisać profilu. Spróbuj ponownie.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get sectionVisual => 'Wygląd';

  @override
  String get themeSetting => 'Motyw';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Zawsze Klasyczny';

  @override
  String get themeDarkShort => 'Zawsze Ciemny';

  @override
  String get sectionPrivacy => 'Prywatność';

  @override
  String get publicRoutesDefault => 'Publiczne trasy domyślnie';

  @override
  String get disabled => 'Wyłączone';

  @override
  String get timeObfuscation => 'Zamazuj czasy';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Strefy prywatności';

  @override
  String get manage => 'Zarządzaj';

  @override
  String get sectionAccount => 'Konto';

  @override
  String get team => 'Zespół';

  @override
  String get noTeam => 'Brak zespołu';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get sectionLegal => 'Prawne';

  @override
  String get termsOfUse => 'Warunki użytkowania';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get sectionDebug => 'Debugowanie';

  @override
  String get debugLog => 'Dziennik debugowania';

  @override
  String get view => 'Podgląd';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Gracz';

  @override
  String get activityBike => 'Rowerzysta';

  @override
  String get activityRun => 'Biegacz';

  @override
  String get activityMulti => 'Wielosport';

  @override
  String get statsKmPerMonth => 'km / miesiąc';

  @override
  String get statsShards => 'Odłamki';

  @override
  String get statsRides => 'Przejazdy';

  @override
  String get prismaCollection => 'Kolekcja Prism';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Nie masz jeszcze prism';

  @override
  String get noPrismasHint => 'Ukończ przejazdy, aby odkryć je na mapie.';

  @override
  String get plannedRoutes => 'Zaplanowane trasy';

  @override
  String get noPlannedRoutes => 'Brak zaplanowanych tras';

  @override
  String get noPlannedRoutesHint =>
      'Planuj trasy z wyprzedzeniem,\naby mieć je zawsze pod ręką.';

  @override
  String get recentActivity => 'Ostatnia aktywność';

  @override
  String get noRecentActivity => 'Brak ostatniej aktywności';

  @override
  String get noRecentActivityHint =>
      'Twoje nadchodzące przejazdy pojawią się tutaj.';

  @override
  String get editName => 'Edytuj nazwę';

  @override
  String get yourPlayerName => 'Twoja nazwa gracza';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get imageReadError => 'Nie można odczytać obrazu.';

  @override
  String avatarUploadError(String error) {
    return 'Błąd zmiany awatara: $error';
  }

  @override
  String get deleteRoute => 'Usuń trasę';

  @override
  String confirmDeleteRoute(String name) {
    return 'Usunąć \"$name\"?';
  }

  @override
  String get routeDeleted => 'Trasa usunięta';

  @override
  String get routeDeleteError => 'Błąd usuwania trasy';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Ranga V';
  }

  @override
  String get newRoute => 'Nowa trasa';

  @override
  String get editRoute => 'Edytuj trasę';

  @override
  String get routeNeedsStartEnd =>
      'Potrzebujesz co najmniej punktu startu i końca';

  @override
  String get unnamedRoute => 'Trasa bez nazwy';

  @override
  String get routeSaved => 'Trasa zapisana';

  @override
  String get routeSaveError => 'Błąd zapisywania trasy';

  @override
  String get saveRoute => 'Zapisz trasę';

  @override
  String get routeName => 'Nazwa trasy';

  @override
  String get descriptionOptional => 'Opis (opcjonalnie)';

  @override
  String get tapMapToAddPoints => 'Dotknij mapę, aby dodać punkty';

  @override
  String get routeInstructions =>
      'Pierwsze dotknięcie = punkt startu\nNastępne = punkty pośrednie\nNaciśnij \"Ustaw koniec\" dla punktu końcowego';

  @override
  String get undo => 'Cofnij';

  @override
  String get setEnd => 'Ustaw koniec';

  @override
  String get endPoint => 'Koniec';

  @override
  String get editRouteTitle => 'Edytuj trasę';

  @override
  String get unnamedRide => 'Przejazd bez nazwy';

  @override
  String get statDistance => 'Dystans';

  @override
  String get statDuration => 'Czas';

  @override
  String get statAvgSpeed => 'Śr. prędkość';

  @override
  String get statMaxSpeed => 'Maks. prędkość';

  @override
  String get statElevation => 'Wzniesienie';

  @override
  String get statBeastMode => 'Tryb Bestii';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get edit => 'Edytuj';

  @override
  String get delete => 'Usuń';

  @override
  String get confirmDeleteRide => 'Usunąć przejazd?';

  @override
  String get deletePermanentWarning => 'Zostanie trwale usunięty.';

  @override
  String get close => 'Zamknij';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get rideNotFound => 'Nie znaleziono przejazdu';

  @override
  String get editRideTitle => 'Edytuj przejazd';

  @override
  String get rideName => 'Nazwa';

  @override
  String get rideDescription => 'Opis';

  @override
  String get altitude => 'WYSOKOŚĆ';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'DYSTANS';

  @override
  String get slope => 'NACHYLENIE';

  @override
  String get intensity => 'INTENSYWNOŚĆ';

  @override
  String get finishing => 'KOŃCZENIE...';

  @override
  String get finishRoute => 'ZAKOŃCZ PRZEJAZD';

  @override
  String get retryLabel => 'PONÓW';

  @override
  String get noRideToShow => 'Brak przejazdu do wyświetlenia';

  @override
  String get goBack => 'Wróć';

  @override
  String get rideCompleted => 'PRZEJAZD UKOŃCZONY!';

  @override
  String get rideNameOptional => 'Nazwa przejazdu (opcjonalnie)';

  @override
  String get rideDescOptional => 'Opis (opcjonalnie)';

  @override
  String get photos => 'Zdjęcia';

  @override
  String get add => 'Dodaj';

  @override
  String get uploadingPhotos => 'Przesyłanie zdjęć...';

  @override
  String get publish => 'Opublikuj';

  @override
  String get saveForMe => 'Zapisz dla mnie';

  @override
  String get discard => 'Odrzuć';

  @override
  String get confirmDiscardRide => 'Odrzucić przejazd?';

  @override
  String get discardWarning =>
      'Przejazd zostanie trwale usunięty i nie będzie można go odzyskać.';

  @override
  String gpsError(String error) {
    return 'Błąd GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Nie można rozpocząć śledzenia: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Nie można opublikować przejazdu: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Nie można zapisać przejazdu: $error';
  }

  @override
  String get privacyZonesTitle => 'Strefy prywatności';

  @override
  String get locationRequired => 'Wymagany dostęp do lokalizacji';

  @override
  String get locationFetchError => 'Nie można pobrać lokalizacji';

  @override
  String get defaultZoneName => 'Moja strefa';

  @override
  String get newZoneTitle => 'Nowa strefa prywatności';

  @override
  String get zoneName => 'Nazwa';

  @override
  String get radiusMeters => 'Promień (metry)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Strefa prywatności utworzona';

  @override
  String get zoneCreateError => 'Błąd tworzenia strefy';

  @override
  String get noZones => 'Brak stref prywatności';

  @override
  String get noZonesHint =>
      'Dodaj strefy wokół domu, pracy\nlub innych wrażliwych miejsc, aby ukryć\nswoje trasy z mapy publicznej.';

  @override
  String get addZone => 'Dodaj strefę';

  @override
  String get deleteZone => 'Usuń strefę';

  @override
  String confirmDeleteZone(String name) {
    return 'Usunąć \"$name\"?\nOdcinki tras w tej strefie znów będą widoczne na mapie publicznej.';
  }

  @override
  String get zoneDeleted => 'Strefa usunięta';

  @override
  String get zoneDeleteError => 'Błąd usuwania strefy';

  @override
  String get noLogs => 'Brak dziennika.';

  @override
  String get logCopied => 'Dziennik skopiowany do schowka';

  @override
  String logExportError(String error) {
    return 'Błąd eksportu: $error';
  }

  @override
  String get clearLog => 'Wyczyść dziennik';

  @override
  String get confirmClearLog => 'Usunąć całą historię debugowania?';

  @override
  String get logCleared => 'Dziennik wyczyszczony.';

  @override
  String logClearError(String error) {
    return 'Błąd czyszczenia: $error';
  }

  @override
  String get debugLogTitle => 'Dziennik debugowania';

  @override
  String get exportLog => 'Eksportuj';

  @override
  String get clear => 'Wyczyść';

  @override
  String get eulaTitle => 'Warunki użytkowania';

  @override
  String get eulaLoadError => 'Nie można załadować warunków użytkowania.';

  @override
  String get privacyPolicyTitle => 'Polityka prywatności';

  @override
  String get privacyPolicyLoadError =>
      'Nie można załadować polityki prywatności.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Aktywność społeczności';

  @override
  String get tabFeed => 'Aktualności';

  @override
  String get tabFriends => 'Znajomi';

  @override
  String get tabGroups => 'Zespoły';

  @override
  String get noActivity => 'Brak aktywności';

  @override
  String feedError(String error) {
    return 'Błąd: $error';
  }

  @override
  String get anonymous => 'Anonimowy';

  @override
  String timeAgoDays(String d) {
    return '$d dni temu';
  }

  @override
  String timeAgoHours(String h) {
    return '$h h temu';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m m temu';
  }

  @override
  String get timeAgoNow => 'Właśnie teraz';

  @override
  String get search => 'Szukaj';

  @override
  String get requests => 'Prośby';

  @override
  String get blocked => 'Zablokowani';

  @override
  String get noFriends => 'Nie masz jeszcze znajomych';

  @override
  String get noFriendsHint => 'Szukaj po nazwie użytkownika i wyślij prośbę';

  @override
  String get user => 'Użytkownik';

  @override
  String get removeFriend => 'Usuń znajomego';

  @override
  String get noGroups => 'Nie jesteś jeszcze w zespole.';

  @override
  String get noGroupsHint => 'Utwórz lub dołącz do zespołu i grajcie razem.';

  @override
  String get createTeam => 'Utwórz zespół';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Członek';

  @override
  String get searchFriends => 'Szukaj znajomych';

  @override
  String get searchHint => 'Wpisz nazwę użytkownika...';

  @override
  String get noUsersFound => 'Nie znaleziono użytkowników';

  @override
  String get addFriend => 'Dodaj';

  @override
  String get pendingStatus => 'Oczekujące';

  @override
  String get friendsStatus => 'Znajomi';

  @override
  String get blockedStatus => 'Zablokowany';

  @override
  String get inviteMembers => 'Zaproś członków';

  @override
  String inviteButton(String count) {
    return 'Zaproś ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'Zaproszono $count członków';
  }

  @override
  String inviteFailure(String count) {
    return 'Nie udało się wysłać $count zaproszeń';
  }

  @override
  String get requestsTitle => 'Prośby';

  @override
  String get tabReceived => 'Otrzymane';

  @override
  String get tabSent => 'Wysłane';

  @override
  String get tabInvitations => 'Zaproszenia';

  @override
  String get noPendingRequests => 'Brak oczekujących próśb';

  @override
  String get noSentRequests => 'Brak wysłanych próśb';

  @override
  String get noInvitations => 'Brak zaproszeń';

  @override
  String get pendingDot => 'Oczekujące...';

  @override
  String get blockedUsersTitle => 'Zablokowani użytkownicy';

  @override
  String get noBlockedUsers => 'Brak zablokowanych użytkowników';

  @override
  String get unblock => 'Odblokuj';

  @override
  String get alreadyFriends => 'Już są znajomymi';

  @override
  String get blockUser => 'Zablokuj';

  @override
  String get addFriendLabel => 'Dodaj znajomego';

  @override
  String get userNotFound => 'Nie znaleziono użytkownika';

  @override
  String get confirmLeaveTeam => 'Opuścić zespół?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Czy na pewno chcesz opuścić zespół: $name?';
  }

  @override
  String get leaveTeam => 'Opuść zespół';

  @override
  String get leave => 'Opuść';

  @override
  String get invitedStatus => 'Zaproszony';

  @override
  String get kickMember => 'Usuń';

  @override
  String get demoteToMember => 'Zdegraduj do członka';

  @override
  String get promoteToCoAdmin => 'Awansuj na co-admina';

  @override
  String get transferAdmin => 'Przekaż admina';

  @override
  String get teamName => 'Nazwa zespołu';

  @override
  String get leaderboardTitle => 'Ranking';

  @override
  String get categorySpeed => 'Prędkość';

  @override
  String get categoryDistance => 'Dystans';

  @override
  String get categoryScore => 'Punkty';

  @override
  String get noRankings => 'Brak rankingów w tym miesiącu';

  @override
  String leaderboardError(String error) {
    return 'Błąd: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pkt';

  @override
  String get monthJanuary => 'Styczeń';

  @override
  String get monthFebruary => 'Luty';

  @override
  String get monthMarch => 'Marzec';

  @override
  String get monthApril => 'Kwiecień';

  @override
  String get monthMay => 'Maj';

  @override
  String get monthJune => 'Czerwiec';

  @override
  String get monthJuly => 'Lipiec';

  @override
  String get monthAugust => 'Sierpień';

  @override
  String get monthSeptember => 'Wrzesień';

  @override
  String get monthOctober => 'Październik';

  @override
  String get monthNovember => 'Listopad';

  @override
  String get monthDecember => 'Grudzień';

  @override
  String get seedErrorTitle => 'Błąd';

  @override
  String get seedErrorMessage =>
      'Nie można załadować odłamków. Błąd wewnętrzny.';

  @override
  String get understood => 'Rozumiem';

  @override
  String get recoveryPaused => 'Przejazd wstrzymany';

  @override
  String get recoveryInProgress => 'Przejazd w toku';

  @override
  String get recoveryPausedMsg =>
      'Masz wstrzymany przejazd. Czy chcesz kontynuować?';

  @override
  String get recoveryInProgressMsg =>
      'Masz niedokończony przejazd. Czy chcesz kontynuować?';

  @override
  String get continueAction => 'Kontynuuj';

  @override
  String get locationRequiredTitle => 'Wymagany dostęp do lokalizacji';

  @override
  String get locationRequiredMsg =>
      'Aby rejestrować trasy, potrzebujemy dostępu do twojej lokalizacji. Przejdź do Ustawień, aby go włączyć.';

  @override
  String get openSettings => 'Otwórz ustawienia';

  @override
  String get backgroundLocationTitle => 'Lokalizacja w tle';

  @override
  String get backgroundLocationMsg =>
      'Aby rejestrować trasy, gdy aplikacja jest w tle, potrzebujemy dostępu do lokalizacji przez cały czas. Przejdź do Ustawień, aby to zmienić.';

  @override
  String get beastBadge => '⚡ BESTIA';

  @override
  String get prismaGold => 'Złoto';

  @override
  String get prismaSilver => 'Srebro';

  @override
  String get prismaBronze => 'Brąz';

  @override
  String get prismaCollected => 'Już zebrane';

  @override
  String get prismaAvailable => 'Dostępne do zebrania';

  @override
  String get distanceLabel => 'Dystans:';

  @override
  String get availableIn => 'Dostępne za:';

  @override
  String get pitStopCompetitive => 'Pit Stop rankingowy';

  @override
  String get pitStopCasual => 'Pit Stop rekreacyjny';

  @override
  String get challengeLabel => 'Wyzwanie:';

  @override
  String radiusLabel(String radius) {
    return 'Promień: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Krótki';

  @override
  String get rideTitleMedium => 'Przejazd';

  @override
  String get rideTitleLong => 'Epicki';

  @override
  String get timeMidnight => 'o północy';

  @override
  String get timeEarlyMorning => 'o świcie';

  @override
  String get timeMorning => 'rano';

  @override
  String get timeNoon => 'w południe';

  @override
  String get timeAfternoon => 'po południu';

  @override
  String get timeEvening => 'o zmierzchu';

  @override
  String get timeNight => 'w nocy';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase w $place';
  }

  @override
  String get placeEarth => 'świecie';

  @override
  String get forgotPassword => 'Zapomniałeś hasła?';

  @override
  String get forgotPasswordTitle => 'Zresetuj hasło';

  @override
  String get forgotPasswordMessage =>
      'Wpisz swój e-mail, a wyślemy ci link do zresetowania hasła.';

  @override
  String get sendResetLink => 'Wyślij link';

  @override
  String get resetLinkSent => 'Wysłaliśmy link do odzyskania na twój e-mail.';

  @override
  String get resetPasswordTitle => 'Nowe hasło';

  @override
  String get newPasswordLabel => 'Nowe hasło';

  @override
  String get confirmNewPasswordLabel => 'Powtórz nowe hasło';

  @override
  String get passwordUpdated => 'Hasło zaktualizowane pomyślnie.';

  @override
  String get updatePassword => 'Aktualizuj hasło';

  @override
  String get passwordResetSuccess => 'Twoje hasło zostało zaktualizowane.';

  @override
  String routeDistance(String distance) {
    return 'Dystans: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Szacowany czas: $time';
  }

  @override
  String get speedLabel => 'Prędkość';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'ukończył $distance km przejazdu';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'znalazł Prismę $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count członków';
  }

  @override
  String get saving => 'Zapisywanie...';

  @override
  String get errorSavingRide => 'Błąd zapisywania przejazdu';

  @override
  String get ridePublished => 'Przejazd opublikowany';

  @override
  String get rideSavedPrivate => 'Przejazd zapisany jako prywatny';

  @override
  String errorReadingLog(String error) {
    return 'Błąd odczytu dziennika: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Serwer niedostępny.\nSpróbuj ponownie później.';

  @override
  String get friendRequestMutualTitle => 'Zapytanie o znajomość dopasowane!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name już wysłał Ci zaproszenie do znajomych. Teraz jesteście znajomymi!';
  }

  @override
  String get friendRequestSent => 'Zaproszenie do znajomych wysłane!';

  @override
  String get friendRequestError => 'Nie można wysłać zaproszenia do znajomych';

  @override
  String get mutualRequestAccept => 'Akceptuj';

  @override
  String get dataNotLoaded =>
      'Niektóre dane nie mogły zostać załadowane z powodu błędu serwera.';

  @override
  String get friendRequestsNotLoaded =>
      'Niektóre prośby o znajomość nie mogły zostać załadowane z powodu błędu serwera.';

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
  String get feedPrivateRoute => 'Trasa ukryta — widoczna tylko dla autora';

  @override
  String get profileVisibility => 'Widoczność profilu';

  @override
  String get handleLabel => 'Nazwa użytkownika';

  @override
  String get trailStyleSetting => 'Smuga';

  @override
  String get trailStyleFire => 'Żar';

  @override
  String get trailStyleSaber => 'Szabla';

  @override
  String get trailStylePulse => 'Puls';

  @override
  String get tailPackLocked =>
      'Kup pakiet kosmetyczny, aby odblokować tę smugę';

  @override
  String get tailPackUnlock => 'Odblokuj pakiet smug';

  @override
  String get tailPackOwned => 'Pakiet smug kupiony';

  @override
  String get restorePurchases => 'Przywróć zakupy';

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
