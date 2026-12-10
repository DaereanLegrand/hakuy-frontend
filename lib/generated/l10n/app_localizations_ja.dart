// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => '自分だけの道を燃やせ。';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'ルートを記録中...';

  @override
  String get welcomeBack => 'おかえりなさい。';

  @override
  String get createAccount => 'アカウントを作成。';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'メールアドレスが無効です';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get passwordMinLength => '6文字以上必要です';

  @override
  String get confirmPasswordLabel => 'パスワードを再入力';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get rateLimitError => '最近登録したようです。数分後に再度お試しください。';

  @override
  String get invalidCredentials => '認証情報が正しくありません。';

  @override
  String get signIn => 'ログイン';

  @override
  String get signUp => '登録';

  @override
  String get toggleSignUp => 'アカウントがない方は登録';

  @override
  String get toggleSignIn => 'アカウントをお持ちの方はログイン';

  @override
  String get orDivider => 'または';

  @override
  String get continueWithGoogle => 'Googleで続ける';

  @override
  String get continueWithApple => 'Appleで続ける';

  @override
  String get verifyEmailTitle => 'メールを確認';

  @override
  String get otpSentMessage => '6桁のコードを送信しました:';

  @override
  String get otpExpiresIn => 'コードの有効期限は1時間です';

  @override
  String get verify => '確認';

  @override
  String get resendCode => 'コードを再送';

  @override
  String get backToLogin => 'ログインに戻る';

  @override
  String get otpRequired => '6桁のコードを入力してください';

  @override
  String get otpIncorrect => 'コードが間違っています。';

  @override
  String get otpResent => '新しいコードをメールに送信しました';

  @override
  String otpResendLimit(String cooldown) {
    return '再送回数の上限に達しました。\n$cooldown待ってからもう一度お試しください。';
  }

  @override
  String otpTooManyAttempts(String time) {
    return '試行回数が多すぎます。$time後に再度お試しください。';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '残り$count回';
  }

  @override
  String get onboardingStep1Title => 'メインのアクティビティは？';

  @override
  String get onboardingStep1Desc => 'メインアクティビティを教えてください。体験をカスタマイズします。';

  @override
  String get activityCyclist => 'サイクリスト';

  @override
  String get activityRunner => 'ランナー';

  @override
  String get activityBoth => '両方';

  @override
  String get onboardingStep2Title => 'ビジュアルスタイルは？';

  @override
  String get onboardingStep2Desc => '設定からいつでも変更できます。';

  @override
  String get themeAuto => '自動（昼/夜）';

  @override
  String get themeLight => 'クラシック（ライト）';

  @override
  String get themeDark => 'ダーク（ドラキュラ）';

  @override
  String get onboardingStep3Title => 'ルートを公開しますか？';

  @override
  String get onboardingStep3Desc => 'デフォルトでは非表示です。あなただけがトレイルを見られます。';

  @override
  String get privacyOnlyMe => '自分のみ';

  @override
  String get privacyFriends => '友達';

  @override
  String get privacyPublicByDefault => 'デフォルトで公開';

  @override
  String get onboardingStep4Title => '時間のぼかし具合は？';

  @override
  String get onboardingStep4Desc => 'おおよその時間を表示してプライバシーを保護します。';

  @override
  String get obfuscation15min => '±15分';

  @override
  String get obfuscation30min => '±30分';

  @override
  String get obfuscation1hour => '±1時間';

  @override
  String get next => '次へ';

  @override
  String get startPlaying => 'プレイ開始！';

  @override
  String get onboardingSaveError => 'プロフィールの保存に失敗しました。もう一度お試しください。';

  @override
  String get settingsTitle => '設定';

  @override
  String get sectionVisual => '表示';

  @override
  String get themeSetting => 'テーマ';

  @override
  String get themeAutoShort => '自動';

  @override
  String get themeLightShort => '常にクラシック';

  @override
  String get themeDarkShort => '常にダーク';

  @override
  String get sectionPrivacy => 'プライバシー';

  @override
  String get publicRoutesDefault => 'デフォルトでルートを公開';

  @override
  String get disabled => '無効';

  @override
  String get timeObfuscation => '時間をぼかす';

  @override
  String get timeObfuscationValue => '±30分';

  @override
  String get privacyZones => 'プライバシーゾーン';

  @override
  String get manage => '管理';

  @override
  String get sectionAccount => 'アカウント';

  @override
  String get team => 'チーム';

  @override
  String get noTeam => 'チームなし';

  @override
  String get signOut => 'ログアウト';

  @override
  String get sectionLegal => '法的情報';

  @override
  String get termsOfUse => '利用規約';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get sectionDebug => 'デバッグ';

  @override
  String get debugLog => 'デバッグログ';

  @override
  String get view => '表示';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'プレイヤー';

  @override
  String get activityBike => 'サイクリスト';

  @override
  String get activityRun => 'ランナー';

  @override
  String get activityMulti => 'マルチスポーツ';

  @override
  String get statsKmPerMonth => 'km / 月';

  @override
  String get statsShards => 'シャード';

  @override
  String get statsRides => 'ライド数';

  @override
  String get prismaCollection => 'プリズマコレクション';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'まだプリズマを持っていません';

  @override
  String get noPrismasHint => 'ライドを完了してマップで発見しよう。';

  @override
  String get plannedRoutes => '計画ルート';

  @override
  String get noPlannedRoutes => '計画ルートはありません';

  @override
  String get noPlannedRoutesHint => 'ルートを事前に計画して\nいつでもすぐに使えるようにしよう。';

  @override
  String get recentActivity => '最近のアクティビティ';

  @override
  String get noRecentActivity => '最近のアクティビティはありません';

  @override
  String get noRecentActivityHint => '今後のライドがここに表示されます。';

  @override
  String get editName => '名前を編集';

  @override
  String get yourPlayerName => 'プレイヤー名';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get imageReadError => '画像を読み込めませんでした。';

  @override
  String avatarUploadError(String error) {
    return 'アバター変更エラー: $error';
  }

  @override
  String get deleteRoute => 'ルートを削除';

  @override
  String confirmDeleteRoute(String name) {
    return '\"$name\"を削除しますか？';
  }

  @override
  String get routeDeleted => 'ルートを削除しました';

  @override
  String get routeDeleteError => 'ルートの削除に失敗しました';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • ランクV';
  }

  @override
  String get newRoute => '新規ルート';

  @override
  String get editRoute => 'ルートを編集';

  @override
  String get routeNeedsStartEnd => '少なくとも開始点と終了点が必要です';

  @override
  String get unnamedRoute => '名称未設定ルート';

  @override
  String get routeSaved => 'ルートを保存しました';

  @override
  String get routeSaveError => 'ルートの保存に失敗しました';

  @override
  String get saveRoute => 'ルートを保存';

  @override
  String get routeName => 'ルート名';

  @override
  String get descriptionOptional => '説明（任意）';

  @override
  String get tapMapToAddPoints => 'マップをタップしてポイントを追加';

  @override
  String get routeInstructions =>
      '1回目タップ = 開始点\n続けてタップ = ウェイポイント\n「終了」で最終地点に設定';

  @override
  String get undo => '元に戻す';

  @override
  String get setEnd => '終了';

  @override
  String get endPoint => '終点';

  @override
  String get editRouteTitle => 'ルートを編集';

  @override
  String get unnamedRide => '名称未設定ライド';

  @override
  String get statDistance => '距離';

  @override
  String get statDuration => '時間';

  @override
  String get statAvgSpeed => '平均速度';

  @override
  String get statMaxSpeed => '最高速度';

  @override
  String get statElevation => '標高';

  @override
  String get statBeastMode => 'ビーストモード';

  @override
  String get yes => 'はい';

  @override
  String get no => 'いいえ';

  @override
  String get edit => '編集';

  @override
  String get delete => '削除';

  @override
  String get confirmDeleteRide => 'ライドを削除しますか？';

  @override
  String get deletePermanentWarning => '完全に削除されます。';

  @override
  String get close => '閉じる';

  @override
  String get retry => '再試行';

  @override
  String get rideNotFound => 'ライドが見つかりません';

  @override
  String get editRideTitle => 'ライドを編集';

  @override
  String get rideName => '名前';

  @override
  String get rideDescription => '説明';

  @override
  String get altitude => '標高';

  @override
  String get speedUnit => 'km/h';

  @override
  String get distance => '距離';

  @override
  String get slope => '勾配';

  @override
  String get intensity => '強度';

  @override
  String get finishing => '保存中...';

  @override
  String get finishRoute => 'ライド終了';

  @override
  String get retryLabel => '再試行';

  @override
  String get noRideToShow => '表示するライドがありません';

  @override
  String get goBack => '戻る';

  @override
  String get rideCompleted => 'ライド完了！';

  @override
  String get rideNameOptional => 'ライド名（任意）';

  @override
  String get rideDescOptional => '説明（任意）';

  @override
  String get photos => '写真';

  @override
  String get add => '追加';

  @override
  String get uploadingPhotos => '写真をアップロード中...';

  @override
  String get publish => '公開';

  @override
  String get saveForMe => '自分だけ保存';

  @override
  String get discard => '破棄';

  @override
  String get confirmDiscardRide => 'ライドを破棄しますか？';

  @override
  String get discardWarning => 'このライドは完全に削除され、復元できません。';

  @override
  String gpsError(String error) {
    return 'GPSエラー: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'トラッキングを開始できませんでした: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'ライドの公開に失敗しました: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'ライドの保存に失敗しました: $error';
  }

  @override
  String get privacyZonesTitle => 'プライバシーゾーン';

  @override
  String get locationRequired => '位置情報のアクセスが必要です';

  @override
  String get locationFetchError => '位置情報を取得できませんでした';

  @override
  String get defaultZoneName => 'マイゾーン';

  @override
  String get newZoneTitle => '新規プライバシーゾーン';

  @override
  String get zoneName => '名前';

  @override
  String get radiusMeters => '半径（メートル）';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'プライバシーゾーンを作成しました';

  @override
  String get zoneCreateError => 'ゾーンの作成に失敗しました';

  @override
  String get noZones => 'プライバシーゾーンはありません';

  @override
  String get noZonesHint => '自宅や職場など、センシティブな場所に\nゾーンを追加して公開マップから\nルートを隠しましょう。';

  @override
  String get addZone => 'ゾーンを追加';

  @override
  String get deleteZone => 'ゾーンを削除';

  @override
  String confirmDeleteZone(String name) {
    return '\"$name\"を削除しますか？\nこのゾーン内のルートセグメントが公開マップに再表示されます。';
  }

  @override
  String get zoneDeleted => 'ゾーンを削除しました';

  @override
  String get zoneDeleteError => 'ゾーンの削除に失敗しました';

  @override
  String get noLogs => 'まだログはありません。';

  @override
  String get logCopied => 'ログをクリップボードにコピーしました';

  @override
  String logExportError(String error) {
    return 'エクスポートエラー: $error';
  }

  @override
  String get clearLog => 'ログを消去';

  @override
  String get confirmClearLog => 'デバッグ履歴をすべて削除しますか？';

  @override
  String get logCleared => 'ログを消去しました。';

  @override
  String logClearError(String error) {
    return '消去エラー: $error';
  }

  @override
  String get debugLogTitle => 'デバッグログ';

  @override
  String get exportLog => 'エクスポート';

  @override
  String get clear => '消去';

  @override
  String get eulaTitle => '利用規約';

  @override
  String get eulaLoadError => '利用規約を読み込めませんでした。';

  @override
  String get privacyPolicyTitle => 'プライバシーポリシー';

  @override
  String get privacyPolicyLoadError => 'プライバシーポリシーを読み込めませんでした。';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'コミュニティアクティビティ';

  @override
  String get tabFeed => 'フィード';

  @override
  String get tabFriends => 'フレンド';

  @override
  String get tabGroups => 'チーム';

  @override
  String get noActivity => 'まだアクティビティはありません';

  @override
  String feedError(String error) {
    return 'エラー: $error';
  }

  @override
  String get anonymous => '匿名';

  @override
  String timeAgoDays(String d) {
    return '$d日前';
  }

  @override
  String timeAgoHours(String h) {
    return '$h時間前';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m分前';
  }

  @override
  String get timeAgoNow => 'たった今';

  @override
  String get search => '検索';

  @override
  String get requests => 'リクエスト';

  @override
  String get blocked => 'ブロック';

  @override
  String get noFriends => 'まだフレンドはいません';

  @override
  String get noFriendsHint => 'ユーザー名で検索してリクエストを送ろう';

  @override
  String get user => 'ユーザー';

  @override
  String get removeFriend => 'フレンドを解除';

  @override
  String get noGroups => 'まだチームに所属していません。';

  @override
  String get noGroupsHint => 'チームを作成または参加して一緒にプレイしよう。';

  @override
  String get createTeam => 'チームを作成';

  @override
  String get roleAdmin => '管理者';

  @override
  String get roleCoAdmin => '副管理者';

  @override
  String get roleMember => 'メンバー';

  @override
  String get searchFriends => 'フレンドを検索';

  @override
  String get searchHint => 'ユーザー名を入力...';

  @override
  String get noUsersFound => 'ユーザーが見つかりません';

  @override
  String get addFriend => '追加';

  @override
  String get pendingStatus => '保留中';

  @override
  String get friendsStatus => 'フレンド';

  @override
  String get blockedStatus => 'ブロック中';

  @override
  String get inviteMembers => 'メンバーを招待';

  @override
  String inviteButton(String count) {
    return '招待する（$count）';
  }

  @override
  String inviteSuccess(String count) {
    return '$count人のメンバーを招待しました';
  }

  @override
  String inviteFailure(String count) {
    return '$count件の招待を送信できませんでした';
  }

  @override
  String get requestsTitle => 'リクエスト';

  @override
  String get tabReceived => '受信';

  @override
  String get tabSent => '送信';

  @override
  String get tabInvitations => '招待';

  @override
  String get noPendingRequests => '保留中のリクエストはありません';

  @override
  String get noSentRequests => '送信したリクエストはありません';

  @override
  String get noInvitations => '招待はありません';

  @override
  String get pendingDot => '保留中...';

  @override
  String get blockedUsersTitle => 'ブロックしたユーザー';

  @override
  String get noBlockedUsers => 'ブロックしたユーザーはいません';

  @override
  String get unblock => 'ブロック解除';

  @override
  String get alreadyFriends => '既にフレンドです';

  @override
  String get blockUser => 'ブロック';

  @override
  String get addFriendLabel => 'フレンド追加';

  @override
  String get userNotFound => 'ユーザーが見つかりません';

  @override
  String get confirmLeaveTeam => 'チームを退出しますか？';

  @override
  String confirmLeaveTeamMsg(String name) {
    return '本当にチーム「$name」を退出しますか？';
  }

  @override
  String get leaveTeam => 'チームを退出';

  @override
  String get leave => '退出';

  @override
  String get invitedStatus => '招待済み';

  @override
  String get kickMember => '追放';

  @override
  String get demoteToMember => 'メンバーに降格';

  @override
  String get promoteToCoAdmin => '副管理者に昇格';

  @override
  String get transferAdmin => '管理者を譲る';

  @override
  String get teamName => 'チーム名';

  @override
  String get leaderboardTitle => 'ランキング';

  @override
  String get categorySpeed => '速度';

  @override
  String get categoryDistance => '距離';

  @override
  String get categoryScore => 'スコア';

  @override
  String get noRankings => '今月のランキングはまだありません';

  @override
  String leaderboardError(String error) {
    return 'エラー: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pts';

  @override
  String get monthJanuary => '1月';

  @override
  String get monthFebruary => '2月';

  @override
  String get monthMarch => '3月';

  @override
  String get monthApril => '4月';

  @override
  String get monthMay => '5月';

  @override
  String get monthJune => '6月';

  @override
  String get monthJuly => '7月';

  @override
  String get monthAugust => '8月';

  @override
  String get monthSeptember => '9月';

  @override
  String get monthOctober => '10月';

  @override
  String get monthNovember => '11月';

  @override
  String get monthDecember => '12月';

  @override
  String get seedErrorTitle => 'エラー';

  @override
  String get seedErrorMessage => 'シャードを読み込めませんでした。内部エラー。';

  @override
  String get understood => '了解';

  @override
  String get recoveryPaused => 'ライド一時停止中';

  @override
  String get recoveryInProgress => 'ライド進行中';

  @override
  String get recoveryPausedMsg => '一時停止中のライドがあります。続けますか？';

  @override
  String get recoveryInProgressMsg => '未完了のライドがあります。続けますか？';

  @override
  String get continueAction => '続ける';

  @override
  String get locationRequiredTitle => '位置情報へのアクセスが必要';

  @override
  String get locationRequiredMsg => 'ルートを記録するには位置情報へのアクセスが必要です。設定で有効にしてください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get backgroundLocationTitle => 'バックグラウンド位置情報';

  @override
  String get backgroundLocationMsg =>
      'アプリがバックグラウンドでもルートを記録するには、常時位置情報へのアクセスが必要です。設定で変更してください。';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'ゴールド';

  @override
  String get prismaSilver => 'シルバー';

  @override
  String get prismaBronze => 'ブロンズ';

  @override
  String get prismaCollected => '回収済み';

  @override
  String get prismaAvailable => '回収可能';

  @override
  String get distanceLabel => '距離:';

  @override
  String get availableIn => '利用可能まで:';

  @override
  String get pitStopCompetitive => 'コンペティティブピットストップ';

  @override
  String get pitStopCasual => 'カジュアルピットストップ';

  @override
  String get challengeLabel => 'チャレンジ:';

  @override
  String radiusLabel(String radius) {
    return '半径: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'ショート';

  @override
  String get rideTitleMedium => 'ライド';

  @override
  String get rideTitleLong => 'ロング';

  @override
  String get timeMidnight => '真夜中';

  @override
  String get timeEarlyMorning => '早朝';

  @override
  String get timeMorning => '朝';

  @override
  String get timeNoon => '昼';

  @override
  String get timeAfternoon => '午後';

  @override
  String get timeEvening => '夕方';

  @override
  String get timeNight => '夜';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhraseに$placeで';
  }

  @override
  String get placeEarth => '世界中';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get forgotPasswordTitle => 'パスワードをリセット';

  @override
  String get forgotPasswordMessage => 'メールアドレスを入力すると、パスワードリセットリンクをお送りします。';

  @override
  String get sendResetLink => 'リンクを送信';

  @override
  String get resetLinkSent => '復旧リンクをメールに送信しました。';

  @override
  String get resetPasswordTitle => '新しいパスワード';

  @override
  String get newPasswordLabel => '新しいパスワード';

  @override
  String get confirmNewPasswordLabel => '新しいパスワードを再入力';

  @override
  String get passwordUpdated => 'パスワードを更新しました。';

  @override
  String get updatePassword => 'パスワードを更新';

  @override
  String get passwordResetSuccess => 'パスワードが更新されました。';

  @override
  String routeDistance(String distance) {
    return '距離: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return '推定時間: $time';
  }

  @override
  String get speedLabel => '速度';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return '${distance}kmのライドを完了';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return '$rarityのプリズマを発見';
  }

  @override
  String memberCount(String count) {
    return '$count人のメンバー';
  }

  @override
  String get saving => '保存中...';

  @override
  String get errorSavingRide => 'ライドの保存に失敗しました';

  @override
  String get ridePublished => 'ライドを公開しました';

  @override
  String get rideSavedPrivate => 'ライドを非公開で保存しました';

  @override
  String errorReadingLog(String error) {
    return 'ログの読み取りエラー: $error';
  }

  @override
  String get fatalErrorServerDown => 'サーバーに接続できません。\n後でもう一度お試しください。';

  @override
  String get friendRequestMutualTitle => 'フレンドリクエストが一致しました！';

  @override
  String friendRequestMutualMsg(String name) {
    return '$nameさんから既にリクエストが届いていました。フレンドになりました！';
  }

  @override
  String get friendRequestSent => 'フレンドリクエストを送信しました！';

  @override
  String get friendRequestError => 'フレンドリクエストを送信できませんでした';

  @override
  String get mutualRequestAccept => '承認';

  @override
  String get dataNotLoaded => 'サーバーエラーのため、一部のデータを読み込めませんでした。';

  @override
  String get friendRequestsNotLoaded => 'サーバーエラーのため、一部の友達リクエストを読み込めませんでした。';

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
  String get feedPrivateRoute => 'ルート非公開 — 作成者のみ表示';

  @override
  String get profileVisibility => 'プロフィールの公開範囲';

  @override
  String get handleLabel => 'ユーザー名';

  @override
  String get trailStyleSetting => '軌跡';

  @override
  String get trailStyleFire => '残り火';

  @override
  String get trailStyleSaber => 'セイバー';

  @override
  String get trailStylePulse => 'パルス';

  @override
  String get tailPackLocked => 'この軌跡を解除するにはコスメパックを購入してください';

  @override
  String get tailPackUnlock => '軌跡パックを解除';

  @override
  String get tailPackOwned => '軌跡パック購入済み';

  @override
  String get restorePurchases => '購入を復元';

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
