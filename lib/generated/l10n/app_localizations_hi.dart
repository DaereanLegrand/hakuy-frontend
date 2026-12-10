// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'अपनी छाप जलाओ।';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'तुम्हारा रूट रिकॉर्ड हो रहा है...';

  @override
  String get welcomeBack => 'वापस स्वागत है।';

  @override
  String get createAccount => 'अपना खाता बनाओ।';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'अमान्य ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get passwordMinLength => 'कम से कम 6 अक्षर';

  @override
  String get confirmPasswordLabel => 'पासवर्ड दोबारा डालो';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get rateLimitError =>
      'हाल ही में रजिस्टर करने का प्रयास किया था। कुछ मिनट में फिर से कोशिश करो।';

  @override
  String get invalidCredentials => 'दिए गए क्रेडेंशियल सही नहीं हैं।';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signUp => 'रजिस्टर करें';

  @override
  String get toggleSignUp => 'खाता नहीं है? रजिस्टर करो';

  @override
  String get toggleSignIn => 'पहले से खाता है? साइन इन करो';

  @override
  String get orDivider => 'या';

  @override
  String get continueWithGoogle => 'Google से जारी रखें';

  @override
  String get continueWithApple => 'Apple से जारी रखें';

  @override
  String get verifyEmailTitle => 'अपना ईमेल वेरिफाई करो';

  @override
  String get otpSentMessage => 'हमने 6 अंकों का कोड भेजा है';

  @override
  String get otpExpiresIn => 'कोड 1 घंटे में एक्सपायर हो जाएगा';

  @override
  String get verify => 'वेरिफाई करें';

  @override
  String get resendCode => 'कोड पुनः भेजें';

  @override
  String get backToLogin => 'लॉगिन पर वापस जाएँ';

  @override
  String get otpRequired => '6 अंकों का कोड डालो';

  @override
  String get otpIncorrect => 'कोड गलत है।';

  @override
  String get otpResent => 'नया कोड तुम्हारे ईमेल पर भेज दिया गया है';

  @override
  String otpResendLimit(String cooldown) {
    return 'रीसेंड सीमा समाप्त।\n$cooldown रुको और फिर से कोशिश करो।';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'बहुत अधिक प्रयास। $time में फिर से कोशिश करो।';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count प्रयास बाकी';
  }

  @override
  String get onboardingStep1Title => 'तुम्हारी मुख्य गतिविधि क्या है?';

  @override
  String get onboardingStep1Desc =>
      'तुम्हारी मुख्य गतिविधि हमें तुम्हारा अनुभव वैयक्तिकृत करने में मदद करती है।';

  @override
  String get activityCyclist => 'साइकिलिस्ट';

  @override
  String get activityRunner => 'धावक';

  @override
  String get activityBoth => 'दोनों';

  @override
  String get onboardingStep2Title => 'तुम्हारी विज़ुअल शैली क्या है?';

  @override
  String get onboardingStep2Desc => 'सेटिंग्स में कभी भी बदल सकते हो।';

  @override
  String get themeAuto => 'ऑटो (दिन/रात)';

  @override
  String get themeLight => 'क्लासिक (लाइट)';

  @override
  String get themeDark => 'डार्क (ड्रैकुला)';

  @override
  String get onboardingStep3Title =>
      'क्या तुम अपने रूट्स को सार्वजनिक रखना चाहते हो?';

  @override
  String get onboardingStep3Desc =>
      'डिफ़ॉल्ट रूप से तुम अदृश्य हो। केवल तुम अपने ट्रेल्स देख सकते हो।';

  @override
  String get privacyOnlyMe => 'केवल मैं';

  @override
  String get privacyFriends => 'मित्र';

  @override
  String get privacyPublicByDefault => 'डिफ़ॉल्ट रूप से सार्वजनिक';

  @override
  String get onboardingStep4Title => 'अपने समय को कितना धुंधला करना चाहते हो?';

  @override
  String get onboardingStep4Desc =>
      'अनुमानित समय दिखाकर अपनी प्राइवेसी सुरक्षित रखो।';

  @override
  String get obfuscation15min => '±15 मिनट';

  @override
  String get obfuscation30min => '±30 मिनट';

  @override
  String get obfuscation1hour => '±1 घंटा';

  @override
  String get next => 'अगला';

  @override
  String get startPlaying => 'खेलना शुरू करो!';

  @override
  String get onboardingSaveError =>
      'तुम्हारा प्रोफ़ाइल सेव नहीं हो सका। फिर से कोशिश करो।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get sectionVisual => 'विज़ुअल';

  @override
  String get themeSetting => 'थीम';

  @override
  String get themeAutoShort => 'ऑटो';

  @override
  String get themeLightShort => 'हमेशा क्लासिक';

  @override
  String get themeDarkShort => 'हमेशा डार्क';

  @override
  String get sectionPrivacy => 'प्राइवेसी';

  @override
  String get publicRoutesDefault => 'डिफ़ॉल्ट रूप से सार्वजनिक रूट्स';

  @override
  String get disabled => 'निष्क्रिय';

  @override
  String get timeObfuscation => 'समय धुंधला करें';

  @override
  String get timeObfuscationValue => '±30 मिनट';

  @override
  String get privacyZones => 'प्राइवेसी ज़ोन';

  @override
  String get manage => 'प्रबंधित करें';

  @override
  String get sectionAccount => 'खाता';

  @override
  String get team => 'टीम';

  @override
  String get noTeam => 'कोई टीम नहीं';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get sectionLegal => 'कानूनी';

  @override
  String get termsOfUse => 'उपयोग की शर्तें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get sectionDebug => 'डीबग';

  @override
  String get debugLog => 'डीबग लॉग';

  @override
  String get view => 'देखें';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'खिलाड़ी';

  @override
  String get activityBike => 'साइकिलिस्ट';

  @override
  String get activityRun => 'धावक';

  @override
  String get activityMulti => 'मल्टीस्पोर्ट';

  @override
  String get statsKmPerMonth => 'किमी / महीना';

  @override
  String get statsShards => 'शार्ड्स';

  @override
  String get statsRides => 'राइड्स';

  @override
  String get prismaCollection => 'प्रिज़्मा संग्रह';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'अभी तक कोई प्रिज़्मा नहीं';

  @override
  String get noPrismasHint => 'मैप पर प्रिज़्मा खोजने के लिए राइड पूरी करो।';

  @override
  String get plannedRoutes => 'प्लान की गई रूट्स';

  @override
  String get noPlannedRoutes => 'कोई प्लान की गई रूट नहीं';

  @override
  String get noPlannedRoutesHint =>
      'अपनी रूट्स पहले से प्लान करो\nताकि वे हमेशा तैयार रहें।';

  @override
  String get recentActivity => 'हाल की गतिविधि';

  @override
  String get noRecentActivity => 'कोई हाल की गतिविधि नहीं';

  @override
  String get noRecentActivityHint => 'तुम्हारी आने वाली राइड्स यहाँ दिखेंगी।';

  @override
  String get editName => 'नाम बदलें';

  @override
  String get yourPlayerName => 'तुम्हारा खिलाड़ी नाम';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सेव करें';

  @override
  String get imageReadError => 'इमेज पढ़ी नहीं जा सकी।';

  @override
  String avatarUploadError(String error) {
    return 'अवतार बदलने में त्रुटि: $error';
  }

  @override
  String get deleteRoute => 'रूट हटाएँ';

  @override
  String confirmDeleteRoute(String name) {
    return '\"$name\" हटाएँ?';
  }

  @override
  String get routeDeleted => 'रूट हटा दी गई';

  @override
  String get routeDeleteError => 'रूट हटाने में त्रुटि';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • रैंक V';
  }

  @override
  String get newRoute => 'नई रूट';

  @override
  String get editRoute => 'रूट बदलें';

  @override
  String get routeNeedsStartEnd => 'कम से कम एक शुरुआत और अंत बिंदु चाहिए';

  @override
  String get unnamedRoute => 'बिना नाम की रूट';

  @override
  String get routeSaved => 'रूट सेव हो गई';

  @override
  String get routeSaveError => 'रूट सेव करने में त्रुटि';

  @override
  String get saveRoute => 'रूट सेव करें';

  @override
  String get routeName => 'रूट का नाम';

  @override
  String get descriptionOptional => 'विवरण (वैकल्पिक)';

  @override
  String get tapMapToAddPoints => 'पॉइंट जोड़ने के लिए मैप पर टैप करो';

  @override
  String get routeInstructions =>
      'पहला टैप = शुरुआत पॉइंट\nअगले टैप = वेपॉइंट्स\n\"सेट एंड\" दबाओ फिनिश पॉइंट के लिए';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get setEnd => 'सेट एंड';

  @override
  String get endPoint => 'अंत';

  @override
  String get editRouteTitle => 'रूट बदलें';

  @override
  String get unnamedRide => 'बिना नाम की राइड';

  @override
  String get statDistance => 'दूरी';

  @override
  String get statDuration => 'अवधि';

  @override
  String get statAvgSpeed => 'औसत गति';

  @override
  String get statMaxSpeed => 'अधिकतम गति';

  @override
  String get statElevation => 'ऊँचाई';

  @override
  String get statBeastMode => 'बीस्ट मोड';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';

  @override
  String get edit => 'बदलें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get confirmDeleteRide => 'राइड हटाएँ?';

  @override
  String get deletePermanentWarning => 'यह स्थायी रूप से हटा दी जाएगी।';

  @override
  String get close => 'बंद करें';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get rideNotFound => 'राइड नहीं मिली';

  @override
  String get editRideTitle => 'राइड बदलें';

  @override
  String get rideName => 'नाम';

  @override
  String get rideDescription => 'विवरण';

  @override
  String get altitude => 'ऊँचाई';

  @override
  String get speedUnit => 'किमी/घंटा';

  @override
  String get distance => 'दूरी';

  @override
  String get slope => 'ढलान';

  @override
  String get intensity => 'तीव्रता';

  @override
  String get finishing => 'समाप्त हो रहा है...';

  @override
  String get finishRoute => 'राइड समाप्त करें';

  @override
  String get retryLabel => 'पुनः प्रयास करें';

  @override
  String get noRideToShow => 'दिखाने के लिए कोई राइड नहीं';

  @override
  String get goBack => 'वापस जाएँ';

  @override
  String get rideCompleted => 'राइड पूरी हुई!';

  @override
  String get rideNameOptional => 'राइड का नाम (वैकल्पिक)';

  @override
  String get rideDescOptional => 'विवरण (वैकल्पिक)';

  @override
  String get photos => 'फ़ोटो';

  @override
  String get add => 'जोड़ें';

  @override
  String get uploadingPhotos => 'फ़ोटो अपलोड हो रही हैं...';

  @override
  String get publish => 'प्रकाशित करें';

  @override
  String get saveForMe => 'अपने लिए सेव करें';

  @override
  String get discard => 'खारिज करें';

  @override
  String get confirmDiscardRide => 'राइड खारिज करें?';

  @override
  String get discardWarning =>
      'राइड स्थायी रूप से हटा दी जाएगी और पुनर्प्राप्त नहीं की जा सकेगी।';

  @override
  String gpsError(String error) {
    return 'GPS त्रुटि: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'ट्रैकिंग शुरू नहीं हो सकी: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'राइड प्रकाशित नहीं हो सकी: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'राइड सेव नहीं हो सकी: $error';
  }

  @override
  String get privacyZonesTitle => 'प्राइवेसी ज़ोन';

  @override
  String get locationRequired => 'लोकेशन एक्सेस ज़रूरी है';

  @override
  String get locationFetchError => 'लोकेशन प्राप्त नहीं हो सकी';

  @override
  String get defaultZoneName => 'मेरा ज़ोन';

  @override
  String get newZoneTitle => 'नया प्राइवेसी ज़ोन';

  @override
  String get zoneName => 'नाम';

  @override
  String get radiusMeters => 'त्रिज्या (मीटर)';

  @override
  String get meterSuffix => 'मी';

  @override
  String get zoneCreated => 'प्राइवेसी ज़ोन बन गया';

  @override
  String get zoneCreateError => 'ज़ोन बनाने में त्रुटि';

  @override
  String get noZones => 'कोई प्राइवेसी ज़ोन नहीं';

  @override
  String get noZonesHint =>
      'अपने घर, कार्यालय,\nया किसी संवेदनशील स्थान के आसपास ज़ोन जोड़ो\nताकि तुम्हारे रूट्स सार्वजनिक मैप से छिप जाएँ।';

  @override
  String get addZone => 'ज़ोन जोड़ें';

  @override
  String get deleteZone => 'ज़ोन हटाएँ';

  @override
  String confirmDeleteZone(String name) {
    return '\"$name\" हटाएँ?\nइस ज़ोन के रूट सेगमेंट सार्वजनिक मैप पर फिर से दिखाई देंगे।';
  }

  @override
  String get zoneDeleted => 'ज़ोन हटा दिया गया';

  @override
  String get zoneDeleteError => 'ज़ोन हटाने में त्रुटि';

  @override
  String get noLogs => 'अभी तक कोई लॉग नहीं।';

  @override
  String get logCopied => 'लॉग क्लिपबोर्ड पर कॉपी हो गया';

  @override
  String logExportError(String error) {
    return 'एक्सपोर्ट त्रुटि: $error';
  }

  @override
  String get clearLog => 'लॉग साफ़ करें';

  @override
  String get confirmClearLog => 'सभी डीबग हिस्ट्री हटाएँ?';

  @override
  String get logCleared => 'लॉग साफ़ हो गया।';

  @override
  String logClearError(String error) {
    return 'साफ़ करने में त्रुटि: $error';
  }

  @override
  String get debugLogTitle => 'डीबग लॉग';

  @override
  String get exportLog => 'एक्सपोर्ट';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get eulaTitle => 'उपयोग की शर्तें';

  @override
  String get eulaLoadError => 'उपयोग की शर्तें लोड नहीं हो सकीं।';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get privacyPolicyLoadError => 'गोपनीयता नीति लोड नहीं हो सकी।';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'समुदाय की गतिविधि';

  @override
  String get tabFeed => 'फ़ीड';

  @override
  String get tabFriends => 'मित्र';

  @override
  String get tabGroups => 'टीमें';

  @override
  String get noActivity => 'अभी तक कोई गतिविधि नहीं';

  @override
  String feedError(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get anonymous => 'अनाम';

  @override
  String timeAgoDays(String d) {
    return '$d दिन पहले';
  }

  @override
  String timeAgoHours(String h) {
    return '$h घंटे पहले';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m मिनट पहले';
  }

  @override
  String get timeAgoNow => 'अभी';

  @override
  String get search => 'खोजें';

  @override
  String get requests => 'अनुरोध';

  @override
  String get blocked => 'अवरुद्ध';

  @override
  String get noFriends => 'अभी तक कोई मित्र नहीं';

  @override
  String get noFriendsHint => 'उपयोगकर्ता नाम से खोजो और अनुरोध भेजो';

  @override
  String get user => 'उपयोगकर्ता';

  @override
  String get removeFriend => 'मित्र हटाएँ';

  @override
  String get noGroups => 'तुम अभी किसी टीम में नहीं हो।';

  @override
  String get noGroupsHint => 'एक टीम बनाओ या जुड़ो और साथ में खेलो।';

  @override
  String get createTeam => 'टीम बनाएँ';

  @override
  String get roleAdmin => 'एडमिन';

  @override
  String get roleCoAdmin => 'को-एडमिन';

  @override
  String get roleMember => 'सदस्य';

  @override
  String get searchFriends => 'मित्र खोजें';

  @override
  String get searchHint => 'उपयोगकर्ता नाम डालो...';

  @override
  String get noUsersFound => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String get addFriend => 'जोड़ें';

  @override
  String get pendingStatus => 'लंबित';

  @override
  String get friendsStatus => 'मित्र';

  @override
  String get blockedStatus => 'अवरुद्ध';

  @override
  String get inviteMembers => 'सदस्यों को आमंत्रित करें';

  @override
  String inviteButton(String count) {
    return 'आमंत्रित करें ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count सदस्यों को आमंत्रित किया गया';
  }

  @override
  String inviteFailure(String count) {
    return '$count निमंत्रण नहीं भेजे जा सके';
  }

  @override
  String get requestsTitle => 'अनुरोध';

  @override
  String get tabReceived => 'प्राप्त';

  @override
  String get tabSent => 'भेजे गए';

  @override
  String get tabInvitations => 'आमंत्रण';

  @override
  String get noPendingRequests => 'कोई लंबित अनुरोध नहीं';

  @override
  String get noSentRequests => 'कोई भेजा गया अनुरोध नहीं';

  @override
  String get noInvitations => 'कोई आमंत्रण नहीं';

  @override
  String get pendingDot => 'लंबित...';

  @override
  String get blockedUsersTitle => 'अवरुद्ध उपयोगकर्ता';

  @override
  String get noBlockedUsers => 'कोई अवरुद्ध उपयोगकर्ता नहीं';

  @override
  String get unblock => 'अनब्लॉक करें';

  @override
  String get alreadyFriends => 'पहले से मित्र हैं';

  @override
  String get blockUser => 'ब्लॉक करें';

  @override
  String get addFriendLabel => 'मित्र जोड़ें';

  @override
  String get userNotFound => 'उपयोगकर्ता नहीं मिला';

  @override
  String get confirmLeaveTeam => 'टीम छोड़ें?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'क्या तुम सच में टीम: $name छोड़ना चाहते हो?';
  }

  @override
  String get leaveTeam => 'टीम छोड़ें';

  @override
  String get leave => 'छोड़ें';

  @override
  String get invitedStatus => 'आमंत्रित';

  @override
  String get kickMember => 'हटाएँ';

  @override
  String get demoteToMember => 'सदस्य बनाएँ';

  @override
  String get promoteToCoAdmin => 'को-एडमिन बनाएँ';

  @override
  String get transferAdmin => 'एडमिन ट्रांसफर करें';

  @override
  String get teamName => 'टीम का नाम';

  @override
  String get leaderboardTitle => 'लीडरबोर्ड';

  @override
  String get categorySpeed => 'गति';

  @override
  String get categoryDistance => 'दूरी';

  @override
  String get categoryScore => 'स्कोर';

  @override
  String get noRankings => 'इस महीने अभी तक कोई रैंकिंग नहीं';

  @override
  String leaderboardError(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get unitSpeed => 'किमी/घंटा';

  @override
  String get unitDistance => 'किमी';

  @override
  String get unitScore => 'अंक';

  @override
  String get monthJanuary => 'जनवरी';

  @override
  String get monthFebruary => 'फ़रवरी';

  @override
  String get monthMarch => 'मार्च';

  @override
  String get monthApril => 'अप्रैल';

  @override
  String get monthMay => 'मई';

  @override
  String get monthJune => 'जून';

  @override
  String get monthJuly => 'जुलाई';

  @override
  String get monthAugust => 'अगस्त';

  @override
  String get monthSeptember => 'सितंबर';

  @override
  String get monthOctober => 'अक्टूबर';

  @override
  String get monthNovember => 'नवंबर';

  @override
  String get monthDecember => 'दिसंबर';

  @override
  String get seedErrorTitle => 'त्रुटि';

  @override
  String get seedErrorMessage => 'शार्ड्स लोड नहीं हो सके। आंतरिक त्रुटि।';

  @override
  String get understood => 'समझ गया';

  @override
  String get recoveryPaused => 'राइड रुकी हुई है';

  @override
  String get recoveryInProgress => 'राइड जारी है';

  @override
  String get recoveryPausedMsg =>
      'तुम्हारी एक रुकी हुई राइड है। क्या जारी रखना चाहते हो?';

  @override
  String get recoveryInProgressMsg =>
      'तुम्हारी एक अधूरी राइड है। क्या जारी रखना चाहते हो?';

  @override
  String get continueAction => 'जारी रखें';

  @override
  String get locationRequiredTitle => 'लोकेशन एक्सेस आवश्यक';

  @override
  String get locationRequiredMsg =>
      'रूट रिकॉर्ड करने के लिए हमें तुम्हारी लोकेशन चाहिए। सेटिंग्स में जाकर इसे सक्षम करो।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get backgroundLocationTitle => 'बैकग्राउंड लोकेशन';

  @override
  String get backgroundLocationMsg =>
      'जब ऐप बैकग्राउंड में हो तब रूट रिकॉर्ड करने के लिए हमें हर समय लोकेशन एक्सेस चाहिए। सेटिंग्स में जाकर बदलो।';

  @override
  String get beastBadge => '⚡ बीस्ट';

  @override
  String get prismaGold => 'गोल्ड';

  @override
  String get prismaSilver => 'सिल्वर';

  @override
  String get prismaBronze => 'ब्रॉन्ज़';

  @override
  String get prismaCollected => 'पहले ही एकत्रित';

  @override
  String get prismaAvailable => 'एकत्रित करने के लिए उपलब्ध';

  @override
  String get distanceLabel => 'दूरी:';

  @override
  String get availableIn => 'उपलब्ध होगा:';

  @override
  String get pitStopCompetitive => 'प्रतिस्पर्धी पिट स्टॉप';

  @override
  String get pitStopCasual => 'कैज़ुअल पिट स्टॉप';

  @override
  String get challengeLabel => 'चुनौती:';

  @override
  String radiusLabel(String radius) {
    return 'त्रिज्या: $radius मी';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'छोटी राइड';

  @override
  String get rideTitleMedium => 'राइड';

  @override
  String get rideTitleLong => 'महाकाय राइड';

  @override
  String get timeMidnight => 'आधी रात को';

  @override
  String get timeEarlyMorning => 'सुबह-सुबह';

  @override
  String get timeMorning => 'सुबह में';

  @override
  String get timeNoon => 'दोपहर में';

  @override
  String get timeAfternoon => 'दोपहर बाद';

  @override
  String get timeEvening => 'शाम को';

  @override
  String get timeNight => 'रात में';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase $place में';
  }

  @override
  String get placeEarth => 'दुनिया';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get forgotPasswordTitle => 'पासवर्ड रीसेट करें';

  @override
  String get forgotPasswordMessage =>
      'अपना ईमेल डालो और हम तुम्हें पासवर्ड रीसेट करने का लिंक भेजेंगे।';

  @override
  String get sendResetLink => 'लिंक भेजें';

  @override
  String get resetLinkSent =>
      'हमने तुम्हारे ईमेल पर एक रिकवरी लिंक भेज दिया है।';

  @override
  String get resetPasswordTitle => 'नया पासवर्ड';

  @override
  String get newPasswordLabel => 'नया पासवर्ड';

  @override
  String get confirmNewPasswordLabel => 'नया पासवर्ड दोबारा डालो';

  @override
  String get passwordUpdated => 'पासवर्ड सफलतापूर्वक अपडेट हो गया।';

  @override
  String get updatePassword => 'पासवर्ड अपडेट करें';

  @override
  String get passwordResetSuccess => 'तुम्हारा पासवर्ड अपडेट हो गया है।';

  @override
  String routeDistance(String distance) {
    return 'दूरी: $distance किमी';
  }

  @override
  String estimatedTime(String time) {
    return 'अनुमानित समय: $time';
  }

  @override
  String get speedLabel => 'गति';

  @override
  String get unitKmh => 'किमी/घंटा';

  @override
  String feedCompletedRoute(String distance) {
    return '$distance किमी की राइड पूरी की';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'एक $rarity प्रिज़्मा मिला';
  }

  @override
  String memberCount(String count) {
    return '$count सदस्य';
  }

  @override
  String get saving => 'सेव हो रहा है...';

  @override
  String get errorSavingRide => 'राइड सेव करने में त्रुटि';

  @override
  String get ridePublished => 'राइड प्रकाशित हुई';

  @override
  String get rideSavedPrivate => 'राइड प्राइवेट सेव हुई';

  @override
  String errorReadingLog(String error) {
    return 'लॉग पढ़ने में त्रुटि: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'सर्वर उपलब्ध नहीं है।\nकृपया बाद में पुनः प्रयास करें।';

  @override
  String get friendRequestMutualTitle => 'मित्र अनुरोध मिल गया!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name ने पहले ही आपको मित्र अनुरोध भेज दिया था। अब आप मित्र हैं!';
  }

  @override
  String get friendRequestSent => 'मित्र अनुरोध भेज दिया गया!';

  @override
  String get friendRequestError => 'मित्र अनुरोध भेज नहीं सका';

  @override
  String get mutualRequestAccept => 'स्वीकार करें';

  @override
  String get dataNotLoaded => 'कुछ डेटा सर्वर त्रुटि के कारण लोड नहीं हो सका।';

  @override
  String get friendRequestsNotLoaded =>
      'कुछ मित्र अनुरोध सर्वर त्रुटि के कारण लोड नहीं हो सके।';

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
  String get feedPrivateRoute => 'मार्ग छिपा है — केवल लेखक के लिए दृश्य';

  @override
  String get profileVisibility => 'प्रोफ़ाइल दृश्यता';

  @override
  String get handleLabel => 'उपयोगकर्ता नाम';

  @override
  String get trailStyleSetting => 'पगडंडी';

  @override
  String get trailStyleFire => 'अंगार';

  @override
  String get trailStyleSaber => 'तलवार';

  @override
  String get trailStylePulse => 'स्पंदन';

  @override
  String get tailPackLocked => 'यह पगडंडी खोलने के लिए कॉस्मेटिक पैक खरीदें';

  @override
  String get tailPackUnlock => 'पगडंडी पैक अनलॉक करें';

  @override
  String get tailPackOwned => 'पगडंडी पैक खरीदा गया';

  @override
  String get restorePurchases => 'खरीदारी पुनर्स्थापित करें';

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
