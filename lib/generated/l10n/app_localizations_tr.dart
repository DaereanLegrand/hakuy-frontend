// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'İzini yak.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Rotan kaydediliyor...';

  @override
  String get welcomeBack => 'Hoş geldin.';

  @override
  String get createAccount => 'Hesabını oluştur.';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Geçersiz e-posta';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get passwordMinLength => 'En az 6 karakter';

  @override
  String get confirmPasswordLabel => 'Şifreyi tekrarla';

  @override
  String get passwordsDoNotMatch => 'Şifreler eşleşmiyor';

  @override
  String get rateLimitError =>
      'Yakın zamanda kaydolmayı denedin. Birkaç dakika sonra tekrar dene.';

  @override
  String get invalidCredentials => 'Geçersiz kimlik bilgileri.';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get signUp => 'Kaydol';

  @override
  String get toggleSignUp => 'Hesabın yok mu? Kaydol';

  @override
  String get toggleSignIn => 'Zaten hesabın var mı? Giriş yap';

  @override
  String get orDivider => 'veya';

  @override
  String get continueWithGoogle => 'Google ile devam et';

  @override
  String get continueWithApple => 'Apple ile devam et';

  @override
  String get verifyEmailTitle => 'E-postanı doğrula';

  @override
  String get otpSentMessage => '6 haneli bir kod gönderdik:';

  @override
  String get otpExpiresIn => 'Kod 1 saat içinde sona eriyor';

  @override
  String get verify => 'Doğrula';

  @override
  String get resendCode => 'Kodu yeniden gönder';

  @override
  String get backToLogin => 'Girişe dön';

  @override
  String get otpRequired => '6 haneli kodu gir';

  @override
  String get otpIncorrect => 'Kod yanlış.';

  @override
  String get otpResent => 'E-postana yeni kod gönderildi';

  @override
  String otpResendLimit(String cooldown) {
    return 'Gönderme sınırına ulaşıldı.\n$cooldown bekle ve tekrar dene.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Çok fazla deneme. $time sonra tekrar dene.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count deneme kaldı';
  }

  @override
  String get onboardingStep1Title => 'Ana aktiviten ne?';

  @override
  String get onboardingStep1Desc =>
      'Ana aktiviten, deneyimini kişiselleştirmemize yardımcı olur.';

  @override
  String get activityCyclist => 'Bisikletçi';

  @override
  String get activityRunner => 'Koşucu';

  @override
  String get activityBoth => 'İkisi de';

  @override
  String get onboardingStep2Title => 'Görsel tarzın ne?';

  @override
  String get onboardingStep2Desc =>
      'İstediğin zaman ayarlardan değiştirebilirsin.';

  @override
  String get themeAuto => 'Otomatik (gündüz/gece)';

  @override
  String get themeLight => 'Klasik (aydınlık)';

  @override
  String get themeDark => 'Karanlık (Dracula)';

  @override
  String get onboardingStep3Title =>
      'Rotanın herkese açık olmasını ister misin?';

  @override
  String get onboardingStep3Desc =>
      'Varsayılan olarak görünmezsin. İzlerini yalnızca sen görürsün.';

  @override
  String get privacyOnlyMe => 'Sadece ben';

  @override
  String get privacyFriends => 'Arkadaşlar';

  @override
  String get privacyPublicByDefault => 'Varsayılan olarak herkese açık';

  @override
  String get onboardingStep4Title => 'Sürelerin ne kadar bulanık olsun?';

  @override
  String get onboardingStep4Desc =>
      'Yaklaşık süreler göstererek mahremiyetini koru.';

  @override
  String get obfuscation15min => '±15 dakika';

  @override
  String get obfuscation30min => '±30 dakika';

  @override
  String get obfuscation1hour => '±1 saat';

  @override
  String get next => 'İleri';

  @override
  String get startPlaying => 'Oynamaya Başla!';

  @override
  String get onboardingSaveError => 'Profilin kaydedilemedi. Tekrar dene.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get sectionVisual => 'Görsel';

  @override
  String get themeSetting => 'Tema';

  @override
  String get themeAutoShort => 'Otomatik';

  @override
  String get themeLightShort => 'Hep Klasik';

  @override
  String get themeDarkShort => 'Hep Karanlık';

  @override
  String get sectionPrivacy => 'Gizlilik';

  @override
  String get publicRoutesDefault => 'Varsayılan olarak herkese açık rotalar';

  @override
  String get disabled => 'Devre dışı';

  @override
  String get timeObfuscation => 'Süreleri bulanıklaştır';

  @override
  String get timeObfuscationValue => '±30 dk';

  @override
  String get privacyZones => 'Gizlilik bölgeleri';

  @override
  String get manage => 'Yönet';

  @override
  String get sectionAccount => 'Hesap';

  @override
  String get team => 'Takım';

  @override
  String get noTeam => 'Takım yok';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get sectionLegal => 'Yasal';

  @override
  String get termsOfUse => 'Kullanım Koşulları';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get sectionDebug => 'Hata Ayıklama';

  @override
  String get debugLog => 'Hata ayıklama günlüğü';

  @override
  String get view => 'Görüntüle';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Oyuncu';

  @override
  String get activityBike => 'Bisikletçi';

  @override
  String get activityRun => 'Koşucu';

  @override
  String get activityMulti => 'Çoklu Spor';

  @override
  String get statsKmPerMonth => 'km / ay';

  @override
  String get statsShards => 'Parçalar';

  @override
  String get statsRides => 'Sürüşler';

  @override
  String get prismaCollection => 'Prisma Koleksiyonu';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Henüz prisman yok';

  @override
  String get noPrismasHint => 'Sürüşleri tamamla ve onları haritada keşfet.';

  @override
  String get plannedRoutes => 'Planlanan rotalar';

  @override
  String get noPlannedRoutes => 'Planlanan rota yok';

  @override
  String get noPlannedRoutesHint =>
      'Rotalarını önceden planla,\nher an hazır olsunlar.';

  @override
  String get recentActivity => 'Son aktiviteler';

  @override
  String get noRecentActivity => 'Son aktivite yok';

  @override
  String get noRecentActivityHint => 'Yaklaşan sürüşlerin burada görünecek.';

  @override
  String get editName => 'İsmi düzenle';

  @override
  String get yourPlayerName => 'Oyuncu adın';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get imageReadError => 'Görüntü okunamadı.';

  @override
  String avatarUploadError(String error) {
    return 'Avatar değiştirilirken hata: $error';
  }

  @override
  String get deleteRoute => 'Rotayı sil';

  @override
  String confirmDeleteRoute(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get routeDeleted => 'Rota silindi';

  @override
  String get routeDeleteError => 'Rota silinirken hata oluştu';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Seviye V';
  }

  @override
  String get newRoute => 'Yeni rota';

  @override
  String get editRoute => 'Rotayı düzenle';

  @override
  String get routeNeedsStartEnd =>
      'En az bir başlangıç ve bitiş noktası gerekli';

  @override
  String get unnamedRoute => 'İsimsiz rota';

  @override
  String get routeSaved => 'Rota kaydedildi';

  @override
  String get routeSaveError => 'Rota kaydedilirken hata oluştu';

  @override
  String get saveRoute => 'Rotayı kaydet';

  @override
  String get routeName => 'Rota adı';

  @override
  String get descriptionOptional => 'Açıklama (isteğe bağlı)';

  @override
  String get tapMapToAddPoints => 'Nokta eklemek için haritaya dokun';

  @override
  String get routeInstructions =>
      'İlk dokunuş = başlangıç noktası\nSonraki dokunuşlar = ara noktalar\nBitiş noktası için \"Son\"a bas';

  @override
  String get undo => 'Geri al';

  @override
  String get setEnd => 'Son';

  @override
  String get endPoint => 'Bitiş';

  @override
  String get editRouteTitle => 'Rotayı düzenle';

  @override
  String get unnamedRide => 'İsimsiz sürüş';

  @override
  String get statDistance => 'Mesafe';

  @override
  String get statDuration => 'Süre';

  @override
  String get statAvgSpeed => 'Ort. hız';

  @override
  String get statMaxSpeed => 'Maks. hız';

  @override
  String get statElevation => 'Yükseklik';

  @override
  String get statBeastMode => 'Canavar modu';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get edit => 'Düzenle';

  @override
  String get delete => 'Sil';

  @override
  String get confirmDeleteRide => 'Sürüş silinsin mi?';

  @override
  String get deletePermanentWarning => 'Kalıcı olarak silinecek.';

  @override
  String get close => 'Kapat';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get rideNotFound => 'Sürüş bulunamadı';

  @override
  String get editRideTitle => 'Sürüşü düzenle';

  @override
  String get rideName => 'İsim';

  @override
  String get rideDescription => 'Açıklama';

  @override
  String get altitude => 'YÜKSEKLİK';

  @override
  String get speedUnit => 'KM/SA';

  @override
  String get distance => 'MESAFE';

  @override
  String get slope => 'EĞİM';

  @override
  String get intensity => 'YOĞUNLUK';

  @override
  String get finishing => 'BİTİRİLİYOR...';

  @override
  String get finishRoute => 'SÜRÜŞÜ BİTİR';

  @override
  String get retryLabel => 'TEKRAR DENE';

  @override
  String get noRideToShow => 'Gösterilecek sürüş yok';

  @override
  String get goBack => 'Geri dön';

  @override
  String get rideCompleted => 'SÜRÜŞ TAMAMLANDI!';

  @override
  String get rideNameOptional => 'Sürüş adı (isteğe bağlı)';

  @override
  String get rideDescOptional => 'Açıklama (isteğe bağlı)';

  @override
  String get photos => 'Fotoğraflar';

  @override
  String get add => 'Ekle';

  @override
  String get uploadingPhotos => 'Fotoğraflar yükleniyor...';

  @override
  String get publish => 'Yayınla';

  @override
  String get saveForMe => 'Benim için kaydet';

  @override
  String get discard => 'At';

  @override
  String get confirmDiscardRide => 'Sürüş atılsın mı?';

  @override
  String get discardWarning =>
      'Sürüş kalıcı olarak silinecek ve geri alınamayacak.';

  @override
  String gpsError(String error) {
    return 'GPS hatası: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'İzleme başlatılamadı: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Sürüş yayınlanamadı: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Sürüş kaydedilemedi: $error';
  }

  @override
  String get privacyZonesTitle => 'Gizlilik bölgeleri';

  @override
  String get locationRequired => 'Konum erişimi gerekli';

  @override
  String get locationFetchError => 'Konum alınamadı';

  @override
  String get defaultZoneName => 'Benim bölgem';

  @override
  String get newZoneTitle => 'Yeni gizlilik bölgesi';

  @override
  String get zoneName => 'İsim';

  @override
  String get radiusMeters => 'Yarıçap (metre)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Gizlilik bölgesi oluşturuldu';

  @override
  String get zoneCreateError => 'Bölge oluşturulurken hata oluştu';

  @override
  String get noZones => 'Gizlilik bölgesi yok';

  @override
  String get noZonesHint =>
      'Evin, iş yerin veya hassas\nherhangi bir yerin çevresine bölgeler ekleyerek\nrotalarını herkese açık haritadan gizle.';

  @override
  String get addZone => 'Bölge ekle';

  @override
  String get deleteZone => 'Bölgeyi sil';

  @override
  String confirmDeleteZone(String name) {
    return '\"$name\" silinsin mi?\nBu bölgedeki rota parçaları herkese açık haritada tekrar görünür hale gelecek.';
  }

  @override
  String get zoneDeleted => 'Bölge silindi';

  @override
  String get zoneDeleteError => 'Bölge silinirken hata oluştu';

  @override
  String get noLogs => 'Henüz günlük yok.';

  @override
  String get logCopied => 'Günlük panoya kopyalandı';

  @override
  String logExportError(String error) {
    return 'Dışa aktarma hatası: $error';
  }

  @override
  String get clearLog => 'Günlüğü temizle';

  @override
  String get confirmClearLog => 'Tüm hata ayıklama geçmişi silinsin mi?';

  @override
  String get logCleared => 'Günlük temizlendi.';

  @override
  String logClearError(String error) {
    return 'Temizleme hatası: $error';
  }

  @override
  String get debugLogTitle => 'Hata ayıklama günlüğü';

  @override
  String get exportLog => 'Dışa aktar';

  @override
  String get clear => 'Temizle';

  @override
  String get eulaTitle => 'Kullanım Koşulları';

  @override
  String get eulaLoadError => 'Kullanım koşulları yüklenemedi.';

  @override
  String get privacyPolicyTitle => 'Gizlilik Politikası';

  @override
  String get privacyPolicyLoadError => 'Gizlilik politikası yüklenemedi.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Topluluk aktiviteleri';

  @override
  String get tabFeed => 'Akış';

  @override
  String get tabFriends => 'Arkadaşlar';

  @override
  String get tabGroups => 'Takımlar';

  @override
  String get noActivity => 'Henüz aktivite yok';

  @override
  String feedError(String error) {
    return 'Hata: $error';
  }

  @override
  String get anonymous => 'Anonim';

  @override
  String timeAgoDays(String d) {
    return '${d}g önce';
  }

  @override
  String timeAgoHours(String h) {
    return '${h}s önce';
  }

  @override
  String timeAgoMinutes(String m) {
    return '${m}dk önce';
  }

  @override
  String get timeAgoNow => 'Az önce';

  @override
  String get search => 'Ara';

  @override
  String get requests => 'İstekler';

  @override
  String get blocked => 'Engellenenler';

  @override
  String get noFriends => 'Henüz arkadaşın yok';

  @override
  String get noFriendsHint => 'Kullanıcı adıyla ara ve istek gönder';

  @override
  String get user => 'Kullanıcı';

  @override
  String get removeFriend => 'Arkadaşı sil';

  @override
  String get noGroups => 'Henüz bir takımda değilsin.';

  @override
  String get noGroupsHint => 'Bir takım oluştur veya katıl, birlikte oynayın.';

  @override
  String get createTeam => 'Takım oluştur';

  @override
  String get roleAdmin => 'Yönetici';

  @override
  String get roleCoAdmin => 'Ortak Yönetici';

  @override
  String get roleMember => 'Üye';

  @override
  String get searchFriends => 'Arkadaş ara';

  @override
  String get searchHint => 'Kullanıcı adını gir...';

  @override
  String get noUsersFound => 'Kullanıcı bulunamadı';

  @override
  String get addFriend => 'Ekle';

  @override
  String get pendingStatus => 'Bekliyor';

  @override
  String get friendsStatus => 'Arkadaş';

  @override
  String get blockedStatus => 'Engellendi';

  @override
  String get inviteMembers => 'Üye davet et';

  @override
  String inviteButton(String count) {
    return 'Davet et ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count üye davet edildi';
  }

  @override
  String inviteFailure(String count) {
    return '$count davet gönderilemedi';
  }

  @override
  String get requestsTitle => 'İstekler';

  @override
  String get tabReceived => 'Gelenler';

  @override
  String get tabSent => 'Gidenler';

  @override
  String get tabInvitations => 'Davetler';

  @override
  String get noPendingRequests => 'Bekleyen istek yok';

  @override
  String get noSentRequests => 'Gönderilen istek yok';

  @override
  String get noInvitations => 'Davet yok';

  @override
  String get pendingDot => 'Bekleniyor...';

  @override
  String get blockedUsersTitle => 'Engellenen kullanıcılar';

  @override
  String get noBlockedUsers => 'Engellenen kullanıcı yok';

  @override
  String get unblock => 'Engeli kaldır';

  @override
  String get alreadyFriends => 'Zaten arkadaşlar';

  @override
  String get blockUser => 'Engelle';

  @override
  String get addFriendLabel => 'Arkadaş ekle';

  @override
  String get userNotFound => 'Kullanıcı bulunamadı';

  @override
  String get confirmLeaveTeam => 'Takımdan ayrıl?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return '$name takımından ayrılmak istediğine emin misin?';
  }

  @override
  String get leaveTeam => 'Takımdan ayrıl';

  @override
  String get leave => 'Ayrıl';

  @override
  String get invitedStatus => 'Davet Edildi';

  @override
  String get kickMember => 'Kaldır';

  @override
  String get demoteToMember => 'Üyeye düşür';

  @override
  String get promoteToCoAdmin => 'Ortak yöneticiye yükselt';

  @override
  String get transferAdmin => 'Yöneticiliği devret';

  @override
  String get teamName => 'Takım adı';

  @override
  String get leaderboardTitle => 'Sıralama';

  @override
  String get categorySpeed => 'Hız';

  @override
  String get categoryDistance => 'Mesafe';

  @override
  String get categoryScore => 'Puan';

  @override
  String get noRankings => 'Bu ay henüz sıralama yok';

  @override
  String leaderboardError(String error) {
    return 'Hata: $error';
  }

  @override
  String get unitSpeed => 'km/sa';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'puan';

  @override
  String get monthJanuary => 'Ocak';

  @override
  String get monthFebruary => 'Şubat';

  @override
  String get monthMarch => 'Mart';

  @override
  String get monthApril => 'Nisan';

  @override
  String get monthMay => 'Mayıs';

  @override
  String get monthJune => 'Haziran';

  @override
  String get monthJuly => 'Temmuz';

  @override
  String get monthAugust => 'Ağustos';

  @override
  String get monthSeptember => 'Eylül';

  @override
  String get monthOctober => 'Ekim';

  @override
  String get monthNovember => 'Kasım';

  @override
  String get monthDecember => 'Aralık';

  @override
  String get seedErrorTitle => 'Hata';

  @override
  String get seedErrorMessage => 'Parçalar yüklenemedi. İç hata.';

  @override
  String get understood => 'Anlaşıldı';

  @override
  String get recoveryPaused => 'Sürüş duraklatıldı';

  @override
  String get recoveryInProgress => 'Sürüş devam ediyor';

  @override
  String get recoveryPausedMsg =>
      'Duraklatılmış bir sürüşün var. Devam etmek ister misin?';

  @override
  String get recoveryInProgressMsg =>
      'Tamamlanmamış bir sürüşün var. Devam etmek ister misin?';

  @override
  String get continueAction => 'Devam et';

  @override
  String get locationRequiredTitle => 'Konum erişimi gerekli';

  @override
  String get locationRequiredMsg =>
      'Rotaları kaydetmek için konumuna erişmemiz gerekiyor. Etkinleştirmek için Ayarlar\'a git.';

  @override
  String get openSettings => 'Ayarları Aç';

  @override
  String get backgroundLocationTitle => 'Arka plan konumu';

  @override
  String get backgroundLocationMsg =>
      'Uygulama arka plandayken rotaları kaydetmek için her zaman konum erişimine ihtiyacımız var. Değiştirmek için Ayarlar\'a git.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Altın';

  @override
  String get prismaSilver => 'Gümüş';

  @override
  String get prismaBronze => 'Bronz';

  @override
  String get prismaCollected => 'Zaten toplandı';

  @override
  String get prismaAvailable => 'Toplanmaya hazır';

  @override
  String get distanceLabel => 'Mesafe:';

  @override
  String get availableIn => 'Kullanılabilir:';

  @override
  String get pitStopCompetitive => 'Rekabetçi Pit Stop';

  @override
  String get pitStopCasual => 'Sıradan Pit Stop';

  @override
  String get challengeLabel => 'Meydan okuma:';

  @override
  String radiusLabel(String radius) {
    return 'Yarıçap: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Kısa';

  @override
  String get rideTitleMedium => 'Sürüş';

  @override
  String get rideTitleLong => 'Epik';

  @override
  String get timeMidnight => 'gece yarısı';

  @override
  String get timeEarlyMorning => 'şafak vakti';

  @override
  String get timeMorning => 'sabah';

  @override
  String get timeNoon => 'öğle';

  @override
  String get timeAfternoon => 'öğleden sonra';

  @override
  String get timeEvening => 'akşamüstü';

  @override
  String get timeNight => 'gece';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase $place';
  }

  @override
  String get placeEarth => 'dünya';

  @override
  String get forgotPassword => 'Şifreni mi unuttun?';

  @override
  String get forgotPasswordTitle => 'Şifre sıfırla';

  @override
  String get forgotPasswordMessage =>
      'E-postanı gir, şifreni sıfırlaman için sana bir link göndereceğiz.';

  @override
  String get sendResetLink => 'Link gönder';

  @override
  String get resetLinkSent => 'E-postana bir kurtarma linki gönderdik.';

  @override
  String get resetPasswordTitle => 'Yeni şifre';

  @override
  String get newPasswordLabel => 'Yeni şifre';

  @override
  String get confirmNewPasswordLabel => 'Yeni şifreyi tekrarla';

  @override
  String get passwordUpdated => 'Şifre başarıyla güncellendi.';

  @override
  String get updatePassword => 'Şifreyi güncelle';

  @override
  String get passwordResetSuccess => 'Şifren güncellendi.';

  @override
  String routeDistance(String distance) {
    return 'Mesafe: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Tahmini süre: $time';
  }

  @override
  String get speedLabel => 'Hız';

  @override
  String get unitKmh => 'km/sa';

  @override
  String feedCompletedRoute(String distance) {
    return '$distance km sürüş tamamlandı';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'bir $rarity Prisma buldu';
  }

  @override
  String memberCount(String count) {
    return '$count üye';
  }

  @override
  String get saving => 'Kaydediliyor...';

  @override
  String get errorSavingRide => 'Sürüş kaydedilirken hata oluştu';

  @override
  String get ridePublished => 'Sürüş yayınlandı';

  @override
  String get rideSavedPrivate => 'Sürüş gizli olarak kaydedildi';

  @override
  String errorReadingLog(String error) {
    return 'Günlük okuma hatası: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Sunucu kullanılamıyor.\nLütfen daha sonra tekrar deneyin.';

  @override
  String get friendRequestMutualTitle => 'Arkadaşlık isteği eşleşti!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name sana zaten bir arkadaşlık isteği göndermiş. Artık arkadaşsınız!';
  }

  @override
  String get friendRequestSent => 'Arkadaşlık isteği gönderildi!';

  @override
  String get friendRequestError => 'Arkadaşlık isteği gönderilemedi';

  @override
  String get mutualRequestAccept => 'Kabul et';

  @override
  String get dataNotLoaded =>
      'Bazı veriler sunucu hatası nedeniyle yüklenemedi.';

  @override
  String get friendRequestsNotLoaded =>
      'Bazı arkadaşlık istekleri sunucu hatası nedeniyle yüklenemedi.';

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
  String get feedPrivateRoute => 'Rota gizli — yalnızca yazar görebilir';

  @override
  String get profileVisibility => 'Profil görünürlüğü';

  @override
  String get handleLabel => 'Kullanıcı adı';

  @override
  String get trailStyleSetting => 'İz';

  @override
  String get trailStyleFire => 'Kor';

  @override
  String get trailStyleSaber => 'Kılıç';

  @override
  String get trailStylePulse => 'Nabız';

  @override
  String get tailPackLocked => 'Bu izi açmak için kozmetik paketini satın al';

  @override
  String get tailPackUnlock => 'İz paketini aç';

  @override
  String get tailPackOwned => 'İz paketi satın alındı';

  @override
  String get restorePurchases => 'Satın alımları geri yükle';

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
