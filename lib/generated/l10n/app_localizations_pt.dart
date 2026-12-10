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
