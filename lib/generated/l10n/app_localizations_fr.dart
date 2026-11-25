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
  String get feedPrivateRoute =>
      'Itinéraire masqué — visible par l\'auteur uniquement';

  @override
  String get profileVisibility => 'Visibilité du profil';

  @override
  String get handleLabel => 'Identifiant';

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
}
