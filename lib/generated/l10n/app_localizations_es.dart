// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Hakuy';

  @override
  String get appTagline => 'Quema tu huella.';

  @override
  String get serviceNotificationTitle => 'Hakuy';

  @override
  String get serviceNotificationContent => 'Registrando tu ruta...';

  @override
  String get welcomeBack => 'Bienvenido de vuelta.';

  @override
  String get createAccount => 'Crea tu cuenta.';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailInvalid => 'Correo inválido';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordMinLength => 'Mínimo 6 caracteres';

  @override
  String get confirmPasswordLabel => 'Repite la contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get rateLimitError =>
      'Intentaste registrate recientemente, inténtalo en un par de minutos.';

  @override
  String get invalidCredentials =>
      'Las credenciales ingresadas no son válidas.';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signUp => 'Registrarse';

  @override
  String get toggleSignUp => '¿Sin cuenta? Regístrate';

  @override
  String get toggleSignIn => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get orDivider => 'o';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get verifyEmailTitle => 'Verifica tu correo';

  @override
  String get otpSentMessage => 'Enviamos un codigo de 6 digitos a';

  @override
  String get otpExpiresIn => 'El codigo expira en 1 hora';

  @override
  String get verify => 'Verificar';

  @override
  String get resendCode => 'Reenviar codigo';

  @override
  String get backToLogin => 'Volver al inicio de sesion';

  @override
  String get otpRequired => 'Ingresa el codigo de 6 digitos';

  @override
  String get otpIncorrect => 'El codigo es erróneo.';

  @override
  String get otpResent => 'Nuevo codigo enviado a tu correo';

  @override
  String otpResendLimit(String cooldown) {
    return 'Limite de envio alcanzado.\nEspera $cooldown e intenta de nuevo.';
  }

  @override
  String otpTooManyAttempts(String time) {
    return 'Demasiados intentos. Intenta de nuevo en $time.';
  }

  @override
  String otpAttemptsRemaining(String count) {
    return '$count intento restante';
  }

  @override
  String get onboardingStep1Title => '¿Cuál es tu actividad principal?';

  @override
  String get onboardingStep1Desc =>
      'Tu actividad principal nos ayuda a personalizar tu experiencia.';

  @override
  String get activityCyclist => 'Ciclista';

  @override
  String get activityRunner => 'Corredor';

  @override
  String get activityBoth => 'Ambos';

  @override
  String get onboardingStep2Title => '¿Cuál es tu estilo visual?';

  @override
  String get onboardingStep2Desc =>
      'Puedes cambiarlo cuando quieras en ajustes.';

  @override
  String get themeAuto => 'Automático (día/noche)';

  @override
  String get themeLight => 'Clásico (claro)';

  @override
  String get themeDark => 'Oscuro (Dracula)';

  @override
  String get onboardingStep3Title => '¿Quieres que tus rutas sean públicas?';

  @override
  String get onboardingStep3Desc =>
      'Por defecto eres invisible. Solo tú ves tus trails.';

  @override
  String get privacyAlwaysPrivate => 'Privado siempre';

  @override
  String get privacyAskEveryTime => 'Preguntarme cada vez';

  @override
  String get privacyPublicByDefault => 'Público por defecto';

  @override
  String get onboardingStep4Title => '¿Cuánto difuminar tus tiempos?';

  @override
  String get onboardingStep4Desc =>
      'Protege tu privacidad mostrando tiempos aproximados.';

  @override
  String get obfuscation15min => '±15 minutos';

  @override
  String get obfuscation30min => '±30 minutos';

  @override
  String get obfuscation1hour => '±1 hora';

  @override
  String get next => 'Siguiente';

  @override
  String get startPlaying => '¡Empezar a Jugar!';

  @override
  String get onboardingSaveError =>
      'No se pudo guardar tu perfil. Inténtalo de nuevo.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get sectionVisual => 'Visual';

  @override
  String get themeSetting => 'Tema';

  @override
  String get themeAutoShort => 'Automático';

  @override
  String get themeLightShort => 'Siempre Clásico';

  @override
  String get themeDarkShort => 'Siempre Oscuro';

  @override
  String get sectionPrivacy => 'Privacidad';

  @override
  String get publicRoutesDefault => 'Rutas públicas por defecto';

  @override
  String get disabled => 'Desactivado';

  @override
  String get timeObfuscation => 'Difuminar tiempos';

  @override
  String get timeObfuscationValue => '±30 min';

  @override
  String get privacyZones => 'Zonas de privacidad';

  @override
  String get manage => 'Gestionar';

  @override
  String get sectionAccount => 'Cuenta';

  @override
  String get team => 'Equipo';

  @override
  String get noTeam => 'Sin equipo';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get sectionLegal => 'Legal';

  @override
  String get termsOfUse => 'Términos de uso';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get sectionDebug => 'Depuración';

  @override
  String get debugLog => 'Registro de depuración';

  @override
  String get view => 'Ver';

  @override
  String versionFooter(String version) {
    return 'Hakuy $version 🦅';
  }

  @override
  String get profileDefaultName => 'Jugador';

  @override
  String get activityBike => 'Ciclista';

  @override
  String get activityRun => 'Corredor';

  @override
  String get activityMulti => 'Multideporte';

  @override
  String get statsKmPerMonth => 'km / mes';

  @override
  String get statsShards => 'Shards';

  @override
  String get statsRides => 'Carreras';

  @override
  String get prismaCollection => 'Colección de Prismas';

  @override
  String get prismaProgress => '0 / 24';

  @override
  String get noPrismasYet => 'Aún no tienes prismas';

  @override
  String get noPrismasHint => 'Completa carreras para descubrirlos en el mapa.';

  @override
  String get plannedRoutes => 'Rutas creadas';

  @override
  String get noPlannedRoutes => 'Sin rutas planificadas';

  @override
  String get noPlannedRoutesHint =>
      'Planifica tus rutas con anticipación\npara tenerlas siempre a mano.';

  @override
  String get recentActivity => 'Actividad reciente';

  @override
  String get noRecentActivity => 'Sin actividad reciente';

  @override
  String get noRecentActivityHint => 'Tus próximas carreras aparecerán aquí.';

  @override
  String get editName => 'Editar nombre';

  @override
  String get yourPlayerName => 'Tu nombre de jugador';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get imageReadError => 'No se pudo leer la imagen.';

  @override
  String avatarUploadError(String error) {
    return 'Error al cambiar avatar: $error';
  }

  @override
  String get deleteRoute => 'Eliminar ruta';

  @override
  String confirmDeleteRoute(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get routeDeleted => 'Ruta eliminada';

  @override
  String get routeDeleteError => 'Error al eliminar la ruta';

  @override
  String profileRank(String activityLabel) {
    return '$activityLabel • Rango V';
  }

  @override
  String get newRoute => 'Nueva ruta';

  @override
  String get editRoute => 'Editar ruta';

  @override
  String get routeNeedsStartEnd =>
      'Necesitas al menos un punto de inicio y de fin';

  @override
  String get unnamedRoute => 'Ruta sin nombre';

  @override
  String get routeSaved => 'Ruta guardada';

  @override
  String get routeSaveError => 'Error al guardar la ruta';

  @override
  String get saveRoute => 'Guardar ruta';

  @override
  String get routeName => 'Nombre de la ruta';

  @override
  String get descriptionOptional => 'Descripción (opcional)';

  @override
  String get tapMapToAddPoints => 'Toca el mapa para agregar puntos';

  @override
  String get routeInstructions =>
      'Primer toque = punto de inicio\nToques siguientes = waypoints\nPresiona \"Finalizar\" para el punto final';

  @override
  String get undo => 'Deshacer';

  @override
  String get setEnd => 'Finalizar';

  @override
  String get endPoint => 'Fin';

  @override
  String get editRouteTitle => 'Editar ruta';

  @override
  String get unnamedRide => 'Ruta sin nombre';

  @override
  String get statDistance => 'Distancia';

  @override
  String get statDuration => 'Duración';

  @override
  String get statAvgSpeed => 'Vel. media';

  @override
  String get statMaxSpeed => 'Vel. máxima';

  @override
  String get statElevation => 'Elevación';

  @override
  String get statBeastMode => 'Modo bestia';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get confirmDeleteRide => '¿Eliminar ruta?';

  @override
  String get deletePermanentWarning => 'Se eliminará permanentemente.';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get rideNotFound => 'Ruta no encontrada';

  @override
  String get editRideTitle => 'Editar ruta';

  @override
  String get rideName => 'Nombre';

  @override
  String get rideDescription => 'Descripción';

  @override
  String get altitude => 'ALTITUD';

  @override
  String get speedUnit => 'KM/H';

  @override
  String get distance => 'DISTANCIA';

  @override
  String get slope => 'PENDIENTE';

  @override
  String get intensity => 'INTENSIDAD';

  @override
  String get finishing => 'FINALIZANDO...';

  @override
  String get finishRoute => 'FINALIZAR RUTA';

  @override
  String get retryLabel => 'REINTENTAR';

  @override
  String get noRideToShow => 'No hay ruta para mostrar';

  @override
  String get goBack => 'Volver';

  @override
  String get rideCompleted => '¡RUTA COMPLETADA!';

  @override
  String get rideNameOptional => 'Nombre de la ruta (opcional)';

  @override
  String get rideDescOptional => 'Descripción (opcional)';

  @override
  String get photos => 'Fotos';

  @override
  String get add => 'Añadir';

  @override
  String get uploadingPhotos => 'Subiendo fotos...';

  @override
  String get publish => 'Publicar';

  @override
  String get saveForMe => 'Guardar para mí';

  @override
  String get discard => 'Descartar';

  @override
  String get confirmDiscardRide => '¿Descartar ruta?';

  @override
  String get discardWarning =>
      'La ruta se eliminará permanentemente y no se podrá recuperar.';

  @override
  String gpsError(String error) {
    return 'Error del GPS: $error';
  }

  @override
  String trackingStartError(String error) {
    return 'No se pudo iniciar el seguimiento: $error';
  }

  @override
  String ridePublishError(String error) {
    return 'No se pudo publicar la ruta: $error';
  }

  @override
  String rideSaveError(String error) {
    return 'No se pudo guardar la ruta: $error';
  }

  @override
  String get privacyZonesTitle => 'Zonas de privacidad';

  @override
  String get locationRequired => 'Se necesita acceso a la ubicación';

  @override
  String get locationFetchError => 'No se pudo obtener la ubicación';

  @override
  String get defaultZoneName => 'Mi zona';

  @override
  String get newZoneTitle => 'Nueva zona de privacidad';

  @override
  String get zoneName => 'Nombre';

  @override
  String get radiusMeters => 'Radio (metros)';

  @override
  String get meterSuffix => 'm';

  @override
  String get zoneCreated => 'Zona de privacidad creada';

  @override
  String get zoneCreateError => 'Error al crear la zona';

  @override
  String get noZones => 'Sin zonas de privacidad';

  @override
  String get noZonesHint =>
      'Agrega zonas alrededor de tu casa, trabajo\no cualquier lugar sensible para ocultar\ntus rutas del mapa público.';

  @override
  String get addZone => 'Agregar zona';

  @override
  String get deleteZone => 'Eliminar zona';

  @override
  String confirmDeleteZone(String name) {
    return '¿Eliminar \"$name\"?\nLos segmentos de ruta en esta zona volverán a ser visibles en el mapa público.';
  }

  @override
  String get zoneDeleted => 'Zona eliminada';

  @override
  String get zoneDeleteError => 'Error al eliminar la zona';

  @override
  String get noLogs => 'No hay registros todavía.';

  @override
  String get logCopied => 'Registro copiado al portapapeles';

  @override
  String logExportError(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get clearLog => 'Limpiar registro';

  @override
  String get confirmClearLog => '¿Eliminar todo el historial de depuración?';

  @override
  String get logCleared => 'Registro limpiado.';

  @override
  String logClearError(String error) {
    return 'Error al limpiar: $error';
  }

  @override
  String get debugLogTitle => 'Registro de depuración';

  @override
  String get exportLog => 'Exportar';

  @override
  String get clear => 'Limpiar';

  @override
  String get eulaTitle => 'Términos de Uso';

  @override
  String get eulaLoadError => 'No se pudo cargar los términos de uso.';

  @override
  String get privacyPolicyTitle => 'Política de Privacidad';

  @override
  String get privacyPolicyLoadError =>
      'No se pudo cargar la política de privacidad.';

  @override
  String get feedTitle => 'Hakuy';

  @override
  String get feedSubtitle => 'Actividad de la comunidad';

  @override
  String get tabFeed => 'Feed';

  @override
  String get tabFriends => 'Amigos';

  @override
  String get tabGroups => 'Equipos';

  @override
  String get noActivity => 'Aún no hay actividad';

  @override
  String feedError(String error) {
    return 'Error: $error';
  }

  @override
  String get anonymous => 'Anónimo';

  @override
  String timeAgoDays(String d) {
    return 'Hace $d d';
  }

  @override
  String timeAgoHours(String h) {
    return 'Hace $h h';
  }

  @override
  String timeAgoMinutes(String m) {
    return 'Hace $m m';
  }

  @override
  String get timeAgoNow => 'Ahora';

  @override
  String get viewPrisma => 'Ver Prisma';

  @override
  String get search => 'Buscar';

  @override
  String get requests => 'Solicitudes';

  @override
  String get blocked => 'Bloqueados';

  @override
  String get noFriends => 'Aún no tienes amigos';

  @override
  String get noFriendsHint => 'Buscar por nombre de usuario y enviar solicitud';

  @override
  String get user => 'Usuario';

  @override
  String get removeFriend => 'Eliminar amigo';

  @override
  String get noGroups => 'Aún no perteneces a un equipo.';

  @override
  String get noGroupsHint => 'Crea o únete a un equipo y juega en mancha.';

  @override
  String get createTeam => 'Crear equipo';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleCoAdmin => 'Co-Admin';

  @override
  String get roleMember => 'Member';

  @override
  String get searchFriends => 'Buscar amigos';

  @override
  String get searchHint => 'Ingresa el nombre de usuario...';

  @override
  String get noUsersFound => 'Ningún usuario encontrado';

  @override
  String get addFriend => 'Agregar';

  @override
  String get pendingStatus => 'Pendiente';

  @override
  String get friendsStatus => 'Amigos';

  @override
  String get blockedStatus => 'Bloqueados';

  @override
  String get inviteMembers => 'Invitar miembros';

  @override
  String inviteButton(String count) {
    return 'Invita ($count)';
  }

  @override
  String inviteSuccess(String count) {
    return 'Se invitó a $count miembros';
  }

  @override
  String inviteFailure(String count) {
    return 'No se pudieron enviar $count invitaciones';
  }

  @override
  String get requestsTitle => 'Solicitudes';

  @override
  String get tabReceived => 'Recibidas';

  @override
  String get tabSent => 'Enviadas';

  @override
  String get tabInvitations => 'Invitaciones';

  @override
  String get noPendingRequests => 'No tienes solicitudes pendientes';

  @override
  String get noSentRequests => 'No tienes solicitudes enviadas';

  @override
  String get noInvitations => 'No tienes invitaciones';

  @override
  String get pendingDot => 'Pendiente...';

  @override
  String get blockedUsersTitle => 'Usuarios bloqueados';

  @override
  String get noBlockedUsers => 'No hay usuarios bloqueados';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get alreadyFriends => 'Ya son amigos';

  @override
  String get blockUser => 'Bloquear';

  @override
  String get addFriendLabel => 'Agregar amigo';

  @override
  String get userNotFound => 'Usuario no encontrado';

  @override
  String get confirmLeaveTeam => '¿Dejar equipo?';

  @override
  String confirmLeaveTeamMsg(String name) {
    return '¿Estás seguro quieres dejar el equipo: $name?';
  }

  @override
  String get leaveTeam => 'Dejar equipo';

  @override
  String get leave => 'Dejar';

  @override
  String get invitedStatus => 'Invitado';

  @override
  String get kickMember => 'Botar';

  @override
  String get demoteToMember => 'Convertir a miembro';

  @override
  String get promoteToCoAdmin => 'Promover a co-admin';

  @override
  String get transferAdmin => 'Transferir admin';

  @override
  String get teamName => 'Nombre del equipo';

  @override
  String get leaderboardTitle => 'Rankings';

  @override
  String get categorySpeed => 'Velocidad';

  @override
  String get categoryDistance => 'Distancia';

  @override
  String get categoryScore => 'Puntaje';

  @override
  String get noRankings => 'Aún no hay rankings este mes';

  @override
  String leaderboardError(String error) {
    return 'Error: $error';
  }

  @override
  String get unitSpeed => 'km/h';

  @override
  String get unitDistance => 'km';

  @override
  String get unitScore => 'pts';

  @override
  String get monthJanuary => 'Enero';

  @override
  String get monthFebruary => 'Febrero';

  @override
  String get monthMarch => 'Marzo';

  @override
  String get monthApril => 'Abril';

  @override
  String get monthMay => 'Mayo';

  @override
  String get monthJune => 'Junio';

  @override
  String get monthJuly => 'Julio';

  @override
  String get monthAugust => 'Agosto';

  @override
  String get monthSeptember => 'Septiembre';

  @override
  String get monthOctober => 'Octubre';

  @override
  String get monthNovember => 'Noviembre';

  @override
  String get monthDecember => 'Diciembre';

  @override
  String get seedErrorTitle => 'Error';

  @override
  String get seedErrorMessage =>
      'No se pudieron cargar los shards. Error interno.';

  @override
  String get understood => 'Entendido';

  @override
  String get recoveryPaused => 'Ruta pausada';

  @override
  String get recoveryInProgress => 'Ruta en progreso';

  @override
  String get recoveryPausedMsg =>
      'Tienes una ruta pausada. ¿Quieres continuarla?';

  @override
  String get recoveryInProgressMsg =>
      'Tienes una ruta que no se terminó. ¿Quieres continuarla?';

  @override
  String get continueAction => 'Continuar';

  @override
  String get locationRequiredTitle => 'Acceso a ubicación requerido';

  @override
  String get locationRequiredMsg =>
      'Para registrar rutas necesitamos acceso a tu ubicación. Ve a Configuración para habilitarlo.';

  @override
  String get openSettings => 'Ir a Configuración';

  @override
  String get backgroundLocationTitle => 'Ubicación en segundo plano';

  @override
  String get backgroundLocationMsg =>
      'Para registrar rutas cuando la app está en segundo plano, necesitamos acceso a ubicación siempre. Ve a Configuración para cambiarlo.';

  @override
  String get beastBadge => '⚡ BEAST';

  @override
  String get prismaGold => 'Oro';

  @override
  String get prismaSilver => 'Plata';

  @override
  String get prismaBronze => 'Bronce';

  @override
  String get prismaCollected => 'Ya recolectado';

  @override
  String get prismaAvailable => 'Disponible para recolectar';

  @override
  String get distanceLabel => 'Distancia:';

  @override
  String get availableIn => 'Disponible en:';

  @override
  String get pitStopCompetitive => 'Pit Stop Competitivo';

  @override
  String get pitStopCasual => 'Pit Stop Casual';

  @override
  String get challengeLabel => 'Desafío:';

  @override
  String radiusLabel(String radius) {
    return 'Radio: $radius m';
  }

  @override
  String get mapHudTitle => 'Hakuy';

  @override
  String get rideTitleShort => 'Rutita';

  @override
  String get rideTitleMedium => 'Ruta';

  @override
  String get rideTitleLong => 'Rutaza';

  @override
  String get timeMidnight => 'a la medianoche';

  @override
  String get timeEarlyMorning => 'de madrugada';

  @override
  String get timeMorning => 'en la mañana';

  @override
  String get timeNoon => 'al mediodía';

  @override
  String get timeAfternoon => 'en la tarde';

  @override
  String get timeEvening => 'al atardecer';

  @override
  String get timeNight => 'en la noche';

  @override
  String autoRideTitle(String distancePrefix, String timePhrase, String place) {
    return '$distancePrefix $timePhrase en $place';
  }

  @override
  String get placeEarth => 'el mundo';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordTitle => 'Recuperar contraseña';

  @override
  String get forgotPasswordMessage =>
      'Ingresa tu correo y te enviaremos un enlace para restablecer tu contraseña.';

  @override
  String get sendResetLink => 'Enviar enlace';

  @override
  String get resetLinkSent =>
      'Te hemos enviado un enlace de recuperación a tu correo.';

  @override
  String get resetPasswordTitle => 'Nueva contraseña';

  @override
  String get newPasswordLabel => 'Nueva contraseña';

  @override
  String get confirmNewPasswordLabel => 'Repite la nueva contraseña';

  @override
  String get passwordUpdated => 'Contraseña actualizada correctamente.';

  @override
  String get updatePassword => 'Actualizar contraseña';

  @override
  String get passwordResetSuccess => 'Tu contraseña ha sido actualizada.';

  @override
  String routeDistance(String distance) {
    return 'Distancia: $distance km';
  }

  @override
  String estimatedTime(String time) {
    return 'Tiempo estimado: $time';
  }

  @override
  String get speedLabel => 'Velocidad';

  @override
  String get unitKmh => 'km/h';

  @override
  String feedCompletedRoute(String distance) {
    return 'completó $distance km de ruta';
  }

  @override
  String feedFoundPrisma(String rarity) {
    return 'encontró un Prisma $rarity';
  }

  @override
  String memberCount(String count) {
    return '$count miembros';
  }

  @override
  String get saving => 'Guardando...';

  @override
  String get errorSavingRide => 'Error al guardar la ruta';

  @override
  String get ridePublished => 'Ruta publicada';

  @override
  String get rideSavedPrivate => 'Ruta guardada como privada';

  @override
  String errorReadingLog(String error) {
    return 'Error al leer el registro: $error';
  }

  @override
  String get fatalErrorServerDown =>
      'Servidor no disponible.\nIntenta de nuevo más tarde.';

  @override
  String get friendRequestMutualTitle => '¡Solicitud de amistad coincidida!';

  @override
  String friendRequestMutualMsg(String name) {
    return '$name ya te envió una solicitud. ¡Ahora son amigos!';
  }

  @override
  String get friendRequestSent => '¡Solicitud de amistad enviada!';

  @override
  String get friendRequestError => 'No se pudo enviar la solicitud de amistad';

  @override
  String get mutualRequestAccept => 'Aceptar';

  @override
  String get dataNotLoaded =>
      'Algunos datos no se cargaron por un error del servidor.';

  @override
  String get friendRequestsNotLoaded =>
      'Algunas solicitudes de amistad no se cargaron por un error del servidor.';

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
  String get alleycatMyRunAbandoned => 'Carrera abandonada';

  @override
  String get alleycatGoHome => 'Volver';

  @override
  String get alleycatManifest => 'Manifiesto del rally';

  @override
  String get alleycatRankTitle => 'Clasificación';

  @override
  String get alleycatJoin => 'Registrarme (estoy en la salida)';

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
  String get alleycatAbandon => 'Abandonar';

  @override
  String get alleycatAbandonTitle => '¿Abandonar la carrera?';

  @override
  String get alleycatAbandonMsg =>
      'Perderás el tiempo acumulado y no saldrás en la clasificación.';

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
}
