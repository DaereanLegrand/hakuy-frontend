// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'เผาเส้นทางของคุณ';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'กำลังบันทึกเส้นทางของคุณ...';

  @override
  String get welcomeBack => 'ยินดีต้อนรับกลับ';

  @override
  String get createAccount => 'สร้างบัญชีของคุณ';

  @override
  String get emailLabel => 'อีเมล';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'อีเมลไม่ถูกต้อง';

  @override
  String get passwordLabel => 'รหัสผ่าน';

  @override
  String get passwordMinLength => 'อย่างน้อย 6 ตัวอักษร';

  @override
  String get confirmPasswordLabel => 'ยืนยันรหัสผ่าน';

  @override
  String get passwordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get rateLimitError => 'คุณเพิ่งลงทะเบียนไป ลองอีกครั้งในอีกสักครู่';

  @override
  String get invalidCredentials => 'ข้อมูลเข้าสู่ระบบไม่ถูกต้อง';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get signUp => 'ลงทะเบียน';

  @override
  String get toggleSignUp => 'ยังไม่มีบัญชี? ลงทะเบียน';

  @override
  String get toggleSignIn => 'มีบัญชีอยู่แล้ว? เข้าสู่ระบบ';

  @override
  String get orDivider => 'หรือ';

  @override
  String get continueWithGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get continueWithApple => 'ดำเนินการต่อด้วย Apple';

  @override
  String get verifyEmailTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get otpSentMessage => 'เรา sending รหัส 6 หลักไปที่';

  @override
  String get otpExpiresIn => 'รหัสหมดอายุใน 1 ชั่วโมง';

  @override
  String get verify => 'ยืนยัน';

  @override
  String get resendCode => 'ส่งรหัสอีกครั้ง';

  @override
  String get backToLogin => 'กลับไปหน้าเข้าสู่ระบบ';

  @override
  String get otpRequired => 'กรุณากรอกรหัส 6 หลัก';

  @override
  String get otpIncorrect => 'รหัสไม่ถูกต้อง';

  @override
  String get otpResent => 'ส่งรหัสใหม่ไปยังอีเมลของคุณแล้ว';

  @override
  String otpResendLimit(String cooldown) {
    return 'ถึงขีดจำกัดการส่งแล้ว\nรอ $cooldown แล้วลองอีกครั้ง';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'พยายามมากเกินไป ลองอีกครั้งใน $time';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return 'เหลือ $count ครั้ง';
  }

  @override
  String get onboardingStep1Title => 'กิจกรรมหลักของคุณคืออะไร?';

  @override
  String get onboardingStep1Desc =>
      'กิจกรรมหลักของคุณช่วยให้เราปรับแต่งประสบการณ์ให้เหมาะกับคุณ';

  @override
  String get activityCyclist => 'นักปั่น';

  @override
  String get activityRunner => 'นักวิ่ง';

  @override
  String get activityBoth => 'ทั้งสอง';

  @override
  String get onboardingStep2Title => 'สไตล์ visual ของคุณคือแบบไหน?';

  @override
  String get onboardingStep2Desc => 'คุณสามารถเปลี่ยนได้ทุกเมื่อในการตั้งค่า';

  @override
  String get themeAuto => 'อัตโนมัติ (กลางวัน/กลางคืน)';

  @override
  String get themeLight => 'คลาสสิก (สว่าง)';

  @override
  String get themeDark => 'มืด (Dracula)';

  @override
  String get onboardingStep3Title =>
      'คุณต้องการให้เส้นทางของคุณเป็นสาธารณะหรือไม่?';

  @override
  String get onboardingStep3Desc =>
      'โดยค่าเริ่มต้นคุณจะมองไม่เห็น มีแค่คุณที่เห็นเส้นทางของคุณ';

  @override
  String get privacyOnlyMe => 'เฉพาะฉัน';

  @override
  String get privacyFriends => 'เพื่อน';

  @override
  String get privacyPublicByDefault => 'สาธารณะโดยค่าเริ่มต้น';

  @override
  String get onboardingStep4Title => 'ต้องการเบลอเวลาของคุณมากแค่ไหน?';

  @override
  String get onboardingStep4Desc =>
      'ปกป้องความเป็นส่วนตัวของคุณโดยแสดงเวลาโดยประมาณ';

  @override
  String get obfuscation15min => '±15 นาที';

  @override
  String get obfuscation30min => '±30 นาที';

  @override
  String get obfuscation1hour => '±1 ชั่วโมง';

  @override
  String get next => 'ถัดไป';

  @override
  String get startPlaying => 'เริ่มเล่น!';

  @override
  String get onboardingSaveError =>
      'ไม่สามารถบันทึกโปรไฟล์ของคุณได้ ลองอีกครั้ง';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get sectionVisual => 'ภาพ';

  @override
  String get themeSetting => 'ธีม';

  @override
  String get themeAutoShort => 'อัตโนมัติ';

  @override
  String get themeLightShort => 'คลาสสิกเสมอ';

  @override
  String get themeDarkShort => 'มืดเสมอ';

  @override
  String get sectionPrivacy => 'ความเป็นส่วนตัว';

  @override
  String get publicRoutesDefault => 'เส้นทางสาธารณะโดยค่าเริ่มต้น';

  @override
  String get disabled => 'ปิดอยู่';

  @override
  String get timeObfuscation => 'เบลอเวลา';

  @override
  String get timeObfuscationValue => '±30 นาที';

  @override
  String get privacyZones => 'โซนความเป็นส่วนตัว';

  @override
  String get manage => 'จัดการ';

  @override
  String get sectionAccount => 'บัญชี';

  @override
  String get team => 'ทีม';

  @override
  String get noTeam => 'ไม่มีทีม';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get sectionLegal => 'กฎหมาย';

  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get sectionDebug => 'ดีบัก';

  @override
  String get debugLog => 'บันทึกดีบัก';

  @override
  String get view => 'ดู';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'ผู้เล่น';

  @override
  String get activityBike => 'นักปั่น';

  @override
  String get activityRun => 'นักวิ่ง';

  @override
  String get activityMulti => 'กีฬาหลายประเภท';

  @override
  String get statsKmPerMonth => 'กม. / เดือน';

  @override
  String get statsShards => 'เศษชาร์ด';

  @override
  String get statsRides => 'การเดินทาง';

  @override
  String get prismaCollection => 'คอลเลกชัน Prisma';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'ยังไม่มี prismas';

  @override
  String get noPrismasHint => 'ปั่นหรือวิ่งให้ครบเพื่อค้นหาบนแผนที่';

  @override
  String get plannedRoutes => 'เส้นทางที่วางแผนไว้';

  @override
  String get noPlannedRoutes => 'ไม่มีเส้นทางที่วางแผนไว้';

  @override
  String get noPlannedRoutesHint =>
      'วางแผนเส้นทางล่วงหน้า\nเพื่อให้พร้อมใช้งานเสมอ';

  @override
  String get recentActivity => 'กิจกรรมล่าสุด';

  @override
  String get noRecentActivity => 'ไม่มีกิจกรรมล่าสุด';

  @override
  String get noRecentActivityHint => 'การเดินทางครั้งต่อไปของคุณจะแสดงที่นี่';

  @override
  String get editName => 'แก้ไขชื่อ';

  @override
  String get yourPlayerName => 'ชื่อผู้เล่นของคุณ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get imageReadError => 'ไม่สามารถอ่านรูปภาพได้';

  @override
  String avatarUploadError(String error) {
    return 'เกิดข้อผิดพลาดในการเปลี่ยนรูป: $error';
  }

  @override
  String get deleteRoute => 'ลบเส้นทาง';

  @override
  String confirmDeleteRoute(String name) {
    return 'ลบ \"$name\"?';
  }

  @override
  String get routeDeleted => 'ลบเส้นทางแล้ว';

  @override
  String get routeDeleteError => 'เกิดข้อผิดพลาดในการลบเส้นทาง';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rank V';
  }

  @override
  String get newRoute => 'เส้นทางใหม่';

  @override
  String get editRoute => 'แก้ไขเส้นทาง';

  @override
  String get routeNeedsStartEnd =>
      'คุณต้องมีจุดเริ่มต้นและจุดสิ้นสุดอย่างน้อยหนึ่งจุด';

  @override
  String get unnamedRoute => 'เส้นทางที่ไม่มีชื่อ';

  @override
  String get routeSaved => 'บันทึกเส้นทางแล้ว';

  @override
  String get routeSaveError => 'เกิดข้อผิดพลาดในการบันทึกเส้นทาง';

  @override
  String get saveRoute => 'บันทึกเส้นทาง';

  @override
  String get routeName => 'ชื่อเส้นทาง';

  @override
  String get descriptionOptional => 'คำอธิบาย (ไม่บังคับ)';

  @override
  String get tapMapToAddPoints => 'แตะแผนที่เพื่อเพิ่มจุด';

  @override
  String get routeInstructions =>
      'แตะครั้งแรก = จุดเริ่มต้น\nแตะต่อไป = จุดทางผ่าน\nกด \"ตั้งค่าจุดสิ้นสุด\" เพื่อจุดสุดท้าย';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get setEnd => 'ตั้งค่าจุดสิ้นสุด';

  @override
  String get endPoint => 'สิ้นสุด';

  @override
  String get editRouteTitle => 'แก้ไขเส้นทาง';

  @override
  String get unnamedRide => 'การเดินทางที่ไม่มีชื่อ';

  @override
  String get statDistance => 'ระยะทาง';

  @override
  String get statDuration => 'ระยะเวลา';

  @override
  String get statAvgSpeed => 'ความเร็วเฉลี่ย';

  @override
  String get statMaxSpeed => 'ความเร็วสูงสุด';

  @override
  String get statElevation => 'ระดับความสูง';

  @override
  String get statBeastMode => 'โหมด Beast';

  @override
  String get yes => 'ใช่';

  @override
  String get no => 'ไม่';

  @override
  String get edit => 'แก้ไข';

  @override
  String get delete => 'ลบ';

  @override
  String get confirmDeleteRide => 'ลบการเดินทาง?';

  @override
  String get deletePermanentWarning => 'มันจะถูกลบอย่างถาวร';

  @override
  String get close => 'ปิด';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get rideNotFound => 'ไม่พบการเดินทาง';

  @override
  String get editRideTitle => 'แก้ไขการเดินทาง';

  @override
  String get rideName => 'ชื่อ';

  @override
  String get rideDescription => 'คำอธิบาย';

  @override
  String get altitude => 'ระดับความสูง';

  @override
  String get speedUnit => 'กม./ชม.';

  @override
  String get distance => 'ระยะทาง';

  @override
  String get slope => 'ความชัน';

  @override
  String get intensity => 'ความเข้มข้น';

  @override
  String get finishing => 'กำลังเสร็จสิ้น...';

  @override
  String get finishRoute => 'เสร็จสิ้นการเดินทาง';

  @override
  String get retryLabel => 'ลองอีกครั้ง';

  @override
  String get noRideToShow => 'ไม่มีการเดินทางที่จะแสดง';

  @override
  String get goBack => 'กลับ';

  @override
  String get rideCompleted => 'การเดินทางเสร็จสมบูรณ์!';

  @override
  String get rideNameOptional => 'ชื่อการเดินทาง (ไม่บังคับ)';

  @override
  String get rideDescOptional => 'คำอธิบาย (ไม่บังคับ)';

  @override
  String get photos => 'รูปภาพ';

  @override
  String get add => 'เพิ่ม';

  @override
  String get uploadingPhotos => 'กำลังอัปโหลดรูปภาพ...';

  @override
  String get publish => 'เผยแพร่';

  @override
  String get saveForMe => 'บันทึกไว้สำหรับฉัน';

  @override
  String get discard => 'ละทิ้ง';

  @override
  String get confirmDiscardRide => 'ละทิ้งการเดินทาง?';

  @override
  String get discardWarning =>
      'การเดินทางจะถูกลบอย่างถาวรและไม่สามารถกู้คืนได้';

  @override
  String gpsError(String error) {
    return 'ข้อผิดพลาด GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'ไม่สามารถเริ่มการติดตามได้: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'ไม่สามารถเผยแพร่การเดินทางได้: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'ไม่สามารถบันทึกการเดินทางได้: $error';
  }

  @override
  String get privacyZonesTitle => 'โซนความเป็นส่วนตัว';

  @override
  String get locationRequired => 'จำเป็นต้องเข้าถึงตำแหน่งที่ตั้ง';

  @override
  String get locationFetchError => 'ไม่สามารถรับตำแหน่งที่ตั้งได้';

  @override
  String get defaultZoneName => 'โซนของฉัน';

  @override
  String get newZoneTitle => 'โซนความเป็นส่วนตัวใหม่';

  @override
  String get zoneName => 'ชื่อ';

  @override
  String get radiusMeters => 'รัศมี (เมตร)';

  @override
  String get meterSuffix => 'ม.';

  @override
  String get zoneCreated => 'สร้างโซนความเป็นส่วนตัวแล้ว';

  @override
  String get zoneCreateError => 'เกิดข้อผิดพลาดในการสร้างโซน';

  @override
  String get noZones => 'ไม่มีโซนความเป็นส่วนตัว';

  @override
  String get noZonesHint =>
      'เพิ่มโซนรอบบ้าน ที่ทำงาน\nหรือสถานที่ที่ละเอียดอ่อนเพื่อซ่อน\nเส้นทางของคุณจากแผนที่สาธารณะ';

  @override
  String get addZone => 'เพิ่มโซน';

  @override
  String get deleteZone => 'ลบโซน';

  @override
  String confirmDeleteZone(String name) {
    return 'ลบ \"$name\"?\nส่วนของเส้นทางในโซนนี้จะมองเห็นได้อีกครั้งบนแผนที่สาธารณะ';
  }

  @override
  String get zoneDeleted => 'ลบโซนแล้ว';

  @override
  String get zoneDeleteError => 'เกิดข้อผิดพลาดในการลบโซน';

  @override
  String get noLogs => 'ยังไม่มีบันทึก';

  @override
  String get logCopied => 'คัดลอกบันทึกไปยังคลิปบอร์ดแล้ว';

  @override
  String logExportError(String error) {
    return 'ข้อผิดพลาดในการส่งออก: $error';
  }

  @override
  String get clearLog => 'ล้างบันทึก';

  @override
  String get confirmClearLog => 'ลบประวัติดีบักทั้งหมด?';

  @override
  String get logCleared => 'ล้างบันทึกแล้ว';

  @override
  String logClearError(String error) {
    return 'ข้อผิดพลาดในการล้าง: $error';
  }

  @override
  String get debugLogTitle => 'บันทึกดีบัก';

  @override
  String get exportLog => 'ส่งออก';

  @override
  String get clear => 'ล้าง';

  @override
  String get eulaTitle => 'ข้อกำหนดการใช้งาน';

  @override
  String get eulaLoadError => 'ไม่สามารถโหลดข้อกำหนดการใช้งานได้';

  @override
  String get privacyPolicyTitle => 'นโยบายความเป็นส่วนตัว';

  @override
  String get privacyPolicyLoadError => 'ไม่สามารถโหลดนโยบายความเป็นส่วนตัวได้';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'กิจกรรมของชุมชน';

  @override
  String get tabFeed => 'ฟีด';

  @override
  String get tabFriends => 'เพื่อน';

  @override
  String get tabGroups => 'ทีม';

  @override
  String get noActivity => 'ยังไม่มีกิจกรรม';

  @override
  String feedError(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get anonymous => 'ไม่ระบุชื่อ';

  @override
  String timeAgoDays(String d) {
    return '$d วันที่แล้ว';
  }

  @override
  String timeAgoHours(String h) {
    return '$h ชม.ที่แล้ว';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m นาทีที่แล้ว';
  }

  @override
  String get timeAgoNow => 'เมื่อสักครู่';

  @override
  String get search => 'ค้นหา';

  @override
  String get requests => 'คำขอ';

  @override
  String get blocked => 'ถูกบล็อก';

  @override
  String get noFriends => 'ยังไม่มีเพื่อน';

  @override
  String get noFriendsHint => 'ค้นหาด้วยชื่อผู้ใช้และส่งคำขอ';

  @override
  String get user => 'ผู้ใช้';

  @override
  String get removeFriend => 'ลบเพื่อน';

  @override
  String get noGroups => 'คุณยังไม่ได้อยู่ในทีม';

  @override
  String get noGroupsHint => 'สร้างหรือเข้าร่วมทีมแล้วเล่นไปด้วยกัน';

  @override
  String get createTeam => 'สร้างทีม';

  @override
  String get roleAdmin => 'ผู้ดูแล';

  @override
  String get roleCoAdmin => 'ผู้ดูแลร่วม';

  @override
  String get roleMember => 'สมาชิก';

  @override
  String get searchFriends => 'ค้นหาเพื่อน';

  @override
  String get searchHint => 'ป้อนชื่อผู้ใช้...';

  @override
  String get noUsersFound => 'ไม่พบผู้ใช้';

  @override
  String get addFriend => 'เพิ่ม';

  @override
  String get pendingStatus => 'รอดำเนินการ';

  @override
  String get friendsStatus => 'เพื่อน';

  @override
  String get blockedStatus => 'ถูกบล็อก';

  @override
  String get inviteMembers => 'เชิญสมาชิก';

  @override
  String inviteButton(String count) {
    return 'เชิญ ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'เชิญสมาชิก $count คน';
  }

  @override
  String inviteFailure(String count) {
    return 'ไม่สามารถส่งคำเชิญ $count คำเชิญได้';
  }

  @override
  String get requestsTitle => 'คำขอ';

  @override
  String get tabReceived => 'ที่ได้รับ';

  @override
  String get tabSent => 'ที่ส่ง';

  @override
  String get tabInvitations => 'คำเชิญ';

  @override
  String get noPendingRequests => 'ไม่มีคำขอที่รอดำเนินการ';

  @override
  String get noSentRequests => 'ไม่มีคำขอที่ส่ง';

  @override
  String get noInvitations => 'ไม่มีคำเชิญ';

  @override
  String get pendingDot => 'รอดำเนินการ...';

  @override
  String get blockedUsersTitle => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String get noBlockedUsers => 'ไม่มีผู้ใช้ที่ถูกบล็อก';

  @override
  String get unblock => 'ปลดบล็อก';

  @override
  String get alreadyFriends => 'เป็นเพื่อนกันแล้ว';

  @override
  String get blockUser => 'บล็อก';

  @override
  String get addFriendLabel => 'เพิ่มเพื่อน';

  @override
  String get userNotFound => 'ไม่พบผู้ใช้';

  @override
  String get confirmLeaveTeam => 'ออกจากทีม?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการออกจากทีม: $name?';
  }

  @override
  String get leaveTeam => 'ออกจากทีม';

  @override
  String get leave => 'ออก';

  @override
  String get invitedStatus => 'ถูกเชิญ';

  @override
  String get kickMember => 'นำออก';

  @override
  String get demoteToMember => 'ลดระดับเป็นสมาชิก';

  @override
  String get promoteToCoAdmin => 'เลื่อนเป็นผู้ดูแลร่วม';

  @override
  String get transferAdmin => 'โอนผู้ดูแล';

  @override
  String get teamName => 'ชื่อทีม';

  @override
  String get leaderboardTitle => 'อันดับ';

  @override
  String get categorySpeed => 'ความเร็ว';

  @override
  String get categoryDistance => 'ระยะทาง';

  @override
  String get categoryScore => 'คะแนน';

  @override
  String get noRankings => 'ยังไม่มีอันดับในเดือนนี้';

  @override
  String leaderboardError(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get unitSpeed => 'กม./ชม.';

  @override
  String get unitDistance => 'กม.';

  @override
  String get unitScore => 'คะแนน';

  @override
  String get monthJanuary => 'มกราคม';

  @override
  String get monthFebruary => 'กุมภาพันธ์';

  @override
  String get monthMarch => 'มีนาคม';

  @override
  String get monthApril => 'เมษายน';

  @override
  String get monthMay => 'พฤษภาคม';

  @override
  String get monthJune => 'มิถุนายน';

  @override
  String get monthJuly => 'กรกฎาคม';

  @override
  String get monthAugust => 'สิงหาคม';

  @override
  String get monthSeptember => 'กันยายน';

  @override
  String get monthOctober => 'ตุลาคม';

  @override
  String get monthNovember => 'พฤศจิกายน';

  @override
  String get monthDecember => 'ธันวาคม';

  @override
  String get seedErrorTitle => 'ข้อผิดพลาด';

  @override
  String get seedErrorMessage => 'ไม่สามารถโหลดชาร์ดได้ ข้อผิดพลาดภายใน';

  @override
  String get understood => 'เข้าใจแล้ว';

  @override
  String get recoveryPaused => 'หยุดการเดินทางชั่วคราว';

  @override
  String get recoveryInProgress => 'การเดินทางกำลังดำเนินอยู่';

  @override
  String get recoveryPausedMsg =>
      'คุณมีการเดินทางที่หยุดชั่วคราว ต้องการดำเนินต่อหรือไม่?';

  @override
  String get recoveryInProgressMsg =>
      'คุณมีการเดินทางที่ยังไม่เสร็จ ต้องการดำเนินต่อหรือไม่?';

  @override
  String get continueAction => 'ดำเนินต่อ';

  @override
  String get locationRequiredTitle => 'ต้องการสิทธิ์เข้าถึงตำแหน่งที่ตั้ง';

  @override
  String get locationRequiredMsg =>
      'ในการบันทึกเส้นทาง เราจำเป็นต้องเข้าถึงตำแหน่งที่ตั้งของคุณ ไปที่การตั้งค่าเพื่อเปิดใช้งาน';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get backgroundLocationTitle => 'ตำแหน่งพื้นหลัง';

  @override
  String get backgroundLocationMsg =>
      'ในการบันทึกเส้นทางขณะแอปทำงานในพื้นหลัง เราจำเป็นต้องเข้าถึงตำแหน่งที่ตั้งตลอดเวลา ไปที่การตั้งค่าเพื่อเปลี่ยน';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'ทอง';

  @override
  String get prismaSilver => 'เงิน';

  @override
  String get prismaBronze => 'ทองแดง';

  @override
  String get prismaCollected => 'เก็บแล้ว';

  @override
  String get prismaAvailable => 'พร้อมให้เก็บ';

  @override
  String get distanceLabel => 'ระยะทาง:';

  @override
  String get availableIn => 'พร้อมใน:';

  @override
  String get pitStopCompetitive => 'Pit Stop แข่งขัน';

  @override
  String get pitStopCasual => 'Pit Stop ทั่วไป';

  @override
  String get challengeLabel => 'ความท้าทาย:';

  @override
  String radiusLabel(String radius) {
    return 'รัศมี: $radius ม.';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'สั้น';

  @override
  String get rideTitleMedium => 'ปานกลาง';

  @override
  String get rideTitleLong => 'ยิ่งใหญ่';

  @override
  String get timeMidnight => 'เที่ยงคืน';

  @override
  String get timeEarlyMorning => 'รุ่งสาง';

  @override
  String get timeMorning => 'ตอนเช้า';

  @override
  String get timeNoon => 'ตอนเที่ยง';

  @override
  String get timeAfternoon => 'ตอนบ่าย';

  @override
  String get timeEvening => 'ตอนพลบค่ำ';

  @override
  String get timeNight => 'ตอนกลางคืน';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase ที่ $place';
  }

  @override
  String get placeEarth => 'โลก';

  @override
  String get forgotPassword => 'ลืมรหัสผ่าน?';

  @override
  String get forgotPasswordTitle => 'รีเซ็ตรหัสผ่าน';

  @override
  String get forgotPasswordMessage =>
      'ป้อนอีเมลของคุณ แล้วเราจะส่งลิงก์รีเซ็ตรหัสผ่านให้คุณ';

  @override
  String get sendResetLink => 'ส่งลิงก์';

  @override
  String get resetLinkSent => 'เราได้ส่งลิงก์กู้คืนไปยังอีเมลของคุณแล้ว';

  @override
  String get resetPasswordTitle => 'รหัสผ่านใหม่';

  @override
  String get newPasswordLabel => 'รหัสผ่านใหม่';

  @override
  String get confirmNewPasswordLabel => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get passwordUpdated => 'อัปเดตรหัสผ่านเรียบร้อยแล้ว';

  @override
  String get updatePassword => 'อัปเดตรหัสผ่าน';

  @override
  String get passwordResetSuccess => 'รหัสผ่านของคุณได้รับการอัปเดตแล้ว';

  @override
  String routeDistance(String distance) {
    return 'ระยะทาง: $distance กม.';
  }

  @override
  String estimatedTime(String time) {
    return 'เวลาโดยประมาณ: $time';
  }

  @override
  String get speedLabel => 'ความเร็ว';

  @override
  String get unitKmh => 'กม./ชม.';

  @override
  String feedCompletedRoute(String distance) {
    return 'ปั่นครบ $distance กม. แล้ว';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'พบ Prisma $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count สมาชิก';
  }

  @override
  String get saving => 'กำลังบันทึก...';

  @override
  String get errorSavingRide => 'ข้อผิดพลาดในการบันทึกการเดินทาง';

  @override
  String get ridePublished => 'เผยแพร่การเดินทางแล้ว';

  @override
  String get rideSavedPrivate => 'บันทึกการเดินทางเป็นส่วนตัวแล้ว';

  @override
  String errorReadingLog(String error) {
    return 'ข้อผิดพลาดในการอ่านบันทึก: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'เซิร์ฟเวอร์ไม่พร้อมใช้งาน\nกรุณาลองอีกครั้งในภายหลัง';

  @override
  String get friendRequestMutualTitle => 'คำขอเป็นเพื่อนตรงกัน!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name ส่งคำขอเป็นเพื่อนถึงคุณแล้ว ตอนนี้คุณเป็นเพื่อนกันแล้ว!';
  }

  @override
  String get friendRequestSent => 'ส่งคำขอเป็นเพื่อนแล้ว!';

  @override
  String get friendRequestError => 'ไม่สามารถส่งคำขอเป็นเพื่อนได้';

  @override
  String get mutualRequestAccept => 'ยอมรับ';

  @override
  String get dataNotLoaded =>
      'ไม่สามารถโหลดข้อมูลบางส่วนได้เนื่องจากข้อผิดพลาดของเซิร์ฟเวอร์';

  @override
  String get friendRequestsNotLoaded =>
      'ไม่สามารถโหลดคำขอเป็นเพื่อนบางรายการได้เนื่องจากข้อผิดพลาดของเซิร์ฟเวอร์';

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
  String get feedPrivateRoute => 'เส้นทางถูกซ่อน — เห็นได้เฉพาะผู้เขียน';

  @override
  String get profileVisibility => 'การมองเห็นโปรไฟล์';

  @override
  String get handleLabel => 'ชื่อผู้ใช้';

  @override
  String get trailStyleSetting => 'เส้นทาง';

  @override
  String get trailStyleFire => 'ถ่าน';

  @override
  String get trailStyleSaber => 'ดาบ';

  @override
  String get trailStylePulse => 'ชีพจร';

  @override
  String get tailPackLocked => 'ซื้อแพ็กเครื่องประดับเพื่อปลดล็อกเส้นทางนี้';

  @override
  String get tailPackUnlock => 'ปลดล็อกแพ็กเส้นทาง';

  @override
  String get tailPackOwned => 'เป็นเจ้าของแพ็กเส้นทางแล้ว';

  @override
  String get restorePurchases => 'กู้คืนการซื้อ';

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
