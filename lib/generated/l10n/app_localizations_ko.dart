// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => '너의 흔적을 불태워라.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => '경로를 기록하는 중...';

  @override
  String get welcomeBack => '돌아오신 걸 환영해요.';

  @override
  String get createAccount => '계정을 만들어 볼까요?';

  @override
  String get emailLabel => '이메일';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => '올바른 이메일이 아니에요';

  @override
  String get passwordLabel => '비밀번호';

  @override
  String get passwordMinLength => '최소 6자 이상 입력해 주세요';

  @override
  String get confirmPasswordLabel => '비밀번호 확인';

  @override
  String get passwordsDoNotMatch => '비밀번호가 일치하지 않아요';

  @override
  String get rateLimitError => '최근에 가입을 시도하셨어요. 몇 분 후에 다시 시도해 주세요.';

  @override
  String get invalidCredentials => '입력한 정보가 올바르지 않아요.';

  @override
  String get signIn => '로그인';

  @override
  String get signUp => '회원가입';

  @override
  String get toggleSignUp => '계정이 없으신가요? 회원가입';

  @override
  String get toggleSignIn => '이미 계정이 있으신가요? 로그인';

  @override
  String get orDivider => '또는';

  @override
  String get continueWithGoogle => 'Google로 계속하기';

  @override
  String get continueWithApple => 'Apple로 계속하기';

  @override
  String get verifyEmailTitle => '이메일 인증';

  @override
  String get otpSentMessage => '6자리 코드를 다음 주소로 보냈어요';

  @override
  String get otpExpiresIn => '코드는 1시간 후에 만료돼요';

  @override
  String get verify => '인증하기';

  @override
  String get resendCode => '코드 재전송';

  @override
  String get backToLogin => '로그인으로 돌아가기';

  @override
  String get otpRequired => '6자리 코드를 입력해 주세요';

  @override
  String get otpIncorrect => '코드가 올바르지 않아요.';

  @override
  String get otpResent => '새로운 코드를 이메일로 보냈어요';

  @override
  String otpResendLimit(String cooldown) {
    return '재전송 한도에 도달했어요.\n$cooldown 후에 다시 시도해 주세요.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return '시도 횟수가 너무 많아요. $time 후에 다시 시도해 주세요.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count번 남았어요';
  }

  @override
  String get onboardingStep1Title => '주로 어떤 활동을 하시나요?';

  @override
  String get onboardingStep1Desc => '주 활동을 알려주시면 맞춤 경험을 제공해 드려요.';

  @override
  String get activityCyclist => '사이클리스트';

  @override
  String get activityRunner => '러너';

  @override
  String get activityBoth => '둘 다';

  @override
  String get onboardingStep2Title => '어떤 스타일이 좋으신가요?';

  @override
  String get onboardingStep2Desc => '설정에서 언제든지 변경할 수 있어요.';

  @override
  String get themeAuto => '자동 (낮/밤)';

  @override
  String get themeLight => '클래식 (라이트)';

  @override
  String get themeDark => '다크 (Dracula)';

  @override
  String get onboardingStep3Title => '경로를 공개하시겠어요?';

  @override
  String get onboardingStep3Desc => '기본적으로 보이지 않게 설정돼요. 내 경로는 나만 볼 수 있어요.';

  @override
  String get privacyOnlyMe => '나만 보기';

  @override
  String get privacyFriends => '친구';

  @override
  String get privacyPublicByDefault => '기본 공개';

  @override
  String get onboardingStep4Title => '시간을 얼마나 흐릴게 할까요?';

  @override
  String get onboardingStep4Desc => '대략적인 시간을 표시하여 개인정보를 보호해요.';

  @override
  String get obfuscation15min => '±15분';

  @override
  String get obfuscation30min => '±30분';

  @override
  String get obfuscation1hour => '±1시간';

  @override
  String get next => '다음';

  @override
  String get startPlaying => '게임 시작!';

  @override
  String get onboardingSaveError => '프로필을 저장할 수 없었어요. 다시 시도해 주세요.';

  @override
  String get settingsTitle => '설정';

  @override
  String get sectionVisual => '화면';

  @override
  String get themeSetting => '테마';

  @override
  String get themeAutoShort => '자동';

  @override
  String get themeLightShort => '항상 클래식';

  @override
  String get themeDarkShort => '항상 다크';

  @override
  String get sectionPrivacy => '개인정보';

  @override
  String get publicRoutesDefault => '기본 공개 경로';

  @override
  String get disabled => '사용 안 함';

  @override
  String get timeObfuscation => '시간 흐리게 하기';

  @override
  String get timeObfuscationValue => '±30분';

  @override
  String get privacyZones => '개인정보 보호 구역';

  @override
  String get manage => '관리';

  @override
  String get sectionAccount => '계정';

  @override
  String get team => '팀';

  @override
  String get noTeam => '소속 팀 없음';

  @override
  String get signOut => '로그아웃';

  @override
  String get sectionLegal => '법적 고지';

  @override
  String get termsOfUse => '이용약관';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get sectionDebug => '디버그';

  @override
  String get debugLog => '디버그 로그';

  @override
  String get view => '보기';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => '플레이어';

  @override
  String get activityBike => '사이클리스트';

  @override
  String get activityRun => '러너';

  @override
  String get activityMulti => '멀티스포츠';

  @override
  String get statsKmPerMonth => 'km / 월';

  @override
  String get statsShards => '샤드';

  @override
  String get statsRides => '라이드';

  @override
  String get prismaCollection => '프리즈마 컬렉션';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => '아직 프리즈마가 없어요';

  @override
  String get noPrismasHint => '라이드를 완료해서 지도에서 프리즈마를 발견해 보세요.';

  @override
  String get plannedRoutes => '예정된 경로';

  @override
  String get noPlannedRoutes => '예정된 경로가 없어요';

  @override
  String get noPlannedRoutesHint => '경로를 미리 계획해서\n언제든 바로 사용해 보세요.';

  @override
  String get recentActivity => '최근 활동';

  @override
  String get noRecentActivity => '최근 활동이 없어요';

  @override
  String get noRecentActivityHint => '새로운 라이드가 여기에 표시돼요.';

  @override
  String get editName => '이름 수정';

  @override
  String get yourPlayerName => '플레이어 이름';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get imageReadError => '이미지를 읽을 수 없었어요.';

  @override
  String avatarUploadError(String error) {
    return '아바타 변경 중 오류 발생: $error';
  }

  @override
  String get deleteRoute => '경로 삭제';

  @override
  String confirmDeleteRoute(String name) {
    return '\"$name\"를 삭제하시겠어요?';
  }

  @override
  String get routeDeleted => '경로가 삭제되었어요';

  @override
  String get routeDeleteError => '경로 삭제 중 오류가 발생했어요';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • 랭크 V';
  }

  @override
  String get newRoute => '새 경로';

  @override
  String get editRoute => '경로 수정';

  @override
  String get routeNeedsStartEnd => '시작점과 끝점이 최소한 필요해요';

  @override
  String get unnamedRoute => '이름 없는 경로';

  @override
  String get routeSaved => '경로가 저장되었어요';

  @override
  String get routeSaveError => '경로 저장 중 오류가 발생했어요';

  @override
  String get saveRoute => '경로 저장';

  @override
  String get routeName => '경로 이름';

  @override
  String get descriptionOptional => '설명 (선택사항)';

  @override
  String get tapMapToAddPoints => '지도를 탭해서 포인트를 추가하세요';

  @override
  String get routeInstructions =>
      '첫 탭 = 시작점\n다음 탭 = 경유지\n\"종료 설정\"을 누르면 도착점이 돼요';

  @override
  String get undo => '실행 취소';

  @override
  String get setEnd => '종료 설정';

  @override
  String get endPoint => '종료';

  @override
  String get editRouteTitle => '경로 수정';

  @override
  String get unnamedRide => '이름 없는 라이드';

  @override
  String get statDistance => '거리';

  @override
  String get statDuration => '시간';

  @override
  String get statAvgSpeed => '평균 속도';

  @override
  String get statMaxSpeed => '최고 속도';

  @override
  String get statElevation => '고도';

  @override
  String get statBeastMode => '비스트 모드';

  @override
  String get yes => '예';

  @override
  String get no => '아니오';

  @override
  String get edit => '수정';

  @override
  String get delete => '삭제';

  @override
  String get confirmDeleteRide => '라이드를 삭제하시겠어요?';

  @override
  String get deletePermanentWarning => '영구적으로 삭제됩니다.';

  @override
  String get close => '닫기';

  @override
  String get retry => '재시도';

  @override
  String get rideNotFound => '라이드를 찾을 수 없어요';

  @override
  String get editRideTitle => '라이드 수정';

  @override
  String get rideName => '이름';

  @override
  String get rideDescription => '설명';

  @override
  String get altitude => '고도';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => '거리';

  @override
  String get slope => '경사';

  @override
  String get intensity => '강도';

  @override
  String get finishing => '저장 중...';

  @override
  String get finishRoute => '라이드 종료';

  @override
  String get retryLabel => '재시도';

  @override
  String get noRideToShow => '표시할 라이드가 없어요';

  @override
  String get goBack => '돌아가기';

  @override
  String get rideCompleted => '라이드 완료!';

  @override
  String get rideNameOptional => '라이드 이름 (선택사항)';

  @override
  String get rideDescOptional => '설명 (선택사항)';

  @override
  String get photos => '사진';

  @override
  String get add => '추가';

  @override
  String get uploadingPhotos => '사진 업로드 중...';

  @override
  String get publish => '공개';

  @override
  String get saveForMe => '나만 저장';

  @override
  String get discard => '폐기';

  @override
  String get confirmDiscardRide => '라이드를 폐기하시겠어요?';

  @override
  String get discardWarning => '라이드가 영구적으로 삭제되며 복구할 수 없어요.';

  @override
  String gpsError(String error) {
    return 'GPS 오류: $error';
  }

  @override
  String trackingStartError(String error) {
    return '추적을 시작할 수 없었어요: $error';
  }

  @override
  String ridePublishError(String error) {
    return '라이드를 공개할 수 없었어요: $error';
  }

  @override
  String rideSaveError(String error) {
    return '라이드를 저장할 수 없었어요: $error';
  }

  @override
  String get privacyZonesTitle => '개인정보 보호 구역';

  @override
  String get locationRequired => '위치 접근 권한이 필요해요';

  @override
  String get locationFetchError => '위치를 가져올 수 없었어요';

  @override
  String get defaultZoneName => '내 구역';

  @override
  String get newZoneTitle => '새 보호 구역';

  @override
  String get zoneName => '이름';

  @override
  String get radiusMeters => '반경 (미터)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => '개인정보 보호 구역이 생성되었어요';

  @override
  String get zoneCreateError => '구역 생성 중 오류가 발생했어요';

  @override
  String get noZones => '보호 구역이 없어요';

  @override
  String get noZonesHint =>
      '집, 직장 또는 민감한 장소 주변에\n구역을 추가해서 공개 지도에서\n경로를 숨길 수 있어요.';

  @override
  String get addZone => '구역 추가';

  @override
  String get deleteZone => '구역 삭제';

  @override
  String confirmDeleteZone(String name) {
    return '\"$name\"를 삭제하시겠어요?\n이 구역의 경로 세그먼트가 공개 지도에 다시 표시돼요.';
  }

  @override
  String get zoneDeleted => '구역이 삭제되었어요';

  @override
  String get zoneDeleteError => '구역 삭제 중 오류가 발생했어요';

  @override
  String get noLogs => '아직 로그가 없어요.';

  @override
  String get logCopied => '로그가 클립보드에 복사되었어요';

  @override
  String logExportError(String error) {
    return '내보내기 오류: $error';
  }

  @override
  String get clearLog => '로그 지우기';

  @override
  String get confirmClearLog => '모든 디버그 기록을 삭제하시겠어요?';

  @override
  String get logCleared => '로그가 지워졌어요.';

  @override
  String logClearError(String error) {
    return '지우는 중 오류: $error';
  }

  @override
  String get debugLogTitle => '디버그 로그';

  @override
  String get exportLog => '내보내기';

  @override
  String get clear => '지우기';

  @override
  String get eulaTitle => '이용약관';

  @override
  String get eulaLoadError => '이용약관을 불러올 수 없었어요.';

  @override
  String get privacyPolicyTitle => '개인정보 처리방침';

  @override
  String get privacyPolicyLoadError => '개인정보 처리방침을 불러올 수 없었어요.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => '커뮤니티 활동';

  @override
  String get tabFeed => '피드';

  @override
  String get tabFriends => '친구';

  @override
  String get tabGroups => '팀';

  @override
  String get noActivity => '아직 활동이 없어요';

  @override
  String feedError(String error) {
    return '오류: $error';
  }

  @override
  String get anonymous => '익명';

  @override
  String timeAgoDays(String d) {
    return '$d일 전';
  }

  @override
  String timeAgoHours(String h) {
    return '$h시간 전';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m분 전';
  }

  @override
  String get timeAgoNow => '방금';

  @override
  String get search => '검색';

  @override
  String get requests => '요청';

  @override
  String get blocked => '차단';

  @override
  String get noFriends => '아직 친구가 없어요';

  @override
  String get noFriendsHint => '사용자 이름으로 검색해서 친구 요청을 보내보세요';

  @override
  String get user => '사용자';

  @override
  String get removeFriend => '친구 삭제';

  @override
  String get noGroups => '아직 팀에 소속되지 않았어요.';

  @override
  String get noGroupsHint => '팀을 만들거나 가입해서 함께 플레이해 보세요.';

  @override
  String get createTeam => '팀 만들기';

  @override
  String get roleAdmin => '관리자';

  @override
  String get roleCoAdmin => '공동 관리자';

  @override
  String get roleMember => '멤버';

  @override
  String get searchFriends => '친구 검색';

  @override
  String get searchHint => '사용자 이름을 입력하세요...';

  @override
  String get noUsersFound => '검색 결과가 없어요';

  @override
  String get addFriend => '추가';

  @override
  String get pendingStatus => '대기 중';

  @override
  String get friendsStatus => '친구';

  @override
  String get blockedStatus => '차단됨';

  @override
  String get inviteMembers => '멤버 초대';

  @override
  String inviteButton(String count) {
    return '초대 ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count명의 멤버를 초대했습니다';
  }

  @override
  String inviteFailure(String count) {
    return '$count개의 초대를 보낼 수 없습니다';
  }

  @override
  String get requestsTitle => '요청';

  @override
  String get tabReceived => '받은 요청';

  @override
  String get tabSent => '보낸 요청';

  @override
  String get tabInvitations => '초대';

  @override
  String get noPendingRequests => '대기 중인 요청이 없어요';

  @override
  String get noSentRequests => '보낸 요청이 없어요';

  @override
  String get noInvitations => '초대가 없어요';

  @override
  String get pendingDot => '대기 중...';

  @override
  String get blockedUsersTitle => '차단한 사용자';

  @override
  String get noBlockedUsers => '차단한 사용자가 없어요';

  @override
  String get unblock => '차단 해제';

  @override
  String get alreadyFriends => '이미 친구예요';

  @override
  String get blockUser => '차단';

  @override
  String get addFriendLabel => '친구 추가';

  @override
  String get userNotFound => '사용자를 찾을 수 없어요';

  @override
  String get confirmLeaveTeam => '팀을 떠나시겠어요?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return '정말로 $name 팀을 떠나시겠어요?';
  }

  @override
  String get leaveTeam => '팀 떠나기';

  @override
  String get leave => '떠나기';

  @override
  String get invitedStatus => '초대됨';

  @override
  String get kickMember => '추방';

  @override
  String get demoteToMember => '멤버로 강등';

  @override
  String get promoteToCoAdmin => '공동 관리자로 승급';

  @override
  String get transferAdmin => '관리자 양도';

  @override
  String get teamName => '팀 이름';

  @override
  String get leaderboardTitle => '리더보드';

  @override
  String get categorySpeed => '속도';

  @override
  String get categoryDistance => '거리';

  @override
  String get categoryScore => '점수';

  @override
  String get noRankings => '이달의 랭킹이 아직 없어요';

  @override
  String leaderboardError(String error) {
    return '오류: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => '점';

  @override
  String get monthJanuary => '1월';

  @override
  String get monthFebruary => '2월';

  @override
  String get monthMarch => '3월';

  @override
  String get monthApril => '4월';

  @override
  String get monthMay => '5월';

  @override
  String get monthJune => '6월';

  @override
  String get monthJuly => '7월';

  @override
  String get monthAugust => '8월';

  @override
  String get monthSeptember => '9월';

  @override
  String get monthOctober => '10월';

  @override
  String get monthNovember => '11월';

  @override
  String get monthDecember => '12월';

  @override
  String get seedErrorTitle => '오류';

  @override
  String get seedErrorMessage => '샤드를 불러올 수 없었어요. 내부 오류입니다.';

  @override
  String get understood => '알겠어요';

  @override
  String get recoveryPaused => '라이드가 일시정지됨';

  @override
  String get recoveryInProgress => '진행 중인 라이드';

  @override
  String get recoveryPausedMsg => '일시정지된 라이드가 있어요. 계속하시겠어요?';

  @override
  String get recoveryInProgressMsg => '완료되지 않은 라이드가 있어요. 계속하시겠어요?';

  @override
  String get continueAction => '계속';

  @override
  String get locationRequiredTitle => '위치 접근 권한 필요';

  @override
  String get locationRequiredMsg => '경로를 기록하려면 위치 접근 권한이 필요해요. 설정에서 활성화해 주세요.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get backgroundLocationTitle => '백그라운드 위치';

  @override
  String get backgroundLocationMsg =>
      '앱이 백그라운드에 있을 때도 경로를 기록하려면 항상 위치 접근이 필요해요. 설정에서 변경해 주세요.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => '골드';

  @override
  String get prismaSilver => '실버';

  @override
  String get prismaBronze => '브론즈';

  @override
  String get prismaCollected => '이미 획득함';

  @override
  String get prismaAvailable => '획득 가능';

  @override
  String get distanceLabel => '거리:';

  @override
  String get availableIn => '사용 가능까지:';

  @override
  String get pitStopCompetitive => '경쟁 피트 스탑';

  @override
  String get pitStopCasual => '캐주얼 피트 스탑';

  @override
  String get challengeLabel => '도전 과제:';

  @override
  String radiusLabel(String radius) {
    return '반경: ${radius}m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => '짧은 라이드';

  @override
  String get rideTitleMedium => '중간 라이드';

  @override
  String get rideTitleLong => '장거리 라이드';

  @override
  String get timeMidnight => '자정';

  @override
  String get timeEarlyMorning => '새벽';

  @override
  String get timeMorning => '아침';

  @override
  String get timeNoon => '정오';

  @override
  String get timeAfternoon => '오후';

  @override
  String get timeEvening => '저녁';

  @override
  String get timeNight => '밤';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase $place에서';
  }

  @override
  String get placeEarth => '세상';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get forgotPasswordTitle => '비밀번호 재설정';

  @override
  String get forgotPasswordMessage => '이메일을 입력하시면 비밀번호 재설정 링크를 보내드려요.';

  @override
  String get sendResetLink => '링크 보내기';

  @override
  String get resetLinkSent => '복구 링크를 이메일로 보내드렸어요.';

  @override
  String get resetPasswordTitle => '새 비밀번호';

  @override
  String get newPasswordLabel => '새 비밀번호';

  @override
  String get confirmNewPasswordLabel => '새 비밀번호 확인';

  @override
  String get passwordUpdated => '비밀번호가 성공적으로 업데이트되었어요.';

  @override
  String get updatePassword => '비밀번호 업데이트';

  @override
  String get passwordResetSuccess => '비밀번호가 업데이트되었어요.';

  @override
  String routeDistance(String distance) {
    return '거리: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return '예상 시간: $time';
  }

  @override
  String get speedLabel => '속도';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return '${distance}km 라이드 완료';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return '$rarity 프리즈마를 발견했어요';
  }

  @override
  String memberCount(String count) {
    return '$count명의 멤버';
  }

  @override
  String get saving => '저장 중...';

  @override
  String get errorSavingRide => '라이드 저장 중 오류 발생';

  @override
  String get ridePublished => '라이드가 공개되었어요';

  @override
  String get rideSavedPrivate => '라이드가 비공개로 저장되었어요';

  @override
  String errorReadingLog(String error) {
    return '로그 읽기 오류: $error';
  }

  @override
  String get fatalErrorServerDown => '서버를 사용할 수 없습니다.\n나중에 다시 시도해 주세요.';

  @override
  String get friendRequestMutualTitle => '친구 요청이 일치했어요!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name님이 이미 친구 요청을 보냈어요. 이제 친구가 되었어요!';
  }

  @override
  String get friendRequestSent => '친구 요청을 보냈어요!';

  @override
  String get friendRequestError => '친구 요청을 보낼 수 없었어요';

  @override
  String get mutualRequestAccept => '수락';

  @override
  String get dataNotLoaded => '서버 오류로 일부 데이터를 불러오지 못했습니다.';

  @override
  String get friendRequestsNotLoaded => '서버 오류로 일부 친구 요청을 불러오지 못했습니다.';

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
  String get feedPrivateRoute => '경로 숨김 — 작성자만 볼 수 있음';

  @override
  String get profileVisibility => '프로필 공개 범위';

  @override
  String get handleLabel => '핸들';

  @override
  String get trailStyleSetting => '궤적';

  @override
  String get trailStyleFire => '불씨';

  @override
  String get trailStyleSaber => '세이버';

  @override
  String get trailStylePulse => '펄스';

  @override
  String get tailPackLocked => '이 궤적을 잠금 해제하려면 코스메틱 팩을 구매하세요';

  @override
  String get tailPackUnlock => '궤적 팩 잠금 해제';

  @override
  String get tailPackOwned => '궤적 팩 구매됨';

  @override
  String get restorePurchases => '구매 복원';
}
