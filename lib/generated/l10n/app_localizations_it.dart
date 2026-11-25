// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Brucia la tua traccia.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Registrando il tuo percorso...';

  @override
  String get welcomeBack => 'Bentornato.';

  @override
  String get createAccount => 'Crea il tuo account.';

  @override
  String get emailLabel => 'Email';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'Email non valida';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordMinLength => 'Minimo 6 caratteri';

  @override
  String get confirmPasswordLabel => 'Ripeti password';

  @override
  String get passwordsDoNotMatch => 'Le password non coincidono';

  @override
  String get rateLimitError =>
      'Hai tentato di registrarti di recente. Riprova tra un paio di minuti.';

  @override
  String get invalidCredentials => 'Credenziali non valide.';

  @override
  String get signIn => 'Accedi';

  @override
  String get signUp => 'Registrati';

  @override
  String get toggleSignUp => 'Non hai un account? Registrati';

  @override
  String get toggleSignIn => 'Hai già un account? Accedi';

  @override
  String get orDivider => 'o';

  @override
  String get continueWithGoogle => 'Continua con Google';

  @override
  String get continueWithApple => 'Continua con Apple';

  @override
  String get verifyEmailTitle => 'Verifica la tua email';

  @override
  String get otpSentMessage => 'Abbiamo inviato un codice a 6 cifre a';

  @override
  String get otpExpiresIn => 'Il codice scade tra 1 ora';

  @override
  String get verify => 'Verifica';

  @override
  String get resendCode => 'Invia di nuovo';

  @override
  String get backToLogin => 'Torna al login';

  @override
  String get otpRequired => 'Inserisci il codice a 6 cifre';

  @override
  String get otpIncorrect => 'Codice errato.';

  @override
  String get otpResent => 'Nuovo codice inviato alla tua email';

  @override
  String otpResendLimit(String cooldown) {
    return 'Limite di invio raggiunto.\nAspetta $cooldown e riprova.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Troppi tentativi. Riprova tra $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count tentativo rimasto';
  }

  @override
  String get onboardingStep1Title => 'Qual è la tua attività principale?';

  @override
  String get onboardingStep1Desc =>
      'La tua attività principale ci aiuta a personalizzare la tua esperienza.';

  @override
  String get activityCyclist => 'Ciclista';

  @override
  String get activityRunner => 'Runner';

  @override
  String get activityBoth => 'Entrambi';

  @override
  String get onboardingStep2Title => 'Qual è il tuo stile visivo?';

  @override
  String get onboardingStep2Desc =>
      'Puoi cambiarlo quando vuoi nelle impostazioni.';

  @override
  String get themeAuto => 'Auto (giorno/notte)';

  @override
  String get themeLight => 'Classico (chiaro)';

  @override
  String get themeDark => 'Scuro (Dracula)';

  @override
  String get onboardingStep3Title => 'Vuoi che i tuoi percorsi siano pubblici?';

  @override
  String get onboardingStep3Desc =>
      'Sei invisibile di default. Solo tu vedi i tuoi trail.';

  @override
  String get privacyOnlyMe => 'Solo io';

  @override
  String get privacyFriends => 'Amici';

  @override
  String get privacyPublicByDefault => 'Pubblico di default';

  @override
  String get onboardingStep4Title => 'Quanto offuscare i tuoi tempi?';

  @override
  String get onboardingStep4Desc =>
      'Proteggi la tua privacy mostrando tempi approssimativi.';

  @override
  String get obfuscation15min => '±15 minuti';

  @override
  String get obfuscation30min => '±30 minuti';

  @override
  String get obfuscation1hour => '±1 ora';

  @override
  String get next => 'Avanti';

  @override
  String get startPlaying => 'Inizia a Giocare!';

  @override
  String get onboardingSaveError => 'Impossibile salvare il profilo. Riprova.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionVisual => 'Aspetto';

  @override
  String get themeSetting => 'Tema';

  @override
  String get themeAutoShort => 'Auto';

  @override
  String get themeLightShort => 'Sempre Chiaro';

  @override
  String get themeDarkShort => 'Sempre Scuro';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get publicRoutesDefault => 'Percorsi pubblici di default';

  @override
  String get disabled => 'Disattivato';

  @override
  String get timeObfuscation => 'Offusca tempi';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Zone privacy';

  @override
  String get manage => 'Gestisci';

  @override
  String get sectionAccount => 'Account';

  @override
  String get team => 'Team';

  @override
  String get noTeam => 'Nessun team';

  @override
  String get signOut => 'Esci';

  @override
  String get sectionLegal => 'Legale';

  @override
  String get termsOfUse => 'Termini di Servizio';

  @override
  String get privacyPolicy => 'Informativa sulla Privacy';

  @override
  String get sectionDebug => 'Debug';

  @override
  String get debugLog => 'Registro di debug';

  @override
  String get view => 'Vedi';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Giocatore';

  @override
  String get activityBike => 'Ciclista';

  @override
  String get activityRun => 'Runner';

  @override
  String get activityMulti => 'Multisport';

  @override
  String get statsKmPerMonth => 'km / mese';

  @override
  String get statsShards => 'Shard';

  @override
  String get statsRides => 'Percorsi';

  @override
  String get prismaCollection => 'Collezione Prisma';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Ancora nessun prisma';

  @override
  String get noPrismasHint => 'Completa i percorsi per scoprirli sulla mappa.';

  @override
  String get plannedRoutes => 'Percorsi pianificati';

  @override
  String get noPlannedRoutes => 'Nessun percorso pianificato';

  @override
  String get noPlannedRoutesHint =>
      'Pianifica i tuoi percorsi in anticipo\nper averli sempre a portata di mano.';

  @override
  String get recentActivity => 'Attività recente';

  @override
  String get noRecentActivity => 'Nessuna attività recente';

  @override
  String get noRecentActivityHint =>
      'I tuoi prossimi percorsi appariranno qui.';

  @override
  String get editName => 'Modifica nome';

  @override
  String get yourPlayerName => 'Il tuo nome giocatore';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get imageReadError => 'Impossibile leggere l\'immagine.';

  @override
  String avatarUploadError(String error) {
    return 'Errore nel cambio avatar: $error';
  }

  @override
  String get deleteRoute => 'Elimina percorso';

  @override
  String confirmDeleteRoute(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get routeDeleted => 'Percorso eliminato';

  @override
  String get routeDeleteError => 'Errore nell\'eliminazione del percorso';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Grado V';
  }

  @override
  String get newRoute => 'Nuovo percorso';

  @override
  String get editRoute => 'Modifica percorso';

  @override
  String get routeNeedsStartEnd =>
      'Servono almeno un punto di inizio e uno di fine';

  @override
  String get unnamedRoute => 'Percorso senza nome';

  @override
  String get routeSaved => 'Percorso salvato';

  @override
  String get routeSaveError => 'Errore nel salvataggio del percorso';

  @override
  String get saveRoute => 'Salva percorso';

  @override
  String get routeName => 'Nome del percorso';

  @override
  String get descriptionOptional => 'Descrizione (opzionale)';

  @override
  String get tapMapToAddPoints => 'Tocca la mappa per aggiungere punti';

  @override
  String get routeInstructions =>
      'Primo tocco = punto di inizio\nTocchi successivi = waypoint\nPremi \"Fine\" per il punto finale';

  @override
  String get undo => 'Annulla';

  @override
  String get setEnd => 'Fine';

  @override
  String get endPoint => 'Fine';

  @override
  String get editRouteTitle => 'Modifica percorso';

  @override
  String get unnamedRide => 'Percorso senza nome';

  @override
  String get statDistance => 'Distanza';

  @override
  String get statDuration => 'Durata';

  @override
  String get statAvgSpeed => 'Vel. media';

  @override
  String get statMaxSpeed => 'Vel. max';

  @override
  String get statElevation => 'Dislivello';

  @override
  String get statBeastMode => 'Modalità bestia';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get edit => 'Modifica';

  @override
  String get delete => 'Elimina';

  @override
  String get confirmDeleteRide => 'Eliminare il percorso?';

  @override
  String get deletePermanentWarning => 'Verrà eliminato definitivamente.';

  @override
  String get close => 'Chiudi';

  @override
  String get retry => 'Riprova';

  @override
  String get rideNotFound => 'Percorso non trovato';

  @override
  String get editRideTitle => 'Modifica percorso';

  @override
  String get rideName => 'Nome';

  @override
  String get rideDescription => 'Descrizione';

  @override
  String get altitude => 'ALTITUDINE';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'DISTANZA';

  @override
  String get slope => 'PENDENZA';

  @override
  String get intensity => 'INTENSITÀ';

  @override
  String get finishing => 'TERMINAZIONE...';

  @override
  String get finishRoute => 'TERMINA PERCORSO';

  @override
  String get retryLabel => 'RIPROVA';

  @override
  String get noRideToShow => 'Nessun percorso da mostrare';

  @override
  String get goBack => 'Torna indietro';

  @override
  String get rideCompleted => 'PERCORSO COMPLETATO!';

  @override
  String get rideNameOptional => 'Nome del percorso (opzionale)';

  @override
  String get rideDescOptional => 'Descrizione (opzionale)';

  @override
  String get photos => 'Foto';

  @override
  String get add => 'Aggiungi';

  @override
  String get uploadingPhotos => 'Caricamento foto...';

  @override
  String get publish => 'Pubblica';

  @override
  String get saveForMe => 'Salva per me';

  @override
  String get discard => 'Scarta';

  @override
  String get confirmDiscardRide => 'Scartare il percorso?';

  @override
  String get discardWarning =>
      'Il percorso verrà eliminato definitivamente e non potrà essere recuperato.';

  @override
  String gpsError(String error) {
    return 'Errore GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Impossibile avviare il tracciamento: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Impossibile pubblicare il percorso: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Impossibile salvare il percorso: $error';
  }

  @override
  String get privacyZonesTitle => 'Zone privacy';

  @override
  String get locationRequired => 'Accesso alla posizione richiesto';

  @override
  String get locationFetchError => 'Impossibile ottenere la posizione';

  @override
  String get defaultZoneName => 'La mia zona';

  @override
  String get newZoneTitle => 'Nuova zona privacy';

  @override
  String get zoneName => 'Nome';

  @override
  String get radiusMeters => 'Raggio (metri)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Zona privacy creata';

  @override
  String get zoneCreateError => 'Errore nella creazione della zona';

  @override
  String get noZones => 'Nessuna zona privacy';

  @override
  String get noZonesHint =>
      'Aggiungi zone intorno a casa, lavoro\no qualsiasi luogo sensibile per nascondere\ni tuoi percorsi dalla mappa pubblica.';

  @override
  String get addZone => 'Aggiungi zona';

  @override
  String get deleteZone => 'Elimina zona';

  @override
  String confirmDeleteZone(String name) {
    return 'Eliminare \"$name\"?\nI segmenti del percorso in questa zona torneranno visibili sulla mappa pubblica.';
  }

  @override
  String get zoneDeleted => 'Zona eliminata';

  @override
  String get zoneDeleteError => 'Errore nell\'eliminazione della zona';

  @override
  String get noLogs => 'Nessun registro ancora.';

  @override
  String get logCopied => 'Registro copiato negli appunti';

  @override
  String logExportError(String error) {
    return 'Errore nell\'esportazione: $error';
  }

  @override
  String get clearLog => 'Pulisci registro';

  @override
  String get confirmClearLog => 'Eliminare tutta la cronologia di debug?';

  @override
  String get logCleared => 'Registro pulito.';

  @override
  String logClearError(String error) {
    return 'Errore nella pulizia: $error';
  }

  @override
  String get debugLogTitle => 'Registro di debug';

  @override
  String get exportLog => 'Esporta';

  @override
  String get clear => 'Pulisci';

  @override
  String get eulaTitle => 'Termini di Servizio';

  @override
  String get eulaLoadError => 'Impossibile caricare i termini di servizio.';

  @override
  String get privacyPolicyTitle => 'Informativa sulla Privacy';

  @override
  String get privacyPolicyLoadError =>
      'Impossibile caricare l\'informativa sulla privacy.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Attività della comunità';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Amici';

  @override
  String get tabGroups => 'Team';

  @override
  String get noActivity => 'Nessuna attività ancora';

  @override
  String feedError(String error) {
    return 'Errore: $error';
  }

  @override
  String get anonymous => 'Anonimo';

  @override
  String timeAgoDays(String d) {
    return '$d g fa';
  }

  @override
  String timeAgoHours(String h) {
    return '$h h fa';
  }

  @override
  String timeAgoMinutes(String m) {
    return '$m m fa';
  }

  @override
  String get timeAgoNow => 'Proprio ora';

  @override
  String get search => 'Cerca';

  @override
  String get requests => 'Richieste';

  @override
  String get blocked => 'Bloccati';

  @override
  String get noFriends => 'Ancora nessun amico';

  @override
  String get noFriendsHint => 'Cerca per nome utente e invia una richiesta';

  @override
  String get user => 'Utente';

  @override
  String get removeFriend => 'Rimuovi amico';

  @override
  String get noGroups => 'Non sei ancora in un team.';

  @override
  String get noGroupsHint => 'Crea o unisciti a un team e gioca insieme.';

  @override
  String get createTeam => 'Crea team';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Membro';

  @override
  String get searchFriends => 'Cerca amici';

  @override
  String get searchHint => 'Inserisci nome utente...';

  @override
  String get noUsersFound => 'Nessun utente trovato';

  @override
  String get addFriend => 'Aggiungi';

  @override
  String get pendingStatus => 'In attesa';

  @override
  String get friendsStatus => 'Amici';

  @override
  String get blockedStatus => 'Bloccato';

  @override
  String get inviteMembers => 'Invita membri';

  @override
  String inviteButton(String count) {
    return 'Invita ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'Invitati $count membri';
  }

  @override
  String inviteFailure(String count) {
    return 'Impossibile inviare $count inviti';
  }

  @override
  String get requestsTitle => 'Richieste';

  @override
  String get tabReceived => 'Ricevute';

  @override
  String get tabSent => 'Inviate';

  @override
  String get tabInvitations => 'Inviti';

  @override
  String get noPendingRequests => 'Nessuna richiesta in attesa';

  @override
  String get noSentRequests => 'Nessuna richiesta inviata';

  @override
  String get noInvitations => 'Nessun invito';

  @override
  String get pendingDot => 'In attesa...';

  @override
  String get blockedUsersTitle => 'Utenti bloccati';

  @override
  String get noBlockedUsers => 'Nessun utente bloccato';

  @override
  String get unblock => 'Sblocca';

  @override
  String get alreadyFriends => 'Già amici';

  @override
  String get blockUser => 'Blocca';

  @override
  String get addFriendLabel => 'Aggiungi amico';

  @override
  String get userNotFound => 'Utente non trovato';

  @override
  String get confirmLeaveTeam => 'Lasciare il team?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Sei sicuro di voler lasciare il team: $name?';
  }

  @override
  String get leaveTeam => 'Lascia team';

  @override
  String get leave => 'Lascia';

  @override
  String get invitedStatus => 'Invitato';

  @override
  String get kickMember => 'Espelli';

  @override
  String get demoteToMember => 'Riduci a membro';

  @override
  String get promoteToCoAdmin => 'Promuovi a co-admin';

  @override
  String get transferAdmin => 'Trasferisci admin';

  @override
  String get teamName => 'Nome del team';

  @override
  String get leaderboardTitle => 'Classifiche';

  @override
  String get categorySpeed => 'Velocità';

  @override
  String get categoryDistance => 'Distanza';

  @override
  String get categoryScore => 'Punteggio';

  @override
  String get noRankings => 'Ancora nessuna classifica questo mese';

  @override
  String leaderboardError(String error) {
    return 'Errore: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pt';

  @override
  String get monthJanuary => 'Gennaio';

  @override
  String get monthFebruary => 'Febbraio';

  @override
  String get monthMarch => 'Marzo';

  @override
  String get monthApril => 'Aprile';

  @override
  String get monthMay => 'Maggio';

  @override
  String get monthJune => 'Giugno';

  @override
  String get monthJuly => 'Luglio';

  @override
  String get monthAugust => 'Agosto';

  @override
  String get monthSeptember => 'Settembre';

  @override
  String get monthOctober => 'Ottobre';

  @override
  String get monthNovember => 'Novembre';

  @override
  String get monthDecember => 'Dicembre';

  @override
  String get seedErrorTitle => 'Errore';

  @override
  String get seedErrorMessage =>
      'Impossibile caricare gli shard. Errore interno.';

  @override
  String get understood => 'Ho capito';

  @override
  String get recoveryPaused => 'Percorso in pausa';

  @override
  String get recoveryInProgress => 'Percorso in corso';

  @override
  String get recoveryPausedMsg => 'Hai un percorso in pausa. Vuoi continuare?';

  @override
  String get recoveryInProgressMsg =>
      'Hai un percorso non terminato. Vuoi continuare?';

  @override
  String get continueAction => 'Continua';

  @override
  String get locationRequiredTitle => 'Accesso alla posizione richiesto';

  @override
  String get locationRequiredMsg =>
      'Per registrare i percorsi abbiamo bisogno dell\'accesso alla tua posizione. Vai nelle Impostazioni per abilitarlo.';

  @override
  String get openSettings => 'Vai alle Impostazioni';

  @override
  String get backgroundLocationTitle => 'Posizione in background';

  @override
  String get backgroundLocationMsg =>
      'Per registrare percorsi mentre l\'app è in background, serve l\'accesso alla posizione sempre. Vai nelle Impostazioni per cambiarlo.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Oro';

  @override
  String get prismaSilver => 'Argento';

  @override
  String get prismaBronze => 'Bronzo';

  @override
  String get prismaCollected => 'Già raccolto';

  @override
  String get prismaAvailable => 'Disponibile per la raccolta';

  @override
  String get distanceLabel => 'Distanza:';

  @override
  String get availableIn => 'Disponibile tra:';

  @override
  String get pitStopCompetitive => 'Pit Stop Competitivo';

  @override
  String get pitStopCasual => 'Pit Stop Casual';

  @override
  String get challengeLabel => 'Sfida:';

  @override
  String radiusLabel(String radius) {
    return 'Raggio: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Percorsetto';

  @override
  String get rideTitleMedium => 'Percorso';

  @override
  String get rideTitleLong => 'Percorsone';

  @override
  String get timeMidnight => 'a mezzanotte';

  @override
  String get timeEarlyMorning => 'all\'alba';

  @override
  String get timeMorning => 'al mattino';

  @override
  String get timeNoon => 'a mezzogiorno';

  @override
  String get timeAfternoon => 'nel pomeriggio';

  @override
  String get timeEvening => 'al tramonto';

  @override
  String get timeNight => 'di notte';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase a $place';
  }

  @override
  String get placeEarth => 'il mondo';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get forgotPasswordTitle => 'Recupera password';

  @override
  String get forgotPasswordMessage =>
      'Inserisci la tua email e ti invieremo un link per reimpostare la password.';

  @override
  String get sendResetLink => 'Invia link';

  @override
  String get resetLinkSent =>
      'Ti abbiamo inviato un link di recupero alla tua email.';

  @override
  String get resetPasswordTitle => 'Nuova password';

  @override
  String get newPasswordLabel => 'Nuova password';

  @override
  String get confirmNewPasswordLabel => 'Ripeti nuova password';

  @override
  String get passwordUpdated => 'Password aggiornata con successo.';

  @override
  String get updatePassword => 'Aggiorna password';

  @override
  String get passwordResetSuccess => 'La tua password è stata aggiornata.';

  @override
  String routeDistance(String distance) {
    return 'Distanza: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Tempo stimato: $time';
  }

  @override
  String get speedLabel => 'Velocità';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'ha completato $distance km di percorso';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'ha trovato un Prisma $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count membri';
  }

  @override
  String get saving => 'Salvataggio...';

  @override
  String get errorSavingRide => 'Errore nel salvare il percorso';

  @override
  String get ridePublished => 'Percorso pubblicato';

  @override
  String get rideSavedPrivate => 'Percorso salvato come privato';

  @override
  String errorReadingLog(String error) {
    return 'Errore nella lettura del registro: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Server non disponibile.\nRiprova più tardi.';

  @override
  String get friendRequestMutualTitle => 'Richiesta di amicizia ricambiata!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name ti ha già inviato una richiesta. Ora siete amici!';
  }

  @override
  String get friendRequestSent => 'Richiesta di amicizia inviata!';

  @override
  String get friendRequestError =>
      'Impossibile inviare la richiesta di amicizia';

  @override
  String get mutualRequestAccept => 'Accetta';

  @override
  String get dataNotLoaded =>
      'Alcuni dati non sono stati caricati a causa di un errore del server.';

  @override
  String get friendRequestsNotLoaded =>
      'Alcune richieste di amicizia non sono state caricate a causa di un errore del server.';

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
      'Percorso nascosto — visibile solo all\'autore';

  @override
  String get profileVisibility => 'Visibilità profilo';

  @override
  String get handleLabel => 'Nome utente';

  @override
  String get trailStyleSetting => 'Scia';

  @override
  String get trailStyleFire => 'Brace';

  @override
  String get trailStyleSaber => 'Sciabola';

  @override
  String get trailStylePulse => 'Impulso';

  @override
  String get tailPackLocked =>
      'Acquista il pacchetto cosmetico per sbloccare questa scia';

  @override
  String get tailPackUnlock => 'Sblocca pacchetto scie';

  @override
  String get tailPackOwned => 'Pacchetto scie acquistato';

  @override
  String get restorePurchases => 'Ripristina acquisti';
}
