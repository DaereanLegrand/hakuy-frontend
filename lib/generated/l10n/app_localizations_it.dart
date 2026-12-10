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
