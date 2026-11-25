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
  String get feedPrivateRoute => 'Trasa ukryta — widoczna tylko dla autora';

  @override
  String get profileVisibility => 'Widoczność profilu';

  @override
  String get handleLabel => 'Identyfikator';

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
}
