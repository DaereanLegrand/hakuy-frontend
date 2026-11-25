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
  String get feedPrivateRoute => 'मार्ग छिपा है — केवल लेखक के लिए दृश्य';

  @override
  String get profileVisibility => 'प्रोफ़ाइल दृश्यता';

  @override
  String get handleLabel => 'हैंडल';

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
}
