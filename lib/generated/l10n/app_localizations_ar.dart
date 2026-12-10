// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'احرق أثرك.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'تسجيل مسارك...';

  @override
  String get welcomeBack => 'مرحبًا بعودتك.';

  @override
  String get createAccount => 'أنشئ حسابك.';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'بريد إلكتروني غير صالح';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordMinLength => '6 أحرف كحد أدنى';

  @override
  String get confirmPasswordLabel => 'أعد إدخال كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get rateLimitError =>
      'لقد حاولت التسجيل مؤخرًا. حاول مرة أخرى بعد دقيقتين.';

  @override
  String get invalidCredentials => 'بيانات الدخول غير صحيحة.';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get toggleSignUp => 'ليس لديك حساب؟ سجّل';

  @override
  String get toggleSignIn => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get orDivider => 'أو';

  @override
  String get continueWithGoogle => 'المتابعة مع Google';

  @override
  String get continueWithApple => 'المتابعة مع Apple';

  @override
  String get verifyEmailTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get otpSentMessage => 'أرسلنا رمزًا من 6 أرقام إلى';

  @override
  String get otpExpiresIn => 'الرمز ينتهي بعد ساعة واحدة';

  @override
  String get verify => 'تحقق';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get backToLogin => 'العودة إلى تسجيل الدخول';

  @override
  String get otpRequired => 'أدخل الرمز المكون من 6 أرقام';

  @override
  String get otpIncorrect => 'الرمز غير صحيح.';

  @override
  String get otpResent => 'تم إرسال رمز جديد إلى بريدك الإلكتروني';

  @override
  String otpResendLimit(String cooldown) {
    return 'لقد وصلت إلى حد إعادة الإرسال.\nانتظر $cooldown وحاول مرة أخرى.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'محاولات كثيرة جدًا. حاول مرة أخرى بعد $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return 'متبقي $count محاولة';
  }

  @override
  String get onboardingStep1Title => 'ما هو نشاطك الرئيسي؟';

  @override
  String get onboardingStep1Desc => 'يساعدنا نشاطك الرئيسي في تخصيص تجربتك.';

  @override
  String get activityCyclist => 'درّاج';

  @override
  String get activityRunner => 'عدّاء';

  @override
  String get activityBoth => 'كلاهما';

  @override
  String get onboardingStep2Title => 'ما هو أسلوبك البصري؟';

  @override
  String get onboardingStep2Desc => 'يمكنك تغييره في أي وقت من الإعدادات.';

  @override
  String get themeAuto => 'تلقائي (نهار/ليل)';

  @override
  String get themeLight => 'كلاسيكي (فاتح)';

  @override
  String get themeDark => 'داكن (Dracula)';

  @override
  String get onboardingStep3Title => 'هل تريد أن تكون مساراتك عامة؟';

  @override
  String get onboardingStep3Desc => 'أنت مخفي افتراضيًا. أنت فقط ترى مساراتك.';

  @override
  String get privacyOnlyMe => 'أنا فقط';

  @override
  String get privacyFriends => 'الأصدقاء';

  @override
  String get privacyPublicByDefault => 'عام افتراضيًا';

  @override
  String get onboardingStep4Title => 'كم تريد إخفاء أوقاتك؟';

  @override
  String get onboardingStep4Desc => 'احمِ خصوصيتك بعرض أوقات تقريبية.';

  @override
  String get obfuscation15min => '±15 دقيقة';

  @override
  String get obfuscation30min => '±30 دقيقة';

  @override
  String get obfuscation1hour => '±1 ساعة';

  @override
  String get next => 'التالي';

  @override
  String get startPlaying => 'ابدأ اللعب!';

  @override
  String get onboardingSaveError => 'تعذر حفظ ملفك الشخصي. حاول مرة أخرى.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get sectionVisual => 'المظهر';

  @override
  String get themeSetting => 'السمة';

  @override
  String get themeAutoShort => 'تلقائي';

  @override
  String get themeLightShort => 'كلاسيكي دائمًا';

  @override
  String get themeDarkShort => 'داكن دائمًا';

  @override
  String get sectionPrivacy => 'الخصوصية';

  @override
  String get publicRoutesDefault => 'مسارات عامة افتراضيًا';

  @override
  String get disabled => 'معطل';

  @override
  String get timeObfuscation => 'إخفاء الأوقات';

  @override
  String get timeObfuscationValue => '±30 دقيقة';

  @override
  String get privacyZones => 'مناطق الخصوصية';

  @override
  String get manage => 'إدارة';

  @override
  String get sectionAccount => 'الحساب';

  @override
  String get team => 'الفريق';

  @override
  String get noTeam => 'لا يوجد فريق';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get sectionLegal => 'قانوني';

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get sectionDebug => 'التصحيح';

  @override
  String get debugLog => 'سجل التصحيح';

  @override
  String get view => 'عرض';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'لاعب';

  @override
  String get activityBike => 'درّاج';

  @override
  String get activityRun => 'عدّاء';

  @override
  String get activityMulti => 'متعدد الرياضات';

  @override
  String get statsKmPerMonth => 'كم / شهر';

  @override
  String get statsShards => 'الشظايا';

  @override
  String get statsRides => 'الجولات';

  @override
  String get prismaCollection => 'مجموعة الـ Prismas';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'لا توجد Prismas بعد';

  @override
  String get noPrismasHint => 'أكمل الجولات لاكتشافها على الخريطة.';

  @override
  String get plannedRoutes => 'المسارات المخططة';

  @override
  String get noPlannedRoutes => 'لا توجد مسارات مخططة';

  @override
  String get noPlannedRoutesHint => 'خطط لمساراتك مسبقًا\nلتكون جاهزة دائمًا.';

  @override
  String get recentActivity => 'النشاط الأخير';

  @override
  String get noRecentActivity => 'لا يوجد نشاط حديث';

  @override
  String get noRecentActivityHint => 'ستظهر جولاتك القادمة هنا.';

  @override
  String get editName => 'تعديل الاسم';

  @override
  String get yourPlayerName => 'اسم لاعبك';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get imageReadError => 'تعذر قراءة الصورة.';

  @override
  String avatarUploadError(String error) {
    return 'خطأ في تغيير الصورة الرمزية: $error';
  }

  @override
  String get deleteRoute => 'حذف المسار';

  @override
  String confirmDeleteRoute(String name) {
    return 'حذف \"$name\"؟';
  }

  @override
  String get routeDeleted => 'تم حذف المسار';

  @override
  String get routeDeleteError => 'خطأ في حذف المسار';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • الرتبة V';
  }

  @override
  String get newRoute => 'مسار جديد';

  @override
  String get editRoute => 'تعديل المسار';

  @override
  String get routeNeedsStartEnd => 'تحتاج إلى نقطة بداية ونهاية على الأقل';

  @override
  String get unnamedRoute => 'مسار بدون اسم';

  @override
  String get routeSaved => 'تم حفظ المسار';

  @override
  String get routeSaveError => 'خطأ في حفظ المسار';

  @override
  String get saveRoute => 'حفظ المسار';

  @override
  String get routeName => 'اسم المسار';

  @override
  String get descriptionOptional => 'الوصف (اختياري)';

  @override
  String get tapMapToAddPoints => 'اضغط على الخريطة لإضافة نقاط';

  @override
  String get routeInstructions =>
      'الضغطة الأولى = نقطة البداية\nالضغطات التالية = نقاط مسار\nاضغط \"تعيين النهاية\" لنقطة النهاية';

  @override
  String get undo => 'تراجع';

  @override
  String get setEnd => 'تعيين النهاية';

  @override
  String get endPoint => 'النهاية';

  @override
  String get editRouteTitle => 'تعديل المسار';

  @override
  String get unnamedRide => 'جولة بدون اسم';

  @override
  String get statDistance => 'المسافة';

  @override
  String get statDuration => 'المدة';

  @override
  String get statAvgSpeed => 'متوسط السرعة';

  @override
  String get statMaxSpeed => 'السرعة القصوى';

  @override
  String get statElevation => 'الارتفاع';

  @override
  String get statBeastMode => 'الووحش';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get confirmDeleteRide => 'حذف الجولة؟';

  @override
  String get deletePermanentWarning => 'سيتم حذفها نهائيًا.';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get rideNotFound => 'الجولة غير موجودة';

  @override
  String get editRideTitle => 'تعديل الجولة';

  @override
  String get rideName => 'الاسم';

  @override
  String get rideDescription => 'الوصف';

  @override
  String get altitude => 'الارتفاع';

  @override
  String get speedUnit => 'كم/س';

  @override
  String get distance => 'المسافة';

  @override
  String get slope => 'الانحدار';

  @override
  String get intensity => 'الشدة';

  @override
  String get finishing => 'جارٍ الإنهاء...';

  @override
  String get finishRoute => 'إنهاء الجولة';

  @override
  String get retryLabel => 'إعادة المحاولة';

  @override
  String get noRideToShow => 'لا توجد جولة لعرضها';

  @override
  String get goBack => 'العودة';

  @override
  String get rideCompleted => 'اكتملت الجولة!';

  @override
  String get rideNameOptional => 'اسم الجولة (اختياري)';

  @override
  String get rideDescOptional => 'الوصف (اختياري)';

  @override
  String get photos => 'الصور';

  @override
  String get add => 'إضافة';

  @override
  String get uploadingPhotos => 'جارٍ رفع الصور...';

  @override
  String get publish => 'نشر';

  @override
  String get saveForMe => 'احفظ لي';

  @override
  String get discard => 'تجاهل';

  @override
  String get confirmDiscardRide => 'تجاهل الجولة؟';

  @override
  String get discardWarning => 'سيتم حذف الجولة نهائيًا ولا يمكن استعادتها.';

  @override
  String gpsError(String error) {
    return 'خطأ في GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'تعذر بدء التتبع: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'تعذر نشر الجولة: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'تعذر حفظ الجولة: $error';
  }

  @override
  String get privacyZonesTitle => 'مناطق الخصوصية';

  @override
  String get locationRequired => 'الوصول إلى الموقع مطلوب';

  @override
  String get locationFetchError => 'تعذر الحصول على الموقع';

  @override
  String get defaultZoneName => 'منطقتي';

  @override
  String get newZoneTitle => 'منطقة خصوصية جديدة';

  @override
  String get zoneName => 'الاسم';

  @override
  String get radiusMeters => 'نصف القطر (متر)';

  @override
  String get meterSuffix => 'م';

  @override
  String get zoneCreated => 'تم إنشاء منطقة الخصوصية';

  @override
  String get zoneCreateError => 'خطأ في إنشاء المنطقة';

  @override
  String get noZones => 'لا توجد مناطق خصوصية';

  @override
  String get noZonesHint =>
      'أضف مناطق حول منزلك أو عملك\nأو أي مكان حساس لإخفاء\nمساراتك من الخريطة العامة.';

  @override
  String get addZone => 'إضافة منطقة';

  @override
  String get deleteZone => 'حذف المنطقة';

  @override
  String confirmDeleteZone(String name) {
    return 'حذف \"$name\"؟\nستصبح أجزاء المسار في هذه المنطقة مرئية مرة أخرى على الخريطة العامة.';
  }

  @override
  String get zoneDeleted => 'تم حذف المنطقة';

  @override
  String get zoneDeleteError => 'خطأ في حذف المنطقة';

  @override
  String get noLogs => 'لا توجد سجلات بعد.';

  @override
  String get logCopied => 'تم نسخ السجل إلى الحافظة';

  @override
  String logExportError(String error) {
    return 'خطأ في التصدير: $error';
  }

  @override
  String get clearLog => 'مسح السجل';

  @override
  String get confirmClearLog => 'هل تريد حذف كل سجل التصحيح؟';

  @override
  String get logCleared => 'تم مسح السجل.';

  @override
  String logClearError(String error) {
    return 'خطأ في المسح: $error';
  }

  @override
  String get debugLogTitle => 'سجل التصحيح';

  @override
  String get exportLog => 'تصدير';

  @override
  String get clear => 'مسح';

  @override
  String get eulaTitle => 'شروط الاستخدام';

  @override
  String get eulaLoadError => 'تعذر تحميل شروط الاستخدام.';

  @override
  String get privacyPolicyTitle => 'سياسة الخصوصية';

  @override
  String get privacyPolicyLoadError => 'تعذر تحميل سياسة الخصوصية.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'نشاط المجتمع';

  @override
  String get tabFeed => 'التغذية';

  @override
  String get tabFriends => 'الأصدقاء';

  @override
  String get tabGroups => 'الفرق';

  @override
  String get noActivity => 'لا يوجد نشاط بعد';

  @override
  String feedError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get anonymous => 'مجهول';

  @override
  String timeAgoDays(String d) {
    return 'منذ $d ي';
  }

  @override
  String timeAgoHours(String h) {
    return 'منذ $h س';
  }

  @override
  String timeAgoMinutes(String m) {
    return 'منذ $m د';
  }

  @override
  String get timeAgoNow => 'الآن';

  @override
  String get search => 'بحث';

  @override
  String get requests => 'الطلبات';

  @override
  String get blocked => 'المحظورون';

  @override
  String get noFriends => 'لا يوجد أصدقاء بعد';

  @override
  String get noFriendsHint => 'ابحث باسم المستخدم وأرسل طلبًا';

  @override
  String get user => 'مستخدم';

  @override
  String get removeFriend => 'إزالة صديق';

  @override
  String get noGroups => 'أنت لست في فريق بعد.';

  @override
  String get noGroupsHint => 'أنشئ أو انضم إلى فريق والعبوا معًا.';

  @override
  String get createTeam => 'إنشاء فريق';

  @override
  String get roleAdmin => 'مدير';

  @override
  String get roleCoAdmin => 'مساعد مدير';

  @override
  String get roleMember => 'عضو';

  @override
  String get searchFriends => 'بحث عن أصدقاء';

  @override
  String get searchHint => 'أدخل اسم المستخدم...';

  @override
  String get noUsersFound => 'لم يتم العثور على مستخدمين';

  @override
  String get addFriend => 'إضافة';

  @override
  String get pendingStatus => 'قيد الانتظار';

  @override
  String get friendsStatus => 'أصدقاء';

  @override
  String get blockedStatus => 'محظور';

  @override
  String get inviteMembers => 'دعوة أعضاء';

  @override
  String inviteButton(String count) {
    return 'دعوة ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'تمت دعوة $count من الأعضاء';
  }

  @override
  String inviteFailure(String count) {
    return 'تعذر إرسال $count من الدعوات';
  }

  @override
  String get requestsTitle => 'الطلبات';

  @override
  String get tabReceived => 'المستلمة';

  @override
  String get tabSent => 'المرسلة';

  @override
  String get tabInvitations => 'الدعوات';

  @override
  String get noPendingRequests => 'لا توجد طلبات معلقة';

  @override
  String get noSentRequests => 'لا توجد طلبات مرسلة';

  @override
  String get noInvitations => 'لا توجد دعوات';

  @override
  String get pendingDot => 'قيد الانتظار...';

  @override
  String get blockedUsersTitle => 'المستخدمون المحظورون';

  @override
  String get noBlockedUsers => 'لا يوجد مستخدمون محظورون';

  @override
  String get unblock => 'إلغاء الحظر';

  @override
  String get alreadyFriends => 'أصدقاء بالفعل';

  @override
  String get blockUser => 'حظر';

  @override
  String get addFriendLabel => 'إضافة صديق';

  @override
  String get userNotFound => 'المستخدم غير موجود';

  @override
  String get confirmLeaveTeam => 'مغادرة الفريق؟';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'هل أنت متأكد من رغبتك في مغادرة الفريق: $name؟';
  }

  @override
  String get leaveTeam => 'مغادرة الفريق';

  @override
  String get leave => 'مغادرة';

  @override
  String get invitedStatus => 'مدعو';

  @override
  String get kickMember => 'إزالة';

  @override
  String get demoteToMember => 'خفض إلى عضو';

  @override
  String get promoteToCoAdmin => 'ترقية إلى مساعد مدير';

  @override
  String get transferAdmin => 'نقل الإدارة';

  @override
  String get teamName => 'اسم الفريق';

  @override
  String get leaderboardTitle => 'لوحة المتصدرين';

  @override
  String get categorySpeed => 'السرعة';

  @override
  String get categoryDistance => 'المسافة';

  @override
  String get categoryScore => 'النقاط';

  @override
  String get noRankings => 'لا توجد تصنيفات لهذا الشهر بعد';

  @override
  String leaderboardError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get unitSpeed => 'كم/س';

  @override
  String get unitDistance => 'كم';

  @override
  String get unitScore => 'نقطة';

  @override
  String get monthJanuary => 'يناير';

  @override
  String get monthFebruary => 'فبراير';

  @override
  String get monthMarch => 'مارس';

  @override
  String get monthApril => 'أبريل';

  @override
  String get monthMay => 'مايو';

  @override
  String get monthJune => 'يونيو';

  @override
  String get monthJuly => 'يوليو';

  @override
  String get monthAugust => 'أغسطس';

  @override
  String get monthSeptember => 'سبتمبر';

  @override
  String get monthOctober => 'أكتوبر';

  @override
  String get monthNovember => 'نوفمبر';

  @override
  String get monthDecember => 'ديسمبر';

  @override
  String get seedErrorTitle => 'خطأ';

  @override
  String get seedErrorMessage => 'تعذر تحميل الشظايا. خطأ داخلي.';

  @override
  String get understood => 'فهمت';

  @override
  String get recoveryPaused => 'الجولة متوقفة';

  @override
  String get recoveryInProgress => 'الجولة قيد التقدم';

  @override
  String get recoveryPausedMsg => 'لديك جولة متوقفة. هل تريد الاستمرار؟';

  @override
  String get recoveryInProgressMsg =>
      'لديك جولة غير مكتملة. هل تريد الاستمرار؟';

  @override
  String get continueAction => 'استمرار';

  @override
  String get locationRequiredTitle => 'الوصول إلى الموقع مطلوب';

  @override
  String get locationRequiredMsg =>
      'لتسجيل المسارات، نحتاج إلى الوصول إلى موقعك. اذهب إلى الإعدادات لتفعيله.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get backgroundLocationTitle => 'الموقع في الخلفية';

  @override
  String get backgroundLocationMsg =>
      'لتسجيل المسارات أثناء تشغيل التطبيق في الخلفية، نحتاج إلى الوصول إلى موقعك طوال الوقت. اذهب إلى الإعدادات لتغييره.';

  @override
  String get beastBadge => '⚡ الوحش';

  @override
  String get prismaGold => 'ذهبي';

  @override
  String get prismaSilver => 'فضي';

  @override
  String get prismaBronze => 'برونزي';

  @override
  String get prismaCollected => 'تم جمعه بالفعل';

  @override
  String get prismaAvailable => 'متاح للجمع';

  @override
  String get distanceLabel => 'المسافة:';

  @override
  String get availableIn => 'متاح بعد:';

  @override
  String get pitStopCompetitive => 'محطة تنافسية';

  @override
  String get pitStopCasual => 'محطة عادية';

  @override
  String get challengeLabel => 'التحدي:';

  @override
  String radiusLabel(String radius) {
    return 'نصف القطر: $radius م';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'قصيرة';

  @override
  String get rideTitleMedium => 'جولة';

  @override
  String get rideTitleLong => 'ملحمية';

  @override
  String get timeMidnight => 'في منتصف الليل';

  @override
  String get timeEarlyMorning => 'عند الفجر';

  @override
  String get timeMorning => 'في الصباح';

  @override
  String get timeNoon => 'عند الظهر';

  @override
  String get timeAfternoon => 'في المساء';

  @override
  String get timeEvening => 'عند الغروب';

  @override
  String get timeNight => 'في الليل';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase في $place';
  }

  @override
  String get placeEarth => 'العالم';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get forgotPasswordMessage =>
      'أدخل بريدك الإلكتروني وسنرسل لك رابطًا لإعادة تعيين كلمة المرور.';

  @override
  String get sendResetLink => 'إرسال الرابط';

  @override
  String get resetLinkSent => 'لقد أرسلنا رابط الاستعادة إلى بريدك الإلكتروني.';

  @override
  String get resetPasswordTitle => 'كلمة مرور جديدة';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get confirmNewPasswordLabel => 'أعد إدخال كلمة المرور الجديدة';

  @override
  String get passwordUpdated => 'تم تحديث كلمة المرور بنجاح.';

  @override
  String get updatePassword => 'تحديث كلمة المرور';

  @override
  String get passwordResetSuccess => 'تم تحديث كلمة المرور الخاصة بك.';

  @override
  String routeDistance(String distance) {
    return 'المسافة: $distance كم';
  }

  @override
  String estimatedTime(String time) {
    return 'الوقت المقدر: $time';
  }

  @override
  String get speedLabel => 'السرعة';

  @override
  String get unitKmh => 'كم/س';

  @override
  String feedCompletedRoute(String distance) {
    return 'أكمل مسافة $distance كم';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'عثر على Prisma $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count أعضاء';
  }

  @override
  String get saving => 'جارٍ الحفظ...';

  @override
  String get errorSavingRide => 'خطأ في حفظ الجولة';

  @override
  String get ridePublished => 'تم نشر الجولة';

  @override
  String get rideSavedPrivate => 'تم حفظ الجولة كخاصة';

  @override
  String errorReadingLog(String error) {
    return 'خطأ في قراءة السجل: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'الخادم غير متاح.\nيرجى المحاولة مرة أخرى لاحقًا.';

  @override
  String get friendRequestMutualTitle => 'تم تطابق طلب الصداقة!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name أرسل لك طلب صداقة بالفعل. أنتم الآن أصدقاء!';
  }

  @override
  String get friendRequestSent => 'تم إرسال طلب الصداقة!';

  @override
  String get friendRequestError => 'تعذر إرسال طلب الصداقة';

  @override
  String get mutualRequestAccept => 'قبول';

  @override
  String get dataNotLoaded => 'تعذّر تحميل بعض البيانات بسبب خطأ في الخادم.';

  @override
  String get friendRequestsNotLoaded =>
      'تعذّر تحميل بعض طلبات الصداقة بسبب خطأ في الخادم.';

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
  String get feedPrivateRoute => 'المسار مخفي — مرئي للمؤلف فقط';

  @override
  String get profileVisibility => 'ظهور الملف الشخصي';

  @override
  String get handleLabel => 'اسم المستخدم';

  @override
  String get trailStyleSetting => 'أثر';

  @override
  String get trailStyleFire => 'جمرة';

  @override
  String get trailStyleSaber => 'سيف';

  @override
  String get trailStylePulse => 'نبض';

  @override
  String get tailPackLocked => 'اشترِ حزمة التجميل لفتح هذا الأثر';

  @override
  String get tailPackUnlock => 'فتح حزمة الآثار';

  @override
  String get tailPackOwned => 'تم شراء حزمة الآثار';

  @override
  String get restorePurchases => 'استعادة المشتريات';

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
