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
  String get privacyAlwaysPrivate => 'Zawsze prywatny';

  @override
  String get privacyAskEveryTime => 'Pytaj za każdym razem';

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
  String get viewPrisma => 'Zobacz Prismę';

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
