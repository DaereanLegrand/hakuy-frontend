// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => '燃烧你的轨迹。';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => '正在记录你的路线...';

  @override
  String get welcomeBack => '欢迎回来。';

  @override
  String get createAccount => '创建你的账号。';

  @override
  String get emailLabel => '电子邮箱';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => '邮箱格式无效';

  @override
  String get passwordLabel => '密码';

  @override
  String get passwordMinLength => '至少6个字符';

  @override
  String get confirmPasswordLabel => '重复密码';

  @override
  String get passwordsDoNotMatch => '两次密码不一致';

  @override
  String get rateLimitError => '你刚刚注册过，请过几分钟再试。';

  @override
  String get invalidCredentials => '登录凭据无效。';

  @override
  String get signIn => '登录';

  @override
  String get signUp => '注册';

  @override
  String get toggleSignUp => '没有账号？去注册';

  @override
  String get toggleSignIn => '已有账号？去登录';

  @override
  String get orDivider => '或';

  @override
  String get continueWithGoogle => '使用 Google 继续';

  @override
  String get continueWithApple => '使用 Apple 继续';

  @override
  String get verifyEmailTitle => '验证你的邮箱';

  @override
  String get otpSentMessage => '我们已将6位验证码发送至';

  @override
  String get otpExpiresIn => '验证码1小时内有效';

  @override
  String get verify => '验证';

  @override
  String get resendCode => '重新发送';

  @override
  String get backToLogin => '返回登录';

  @override
  String get otpRequired => '请输入6位验证码';

  @override
  String get otpIncorrect => '验证码错误。';

  @override
  String get otpResent => '新验证码已发送到你的邮箱';

  @override
  String otpResendLimit(String cooldown) {
    return '已达发送上限。\n请等待 $cooldown 后再试。';
  }

  @override
  String otpTooManyAttempts(String time) {
    return '尝试次数过多。请在 $time 后重试。';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '还剩 $count 次机会';
  }

  @override
  String get onboardingStep1Title => '你的主要运动是什么？';

  @override
  String get onboardingStep1Desc => '你的主要运动帮助我们为你个性化体验。';

  @override
  String get activityCyclist => '骑行者';

  @override
  String get activityRunner => '跑者';

  @override
  String get activityBoth => '两者都行';

  @override
  String get onboardingStep2Title => '你喜欢哪种视觉风格？';

  @override
  String get onboardingStep2Desc => '随时可以在设置中更改。';

  @override
  String get themeAuto => '自动（白天/夜晚）';

  @override
  String get themeLight => '经典（浅色）';

  @override
  String get themeDark => '暗黑（Dracula）';

  @override
  String get onboardingStep3Title => '你希望路线公开吗？';

  @override
  String get onboardingStep3Desc => '默认不可见。只有你能看到你的轨迹。';

  @override
  String get privacyOnlyMe => '仅自己';

  @override
  String get privacyFriends => '好友';

  @override
  String get privacyPublicByDefault => '默认公开';

  @override
  String get onboardingStep4Title => '时间模糊程度？';

  @override
  String get onboardingStep4Desc => '通过显示近似时间来保护你的隐私。';

  @override
  String get obfuscation15min => '±15 分钟';

  @override
  String get obfuscation30min => '±30 分钟';

  @override
  String get obfuscation1hour => '±1 小时';

  @override
  String get next => '下一步';

  @override
  String get startPlaying => '开始挑战！';

  @override
  String get onboardingSaveError => '无法保存你的个人资料。请重试。';

  @override
  String get settingsTitle => '设置';

  @override
  String get sectionVisual => '视觉';

  @override
  String get themeSetting => '主题';

  @override
  String get themeAutoShort => '自动';

  @override
  String get themeLightShort => '始终经典';

  @override
  String get themeDarkShort => '始终暗黑';

  @override
  String get sectionPrivacy => '隐私';

  @override
  String get publicRoutesDefault => '默认公开路线';

  @override
  String get disabled => '已禁用';

  @override
  String get timeObfuscation => '时间模糊';

  @override
  String get timeObfuscationValue => '±30 分钟';

  @override
  String get privacyZones => '隐私区域';

  @override
  String get manage => '管理';

  @override
  String get sectionAccount => '账号';

  @override
  String get team => '团队';

  @override
  String get noTeam => '无团队';

  @override
  String get signOut => '退出登录';

  @override
  String get sectionLegal => '法律';

  @override
  String get termsOfUse => '使用条款';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get sectionDebug => '调试';

  @override
  String get debugLog => '调试日志';

  @override
  String get view => '查看';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => '玩家';

  @override
  String get activityBike => '骑行';

  @override
  String get activityRun => '跑步';

  @override
  String get activityMulti => '多运动';

  @override
  String get statsKmPerMonth => '公里 / 月';

  @override
  String get statsShards => '碎片';

  @override
  String get statsRides => '行程';

  @override
  String get prismaCollection => '棱镜收藏';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => '你还没有收集到棱镜';

  @override
  String get noPrismasHint => '完成行程，在地图上发现它们。';

  @override
  String get plannedRoutes => '已规划的路线';

  @override
  String get noPlannedRoutes => '暂无规划路线';

  @override
  String get noPlannedRoutesHint => '提前规划你的路线，\n随时随地准备出发。';

  @override
  String get recentActivity => '最近活动';

  @override
  String get noRecentActivity => '暂无最近活动';

  @override
  String get noRecentActivityHint => '你接下来的行程会出现在这里。';

  @override
  String get editName => '编辑名称';

  @override
  String get yourPlayerName => '你的玩家名称';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get imageReadError => '无法读取图片。';

  @override
  String avatarUploadError(String error) {
    return '更换头像出错：$error';
  }

  @override
  String get deleteRoute => '删除路线';

  @override
  String confirmDeleteRoute(String name) {
    return '确认删除 \"$name\"？';
  }

  @override
  String get routeDeleted => '路线已删除';

  @override
  String get routeDeleteError => '删除路线出错';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • 等级 V';
  }

  @override
  String get newRoute => '新路线';

  @override
  String get editRoute => '编辑路线';

  @override
  String get routeNeedsStartEnd => '至少需要一个起点和一个终点';

  @override
  String get unnamedRoute => '未命名路线';

  @override
  String get routeSaved => '路线已保存';

  @override
  String get routeSaveError => '保存路线出错';

  @override
  String get saveRoute => '保存路线';

  @override
  String get routeName => '路线名称';

  @override
  String get descriptionOptional => '描述（可选）';

  @override
  String get tapMapToAddPoints => '点击地图添加点位';

  @override
  String get routeInstructions => '首次点击 = 起点\n后续点击 = 途经点\n点击\"终点\"设置结束点';

  @override
  String get undo => '撤销';

  @override
  String get setEnd => '设为终点';

  @override
  String get endPoint => '终点';

  @override
  String get editRouteTitle => '编辑路线';

  @override
  String get unnamedRide => '未命名行程';

  @override
  String get statDistance => '距离';

  @override
  String get statDuration => '用时';

  @override
  String get statAvgSpeed => '平均速度';

  @override
  String get statMaxSpeed => '最高速度';

  @override
  String get statElevation => '海拔增益';

  @override
  String get statBeastMode => '狂暴模式';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get edit => '编辑';

  @override
  String get delete => '删除';

  @override
  String get confirmDeleteRide => '删除行程？';

  @override
  String get deletePermanentWarning => '此操作不可恢复。';

  @override
  String get close => '关闭';

  @override
  String get retry => '重试';

  @override
  String get rideNotFound => '未找到行程';

  @override
  String get editRideTitle => '编辑行程';

  @override
  String get rideName => '名称';

  @override
  String get rideDescription => '描述';

  @override
  String get altitude => '海拔';

  @override
  String get speedUnit => '公里/时';

  @override
  String get distance => '距离';

  @override
  String get slope => '坡度';

  @override
  String get intensity => '强度';

  @override
  String get finishing => '保存中...';

  @override
  String get finishRoute => '结束行程';

  @override
  String get retryLabel => '重试';

  @override
  String get noRideToShow => '没有可显示的行程';

  @override
  String get goBack => '返回';

  @override
  String get rideCompleted => '行程完成！';

  @override
  String get rideNameOptional => '行程名称（可选）';

  @override
  String get rideDescOptional => '描述（可选）';

  @override
  String get photos => '照片';

  @override
  String get add => '添加';

  @override
  String get uploadingPhotos => '正在上传照片...';

  @override
  String get publish => '发布';

  @override
  String get saveForMe => '仅自己可见';

  @override
  String get discard => '丢弃';

  @override
  String get confirmDiscardRide => '丢弃行程？';

  @override
  String get discardWarning => '此行程将被永久删除且无法恢复。';

  @override
  String gpsError(String error) {
    return 'GPS 错误：$error';
  }

  @override
  String trackingStartError(String error) {
    return '无法开始追踪：$error';
  }

  @override
  String ridePublishError(String error) {
    return '无法发布行程：$error';
  }

  @override
  String rideSaveError(String error) {
    return '无法保存行程：$error';
  }

  @override
  String get privacyZonesTitle => '隐私区域';

  @override
  String get locationRequired => '需要位置权限';

  @override
  String get locationFetchError => '无法获取位置';

  @override
  String get defaultZoneName => '我的区域';

  @override
  String get newZoneTitle => '新建隐私区域';

  @override
  String get zoneName => '名称';

  @override
  String get radiusMeters => '半径（米）';

  @override
  String get meterSuffix => '米';

  @override
  String get zoneCreated => '隐私区域已创建';

  @override
  String get zoneCreateError => '创建区域出错';

  @override
  String get noZones => '暂无隐私区域';

  @override
  String get noZonesHint => '在家、公司或任何敏感地点周围\n添加区域，从公共地图上隐藏\n你的路线。';

  @override
  String get addZone => '添加区域';

  @override
  String get deleteZone => '删除区域';

  @override
  String confirmDeleteZone(String name) {
    return '删除 \"$name\"？\n此区域内的路线段将重新在公共地图上可见。';
  }

  @override
  String get zoneDeleted => '区域已删除';

  @override
  String get zoneDeleteError => '删除区域出错';

  @override
  String get noLogs => '暂无日志。';

  @override
  String get logCopied => '日志已复制到剪贴板';

  @override
  String logExportError(String error) {
    return '导出错误：$error';
  }

  @override
  String get clearLog => '清空日志';

  @override
  String get confirmClearLog => '删除所有调试历史记录？';

  @override
  String get logCleared => '日志已清空。';

  @override
  String logClearError(String error) {
    return '清空错误：$error';
  }

  @override
  String get debugLogTitle => '调试日志';

  @override
  String get exportLog => '导出';

  @override
  String get clear => '清空';

  @override
  String get eulaTitle => '使用条款';

  @override
  String get eulaLoadError => '无法加载使用条款。';

  @override
  String get privacyPolicyTitle => '隐私政策';

  @override
  String get privacyPolicyLoadError => '无法加载隐私政策。';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => '社区动态';

  @override
  String get tabFeed => '动态';

  @override
  String get tabFriends => '好友';

  @override
  String get tabGroups => '团队';

  @override
  String get noActivity => '暂无动态';

  @override
  String feedError(String error) {
    return '错误：$error';
  }

  @override
  String get anonymous => '匿名用户';

  @override
  String timeAgoDays(String d) {
    return '$d 天前';
  }

  @override
  String timeAgoHours(String h) {
    return '$h 小时前';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m 分钟前';
  }

  @override
  String get timeAgoNow => '刚刚';

  @override
  String get search => '搜索';

  @override
  String get requests => '请求';

  @override
  String get blocked => '已屏蔽';

  @override
  String get noFriends => '还没有好友';

  @override
  String get noFriendsHint => '搜索用户名并发送好友请求';

  @override
  String get user => '用户';

  @override
  String get removeFriend => '删除好友';

  @override
  String get noGroups => '你还未加入任何团队。';

  @override
  String get noGroupsHint => '创建或加入一个团队，一起挑战。';

  @override
  String get createTeam => '创建团队';

  @override
  String get roleAdmin => '管理员';

  @override
  String get roleCoAdmin => '副管理员';

  @override
  String get roleMember => '成员';

  @override
  String get searchFriends => '搜索好友';

  @override
  String get searchHint => '输入用户名...';

  @override
  String get noUsersFound => '未找到用户';

  @override
  String get addFriend => '添加';

  @override
  String get pendingStatus => '待确认';

  @override
  String get friendsStatus => '好友';

  @override
  String get blockedStatus => '已屏蔽';

  @override
  String get inviteMembers => '邀请成员';

  @override
  String inviteButton(String count) {
    return '邀请（$count）';
  }

  @override
  String inviteSuccess(String count) {
    return '已邀请 $count 名成员';
  }

  @override
  String inviteFailure(String count) {
    return '无法发送 $count 封邀请';
  }

  @override
  String get requestsTitle => '请求';

  @override
  String get tabReceived => '收到的';

  @override
  String get tabSent => '已发送';

  @override
  String get tabInvitations => '邀请';

  @override
  String get noPendingRequests => '没有待处理的请求';

  @override
  String get noSentRequests => '没有已发送的请求';

  @override
  String get noInvitations => '没有邀请';

  @override
  String get pendingDot => '待处理...';

  @override
  String get blockedUsersTitle => '已屏蔽的用户';

  @override
  String get noBlockedUsers => '没有已屏蔽的用户';

  @override
  String get unblock => '解除屏蔽';

  @override
  String get alreadyFriends => '已是好友';

  @override
  String get blockUser => '屏蔽';

  @override
  String get addFriendLabel => '添加好友';

  @override
  String get userNotFound => '未找到该用户';

  @override
  String get confirmLeaveTeam => '离开团队？';

  @override
  String confirmLeaveTeamMsg(String name) {
    return '你确定要离开团队：$name？';
  }

  @override
  String get leaveTeam => '离开团队';

  @override
  String get leave => '离开';

  @override
  String get invitedStatus => '已邀请';

  @override
  String get kickMember => '移除';

  @override
  String get demoteToMember => '降为成员';

  @override
  String get promoteToCoAdmin => '升为副管理员';

  @override
  String get transferAdmin => '转让管理员';

  @override
  String get teamName => '团队名称';

  @override
  String get leaderboardTitle => '排行榜';

  @override
  String get categorySpeed => '速度';

  @override
  String get categoryDistance => '距离';

  @override
  String get categoryScore => '得分';

  @override
  String get noRankings => '本月暂无排名';

  @override
  String leaderboardError(String error) {
    return '错误：$error';
  }

  @override
  String get unitSpeed => '公里/时';

  @override
  String get unitDistance => '公里';

  @override
  String get unitScore => '分';

  @override
  String get monthJanuary => '一月';

  @override
  String get monthFebruary => '二月';

  @override
  String get monthMarch => '三月';

  @override
  String get monthApril => '四月';

  @override
  String get monthMay => '五月';

  @override
  String get monthJune => '六月';

  @override
  String get monthJuly => '七月';

  @override
  String get monthAugust => '八月';

  @override
  String get monthSeptember => '九月';

  @override
  String get monthOctober => '十月';

  @override
  String get monthNovember => '十一月';

  @override
  String get monthDecember => '十二月';

  @override
  String get seedErrorTitle => '错误';

  @override
  String get seedErrorMessage => '无法加载碎片。内部错误。';

  @override
  String get understood => '知道了';

  @override
  String get recoveryPaused => '行程已暂停';

  @override
  String get recoveryInProgress => '行程进行中';

  @override
  String get recoveryPausedMsg => '你有一段暂停的行程，是否继续？';

  @override
  String get recoveryInProgressMsg => '你有一段未完成的行程，是否继续？';

  @override
  String get continueAction => '继续';

  @override
  String get locationRequiredTitle => '需要位置权限';

  @override
  String get locationRequiredMsg => '要记录路线，我们需要访问你的位置。请前往设置开启权限。';

  @override
  String get openSettings => '前往设置';

  @override
  String get backgroundLocationTitle => '后台定位';

  @override
  String get backgroundLocationMsg => '要在应用后台时继续记录路线，我们需要始终访问你的位置。请前往设置更改。';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => '黄金';

  @override
  String get prismaSilver => '白银';

  @override
  String get prismaBronze => '青铜';

  @override
  String get prismaCollected => '已收集';

  @override
  String get prismaAvailable => '可收集';

  @override
  String get distanceLabel => '距离：';

  @override
  String get availableIn => '可用时间：';

  @override
  String get pitStopCompetitive => '竞技补给站';

  @override
  String get pitStopCasual => '休闲补给站';

  @override
  String get challengeLabel => '挑战：';

  @override
  String radiusLabel(String radius) {
    return '半径：$radius 米';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => '短途';

  @override
  String get rideTitleMedium => '骑行';

  @override
  String get rideTitleLong => '远征';

  @override
  String get timeMidnight => '午夜';

  @override
  String get timeEarlyMorning => '清晨';

  @override
  String get timeMorning => '上午';

  @override
  String get timeNoon => '正午';

  @override
  String get timeAfternoon => '下午';

  @override
  String get timeEvening => '黄昏';

  @override
  String get timeNight => '夜晚';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix · $timePhrase · $place';
  }

  @override
  String get placeEarth => '世界';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get forgotPasswordTitle => '重置密码';

  @override
  String get forgotPasswordMessage => '输入你的邮箱，我们将发送重置密码链接。';

  @override
  String get sendResetLink => '发送链接';

  @override
  String get resetLinkSent => '恢复链接已发送到你的邮箱。';

  @override
  String get resetPasswordTitle => '新密码';

  @override
  String get newPasswordLabel => '新密码';

  @override
  String get confirmNewPasswordLabel => '重复新密码';

  @override
  String get passwordUpdated => '密码更新成功。';

  @override
  String get updatePassword => '更新密码';

  @override
  String get passwordResetSuccess => '你的密码已更新。';

  @override
  String routeDistance(String distance) {
    return '距离：$distance 公里';
  }

  @override
  String estimatedTime(String time) {
    return '预计时间：$time';
  }

  @override
  String get speedLabel => '速度';

  @override
  String get unitKmh => '公里/时';

  @override
  String feedCompletedRoute(String distance) {
    return '完成了$distance公里的行程';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return '发现了一个$rarity棱镜';
  }

  @override
  String memberCount(String count) {
    return '$count位成员';
  }

  @override
  String get saving => '保存中...';

  @override
  String get errorSavingRide => '保存行程出错';

  @override
  String get ridePublished => '行程已发布';

  @override
  String get rideSavedPrivate => '行程已保存为私密';

  @override
  String errorReadingLog(String error) {
    return '读取日志错误：$error';
  }

  @override
  String get fatalErrorServerDown => '服务器无法连接。\n请稍后再试。';

  @override
  String get friendRequestMutualTitle => '好友请求匹配成功！';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name已经向你发送了好友请求。你们现在是好友了！';
  }

  @override
  String get friendRequestSent => '好友请求已发送！';

  @override
  String get friendRequestError => '无法发送好友请求';

  @override
  String get mutualRequestAccept => '接受';

  @override
  String get dataNotLoaded => '由于服务器错误，部分数据未能加载。';

  @override
  String get friendRequestsNotLoaded => '由于服务器错误，部分好友请求未能加载。';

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
  String get feedPrivateRoute => '路线已隐藏 — 仅作者可见';

  @override
  String get profileVisibility => '个人资料可见性';

  @override
  String get handleLabel => '用户名';

  @override
  String get trailStyleSetting => '轨迹';

  @override
  String get trailStyleFire => '余烬';

  @override
  String get trailStyleSaber => '光刃';

  @override
  String get trailStylePulse => '脉冲';

  @override
  String get tailPackLocked => '购买外观包以解锁此轨迹';

  @override
  String get tailPackUnlock => '解锁轨迹包';

  @override
  String get tailPackOwned => '已拥有轨迹包';

  @override
  String get restorePurchases => '恢复购买';
}
