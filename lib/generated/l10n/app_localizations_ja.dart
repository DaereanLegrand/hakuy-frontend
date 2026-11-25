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
  String get feedPrivateRoute => 'ルート非公開 — 作成者のみ表示';

  @override
  String get profileVisibility => 'プロフィールの公開範囲';

  @override
  String get handleLabel => 'ハンドル';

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
}
