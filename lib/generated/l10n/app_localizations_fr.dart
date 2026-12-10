// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Brûle ta trace.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Enregistrement de ta route...';

  @override
  String get welcomeBack => 'Bon retour.';

  @override
  String get createAccount => 'Crée ton compte.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'E-mail invalide';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordMinLength => '6 caractères minimum';

  @override
  String get confirmPasswordLabel => 'Répète le mot de passe';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get rateLimitError =>
      'Tu as tenté de t\'inscrire récemment. Réessaie dans quelques minutes.';

  @override
  String get invalidCredentials => 'Identifiants invalides.';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get toggleSignUp => 'Pas de compte ? Inscris-toi';

  @override
  String get toggleSignIn => 'Déjà un compte ? Connecte-toi';

  @override
  String get orDivider => 'ou';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get continueWithApple => 'Continuer avec Apple';

  @override
  String get verifyEmailTitle => 'Vérifie ton e-mail';

  @override
  String get otpSentMessage => 'Nous avons envoyé un code à 6 chiffres à';

  @override
  String get otpExpiresIn => 'Le code expire dans 1 heure';

  @override
  String get verify => 'Vérifier';

  @override
  String get resendCode => 'Renvoyer le code';

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get otpRequired => 'Entre le code à 6 chiffres';

  @override
  String get otpIncorrect => 'Code incorrect.';

  @override
  String get otpResent => 'Nouveau code envoyé à ton e-mail';

  @override
  String otpResendLimit(String cooldown) {
    return 'Limite de renvoi atteinte.\nAttends $cooldown et réessaie.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Trop de tentatives. Réessaie dans $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count tentative restante';
  }

  @override
  String get onboardingStep1Title => 'Quelle est ton activité principale ?';

  @override
  String get onboardingStep1Desc =>
      'Ton activité principale nous aide à personnaliser ton expérience.';

  @override
  String get activityCyclist => 'Cycliste';

  @override
  String get activityRunner => 'Coureur';

  @override
  String get activityBoth => 'Les deux';

  @override
  String get onboardingStep2Title => 'Quel est ton style visuel ?';

  @override
  String get onboardingStep2Desc =>
      'Tu peux le changer à tout moment dans les paramètres.';

  @override
  String get themeAuto => 'Auto (jour/nuit)';

  @override
  String get themeLight => 'Classique (clair)';

  @override
  String get themeDark => 'Sombre (Dracula)';

  @override
  String get onboardingStep3Title =>
      'Veux-tu que tes routes soient publiques ?';

  @override
  String get onboardingStep3Desc =>
      'Tu es invisible par défaut. Toi seul vois tes trails.';

  @override
  String get privacyOnlyMe => 'Moi uniquement';

  @override
  String get privacyFriends => 'Amis';

  @override
  String get privacyPublicByDefault => 'Public par défaut';

  @override
  String get onboardingStep4Title => 'À quel point masquer tes temps ?';

  @override
  String get onboardingStep4Desc =>
      'Protège ta vie privée en affichant des temps approximatifs.';

  @override
  String get obfuscation15min => '±15 minutes';

  @override
  String get obfuscation30min => '±30 minutes';

  @override
  String get obfuscation1hour => '±1 heure';

  @override
  String get next => 'Suivant';

  @override
  String get startPlaying => 'Commencer à Jouer !';

  @override
  String get onboardingSaveError =>
      'Impossible de sauvegarder ton profil. Réessaie.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get sectionVisual => 'Visuel';

  @override
  String get themeSetting => 'Thème';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Toujours Classique';

  @override
  String get themeDarkShort => 'Toujours Sombre';

  @override
  String get sectionPrivacy => 'Confidentialité';

  @override
  String get publicRoutesDefault => 'Routes publiques par défaut';

  @override
  String get disabled => 'Désactivé';

  @override
  String get timeObfuscation => 'Masquer les temps';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Zones de confidentialité';

  @override
  String get manage => 'Gérer';

  @override
  String get sectionAccount => 'Compte';

  @override
  String get team => 'Équipe';

  @override
  String get noTeam => 'Aucune équipe';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get sectionLegal => 'Juridique';

  @override
  String get termsOfUse => 'Conditions d\'utilisation';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get sectionDebug => 'Débogage';

  @override
  String get debugLog => 'Journal de débogage';

  @override
  String get view => 'Voir';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Joueur';

  @override
  String get activityBike => 'Cycliste';

  @override
  String get activityRun => 'Coureur';

  @override
  String get activityMulti => 'Multisport';

  @override
  String get statsKmPerMonth => 'km / mois';

  @override
  String get statsShards => 'Shards';

  @override
  String get statsRides => 'Sorties';

  @override
  String get prismaCollection => 'Collection de Prismes';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Pas encore de prismes';

  @override
  String get noPrismasHint =>
      'Effectue des sorties pour les découvrir sur la carte.';

  @override
  String get plannedRoutes => 'Routes planifiées';

  @override
  String get noPlannedRoutes => 'Aucune route planifiée';

  @override
  String get noPlannedRoutesHint =>
      'Planifie tes routes à l\'avance\npour les avoir toujours à portée de main.';

  @override
  String get recentActivity => 'Activité récente';

  @override
  String get noRecentActivity => 'Aucune activité récente';

  @override
  String get noRecentActivityHint => 'Tes prochaines sorties apparaîtront ici.';

  @override
  String get editName => 'Modifier le nom';

  @override
  String get yourPlayerName => 'Ton nom de joueur';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get imageReadError => 'Impossible de lire l\'image.';

  @override
  String avatarUploadError(String error) {
    return 'Erreur lors du changement d\'avatar : $error';
  }

  @override
  String get deleteRoute => 'Supprimer la route';

  @override
  String confirmDeleteRoute(String name) {
    return 'Supprimer \"$name\" ?';
  }

  @override
  String get routeDeleted => 'Route supprimée';

  @override
  String get routeDeleteError => 'Erreur lors de la suppression de la route';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rang V';
  }

  @override
  String get newRoute => 'Nouvelle route';

  @override
  String get editRoute => 'Modifier la route';

  @override
  String get routeNeedsStartEnd =>
      'Tu as besoin d\'au moins un point de départ et d\'arrivée';

  @override
  String get unnamedRoute => 'Route sans nom';

  @override
  String get routeSaved => 'Route enregistrée';

  @override
  String get routeSaveError => 'Erreur lors de l\'enregistrement de la route';

  @override
  String get saveRoute => 'Enregistrer la route';

  @override
  String get routeName => 'Nom de la route';

  @override
  String get descriptionOptional => 'Description (facultative)';

  @override
  String get tapMapToAddPoints => 'Appuie sur la carte pour ajouter des points';

  @override
  String get routeInstructions =>
      'Premier appui = point de départ\nAppuis suivants = waypoints\nAppuie sur \"Fin\" pour le point d\'arrivée';

  @override
  String get undo => 'Annuler';

  @override
  String get setEnd => 'Fin';

  @override
  String get endPoint => 'Fin';

  @override
  String get editRouteTitle => 'Modifier la route';

  @override
  String get unnamedRide => 'Sortie sans nom';

  @override
  String get statDistance => 'Distance';

  @override
  String get statDuration => 'Durée';

  @override
  String get statAvgSpeed => 'Vit. moyenne';

  @override
  String get statMaxSpeed => 'Vit. max';

  @override
  String get statElevation => 'Dénivelé';

  @override
  String get statBeastMode => 'Mode beast';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get edit => 'Modifier';

  @override
  String get delete => 'Supprimer';

  @override
  String get confirmDeleteRide => 'Supprimer la sortie ?';

  @override
  String get deletePermanentWarning => 'Elle sera définitivement supprimée.';

  @override
  String get close => 'Fermer';

  @override
  String get retry => 'Réessayer';

  @override
  String get rideNotFound => 'Sortie introuvable';

  @override
  String get editRideTitle => 'Modifier la sortie';

  @override
  String get rideName => 'Nom';

  @override
  String get rideDescription => 'Description';

  @override
  String get altitude => 'ALTITUDE';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'DISTANCE';

  @override
  String get slope => 'PENTE';

  @override
  String get intensity => 'INTENSITÉ';

  @override
  String get finishing => 'TERMINAISON...';

  @override
  String get finishRoute => 'TERMINER LA SORTIE';

  @override
  String get retryLabel => 'RÉESSAYER';

  @override
  String get noRideToShow => 'Aucune sortie à afficher';

  @override
  String get goBack => 'Retour';

  @override
  String get rideCompleted => 'SORTIE TERMINÉE !';

  @override
  String get rideNameOptional => 'Nom de la sortie (facultatif)';

  @override
  String get rideDescOptional => 'Description (facultative)';

  @override
  String get photos => 'Photos';

  @override
  String get add => 'Ajouter';

  @override
  String get uploadingPhotos => 'Téléchargement des photos...';

  @override
  String get publish => 'Publier';

  @override
  String get saveForMe => 'Enregistrer pour moi';

  @override
  String get discard => 'Ignorer';

  @override
  String get confirmDiscardRide => 'Ignorer la sortie ?';

  @override
  String get discardWarning =>
      'La sortie sera définitivement supprimée et ne pourra pas être récupérée.';

  @override
  String gpsError(String error) {
    return 'Erreur GPS : $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Impossible de démarrer le suivi : $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Impossible de publier la sortie : $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Impossible d\'enregistrer la sortie : $error';
  }

  @override
  String get privacyZonesTitle => 'Zones de confidentialité';

  @override
  String get locationRequired => 'Accès à la localisation requis';

  @override
  String get locationFetchError => 'Impossible d\'obtenir la localisation';

  @override
  String get defaultZoneName => 'Ma zone';

  @override
  String get newZoneTitle => 'Nouvelle zone de confidentialité';

  @override
  String get zoneName => 'Nom';

  @override
  String get radiusMeters => 'Rayon (mètres)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Zone de confidentialité créée';

  @override
  String get zoneCreateError => 'Erreur lors de la création de la zone';

  @override
  String get noZones => 'Aucune zone de confidentialité';

  @override
  String get noZonesHint =>
      'Ajoute des zones autour de chez toi, du travail\nou de tout lieu sensible pour masquer\ntes routes de la carte publique.';

  @override
  String get addZone => 'Ajouter une zone';

  @override
  String get deleteZone => 'Supprimer la zone';

  @override
  String confirmDeleteZone(String name) {
    return 'Supprimer \"$name\" ?\nLes segments de route dans cette zone redeviendront visibles sur la carte publique.';
  }

  @override
  String get zoneDeleted => 'Zone supprimée';

  @override
  String get zoneDeleteError => 'Erreur lors de la suppression de la zone';

  @override
  String get noLogs => 'Aucun journal pour le moment.';

  @override
  String get logCopied => 'Journal copié dans le presse-papiers';

  @override
  String logExportError(String error) {
    return 'Erreur d\'exportation : $error';
  }

  @override
  String get clearLog => 'Effacer le journal';

  @override
  String get confirmClearLog => 'Supprimer tout l\'historique de débogage ?';

  @override
  String get logCleared => 'Journal effacé.';

  @override
  String logClearError(String error) {
    return 'Erreur d\'effacement : $error';
  }

  @override
  String get debugLogTitle => 'Journal de débogage';

  @override
  String get exportLog => 'Exporter';

  @override
  String get clear => 'Effacer';

  @override
  String get eulaTitle => 'Conditions d\'Utilisation';

  @override
  String get eulaLoadError =>
      'Impossible de charger les conditions d\'utilisation.';

  @override
  String get privacyPolicyTitle => 'Politique de Confidentialité';

  @override
  String get privacyPolicyLoadError =>
      'Impossible de charger la politique de confidentialité.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Activité de la communauté';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Amis';

  @override
  String get tabGroups => 'Équipes';

  @override
  String get noActivity => 'Aucune activité pour le moment';

  @override
  String feedError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get anonymous => 'Anonyme';

  @override
  String timeAgoDays(String d) {
    return 'Il y a $d j';
  }

  @override
  String timeAgoHours(String h) {
    return 'Il y a $h h';
  }

  @override
  String timeAgoMinutes(String m) {
    return 'Il y a $m min';
  }

  @override
  String get timeAgoNow => 'À l\'instant';

  @override
  String get search => 'Rechercher';

  @override
  String get requests => 'Demandes';

  @override
  String get blocked => 'Bloqués';

  @override
  String get noFriends => 'Pas encore d\'amis';

  @override
  String get noFriendsHint =>
      'Cherche par nom d\'utilisateur et envoie une demande';

  @override
  String get user => 'Utilisateur';

  @override
  String get removeFriend => 'Supprimer l\'ami';

  @override
  String get noGroups => 'Tu n\'es encore dans aucune équipe.';

  @override
  String get noGroupsHint => 'Crée ou rejoins une équipe et jouez ensemble.';

  @override
  String get createTeam => 'Créer une équipe';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Membre';

  @override
  String get searchFriends => 'Chercher des amis';

  @override
  String get searchHint => 'Entre le nom d\'utilisateur...';

  @override
  String get noUsersFound => 'Aucun utilisateur trouvé';

  @override
  String get addFriend => 'Ajouter';

  @override
  String get pendingStatus => 'En attente';

  @override
  String get friendsStatus => 'Amis';

  @override
  String get blockedStatus => 'Bloqué';

  @override
  String get inviteMembers => 'Inviter des membres';

  @override
  String inviteButton(String count) {
    return 'Inviter ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count membres invités';
  }

  @override
  String inviteFailure(String count) {
    return 'Impossible d\'envoyer $count invitations';
  }

  @override
  String get requestsTitle => 'Demandes';

  @override
  String get tabReceived => 'Reçues';

  @override
  String get tabSent => 'Envoyées';

  @override
  String get tabInvitations => 'Invitations';

  @override
  String get noPendingRequests => 'Aucune demande en attente';

  @override
  String get noSentRequests => 'Aucune demande envoyée';

  @override
  String get noInvitations => 'Aucune invitation';

  @override
  String get pendingDot => 'En attente...';

  @override
  String get blockedUsersTitle => 'Utilisateurs bloqués';

  @override
  String get noBlockedUsers => 'Aucun utilisateur bloqué';

  @override
  String get unblock => 'Débloquer';

  @override
  String get alreadyFriends => 'Déjà amis';

  @override
  String get blockUser => 'Bloquer';

  @override
  String get addFriendLabel => 'Ajouter un ami';

  @override
  String get userNotFound => 'Utilisateur introuvable';

  @override
  String get confirmLeaveTeam => 'Quitter l\'équipe ?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Es-tu sûr de vouloir quitter l\'équipe $name ?';
  }

  @override
  String get leaveTeam => 'Quitter l\'équipe';

  @override
  String get leave => 'Quitter';

  @override
  String get invitedStatus => 'Invité';

  @override
  String get kickMember => 'Expulser';

  @override
  String get demoteToMember => 'Rétrograder en membre';

  @override
  String get promoteToCoAdmin => 'Promouvoir co-admin';

  @override
  String get transferAdmin => 'Transférer l\'admin';

  @override
  String get teamName => 'Nom de l\'équipe';

  @override
  String get leaderboardTitle => 'Classements';

  @override
  String get categorySpeed => 'Vitesse';

  @override
  String get categoryDistance => 'Distance';

  @override
  String get categoryScore => 'Score';

  @override
  String get noRankings => 'Pas encore de classements ce mois-ci';

  @override
  String leaderboardError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pts';

  @override
  String get monthJanuary => 'Janvier';

  @override
  String get monthFebruary => 'Février';

  @override
  String get monthMarch => 'Mars';

  @override
  String get monthApril => 'Avril';

  @override
  String get monthMay => 'Mai';

  @override
  String get monthJune => 'Juin';

  @override
  String get monthJuly => 'Juillet';

  @override
  String get monthAugust => 'Août';

  @override
  String get monthSeptember => 'Septembre';

  @override
  String get monthOctober => 'Octobre';

  @override
  String get monthNovember => 'Novembre';

  @override
  String get monthDecember => 'Décembre';

  @override
  String get seedErrorTitle => 'Erreur';

  @override
  String get seedErrorMessage =>
      'Impossible de charger les shards. Erreur interne.';

  @override
  String get understood => 'Compris';

  @override
  String get recoveryPaused => 'Sortie en pause';

  @override
  String get recoveryInProgress => 'Sortie en cours';

  @override
  String get recoveryPausedMsg =>
      'Tu as une sortie en pause. Veux-tu continuer ?';

  @override
  String get recoveryInProgressMsg =>
      'Tu as une sortie non terminée. Veux-tu continuer ?';

  @override
  String get continueAction => 'Continuer';

  @override
  String get locationRequiredTitle => 'Accès à la localisation requis';

  @override
  String get locationRequiredMsg =>
      'Pour enregistrer des routes, nous avons besoin d\'accéder à ta localisation. Va dans Paramètres pour l\'activer.';

  @override
  String get openSettings => 'Aller dans Paramètres';

  @override
  String get backgroundLocationTitle => 'Localisation en arrière-plan';

  @override
  String get backgroundLocationMsg =>
      'Pour enregistrer des routes quand l\'app est en arrière-plan, nous avons besoin d\'un accès permanent à la localisation. Va dans Paramètres pour le modifier.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Or';

  @override
  String get prismaSilver => 'Argent';

  @override
  String get prismaBronze => 'Bronze';

  @override
  String get prismaCollected => 'Déjà récolté';

  @override
  String get prismaAvailable => 'Disponible à la récolte';

  @override
  String get distanceLabel => 'Distance :';

  @override
  String get availableIn => 'Disponible dans :';

  @override
  String get pitStopCompetitive => 'Pit Stop Compétitif';

  @override
  String get pitStopCasual => 'Pit Stop Détente';

  @override
  String get challengeLabel => 'Défi :';

  @override
  String radiusLabel(String radius) {
    return 'Rayon : $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Petite';

  @override
  String get rideTitleMedium => 'Sortie';

  @override
  String get rideTitleLong => 'Épique';

  @override
  String get timeMidnight => 'à minuit';

  @override
  String get timeEarlyMorning => 'à l\'aube';

  @override
  String get timeMorning => 'le matin';

  @override
  String get timeNoon => 'à midi';

  @override
  String get timeAfternoon => 'l\'après-midi';

  @override
  String get timeEvening => 'au crépuscule';

  @override
  String get timeNight => 'le soir';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase à $place';
  }

  @override
  String get placeEarth => 'le monde';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get forgotPasswordMessage =>
      'Entre ton e-mail et nous t\'enverrons un lien pour réinitialiser ton mot de passe.';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get resetLinkSent =>
      'Nous avons envoyé un lien de récupération à ton e-mail.';

  @override
  String get resetPasswordTitle => 'Nouveau mot de passe';

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get confirmNewPasswordLabel => 'Répète le nouveau mot de passe';

  @override
  String get passwordUpdated => 'Mot de passe mis à jour avec succès.';

  @override
  String get updatePassword => 'Mettre à jour le mot de passe';

  @override
  String get passwordResetSuccess => 'Ton mot de passe a été mis à jour.';

  @override
  String routeDistance(String distance) {
    return 'Distance : $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Temps estimé : $time';
  }

  @override
  String get speedLabel => 'Vitesse';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'a terminé $distance km de sortie';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'a trouvé un Prisme $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count membres';
  }

  @override
  String get saving => 'Enregistrement...';

  @override
  String get errorSavingRide => 'Erreur lors de l\'enregistrement';

  @override
  String get ridePublished => 'Sortie publiée';

  @override
  String get rideSavedPrivate => 'Sortie enregistrée comme privée';

  @override
  String errorReadingLog(String error) {
    return 'Erreur de lecture du journal : $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Serveur indisponible.\nVeuillez réessayer plus tard.';

  @override
  String get friendRequestMutualTitle => 'Demande d\'ami trouvée !';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name t\'a déjà envoyé une demande. Vous êtes maintenant amis !';
  }

  @override
  String get friendRequestSent => 'Demande d\'ami envoyée !';

  @override
  String get friendRequestError => 'Impossible d\'envoyer la demande d\'ami';

  @override
  String get mutualRequestAccept => 'Accepter';

  @override
  String get dataNotLoaded =>
      'Certaines données n\'ont pas pu être chargées en raison d\'une erreur du serveur.';

  @override
  String get friendRequestsNotLoaded =>
      'Certaines demandes d\'ami n\'ont pas pu être chargées en raison d\'une erreur du serveur.';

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
  String get feedPrivateRoute =>
      'Itinéraire masqué — visible par l\'auteur uniquement';

  @override
  String get profileVisibility => 'Visibilité du profil';

  @override
  String get handleLabel => 'Nom d\'utilisateur';

  @override
  String get trailStyleSetting => 'Trace';

  @override
  String get trailStyleFire => 'Braise';

  @override
  String get trailStyleSaber => 'Sabre';

  @override
  String get trailStylePulse => 'Pulsation';

  @override
  String get tailPackLocked =>
      'Achète le pack cosmétique pour débloquer cette trace';

  @override
  String get tailPackUnlock => 'Débloquer le pack de traces';

  @override
  String get tailPackOwned => 'Pack de traces acheté';

  @override
  String get restorePurchases => 'Restaurer les achats';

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
