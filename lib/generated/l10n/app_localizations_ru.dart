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
}
