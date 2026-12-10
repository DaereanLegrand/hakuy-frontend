// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Сожги свой след.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Записываем твой маршрут...';

  @override
  String get welcomeBack => 'С возвращением.';

  @override
  String get createAccount => 'Создай аккаунт.';

  @override
  String get emailLabel => 'Email';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Неверный email';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get passwordMinLength => 'Минимум 6 символов';

  @override
  String get confirmPasswordLabel => 'Повтори пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get rateLimitError =>
      'Ты недавно пытался зарегистрироваться. Попробуй через пару минут.';

  @override
  String get invalidCredentials => 'Неверные данные для входа.';

  @override
  String get signIn => 'Войти';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get toggleSignUp => 'Нет аккаунта? Зарегистрируйся';

  @override
  String get toggleSignIn => 'Уже есть аккаунт? Войти';

  @override
  String get orDivider => 'или';

  @override
  String get continueWithGoogle => 'Продолжить с Google';

  @override
  String get continueWithApple => 'Продолжить с Apple';

  @override
  String get verifyEmailTitle => 'Подтверди email';

  @override
  String get otpSentMessage => 'Мы отправили 6-значный код на';

  @override
  String get otpExpiresIn => 'Код истекает через 1 час';

  @override
  String get verify => 'Подтвердить';

  @override
  String get resendCode => 'Отправить код заново';

  @override
  String get backToLogin => 'Назад ко входу';

  @override
  String get otpRequired => 'Введи 6-значный код';

  @override
  String get otpIncorrect => 'Неверный код.';

  @override
  String get otpResent => 'Новый код отправлен на твой email';

  @override
  String otpResendLimit(String cooldown) {
    return 'Лимит отправок исчерпан.\nПодожди $cooldown и попробуй снова.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Слишком много попыток. Попробуй снова через $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return 'Осталось $count попытка';
  }

  @override
  String get onboardingStep1Title => 'Какое у тебя основное занятие?';

  @override
  String get onboardingStep1Desc =>
      'Твоё основное занятие помогает нам персонализировать твой опыт.';

  @override
  String get activityCyclist => 'Велосипедист';

  @override
  String get activityRunner => 'Бегун';

  @override
  String get activityBoth => 'Оба';

  @override
  String get onboardingStep2Title => 'Какой у тебя визуальный стиль?';

  @override
  String get onboardingStep2Desc =>
      'Ты всегда сможешь изменить это в настройках.';

  @override
  String get themeAuto => 'Авто (день/ночь)';

  @override
  String get themeLight => 'Классика (светлая)';

  @override
  String get themeDark => 'Тёмная (Dracula)';

  @override
  String get onboardingStep3Title =>
      'Хочешь, чтобы твои маршруты были публичными?';

  @override
  String get onboardingStep3Desc =>
      'По умолчанию ты невидим. Только ты видишь свои trail\'ы.';

  @override
  String get privacyOnlyMe => 'Только я';

  @override
  String get privacyFriends => 'Друзья';

  @override
  String get privacyPublicByDefault => 'Публично по умолчанию';

  @override
  String get onboardingStep4Title => 'Насколько размывать твоё время?';

  @override
  String get onboardingStep4Desc =>
      'Защити свою приватность, показывая примерное время.';

  @override
  String get obfuscation15min => '±15 минут';

  @override
  String get obfuscation30min => '±30 минут';

  @override
  String get obfuscation1hour => '±1 час';

  @override
  String get next => 'Далее';

  @override
  String get startPlaying => 'Начать игру!';

  @override
  String get onboardingSaveError =>
      'Не удалось сохранить профиль. Попробуй снова.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get sectionVisual => 'Оформление';

  @override
  String get themeSetting => 'Тема';

  @override
  String get themeAutoShort => 'Авто';

  @override
  String get themeLightShort => 'Всегда Классика';

  @override
  String get themeDarkShort => 'Всегда Тёмная';

  @override
  String get sectionPrivacy => 'Приватность';

  @override
  String get publicRoutesDefault => 'Публичные маршруты по умолчанию';

  @override
  String get disabled => 'Отключено';

  @override
  String get timeObfuscation => 'Размытие времени';

  @override
  String get timeObfuscationValue => '±30 мин';

  @override
  String get privacyZones => 'Приватные зоны';

  @override
  String get manage => 'Управлять';

  @override
  String get sectionAccount => 'Аккаунт';

  @override
  String get team => 'Команда';

  @override
  String get noTeam => 'Нет команды';

  @override
  String get signOut => 'Выйти';

  @override
  String get sectionLegal => 'Правовая информация';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get sectionDebug => 'Отладка';

  @override
  String get debugLog => 'Лог отладки';

  @override
  String get view => 'Просмотр';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Игрок';

  @override
  String get activityBike => 'Велосипедист';

  @override
  String get activityRun => 'Бегун';

  @override
  String get activityMulti => 'Мультиспорт';

  @override
  String get statsKmPerMonth => 'км / месяц';

  @override
  String get statsShards => 'Осколки';

  @override
  String get statsRides => 'Заезды';

  @override
  String get prismaCollection => 'Коллекция Призм';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Пока нет призм';

  @override
  String get noPrismasHint => 'Завершай заезды, чтобы находить их на карте.';

  @override
  String get plannedRoutes => 'Запланированные маршруты';

  @override
  String get noPlannedRoutes => 'Нет запланированных маршрутов';

  @override
  String get noPlannedRoutesHint =>
      'Планируй маршруты заранее,\nчтобы они всегда были под рукой.';

  @override
  String get recentActivity => 'Недавняя активность';

  @override
  String get noRecentActivity => 'Нет недавней активности';

  @override
  String get noRecentActivityHint => 'Твои будущие заезды появятся здесь.';

  @override
  String get editName => 'Редактировать имя';

  @override
  String get yourPlayerName => 'Твоё игровое имя';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get imageReadError => 'Не удалось прочитать изображение.';

  @override
  String avatarUploadError(String error) {
    return 'Ошибка при смене аватара: $error';
  }

  @override
  String get deleteRoute => 'Удалить маршрут';

  @override
  String confirmDeleteRoute(String name) {
    return 'Удалить \"$name\"?';
  }

  @override
  String get routeDeleted => 'Маршрут удалён';

  @override
  String get routeDeleteError => 'Ошибка при удалении маршрута';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Ранг V';
  }

  @override
  String get newRoute => 'Новый маршрут';

  @override
  String get editRoute => 'Редактировать маршрут';

  @override
  String get routeNeedsStartEnd => 'Нужна хотя бы начальная и конечная точка';

  @override
  String get unnamedRoute => 'Маршрут без названия';

  @override
  String get routeSaved => 'Маршрут сохранён';

  @override
  String get routeSaveError => 'Ошибка при сохранении маршрута';

  @override
  String get saveRoute => 'Сохранить маршрут';

  @override
  String get routeName => 'Название маршрута';

  @override
  String get descriptionOptional => 'Описание (опционально)';

  @override
  String get tapMapToAddPoints => 'Нажми на карту, чтобы добавить точки';

  @override
  String get routeInstructions =>
      'Первый тап = начальная точка\nСледующие тапы = промежуточные точки\nНажми «Завершить» для конечной точки';

  @override
  String get undo => 'Отменить';

  @override
  String get setEnd => 'Завершить';

  @override
  String get endPoint => 'Конец';

  @override
  String get editRouteTitle => 'Редактировать маршрут';

  @override
  String get unnamedRide => 'Заезд без названия';

  @override
  String get statDistance => 'Дистанция';

  @override
  String get statDuration => 'Длительность';

  @override
  String get statAvgSpeed => 'Ср. скорость';

  @override
  String get statMaxSpeed => 'Макс. скорость';

  @override
  String get statElevation => 'Набор высоты';

  @override
  String get statBeastMode => 'Звериный режим';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get edit => 'Редактировать';

  @override
  String get delete => 'Удалить';

  @override
  String get confirmDeleteRide => 'Удалить заезд?';

  @override
  String get deletePermanentWarning => 'Он будет удалён навсегда.';

  @override
  String get close => 'Закрыть';

  @override
  String get retry => 'Повторить';

  @override
  String get rideNotFound => 'Заезд не найден';

  @override
  String get editRideTitle => 'Редактировать заезд';

  @override
  String get rideName => 'Название';

  @override
  String get rideDescription => 'Описание';

  @override
  String get altitude => 'ВЫСОТА';

  @override
  String get speedUnit => 'КМ/Ч';

  @override
  String get distance => 'ДИСТАНЦИЯ';

  @override
  String get slope => 'УКЛОН';

  @override
  String get intensity => 'ИНТЕНСИВНОСТЬ';

  @override
  String get finishing => 'ЗАВЕРШЕНИЕ...';

  @override
  String get finishRoute => 'ЗАВЕРШИТЬ';

  @override
  String get retryLabel => 'ПОВТОРИТЬ';

  @override
  String get noRideToShow => 'Нет заезда для отображения';

  @override
  String get goBack => 'Назад';

  @override
  String get rideCompleted => 'ЗАЕЗД ЗАВЕРШЁН!';

  @override
  String get rideNameOptional => 'Название заезда (опционально)';

  @override
  String get rideDescOptional => 'Описание (опционально)';

  @override
  String get photos => 'Фото';

  @override
  String get add => 'Добавить';

  @override
  String get uploadingPhotos => 'Загрузка фото...';

  @override
  String get publish => 'Опубликовать';

  @override
  String get saveForMe => 'Сохранить для себя';

  @override
  String get discard => 'Отбросить';

  @override
  String get confirmDiscardRide => 'Отбросить заезд?';

  @override
  String get discardWarning =>
      'Заезд будет безвозвратно удалён и его нельзя будет восстановить.';

  @override
  String gpsError(String error) {
    return 'Ошибка GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Не удалось начать отслеживание: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Не удалось опубликовать заезд: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Не удалось сохранить заезд: $error';
  }

  @override
  String get privacyZonesTitle => 'Приватные зоны';

  @override
  String get locationRequired => 'Требуется доступ к местоположению';

  @override
  String get locationFetchError => 'Не удалось получить местоположение';

  @override
  String get defaultZoneName => 'Моя зона';

  @override
  String get newZoneTitle => 'Новая приватная зона';

  @override
  String get zoneName => 'Название';

  @override
  String get radiusMeters => 'Радиус (метры)';

  @override
  String get meterSuffix => 'м';

  @override
  String get zoneCreated => 'Приватная зона создана';

  @override
  String get zoneCreateError => 'Ошибка при создании зоны';

  @override
  String get noZones => 'Нет приватных зон';

  @override
  String get noZonesHint =>
      'Добавь зоны вокруг дома, работы\nили любого чувствительного места,\nчтобы скрыть маршруты с публичной карты.';

  @override
  String get addZone => 'Добавить зону';

  @override
  String get deleteZone => 'Удалить зону';

  @override
  String confirmDeleteZone(String name) {
    return 'Удалить \"$name\"?\nСегменты маршрутов в этой зоне снова станут видны на публичной карте.';
  }

  @override
  String get zoneDeleted => 'Зона удалена';

  @override
  String get zoneDeleteError => 'Ошибка при удалении зоны';

  @override
  String get noLogs => 'Пока нет записей в логе.';

  @override
  String get logCopied => 'Лог скопирован в буфер обмена';

  @override
  String logExportError(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String get clearLog => 'Очистить лог';

  @override
  String get confirmClearLog => 'Удалить всю историю отладки?';

  @override
  String get logCleared => 'Лог очищен.';

  @override
  String logClearError(String error) {
    return 'Ошибка очистки: $error';
  }

  @override
  String get debugLogTitle => 'Лог отладки';

  @override
  String get exportLog => 'Экспорт';

  @override
  String get clear => 'Очистить';

  @override
  String get eulaTitle => 'Условия использования';

  @override
  String get eulaLoadError => 'Не удалось загрузить условия использования.';

  @override
  String get privacyPolicyTitle => 'Политика конфиденциальности';

  @override
  String get privacyPolicyLoadError =>
      'Не удалось загрузить политику конфиденциальности.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Активность сообщества';

  @override
  String get tabFeed => 'Лента';

  @override
  String get tabFriends => 'Друзья';

  @override
  String get tabGroups => 'Команды';

  @override
  String get noActivity => 'Пока нет активности';

  @override
  String feedError(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get anonymous => 'Аноним';

  @override
  String timeAgoDays(String d) {
    return '$d дн. назад';
  }

  @override
  String timeAgoHours(String h) {
    return '$h ч назад';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m мин назад';
  }

  @override
  String get timeAgoNow => 'Только что';

  @override
  String get search => 'Поиск';

  @override
  String get requests => 'Запросы';

  @override
  String get blocked => 'Заблокированные';

  @override
  String get noFriends => 'Пока нет друзей';

  @override
  String get noFriendsHint => 'Ищи по имени пользователя и отправляй запрос';

  @override
  String get user => 'Пользователь';

  @override
  String get removeFriend => 'Удалить из друзей';

  @override
  String get noGroups => 'Ты пока не в команде.';

  @override
  String get noGroupsHint => 'Создай или вступи в команду и играйте вместе.';

  @override
  String get createTeam => 'Создать команду';

  @override
  String get roleAdmin => 'Админ';

  @override
  String get roleCoAdmin => 'Ко-админ';

  @override
  String get roleMember => 'Участник';

  @override
  String get searchFriends => 'Поиск друзей';

  @override
  String get searchHint => 'Введи имя пользователя...';

  @override
  String get noUsersFound => 'Пользователи не найдены';

  @override
  String get addFriend => 'Добавить';

  @override
  String get pendingStatus => 'Ожидание';

  @override
  String get friendsStatus => 'Друзья';

  @override
  String get blockedStatus => 'Заблокирован';

  @override
  String get inviteMembers => 'Пригласить участников';

  @override
  String inviteButton(String count) {
    return 'Пригласить ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'Приглашено участников: $count';
  }

  @override
  String inviteFailure(String count) {
    return 'Не удалось отправить приглашений: $count';
  }

  @override
  String get requestsTitle => 'Запросы';

  @override
  String get tabReceived => 'Полученные';

  @override
  String get tabSent => 'Отправленные';

  @override
  String get tabInvitations => 'Приглашения';

  @override
  String get noPendingRequests => 'Нет ожидающих запросов';

  @override
  String get noSentRequests => 'Нет отправленных запросов';

  @override
  String get noInvitations => 'Нет приглашений';

  @override
  String get pendingDot => 'Ожидание...';

  @override
  String get blockedUsersTitle => 'Заблокированные пользователи';

  @override
  String get noBlockedUsers => 'Нет заблокированных пользователей';

  @override
  String get unblock => 'Разблокировать';

  @override
  String get alreadyFriends => 'Уже друзья';

  @override
  String get blockUser => 'Заблокировать';

  @override
  String get addFriendLabel => 'Добавить в друзья';

  @override
  String get userNotFound => 'Пользователь не найден';

  @override
  String get confirmLeaveTeam => 'Покинуть команду?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Ты уверен, что хочешь покинуть команду: $name?';
  }

  @override
  String get leaveTeam => 'Покинуть команду';

  @override
  String get leave => 'Покинуть';

  @override
  String get invitedStatus => 'Приглашён';

  @override
  String get kickMember => 'Удалить';

  @override
  String get demoteToMember => 'Понизить до участника';

  @override
  String get promoteToCoAdmin => 'Повысить до ко-админа';

  @override
  String get transferAdmin => 'Передать админа';

  @override
  String get teamName => 'Название команды';

  @override
  String get leaderboardTitle => 'Таблица лидеров';

  @override
  String get categorySpeed => 'Скорость';

  @override
  String get categoryDistance => 'Дистанция';

  @override
  String get categoryScore => 'Очки';

  @override
  String get noRankings => 'В этом месяце пока нет рейтингов';

  @override
  String leaderboardError(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get unitSpeed => 'км/ч';

  @override
  String get unitDistance => 'км';

  @override
  String get unitScore => 'очк';

  @override
  String get monthJanuary => 'Январь';

  @override
  String get monthFebruary => 'Февраль';

  @override
  String get monthMarch => 'Март';

  @override
  String get monthApril => 'Апрель';

  @override
  String get monthMay => 'Май';

  @override
  String get monthJune => 'Июнь';

  @override
  String get monthJuly => 'Июль';

  @override
  String get monthAugust => 'Август';

  @override
  String get monthSeptember => 'Сентябрь';

  @override
  String get monthOctober => 'Октябрь';

  @override
  String get monthNovember => 'Ноябрь';

  @override
  String get monthDecember => 'Декабрь';

  @override
  String get seedErrorTitle => 'Ошибка';

  @override
  String get seedErrorMessage =>
      'Не удалось загрузить осколки. Внутренняя ошибка.';

  @override
  String get understood => 'Понял';

  @override
  String get recoveryPaused => 'Заезд на паузе';

  @override
  String get recoveryInProgress => 'Заезд в процессе';

  @override
  String get recoveryPausedMsg =>
      'У тебя есть приостановленный заезд. Хочешь продолжить?';

  @override
  String get recoveryInProgressMsg =>
      'У тебя есть незавершённый заезд. Хочешь продолжить?';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get locationRequiredTitle => 'Требуется доступ к местоположению';

  @override
  String get locationRequiredMsg =>
      'Для записи маршрутов нам нужен доступ к твоему местоположению. Перейди в Настройки, чтобы включить его.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get backgroundLocationTitle => 'Фоновое местоположение';

  @override
  String get backgroundLocationMsg =>
      'Для записи маршрутов в фоне нам нужен постоянный доступ к местоположению. Перейди в Настройки, чтобы изменить это.';

  @override
  String get beastBadge => '⚡ ЗВЕРЬ';

  @override
  String get prismaGold => 'Золото';

  @override
  String get prismaSilver => 'Серебро';

  @override
  String get prismaBronze => 'Бронза';

  @override
  String get prismaCollected => 'Уже собрано';

  @override
  String get prismaAvailable => 'Доступно для сбора';

  @override
  String get distanceLabel => 'Дистанция:';

  @override
  String get availableIn => 'Будет доступно через:';

  @override
  String get pitStopCompetitive => 'Соревновательный Pit Stop';

  @override
  String get pitStopCasual => 'Обычный Pit Stop';

  @override
  String get challengeLabel => 'Испытание:';

  @override
  String radiusLabel(String radius) {
    return 'Радиус: $radius м';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Короткий';

  @override
  String get rideTitleMedium => 'Заезд';

  @override
  String get rideTitleLong => 'Эпик';

  @override
  String get timeMidnight => 'в полночь';

  @override
  String get timeEarlyMorning => 'на рассвете';

  @override
  String get timeMorning => 'утром';

  @override
  String get timeNoon => 'в полдень';

  @override
  String get timeAfternoon => 'днём';

  @override
  String get timeEvening => 'в сумерках';

  @override
  String get timeNight => 'ночью';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase в $place';
  }

  @override
  String get placeEarth => 'мире';

  @override
  String get forgotPassword => 'Забыл пароль?';

  @override
  String get forgotPasswordTitle => 'Сброс пароля';

  @override
  String get forgotPasswordMessage =>
      'Введи свой email, и мы отправим тебе ссылку для сброса пароля.';

  @override
  String get sendResetLink => 'Отправить ссылку';

  @override
  String get resetLinkSent =>
      'Мы отправили ссылку для восстановления на твой email.';

  @override
  String get resetPasswordTitle => 'Новый пароль';

  @override
  String get newPasswordLabel => 'Новый пароль';

  @override
  String get confirmNewPasswordLabel => 'Повтори новый пароль';

  @override
  String get passwordUpdated => 'Пароль успешно обновлён.';

  @override
  String get updatePassword => 'Обновить пароль';

  @override
  String get passwordResetSuccess => 'Твой пароль был обновлён.';

  @override
  String routeDistance(String distance) {
    return 'Дистанция: $distance км';
  }

  @override
  String estimatedTime(String time) {
    return 'Примерное время: $time';
  }

  @override
  String get speedLabel => 'Скорость';

  @override
  String get unitKmh => 'км/ч';

  @override
  String feedCompletedRoute(String distance) {
    return 'проехал $distance км';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'нашёл Призму $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count участников';
  }

  @override
  String get saving => 'Сохранение...';

  @override
  String get errorSavingRide => 'Ошибка сохранения заезда';

  @override
  String get ridePublished => 'Заезд опубликован';

  @override
  String get rideSavedPrivate => 'Заезд сохранён как приватный';

  @override
  String errorReadingLog(String error) {
    return 'Ошибка чтения лога: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Сервер недоступен.\nПожалуйста, попробуйте позже.';

  @override
  String get friendRequestMutualTitle => 'Запрос в друзья совпал!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name уже отправил(а) тебе заявку. Теперь вы друзья!';
  }

  @override
  String get friendRequestSent => 'Запрос в друзья отправлен!';

  @override
  String get friendRequestError => 'Не удалось отправить запрос в друзья';

  @override
  String get mutualRequestAccept => 'Принять';

  @override
  String get dataNotLoaded =>
      'Некоторые данные не удалось загрузить из-за ошибки сервера.';

  @override
  String get friendRequestsNotLoaded =>
      'Некоторые заявки в друзья не удалось загрузить из-за ошибки сервера.';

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
  String get feedPrivateRoute => 'Маршрут скрыт — виден только автору';

  @override
  String get profileVisibility => 'Видимость профиля';

  @override
  String get handleLabel => 'Имя пользователя';

  @override
  String get trailStyleSetting => 'След';

  @override
  String get trailStyleFire => 'Уголь';

  @override
  String get trailStyleSaber => 'Сабля';

  @override
  String get trailStylePulse => 'Пульс';

  @override
  String get tailPackLocked =>
      'Купите косметический набор, чтобы открыть этот след';

  @override
  String get tailPackUnlock => 'Открыть набор следов';

  @override
  String get tailPackOwned => 'Набор следов куплен';

  @override
  String get restorePurchases => 'Восстановить покупки';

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
