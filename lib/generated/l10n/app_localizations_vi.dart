// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Đốt cháy dấu vết của bạn.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Đang ghi lại lộ trình của bạn...';

  @override
  String get welcomeBack => 'Chào mừng trở lại.';

  @override
  String get createAccount => 'Tạo tài khoản của bạn.';

  @override
  String get emailLabel => 'Email';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Email không hợp lệ';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get passwordMinLength => 'Tối thiểu 6 ký tự';

  @override
  String get confirmPasswordLabel => 'Nhập lại mật khẩu';

  @override
  String get passwordsDoNotMatch => 'Mật khẩu không khớp';

  @override
  String get rateLimitError => 'Bạn vừa thử đăng ký. Thử lại sau vài phút.';

  @override
  String get invalidCredentials => 'Thông tin đăng nhập không hợp lệ.';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get toggleSignUp => 'Chưa có tài khoản? Đăng ký';

  @override
  String get toggleSignIn => 'Đã có tài khoản? Đăng nhập';

  @override
  String get orDivider => 'hoặc';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get continueWithApple => 'Tiếp tục với Apple';

  @override
  String get verifyEmailTitle => 'Xác thực email của bạn';

  @override
  String get otpSentMessage => 'Chúng tôi đã gửi mã 6 chữ số tới';

  @override
  String get otpExpiresIn => 'Mã hết hạn sau 1 giờ';

  @override
  String get verify => 'Xác thực';

  @override
  String get resendCode => 'Gửi lại mã';

  @override
  String get backToLogin => 'Quay lại đăng nhập';

  @override
  String get otpRequired => 'Nhập mã 6 chữ số';

  @override
  String get otpIncorrect => 'Mã không đúng.';

  @override
  String get otpResent => 'Mã mới đã được gửi tới email của bạn';

  @override
  String otpResendLimit(String cooldown) {
    return 'Đã đạt giới hạn gửi lại.\nChờ $cooldown và thử lại.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Quá nhiều lần thử. Thử lại sau $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return 'Còn $count lần thử';
  }

  @override
  String get onboardingStep1Title => 'Hoạt động chính của bạn là gì?';

  @override
  String get onboardingStep1Desc =>
      'Hoạt động chính giúp chúng tôi cá nhân hóa trải nghiệm của bạn.';

  @override
  String get activityCyclist => 'Đi xe đạp';

  @override
  String get activityRunner => 'Chạy bộ';

  @override
  String get activityBoth => 'Cả hai';

  @override
  String get onboardingStep2Title => 'Phong cách hiển thị của bạn là gì?';

  @override
  String get onboardingStep2Desc =>
      'Bạn có thể thay đổi bất cứ lúc nào trong cài đặt.';

  @override
  String get themeAuto => 'Tự động (ngày/đêm)';

  @override
  String get themeLight => 'Cổ điển (sáng)';

  @override
  String get themeDark => 'Tối (Dracula)';

  @override
  String get onboardingStep3Title =>
      'Bạn có muốn lộ trình của mình được công khai không?';

  @override
  String get onboardingStep3Desc =>
      'Mặc định bạn ở chế độ ẩn. Chỉ mình bạn thấy dấu vết của mình.';

  @override
  String get privacyOnlyMe => 'Chỉ mình tôi';

  @override
  String get privacyFriends => 'Bạn bè';

  @override
  String get privacyPublicByDefault => 'Công khai mặc định';

  @override
  String get onboardingStep4Title => 'Bạn muốn thời gian bị làm mờ bao nhiêu?';

  @override
  String get onboardingStep4Desc =>
      'Bảo vệ quyền riêng tư bằng cách hiển thị thời gian gần đúng.';

  @override
  String get obfuscation15min => '±15 phút';

  @override
  String get obfuscation30min => '±30 phút';

  @override
  String get obfuscation1hour => '±1 giờ';

  @override
  String get next => 'Tiếp theo';

  @override
  String get startPlaying => 'Bắt đầu chơi!';

  @override
  String get onboardingSaveError => 'Không thể lưu hồ sơ của bạn. Thử lại.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get sectionVisual => 'Giao diện';

  @override
  String get themeSetting => 'Chủ đề';

  @override
  String get themeAutoShort => 'Tự động';

  @override
  String get themeLightShort => 'Luôn Cổ điển';

  @override
  String get themeDarkShort => 'Luôn Tối';

  @override
  String get sectionPrivacy => 'Quyền riêng tư';

  @override
  String get publicRoutesDefault => 'Lộ trình công khai mặc định';

  @override
  String get disabled => 'Đã tắt';

  @override
  String get timeObfuscation => 'Làm mờ thời gian';

  @override
  String get timeObfuscationValue => '±30 ph';

  @override
  String get privacyZones => 'Khu vực riêng tư';

  @override
  String get manage => 'Quản lý';

  @override
  String get sectionAccount => 'Tài khoản';

  @override
  String get team => 'Nhóm';

  @override
  String get noTeam => 'Không có nhóm';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get sectionLegal => 'Pháp lý';

  @override
  String get termsOfUse => 'Điều khoản sử dụng';

  @override
  String get privacyPolicy => 'Chính sách bảo mật';

  @override
  String get sectionDebug => 'Gỡ lỗi';

  @override
  String get debugLog => 'Nhật ký gỡ lỗi';

  @override
  String get view => 'Xem';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Người chơi';

  @override
  String get activityBike => 'Đi xe đạp';

  @override
  String get activityRun => 'Chạy bộ';

  @override
  String get activityMulti => 'Đa thể thao';

  @override
  String get statsKmPerMonth => 'km / tháng';

  @override
  String get statsShards => 'Mảnh vỡ';

  @override
  String get statsRides => 'Chuyến đi';

  @override
  String get prismaCollection => 'Bộ Sưu Tập Prisma';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Chưa có prisma nào';

  @override
  String get noPrismasHint =>
      'Hoàn thành các chuyến đi để khám phá chúng trên bản đồ.';

  @override
  String get plannedRoutes => 'Lộ trình đã lên kế hoạch';

  @override
  String get noPlannedRoutes => 'Không có lộ trình đã lên kế hoạch';

  @override
  String get noPlannedRoutesHint =>
      'Lên kế hoạch trước lộ trình của bạn\nđể luôn sẵn sàng khi cần.';

  @override
  String get recentActivity => 'Hoạt động gần đây';

  @override
  String get noRecentActivity => 'Không có hoạt động gần đây';

  @override
  String get noRecentActivityHint =>
      'Các chuyến đi sắp tới của bạn sẽ hiển thị ở đây.';

  @override
  String get editName => 'Chỉnh sửa tên';

  @override
  String get yourPlayerName => 'Tên người chơi của bạn';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String get imageReadError => 'Không thể đọc được ảnh.';

  @override
  String avatarUploadError(String error) {
    return 'Lỗi khi đổi ảnh đại diện: $error';
  }

  @override
  String get deleteRoute => 'Xóa lộ trình';

  @override
  String confirmDeleteRoute(String name) {
    return 'Xóa \"$name\"?';
  }

  @override
  String get routeDeleted => 'Đã xóa lộ trình';

  @override
  String get routeDeleteError => 'Lỗi khi xóa lộ trình';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Hạng V';
  }

  @override
  String get newRoute => 'Lộ trình mới';

  @override
  String get editRoute => 'Chỉnh sửa lộ trình';

  @override
  String get routeNeedsStartEnd =>
      'Bạn cần ít nhất một điểm bắt đầu và kết thúc';

  @override
  String get unnamedRoute => 'Lộ trình chưa đặt tên';

  @override
  String get routeSaved => 'Đã lưu lộ trình';

  @override
  String get routeSaveError => 'Lỗi khi lưu lộ trình';

  @override
  String get saveRoute => 'Lưu lộ trình';

  @override
  String get routeName => 'Tên lộ trình';

  @override
  String get descriptionOptional => 'Mô tả (không bắt buộc)';

  @override
  String get tapMapToAddPoints => 'Chạm vào bản đồ để thêm điểm';

  @override
  String get routeInstructions =>
      'Chạm đầu = điểm bắt đầu\nChạm tiếp = điểm trung gian\nNhấn \"Kết thúc\" để đặt điểm cuối';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get setEnd => 'Kết thúc';

  @override
  String get endPoint => 'Điểm cuối';

  @override
  String get editRouteTitle => 'Chỉnh sửa lộ trình';

  @override
  String get unnamedRide => 'Chuyến đi chưa đặt tên';

  @override
  String get statDistance => 'Khoảng cách';

  @override
  String get statDuration => 'Thời gian';

  @override
  String get statAvgSpeed => 'Tốc độ TB';

  @override
  String get statMaxSpeed => 'Tốc độ tối đa';

  @override
  String get statElevation => 'Độ cao';

  @override
  String get statBeastMode => 'Chế độ quái thú';

  @override
  String get yes => 'Có';

  @override
  String get no => 'Không';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get delete => 'Xóa';

  @override
  String get confirmDeleteRide => 'Xóa chuyến đi?';

  @override
  String get deletePermanentWarning => 'Nó sẽ bị xóa vĩnh viễn.';

  @override
  String get close => 'Đóng';

  @override
  String get retry => 'Thử lại';

  @override
  String get rideNotFound => 'Không tìm thấy chuyến đi';

  @override
  String get editRideTitle => 'Chỉnh sửa chuyến đi';

  @override
  String get rideName => 'Tên';

  @override
  String get rideDescription => 'Mô tả';

  @override
  String get altitude => 'ĐỘ CAO';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'KHOẢNG CÁCH';

  @override
  String get slope => 'ĐỘ DỐC';

  @override
  String get intensity => 'CƯỜNG ĐỘ';

  @override
  String get finishing => 'ĐANG KẾT THÚC...';

  @override
  String get finishRoute => 'KẾT THÚC CHUYẾN ĐI';

  @override
  String get retryLabel => 'THỬ LẠI';

  @override
  String get noRideToShow => 'Không có chuyến đi để hiển thị';

  @override
  String get goBack => 'Quay lại';

  @override
  String get rideCompleted => 'ĐÃ HOÀN THÀNH!';

  @override
  String get rideNameOptional => 'Tên chuyến đi (không bắt buộc)';

  @override
  String get rideDescOptional => 'Mô tả (không bắt buộc)';

  @override
  String get photos => 'Ảnh';

  @override
  String get add => 'Thêm';

  @override
  String get uploadingPhotos => 'Đang tải ảnh lên...';

  @override
  String get publish => 'Đăng';

  @override
  String get saveForMe => 'Lưu cho riêng tôi';

  @override
  String get discard => 'Hủy bỏ';

  @override
  String get confirmDiscardRide => 'Hủy bỏ chuyến đi?';

  @override
  String get discardWarning =>
      'Chuyến đi sẽ bị xóa vĩnh viễn và không thể khôi phục.';

  @override
  String gpsError(String error) {
    return 'Lỗi GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Không thể bắt đầu theo dõi: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Không thể đăng chuyến đi: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Không thể lưu chuyến đi: $error';
  }

  @override
  String get privacyZonesTitle => 'Khu vực riêng tư';

  @override
  String get locationRequired => 'Cần quyền truy cập vị trí';

  @override
  String get locationFetchError => 'Không thể lấy vị trí';

  @override
  String get defaultZoneName => 'Khu vực của tôi';

  @override
  String get newZoneTitle => 'Khu vực riêng tư mới';

  @override
  String get zoneName => 'Tên';

  @override
  String get radiusMeters => 'Bán kính (mét)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Đã tạo khu vực riêng tư';

  @override
  String get zoneCreateError => 'Lỗi khi tạo khu vực';

  @override
  String get noZones => 'Không có khu vực riêng tư';

  @override
  String get noZonesHint =>
      'Thêm khu vực quanh nhà, nơi làm việc\nhoặc bất kỳ nơi nhạy cảm nào để ẩn\nlộ trình của bạn khỏi bản đồ công khai.';

  @override
  String get addZone => 'Thêm khu vực';

  @override
  String get deleteZone => 'Xóa khu vực';

  @override
  String confirmDeleteZone(String name) {
    return 'Xóa \"$name\"?\nCác đoạn lộ trình trong khu vực này sẽ hiển thị lại trên bản đồ công khai.';
  }

  @override
  String get zoneDeleted => 'Đã xóa khu vực';

  @override
  String get zoneDeleteError => 'Lỗi khi xóa khu vực';

  @override
  String get noLogs => 'Chưa có nhật ký nào.';

  @override
  String get logCopied => 'Đã sao chép nhật ký vào bộ nhớ tạm';

  @override
  String logExportError(String error) {
    return 'Lỗi xuất: $error';
  }

  @override
  String get clearLog => 'Xóa nhật ký';

  @override
  String get confirmClearLog => 'Xóa toàn bộ lịch sử gỡ lỗi?';

  @override
  String get logCleared => 'Đã xóa nhật ký.';

  @override
  String logClearError(String error) {
    return 'Lỗi xóa: $error';
  }

  @override
  String get debugLogTitle => 'Nhật ký gỡ lỗi';

  @override
  String get exportLog => 'Xuất';

  @override
  String get clear => 'Xóa';

  @override
  String get eulaTitle => 'Điều Khoản Sử Dụng';

  @override
  String get eulaLoadError => 'Không thể tải điều khoản sử dụng.';

  @override
  String get privacyPolicyTitle => 'Chính Sách Bảo Mật';

  @override
  String get privacyPolicyLoadError => 'Không thể tải chính sách bảo mật.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Hoạt động cộng đồng';

  @override
  String get tabFeed => 'Bảng tin';

  @override
  String get tabFriends => 'Bạn bè';

  @override
  String get tabGroups => 'Nhóm';

  @override
  String get noActivity => 'Chưa có hoạt động nào';

  @override
  String feedError(String error) {
    return 'Lỗi: $error';
  }

  @override
  String get anonymous => 'Ẩn danh';

  @override
  String timeAgoDays(String d) {
    return '$d ngày trước';
  }

  @override
  String timeAgoHours(String h) {
    return '$h giờ trước';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m phút trước';
  }

  @override
  String get timeAgoNow => 'Vừa xong';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get requests => 'Lời mời';

  @override
  String get blocked => 'Đã chặn';

  @override
  String get noFriends => 'Chưa có bạn bè';

  @override
  String get noFriendsHint => 'Tìm kiếm theo tên người dùng và gửi lời mời';

  @override
  String get user => 'Người dùng';

  @override
  String get removeFriend => 'Xóa bạn';

  @override
  String get noGroups => 'Bạn chưa tham gia nhóm nào.';

  @override
  String get noGroupsHint => 'Tạo hoặc tham gia nhóm và chơi cùng nhau.';

  @override
  String get createTeam => 'Tạo nhóm';

  @override
  String get roleAdmin => 'Quản trị viên';

  @override
  String get roleCoAdmin => 'Đồng Quản trị';

  @override
  String get roleMember => 'Thành viên';

  @override
  String get searchFriends => 'Tìm bạn bè';

  @override
  String get searchHint => 'Nhập tên người dùng...';

  @override
  String get noUsersFound => 'Không tìm thấy người dùng';

  @override
  String get addFriend => 'Thêm';

  @override
  String get pendingStatus => 'Đang chờ';

  @override
  String get friendsStatus => 'Bạn bè';

  @override
  String get blockedStatus => 'Đã chặn';

  @override
  String get inviteMembers => 'Mời thành viên';

  @override
  String inviteButton(String count) {
    return 'Mời ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'Đã mời $count thành viên';
  }

  @override
  String inviteFailure(String count) {
    return 'Không thể gửi $count lời mời';
  }

  @override
  String get requestsTitle => 'Lời mời';

  @override
  String get tabReceived => 'Đã nhận';

  @override
  String get tabSent => 'Đã gửi';

  @override
  String get tabInvitations => 'Lời mời vào nhóm';

  @override
  String get noPendingRequests => 'Không có lời mời đang chờ';

  @override
  String get noSentRequests => 'Không có lời mời đã gửi';

  @override
  String get noInvitations => 'Không có lời mời';

  @override
  String get pendingDot => 'Đang chờ...';

  @override
  String get blockedUsersTitle => 'Người dùng đã chặn';

  @override
  String get noBlockedUsers => 'Không có người dùng bị chặn';

  @override
  String get unblock => 'Bỏ chặn';

  @override
  String get alreadyFriends => 'Đã là bạn bè';

  @override
  String get blockUser => 'Chặn';

  @override
  String get addFriendLabel => 'Thêm bạn';

  @override
  String get userNotFound => 'Không tìm thấy người dùng';

  @override
  String get confirmLeaveTeam => 'Rời nhóm?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Bạn có chắc chắn muốn rời nhóm $name?';
  }

  @override
  String get leaveTeam => 'Rời nhóm';

  @override
  String get leave => 'Rời';

  @override
  String get invitedStatus => 'Đã mời';

  @override
  String get kickMember => 'Loại';

  @override
  String get demoteToMember => 'Hạ xuống thành viên';

  @override
  String get promoteToCoAdmin => 'Thăng lên đồng quản trị';

  @override
  String get transferAdmin => 'Chuyển quyền quản trị';

  @override
  String get teamName => 'Tên nhóm';

  @override
  String get leaderboardTitle => 'Bảng xếp hạng';

  @override
  String get categorySpeed => 'Tốc độ';

  @override
  String get categoryDistance => 'Khoảng cách';

  @override
  String get categoryScore => 'Điểm';

  @override
  String get noRankings => 'Chưa có bảng xếp hạng trong tháng này';

  @override
  String leaderboardError(String error) {
    return 'Lỗi: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'đ';

  @override
  String get monthJanuary => 'Tháng 1';

  @override
  String get monthFebruary => 'Tháng 2';

  @override
  String get monthMarch => 'Tháng 3';

  @override
  String get monthApril => 'Tháng 4';

  @override
  String get monthMay => 'Tháng 5';

  @override
  String get monthJune => 'Tháng 6';

  @override
  String get monthJuly => 'Tháng 7';

  @override
  String get monthAugust => 'Tháng 8';

  @override
  String get monthSeptember => 'Tháng 9';

  @override
  String get monthOctober => 'Tháng 10';

  @override
  String get monthNovember => 'Tháng 11';

  @override
  String get monthDecember => 'Tháng 12';

  @override
  String get seedErrorTitle => 'Lỗi';

  @override
  String get seedErrorMessage => 'Không thể tải mảnh vỡ. Lỗi nội bộ.';

  @override
  String get understood => 'Đã hiểu';

  @override
  String get recoveryPaused => 'Đã tạm dừng chuyến đi';

  @override
  String get recoveryInProgress => 'Chuyến đi đang diễn ra';

  @override
  String get recoveryPausedMsg =>
      'Bạn có một chuyến đi đã tạm dừng. Bạn muốn tiếp tục?';

  @override
  String get recoveryInProgressMsg =>
      'Bạn có một chuyến đi chưa hoàn thành. Bạn muốn tiếp tục?';

  @override
  String get continueAction => 'Tiếp tục';

  @override
  String get locationRequiredTitle => 'Cần quyền truy cập vị trí';

  @override
  String get locationRequiredMsg =>
      'Để ghi lại lộ trình, chúng tôi cần quyền truy cập vị trí của bạn. Vào Cài đặt để bật.';

  @override
  String get openSettings => 'Mở Cài đặt';

  @override
  String get backgroundLocationTitle => 'Vị trí nền';

  @override
  String get backgroundLocationMsg =>
      'Để ghi lại lộ trình khi ứng dụng ở chế độ nền, chúng tôi cần quyền truy cập vị trí mọi lúc. Vào Cài đặt để thay đổi.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Vàng';

  @override
  String get prismaSilver => 'Bạc';

  @override
  String get prismaBronze => 'Đồng';

  @override
  String get prismaCollected => 'Đã thu thập';

  @override
  String get prismaAvailable => 'Sẵn sàng để thu thập';

  @override
  String get distanceLabel => 'Khoảng cách:';

  @override
  String get availableIn => 'Có sẵn sau:';

  @override
  String get pitStopCompetitive => 'Pit Stop Cạnh tranh';

  @override
  String get pitStopCasual => 'Pit Stop Thường';

  @override
  String get challengeLabel => 'Thử thách:';

  @override
  String radiusLabel(String radius) {
    return 'Bán kính: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Ngắn';

  @override
  String get rideTitleMedium => 'Chuyến đi';

  @override
  String get rideTitleLong => 'Hoành tráng';

  @override
  String get timeMidnight => 'lúc nửa đêm';

  @override
  String get timeEarlyMorning => 'lúc rạng đông';

  @override
  String get timeMorning => 'vào buổi sáng';

  @override
  String get timeNoon => 'vào buổi trưa';

  @override
  String get timeAfternoon => 'vào buổi chiều';

  @override
  String get timeEvening => 'lúc hoàng hôn';

  @override
  String get timeNight => 'vào ban đêm';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase ở $place';
  }

  @override
  String get placeEarth => 'thế giới';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get forgotPasswordTitle => 'Đặt lại mật khẩu';

  @override
  String get forgotPasswordMessage =>
      'Nhập email của bạn, chúng tôi sẽ gửi link đặt lại mật khẩu.';

  @override
  String get sendResetLink => 'Gửi link';

  @override
  String get resetLinkSent =>
      'Chúng tôi đã gửi link khôi phục tới email của bạn.';

  @override
  String get resetPasswordTitle => 'Mật khẩu mới';

  @override
  String get newPasswordLabel => 'Mật khẩu mới';

  @override
  String get confirmNewPasswordLabel => 'Nhập lại mật khẩu mới';

  @override
  String get passwordUpdated => 'Đã cập nhật mật khẩu thành công.';

  @override
  String get updatePassword => 'Cập nhật mật khẩu';

  @override
  String get passwordResetSuccess => 'Mật khẩu của bạn đã được cập nhật.';

  @override
  String routeDistance(String distance) {
    return 'Khoảng cách: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Thời gian dự kiến: $time';
  }

  @override
  String get speedLabel => 'Tốc độ';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'đã hoàn thành $distance km';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'đã tìm thấy Prisma $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count thành viên';
  }

  @override
  String get saving => 'Đang lưu...';

  @override
  String get errorSavingRide => 'Lỗi khi lưu chuyến đi';

  @override
  String get ridePublished => 'Đã đăng chuyến đi';

  @override
  String get rideSavedPrivate => 'Đã lưu chuyến đi ở chế độ riêng tư';

  @override
  String errorReadingLog(String error) {
    return 'Lỗi đọc nhật ký: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Máy chủ không khả dụng.\nVui lòng thử lại sau.';

  @override
  String get friendRequestMutualTitle => 'Yêu cầu kết bạn trùng khớp!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name đã gửi lời mời kết bạn cho bạn. Các bạn hiện là bạn bè!';
  }

  @override
  String get friendRequestSent => 'Yêu cầu kết bạn đã được gửi!';

  @override
  String get friendRequestError => 'Không thể gửi yêu cầu kết bạn';

  @override
  String get mutualRequestAccept => 'Chấp nhận';

  @override
  String get dataNotLoaded => 'Một số dữ liệu không thể tải do lỗi máy chủ.';

  @override
  String get friendRequestsNotLoaded =>
      'Một số yêu cầu kết bạn không thể tải do lỗi máy chủ.';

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
  String get feedPrivateRoute => 'Lộ trình bị ẩn — chỉ tác giả thấy';

  @override
  String get profileVisibility => 'Khả năng hiển thị hồ sơ';

  @override
  String get handleLabel => 'Tên người dùng';

  @override
  String get trailStyleSetting => 'Vệt';

  @override
  String get trailStyleFire => 'Tàn lửa';

  @override
  String get trailStyleSaber => 'Kiếm';

  @override
  String get trailStylePulse => 'Nhịp';

  @override
  String get tailPackLocked => 'Mua gói trang trí để mở khóa vệt này';

  @override
  String get tailPackUnlock => 'Mở khóa gói vệt';

  @override
  String get tailPackOwned => 'Đã sở hữu gói vệt';

  @override
  String get restorePurchases => 'Khôi phục giao dịch';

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
