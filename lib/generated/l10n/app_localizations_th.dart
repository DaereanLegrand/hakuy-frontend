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
}
