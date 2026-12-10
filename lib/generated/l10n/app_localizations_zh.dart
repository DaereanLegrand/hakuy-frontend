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
