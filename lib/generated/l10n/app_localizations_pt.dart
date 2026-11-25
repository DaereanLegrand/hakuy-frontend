// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Queime sua trilha.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Gravando sua rota...';

  @override
  String get welcomeBack => 'Bem-vindo de volta.';

  @override
  String get createAccount => 'Crie sua conta.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get emailInvalid => 'E-mail inválido';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get passwordMinLength => 'Mínimo 6 caracteres';

  @override
  String get confirmPasswordLabel => 'Repita a senha';

  @override
  String get passwordsDoNotMatch => 'As senhas não conferem';

  @override
  String get rateLimitError =>
      'Você tentou se cadastrar recentemente. Tente novamente em alguns minutos.';

  @override
  String get invalidCredentials => 'As credenciais informadas não são válidas.';

  @override
  String get signIn => 'Entrar';

  @override
  String get signUp => 'Cadastrar';

  @override
  String get toggleSignUp => 'Sem conta? Cadastre-se';

  @override
  String get toggleSignIn => 'Já tem conta? Entre';

  @override
  String get orDivider => 'ou';

  @override
  String get continueWithGoogle => 'Continuar com Google';

  @override
  String get continueWithApple => 'Continuar com Apple';

  @override
  String get verifyEmailTitle => 'Verifique seu e-mail';

  @override
  String get otpSentMessage => 'Enviamos um código de 6 dígitos para';

  @override
  String get otpExpiresIn => 'O código expira em 1 hora';

  @override
  String get verify => 'Verificar';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String get backToLogin => 'Voltar ao login';

  @override
  String get otpRequired => 'Insira o código de 6 dígitos';

  @override
  String get otpIncorrect => 'O código está incorreto.';

  @override
  String get otpResent => 'Novo código enviado para seu e-mail';

  @override
  String otpResendLimit(String cooldown) {
    return 'Limite de envio atingido.\nAguarde $cooldown e tente novamente.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Muitas tentativas. Tente novamente em $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count tentativa restante';
  }

  @override
  String get onboardingStep1Title => 'Qual é sua atividade principal?';

  @override
  String get onboardingStep1Desc =>
      'Sua atividade principal nos ajuda a personalizar sua experiência.';

  @override
  String get activityCyclist => 'Ciclista';

  @override
  String get activityRunner => 'Corredor';

  @override
  String get activityBoth => 'Ambos';

  @override
  String get onboardingStep2Title => 'Qual é seu estilo visual?';

  @override
  String get onboardingStep2Desc =>
      'Você pode alterá-lo quando quiser nas configurações.';

  @override
  String get themeAuto => 'Automático (dia/noite)';

  @override
  String get themeLight => 'Clássico (claro)';

  @override
  String get themeDark => 'Escuro (Dracula)';

  @override
  String get onboardingStep3Title => 'Quer que suas rotas sejam públicas?';

  @override
  String get onboardingStep3Desc =>
      'Por padrão você fica invisível. Só você vê seus trajetos.';

  @override
  String get privacyOnlyMe => 'Só eu';

  @override
  String get privacyFriends => 'Amigos';

  @override
  String get privacyPublicByDefault => 'Público por padrão';

  @override
  String get onboardingStep4Title => 'Quanto ofuscar seus horários?';

  @override
  String get onboardingStep4Desc =>
      'Proteja sua privacidade mostrando horários aproximados.';

  @override
  String get obfuscation15min => '±15 minutos';

  @override
  String get obfuscation30min => '±30 minutos';

  @override
  String get obfuscation1hour => '±1 hora';

  @override
  String get next => 'Próximo';

  @override
  String get startPlaying => 'Começar a Jogar!';

  @override
  String get onboardingSaveError =>
      'Não foi possível salvar seu perfil. Tente novamente.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get sectionVisual => 'Visual';

  @override
  String get themeSetting => 'Tema';

  @override
  String get themeAutoShort => 'Automático';

  @override
  String get themeLightShort => 'Sempre Clássico';

  @override
  String get themeDarkShort => 'Sempre Escuro';

  @override
  String get sectionPrivacy => 'Privacidade';

  @override
  String get publicRoutesDefault => 'Rotas públicas por padrão';

  @override
  String get disabled => 'Desativado';

  @override
  String get timeObfuscation => 'Ofuscar horários';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Zonas de privacidade';

  @override
  String get manage => 'Gerenciar';

  @override
  String get sectionAccount => 'Conta';

  @override
  String get team => 'Equipe';

  @override
  String get noTeam => 'Sem equipe';

  @override
  String get signOut => 'Sair';

  @override
  String get sectionLegal => 'Legal';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get sectionDebug => 'Depuração';

  @override
  String get debugLog => 'Registro de depuração';

  @override
  String get view => 'Ver';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Jogador';

  @override
  String get activityBike => 'Ciclista';

  @override
  String get activityRun => 'Corredor';

  @override
  String get activityMulti => 'Multiesporte';

  @override
  String get statsKmPerMonth => 'km / mês';

  @override
  String get statsShards => 'Shards';

  @override
  String get statsRides => 'Corridas';

  @override
  String get prismaCollection => 'Coleção de Prismas';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Você ainda não tem prismas';

  @override
  String get noPrismasHint => 'Complete percursos para descobri-los no mapa.';

  @override
  String get plannedRoutes => 'Rotas planejadas';

  @override
  String get noPlannedRoutes => 'Sem rotas planejadas';

  @override
  String get noPlannedRoutesHint =>
      'Planeje suas rotas com antecedência\npara tê-las sempre à mão.';

  @override
  String get recentActivity => 'Atividade recente';

  @override
  String get noRecentActivity => 'Sem atividade recente';

  @override
  String get noRecentActivityHint => 'Seus próximos percursos aparecerão aqui.';

  @override
  String get editName => 'Editar nome';

  @override
  String get yourPlayerName => 'Seu nome de jogador';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get imageReadError => 'Não foi possível ler a imagem.';

  @override
  String avatarUploadError(String error) {
    return 'Erro ao alterar avatar: $error';
  }

  @override
  String get deleteRoute => 'Excluir rota';

  @override
  String confirmDeleteRoute(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get routeDeleted => 'Rota excluída';

  @override
  String get routeDeleteError => 'Erro ao excluir a rota';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rank V';
  }

  @override
  String get newRoute => 'Nova rota';

  @override
  String get editRoute => 'Editar rota';

  @override
  String get routeNeedsStartEnd =>
      'Você precisa de pelo menos um ponto de início e um de fim';

  @override
  String get unnamedRoute => 'Rota sem nome';

  @override
  String get routeSaved => 'Rota salva';

  @override
  String get routeSaveError => 'Erro ao salvar a rota';

  @override
  String get saveRoute => 'Salvar rota';

  @override
  String get routeName => 'Nome da rota';

  @override
  String get descriptionOptional => 'Descrição (opcional)';

  @override
  String get tapMapToAddPoints => 'Toque no mapa para adicionar pontos';

  @override
  String get routeInstructions =>
      'Primeiro toque = ponto de início\nToques seguintes = waypoints\nPressione \"Finalizar\" para o ponto final';

  @override
  String get undo => 'Desfazer';

  @override
  String get setEnd => 'Finalizar';

  @override
  String get endPoint => 'Fim';

  @override
  String get editRouteTitle => 'Editar rota';

  @override
  String get unnamedRide => 'Percurso sem nome';

  @override
  String get statDistance => 'Distância';

  @override
  String get statDuration => 'Duração';

  @override
  String get statAvgSpeed => 'Vel. média';

  @override
  String get statMaxSpeed => 'Vel. máxima';

  @override
  String get statElevation => 'Elevação';

  @override
  String get statBeastMode => 'Modo besta';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Excluir';

  @override
  String get confirmDeleteRide => 'Excluir percurso?';

  @override
  String get deletePermanentWarning => 'Será excluído permanentemente.';

  @override
  String get close => 'Fechar';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get rideNotFound => 'Percurso não encontrado';

  @override
  String get editRideTitle => 'Editar percurso';

  @override
  String get rideName => 'Nome';

  @override
  String get rideDescription => 'Descrição';

  @override
  String get altitude => 'ALTITUDE';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'DISTÂNCIA';

  @override
  String get slope => 'INCLINAÇÃO';

  @override
  String get intensity => 'INTENSIDADE';

  @override
  String get finishing => 'FINALIZANDO...';

  @override
  String get finishRoute => 'FINALIZAR PERCURSO';

  @override
  String get retryLabel => 'TENTAR NOVAMENTE';

  @override
  String get noRideToShow => 'Nenhum percurso para mostrar';

  @override
  String get goBack => 'Voltar';

  @override
  String get rideCompleted => 'PERCURSO CONCLUÍDO!';

  @override
  String get rideNameOptional => 'Nome do percurso (opcional)';

  @override
  String get rideDescOptional => 'Descrição (opcional)';

  @override
  String get photos => 'Fotos';

  @override
  String get add => 'Adicionar';

  @override
  String get uploadingPhotos => 'Enviando fotos...';

  @override
  String get publish => 'Publicar';

  @override
  String get saveForMe => 'Salvar para mim';

  @override
  String get discard => 'Descartar';

  @override
  String get confirmDiscardRide => 'Descartar percurso?';

  @override
  String get discardWarning =>
      'O percurso será excluído permanentemente e não poderá ser recuperado.';

  @override
  String gpsError(String error) {
    return 'Erro de GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'Não foi possível iniciar o rastreamento: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'Não foi possível publicar o percurso: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'Não foi possível salvar o percurso: $error';
  }

  @override
  String get privacyZonesTitle => 'Zonas de privacidade';

  @override
  String get locationRequired => 'É necessário acesso à localização';

  @override
  String get locationFetchError => 'Não foi possível obter a localização';

  @override
  String get defaultZoneName => 'Minha zona';

  @override
  String get newZoneTitle => 'Nova zona de privacidade';

  @override
  String get zoneName => 'Nome';

  @override
  String get radiusMeters => 'Raio (metros)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Zona de privacidade criada';

  @override
  String get zoneCreateError => 'Erro ao criar a zona';

  @override
  String get noZones => 'Sem zonas de privacidade';

  @override
  String get noZonesHint =>
      'Adicione zonas ao redor de sua casa, trabalho\nou qualquer local sensível para ocultar\nsuas rotas do mapa público.';

  @override
  String get addZone => 'Adicionar zona';

  @override
  String get deleteZone => 'Excluir zona';

  @override
  String confirmDeleteZone(String name) {
    return 'Excluir \"$name\"?\nOs segmentos de rota nesta zona voltarão a ficar visíveis no mapa público.';
  }

  @override
  String get zoneDeleted => 'Zona excluída';

  @override
  String get zoneDeleteError => 'Erro ao excluir a zona';

  @override
  String get noLogs => 'Nenhum registro ainda.';

  @override
  String get logCopied => 'Registro copiado para a área de transferência';

  @override
  String logExportError(String error) {
    return 'Erro ao exportar: $error';
  }

  @override
  String get clearLog => 'Limpar registro';

  @override
  String get confirmClearLog => 'Excluir todo o histórico de depuração?';

  @override
  String get logCleared => 'Registro limpo.';

  @override
  String logClearError(String error) {
    return 'Erro ao limpar: $error';
  }

  @override
  String get debugLogTitle => 'Registro de depuração';

  @override
  String get exportLog => 'Exportar';

  @override
  String get clear => 'Limpar';

  @override
  String get eulaTitle => 'Termos de Uso';

  @override
  String get eulaLoadError => 'Não foi possível carregar os termos de uso.';

  @override
  String get privacyPolicyTitle => 'Política de Privacidade';

  @override
  String get privacyPolicyLoadError =>
      'Não foi possível carregar a política de privacidade.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Atividade da comunidade';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Amigos';

  @override
  String get tabGroups => 'Equipes';

  @override
  String get noActivity => 'Nenhuma atividade ainda';

  @override
  String feedError(String error) {
    return 'Erro: $error';
  }

  @override
  String get anonymous => 'Anônimo';

  @override
  String timeAgoDays(String d) {
    return 'Há $d d';
  }

  @override
  String timeAgoHours(String h) {
    return 'Há $h h';
  }

  @override
  String timeAgoMinutes(String m) {
    return 'Há $m m';
  }

  @override
  String get timeAgoNow => 'Agora';

  @override
  String get search => 'Buscar';

  @override
  String get requests => 'Solicitações';

  @override
  String get blocked => 'Bloqueados';

  @override
  String get noFriends => 'Você ainda não tem amigos';

  @override
  String get noFriendsHint =>
      'Busque por nome de usuário e envie uma solicitação';

  @override
  String get user => 'Usuário';

  @override
  String get removeFriend => 'Remover amigo';

  @override
  String get noGroups => 'Você ainda não está em uma equipe.';

  @override
  String get noGroupsHint => 'Crie ou entre em uma equipe e jogue junto.';

  @override
  String get createTeam => 'Criar equipe';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Membro';

  @override
  String get searchFriends => 'Buscar amigos';

  @override
  String get searchHint => 'Digite o nome de usuário...';

  @override
  String get noUsersFound => 'Nenhum usuário encontrado';

  @override
  String get addFriend => 'Adicionar';

  @override
  String get pendingStatus => 'Pendente';

  @override
  String get friendsStatus => 'Amigos';

  @override
  String get blockedStatus => 'Bloqueados';

  @override
  String get inviteMembers => 'Convidar membros';

  @override
  String inviteButton(String count) {
    return 'Convidar ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return '$count membros convidados';
  }

  @override
  String inviteFailure(String count) {
    return 'Não foi possível enviar $count convites';
  }

  @override
  String get requestsTitle => 'Solicitações';

  @override
  String get tabReceived => 'Recebidas';

  @override
  String get tabSent => 'Enviadas';

  @override
  String get tabInvitations => 'Convites';

  @override
  String get noPendingRequests => 'Você não tem solicitações pendentes';

  @override
  String get noSentRequests => 'Você não tem solicitações enviadas';

  @override
  String get noInvitations => 'Você não tem convites';

  @override
  String get pendingDot => 'Pendente...';

  @override
  String get blockedUsersTitle => 'Usuários bloqueados';

  @override
  String get noBlockedUsers => 'Nenhum usuário bloqueado';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get alreadyFriends => 'Já são amigos';

  @override
  String get blockUser => 'Bloquear';

  @override
  String get addFriendLabel => 'Adicionar amigo';

  @override
  String get userNotFound => 'Usuário não encontrado';

  @override
  String get confirmLeaveTeam => 'Sair da equipe?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return 'Tem certeza que deseja sair da equipe: $name?';
  }

  @override
  String get leaveTeam => 'Sair da equipe';

  @override
  String get leave => 'Sair';

  @override
  String get invitedStatus => 'Convidado';

  @override
  String get kickMember => 'Remover';

  @override
  String get demoteToMember => 'Rebaixar a membro';

  @override
  String get promoteToCoAdmin => 'Promover a co-admin';

  @override
  String get transferAdmin => 'Transferir admin';

  @override
  String get teamName => 'Nome da equipe';

  @override
  String get leaderboardTitle => 'Rankings';

  @override
  String get categorySpeed => 'Velocidade';

  @override
  String get categoryDistance => 'Distância';

  @override
  String get categoryScore => 'Pontuação';

  @override
  String get noRankings => 'Ainda não há rankings este mês';

  @override
  String leaderboardError(String error) {
    return 'Erro: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pts';

  @override
  String get monthJanuary => 'Janeiro';

  @override
  String get monthFebruary => 'Fevereiro';

  @override
  String get monthMarch => 'Março';

  @override
  String get monthApril => 'Abril';

  @override
  String get monthMay => 'Maio';

  @override
  String get monthJune => 'Junho';

  @override
  String get monthJuly => 'Julho';

  @override
  String get monthAugust => 'Agosto';

  @override
  String get monthSeptember => 'Setembro';

  @override
  String get monthOctober => 'Outubro';

  @override
  String get monthNovember => 'Novembro';

  @override
  String get monthDecember => 'Dezembro';

  @override
  String get seedErrorTitle => 'Erro';

  @override
  String get seedErrorMessage =>
      'Não foi possível carregar os shards. Erro interno.';

  @override
  String get understood => 'Entendi';

  @override
  String get recoveryPaused => 'Percurso pausado';

  @override
  String get recoveryInProgress => 'Percurso em andamento';

  @override
  String get recoveryPausedMsg =>
      'Você tem um percurso pausado. Deseja continuar?';

  @override
  String get recoveryInProgressMsg =>
      'Você tem um percurso que não foi finalizado. Deseja continuar?';

  @override
  String get continueAction => 'Continuar';

  @override
  String get locationRequiredTitle => 'Acesso à localização necessário';

  @override
  String get locationRequiredMsg =>
      'Para gravar rotas precisamos de acesso à sua localização. Vá em Configurações para ativar.';

  @override
  String get openSettings => 'Ir para Configurações';

  @override
  String get backgroundLocationTitle => 'Localização em segundo plano';

  @override
  String get backgroundLocationMsg =>
      'Para gravar rotas quando o app está em segundo plano, precisamos de acesso à localização sempre. Vá em Configurações para alterar.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Ouro';

  @override
  String get prismaSilver => 'Prata';

  @override
  String get prismaBronze => 'Bronze';

  @override
  String get prismaCollected => 'Já coletado';

  @override
  String get prismaAvailable => 'Disponível para coletar';

  @override
  String get distanceLabel => 'Distância:';

  @override
  String get availableIn => 'Disponível em:';

  @override
  String get pitStopCompetitive => 'Pit Stop Competitivo';

  @override
  String get pitStopCasual => 'Pit Stop Casual';

  @override
  String get challengeLabel => 'Desafio:';

  @override
  String radiusLabel(String radius) {
    return 'Raio: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Curta';

  @override
  String get rideTitleMedium => 'Percurso';

  @override
  String get rideTitleLong => 'Épica';

  @override
  String get timeMidnight => 'à meia-noite';

  @override
  String get timeEarlyMorning => 'de madrugada';

  @override
  String get timeMorning => 'pela manhã';

  @override
  String get timeNoon => 'ao meio-dia';

  @override
  String get timeAfternoon => 'à tarde';

  @override
  String get timeEvening => 'ao entardecer';

  @override
  String get timeNight => 'à noite';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase em $place';
  }

  @override
  String get placeEarth => 'mundo';

  @override
  String get forgotPassword => 'Esqueceu sua senha?';

  @override
  String get forgotPasswordTitle => 'Recuperar senha';

  @override
  String get forgotPasswordMessage =>
      'Digite seu e-mail e enviaremos um link para redefinir sua senha.';

  @override
  String get sendResetLink => 'Enviar link';

  @override
  String get resetLinkSent =>
      'Enviamos um link de recuperação para seu e-mail.';

  @override
  String get resetPasswordTitle => 'Nova senha';

  @override
  String get newPasswordLabel => 'Nova senha';

  @override
  String get confirmNewPasswordLabel => 'Repita a nova senha';

  @override
  String get passwordUpdated => 'Senha atualizada com sucesso.';

  @override
  String get updatePassword => 'Atualizar senha';

  @override
  String get passwordResetSuccess => 'Sua senha foi atualizada.';

  @override
  String routeDistance(String distance) {
    return 'Distância: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Tempo estimado: $time';
  }

  @override
  String get speedLabel => 'Velocidade';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'completou $distance km de percurso';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'encontrou um Prisma $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count membros';
  }

  @override
  String get saving => 'Salvando...';

  @override
  String get errorSavingRide => 'Erro ao salvar o percurso';

  @override
  String get ridePublished => 'Percurso publicado';

  @override
  String get rideSavedPrivate => 'Percurso salvo como privado';

  @override
  String errorReadingLog(String error) {
    return 'Erro ao ler o registro: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Servidor indisponível.\nTente novamente mais tarde.';

  @override
  String get friendRequestMutualTitle =>
      'Solicitação de amizade correspondida!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name já te enviou uma solicitação. Vocês agora são amigos!';
  }

  @override
  String get friendRequestSent => 'Solicitação de amizade enviada!';

  @override
  String get friendRequestError =>
      'Não foi possível enviar a solicitação de amizade';

  @override
  String get mutualRequestAccept => 'Aceitar';

  @override
  String get dataNotLoaded =>
      'Alguns dados não puderam ser carregados devido a um erro do servidor.';

  @override
  String get friendRequestsNotLoaded =>
      'Alguns pedidos de amizade não puderam ser carregados devido a um erro do servidor.';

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
  String get feedPrivateRoute => 'Rota oculta — visível apenas para o autor';

  @override
  String get profileVisibility => 'Visibilidade do perfil';

  @override
  String get handleLabel => 'Nome de usuário';

  @override
  String get trailStyleSetting => 'Rastro';

  @override
  String get trailStyleFire => 'Brasa';

  @override
  String get trailStyleSaber => 'Sabre';

  @override
  String get trailStylePulse => 'Pulso';

  @override
  String get tailPackLocked =>
      'Compre o pacote cosmético para desbloquear este rastro';

  @override
  String get tailPackUnlock => 'Desbloquear pacote de rastros';

  @override
  String get tailPackOwned => 'Pacote de rastros adquirido';

  @override
  String get restorePurchases => 'Restaurar compras';
}
