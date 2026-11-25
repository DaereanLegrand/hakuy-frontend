import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('sv'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// Application name
  ///
  /// In es, this message translates to:
  /// **'Hakuy'**
  String get appName;

  /// App tagline shown on splash screen
  ///
  /// In es, this message translates to:
  /// **'Quema tu huella.'**
  String get appTagline;

  /// Foreground service notification title
  ///
  /// In es, this message translates to:
  /// **'Hakuy'**
  String get serviceNotificationTitle;

  /// Foreground service notification content while tracking
  ///
  /// In es, this message translates to:
  /// **'Registrando tu ruta...'**
  String get serviceNotificationContent;

  /// Login screen greeting in login mode
  ///
  /// In es, this message translates to:
  /// **'Bienvenido de vuelta.'**
  String get welcomeBack;

  /// Login screen subtitle in signup mode
  ///
  /// In es, this message translates to:
  /// **'Crea tu cuenta.'**
  String get createAccount;

  /// Email field label
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get emailLabel;

  /// Sign in with Apple button label
  ///
  /// In es, this message translates to:
  /// **'Continuar con Apple'**
  String get authContinueWithApple;

  /// Google sign-in button label
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get authContinueWithGoogle;

  /// Divider label between social sign-in and the email form
  ///
  /// In es, this message translates to:
  /// **'o'**
  String get authOrDivider;

  /// Email validation error
  ///
  /// In es, this message translates to:
  /// **'Correo inválido'**
  String get emailInvalid;

  /// Password field label
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordLabel;

  /// Password minimum length validation error
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get passwordMinLength;

  /// Password confirmation field label
  ///
  /// In es, this message translates to:
  /// **'Repite la contraseña'**
  String get confirmPasswordLabel;

  /// Password mismatch validation error
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get passwordsDoNotMatch;

  /// Rate limit error on signup
  ///
  /// In es, this message translates to:
  /// **'Intentaste registrate recientemente, inténtalo en un par de minutos.'**
  String get rateLimitError;

  /// Invalid credentials error on login
  ///
  /// In es, this message translates to:
  /// **'Las credenciales ingresadas no son válidas.'**
  String get invalidCredentials;

  /// Submit button in login mode
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get signIn;

  /// Submit button in signup mode
  ///
  /// In es, this message translates to:
  /// **'Registrarse'**
  String get signUp;

  /// Toggle text to switch to signup mode
  ///
  /// In es, this message translates to:
  /// **'¿Sin cuenta? Regístrate'**
  String get toggleSignUp;

  /// Toggle text to switch to login mode
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? Inicia sesión'**
  String get toggleSignIn;

  /// Divider text between email form and social buttons
  ///
  /// In es, this message translates to:
  /// **'o'**
  String get orDivider;

  /// Google sign-in button
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get continueWithGoogle;

  /// Apple sign-in button
  ///
  /// In es, this message translates to:
  /// **'Continuar con Apple'**
  String get continueWithApple;

  /// OTP verification screen title
  ///
  /// In es, this message translates to:
  /// **'Verifica tu correo'**
  String get verifyEmailTitle;

  /// OTP sent message — email appended after this
  ///
  /// In es, this message translates to:
  /// **'Enviamos un codigo de 6 digitos a'**
  String get otpSentMessage;

  /// OTP expiration note
  ///
  /// In es, this message translates to:
  /// **'El codigo expira en 1 hora'**
  String get otpExpiresIn;

  /// Verify OTP button
  ///
  /// In es, this message translates to:
  /// **'Verificar'**
  String get verify;

  /// Resend OTP button
  ///
  /// In es, this message translates to:
  /// **'Reenviar codigo'**
  String get resendCode;

  /// Back to login button on OTP screen
  ///
  /// In es, this message translates to:
  /// **'Volver al inicio de sesion'**
  String get backToLogin;

  /// Validation error when OTP is not 6 digits
  ///
  /// In es, this message translates to:
  /// **'Ingresa el codigo de 6 digitos'**
  String get otpRequired;

  /// Error shown when OTP is wrong
  ///
  /// In es, this message translates to:
  /// **'El codigo es erróneo.'**
  String get otpIncorrect;

  /// Snackbar after successful resend
  ///
  /// In es, this message translates to:
  /// **'Nuevo codigo enviado a tu correo'**
  String get otpResent;

  /// Warning when resend cooldown is active
  ///
  /// In es, this message translates to:
  /// **'Limite de envio alcanzado.\nEspera {cooldown} e intenta de nuevo.'**
  String otpResendLimit(String cooldown);

  /// Warning when blocked due to too many wrong attempts
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Intenta de nuevo en {time}.'**
  String otpTooManyAttempts(String time);

  /// Remaining OTP attempts — {count} is the number, singular assumed
  ///
  /// In es, this message translates to:
  /// **'{count} intento restante'**
  String otpAttemptsRemaining(String count);

  /// Onboarding step 1 title — activity type
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es tu actividad principal?'**
  String get onboardingStep1Title;

  /// Onboarding step 1 description
  ///
  /// In es, this message translates to:
  /// **'Tu actividad principal nos ayuda a personalizar tu experiencia.'**
  String get onboardingStep1Desc;

  /// Activity type option — cyclist
  ///
  /// In es, this message translates to:
  /// **'Ciclista'**
  String get activityCyclist;

  /// Activity type option — runner
  ///
  /// In es, this message translates to:
  /// **'Corredor'**
  String get activityRunner;

  /// Activity type option — both
  ///
  /// In es, this message translates to:
  /// **'Ambos'**
  String get activityBoth;

  /// Onboarding step 2 title — theme preference
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es tu estilo visual?'**
  String get onboardingStep2Title;

  /// Onboarding step 2 description
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiarlo cuando quieras en ajustes.'**
  String get onboardingStep2Desc;

  /// Theme option — auto
  ///
  /// In es, this message translates to:
  /// **'Automático (día/noche)'**
  String get themeAuto;

  /// Theme option — light mode
  ///
  /// In es, this message translates to:
  /// **'Clásico (claro)'**
  String get themeLight;

  /// Theme option — dark mode
  ///
  /// In es, this message translates to:
  /// **'Oscuro (Dracula)'**
  String get themeDark;

  /// Onboarding step 3 title — privacy default
  ///
  /// In es, this message translates to:
  /// **'¿Quieres que tus rutas sean públicas?'**
  String get onboardingStep3Title;

  /// Onboarding step 3 description
  ///
  /// In es, this message translates to:
  /// **'Por defecto eres invisible. Solo tú ves tus trails.'**
  String get onboardingStep3Desc;

  /// Privacy option — always private
  ///
  /// In es, this message translates to:
  /// **'Solo yo'**
  String get privacyOnlyMe;

  /// Privacy option — ask every time
  ///
  /// In es, this message translates to:
  /// **'Amigos'**
  String get privacyFriends;

  /// Privacy option — public by default
  ///
  /// In es, this message translates to:
  /// **'Público por defecto'**
  String get privacyPublicByDefault;

  /// Onboarding step 4 title — time obfuscation
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto difuminar tus tiempos?'**
  String get onboardingStep4Title;

  /// Onboarding step 4 description
  ///
  /// In es, this message translates to:
  /// **'Protege tu privacidad mostrando tiempos aproximados.'**
  String get onboardingStep4Desc;

  /// Time obfuscation option — 15 minutes
  ///
  /// In es, this message translates to:
  /// **'±15 minutos'**
  String get obfuscation15min;

  /// Time obfuscation option — 30 minutes
  ///
  /// In es, this message translates to:
  /// **'±30 minutos'**
  String get obfuscation30min;

  /// Time obfuscation option — 1 hour
  ///
  /// In es, this message translates to:
  /// **'±1 hora'**
  String get obfuscation1hour;

  /// Next button on onboarding
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// Finish button on last onboarding step
  ///
  /// In es, this message translates to:
  /// **'¡Empezar a Jugar!'**
  String get startPlaying;

  /// Error shown when onboarding profile update fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar tu perfil. Inténtalo de nuevo.'**
  String get onboardingSaveError;

  /// Settings screen title
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// Settings section — visual
  ///
  /// In es, this message translates to:
  /// **'Visual'**
  String get sectionVisual;

  /// Theme setting label
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get themeSetting;

  /// Theme value — auto (for settings screen)
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get themeAutoShort;

  /// Theme preference label for light mode (settings)
  ///
  /// In es, this message translates to:
  /// **'Siempre Clásico'**
  String get themeLightShort;

  /// Theme preference label for dark mode (settings)
  ///
  /// In es, this message translates to:
  /// **'Siempre Oscuro'**
  String get themeDarkShort;

  /// Settings section — privacy
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get sectionPrivacy;

  /// Public routes default setting label
  ///
  /// In es, this message translates to:
  /// **'Rutas públicas por defecto'**
  String get publicRoutesDefault;

  /// Disabled state value
  ///
  /// In es, this message translates to:
  /// **'Desactivado'**
  String get disabled;

  /// Time obfuscation setting label
  ///
  /// In es, this message translates to:
  /// **'Difuminar tiempos'**
  String get timeObfuscation;

  /// Time obfuscation display value
  ///
  /// In es, this message translates to:
  /// **'±30 min'**
  String get timeObfuscationValue;

  /// Privacy zones setting label
  ///
  /// In es, this message translates to:
  /// **'Zonas de privacidad'**
  String get privacyZones;

  /// Manage button label
  ///
  /// In es, this message translates to:
  /// **'Gestionar'**
  String get manage;

  /// Settings section — account
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get sectionAccount;

  /// Team setting label
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get team;

  /// No team value
  ///
  /// In es, this message translates to:
  /// **'Sin equipo'**
  String get noTeam;

  /// Sign out button
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get signOut;

  /// Settings section — legal
  ///
  /// In es, this message translates to:
  /// **'Legal'**
  String get sectionLegal;

  /// Terms of use link
  ///
  /// In es, this message translates to:
  /// **'Términos de uso'**
  String get termsOfUse;

  /// Privacy policy link
  ///
  /// In es, this message translates to:
  /// **'Política de privacidad'**
  String get privacyPolicy;

  /// Settings section — debug
  ///
  /// In es, this message translates to:
  /// **'Depuración'**
  String get sectionDebug;

  /// Debug log setting label
  ///
  /// In es, this message translates to:
  /// **'Registro de depuración'**
  String get debugLog;

  /// View action label
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get view;

  /// Version and location footer
  ///
  /// In es, this message translates to:
  /// **'Hakuy {version} 🦅'**
  String versionFooter(String version);

  /// Default display name fallback
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get profileDefaultName;

  /// Activity type label — bike
  ///
  /// In es, this message translates to:
  /// **'Ciclista'**
  String get activityBike;

  /// Activity type label — run
  ///
  /// In es, this message translates to:
  /// **'Corredor'**
  String get activityRun;

  /// Activity type label — both sports
  ///
  /// In es, this message translates to:
  /// **'Multideporte'**
  String get activityMulti;

  /// Stat card label — monthly distance
  ///
  /// In es, this message translates to:
  /// **'km / mes'**
  String get statsKmPerMonth;

  /// Stat card label — prisma shards
  ///
  /// In es, this message translates to:
  /// **'Shards'**
  String get statsShards;

  /// Stat card label — total rides
  ///
  /// In es, this message translates to:
  /// **'Carreras'**
  String get statsRides;

  /// Section title for prisma gallery
  ///
  /// In es, this message translates to:
  /// **'Colección de Prismas'**
  String get prismaCollection;

  /// Prisma collection progress text
  ///
  /// In es, this message translates to:
  /// **'0 / 24'**
  String get prismaProgress;

  /// Empty state — no prismas collected
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes prismas'**
  String get noPrismasYet;

  /// Empty state hint — how to get prismas
  ///
  /// In es, this message translates to:
  /// **'Completa carreras para descubrirlos en el mapa.'**
  String get noPrismasHint;

  /// Section title for planned routes
  ///
  /// In es, this message translates to:
  /// **'Rutas creadas'**
  String get plannedRoutes;

  /// Empty state — no planned routes
  ///
  /// In es, this message translates to:
  /// **'Sin rutas planificadas'**
  String get noPlannedRoutes;

  /// Empty state hint — how to create routes
  ///
  /// In es, this message translates to:
  /// **'Planifica tus rutas con anticipación\npara tenerlas siempre a mano.'**
  String get noPlannedRoutesHint;

  /// Section title for recent rides
  ///
  /// In es, this message translates to:
  /// **'Actividad reciente'**
  String get recentActivity;

  /// Empty state — no recent rides
  ///
  /// In es, this message translates to:
  /// **'Sin actividad reciente'**
  String get noRecentActivity;

  /// Empty state hint for recent activity
  ///
  /// In es, this message translates to:
  /// **'Tus próximas carreras aparecerán aquí.'**
  String get noRecentActivityHint;

  /// Edit display name dialog title
  ///
  /// In es, this message translates to:
  /// **'Editar nombre'**
  String get editName;

  /// Hint text for display name input
  ///
  /// In es, this message translates to:
  /// **'Tu nombre de jugador'**
  String get yourPlayerName;

  /// Cancel button text
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// Save button text
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// Error when avatar image can't be read
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer la imagen.'**
  String get imageReadError;

  /// Error when avatar upload fails
  ///
  /// In es, this message translates to:
  /// **'Error al cambiar avatar: {error}'**
  String avatarUploadError(String error);

  /// Delete planned route dialog title
  ///
  /// In es, this message translates to:
  /// **'Eliminar ruta'**
  String get deleteRoute;

  /// Delete confirmation — {name} is route name
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"?'**
  String confirmDeleteRoute(String name);

  /// Success snackbar after deleting route
  ///
  /// In es, this message translates to:
  /// **'Ruta eliminada'**
  String get routeDeleted;

  /// Error when route deletion fails
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la ruta'**
  String get routeDeleteError;

  /// Profile subtitle with activity and rank
  ///
  /// In es, this message translates to:
  /// **'{activityLabel} • Rango V'**
  String profileRank(String activityLabel);

  /// Screen title — creating new route
  ///
  /// In es, this message translates to:
  /// **'Nueva ruta'**
  String get newRoute;

  /// Screen title — editing route
  ///
  /// In es, this message translates to:
  /// **'Editar ruta'**
  String get editRoute;

  /// Validation error when saving route with insufficient points
  ///
  /// In es, this message translates to:
  /// **'Necesitas al menos un punto de inicio y de fin'**
  String get routeNeedsStartEnd;

  /// Default route name when empty
  ///
  /// In es, this message translates to:
  /// **'Ruta sin nombre'**
  String get unnamedRoute;

  /// Success snackbar after saving route
  ///
  /// In es, this message translates to:
  /// **'Ruta guardada'**
  String get routeSaved;

  /// Error when saving route fails
  ///
  /// In es, this message translates to:
  /// **'Error al guardar la ruta'**
  String get routeSaveError;

  /// Save dialog title when creating route
  ///
  /// In es, this message translates to:
  /// **'Guardar ruta'**
  String get saveRoute;

  /// Hint for route name field
  ///
  /// In es, this message translates to:
  /// **'Nombre de la ruta'**
  String get routeName;

  /// Hint for description field
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get descriptionOptional;

  /// Instruction title when no points placed
  ///
  /// In es, this message translates to:
  /// **'Toca el mapa para agregar puntos'**
  String get tapMapToAddPoints;

  /// Instructions for route editor
  ///
  /// In es, this message translates to:
  /// **'Primer toque = punto de inicio\nToques siguientes = waypoints\nPresiona \"Finalizar\" para el punto final'**
  String get routeInstructions;

  /// Undo button
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get undo;

  /// Set end point button (when not end)
  ///
  /// In es, this message translates to:
  /// **'Finalizar'**
  String get setEnd;

  /// End point marker label
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get endPoint;

  /// Save dialog title when editing existing route
  ///
  /// In es, this message translates to:
  /// **'Editar ruta'**
  String get editRouteTitle;

  /// Default ride name when missing in detail sheet
  ///
  /// In es, this message translates to:
  /// **'Ruta sin nombre'**
  String get unnamedRide;

  /// Stat label — distance
  ///
  /// In es, this message translates to:
  /// **'Distancia'**
  String get statDistance;

  /// Stat label — duration
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get statDuration;

  /// Stat label — average speed
  ///
  /// In es, this message translates to:
  /// **'Vel. media'**
  String get statAvgSpeed;

  /// Stat label — maximum speed
  ///
  /// In es, this message translates to:
  /// **'Vel. máxima'**
  String get statMaxSpeed;

  /// Stat label — elevation gain
  ///
  /// In es, this message translates to:
  /// **'Elevación'**
  String get statElevation;

  /// Stat label — beast mode
  ///
  /// In es, this message translates to:
  /// **'Modo bestia'**
  String get statBeastMode;

  /// Yes (beast mode triggered)
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get yes;

  /// No (beast mode not triggered)
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get no;

  /// Edit button
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// Delete button
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// Delete ride confirmation dialog title
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar ruta?'**
  String get confirmDeleteRide;

  /// Delete permanent warning text
  ///
  /// In es, this message translates to:
  /// **'Se eliminará permanentemente.'**
  String get deletePermanentWarning;

  /// Close button
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// Retry button
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// Not found message when ride data is null
  ///
  /// In es, this message translates to:
  /// **'Ruta no encontrada'**
  String get rideNotFound;

  /// Dialog title for editing ride name/description
  ///
  /// In es, this message translates to:
  /// **'Editar ruta'**
  String get editRideTitle;

  /// Hint for ride name in edit dialog
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get rideName;

  /// Hint for ride description in edit dialog
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get rideDescription;

  /// Altitude stat label in tracking HUD
  ///
  /// In es, this message translates to:
  /// **'ALTITUD'**
  String get altitude;

  /// Speed unit label
  ///
  /// In es, this message translates to:
  /// **'KM/H'**
  String get speedUnit;

  /// Distance stat label in tracking HUD
  ///
  /// In es, this message translates to:
  /// **'DISTANCIA'**
  String get distance;

  /// Slope stat label in tracking HUD
  ///
  /// In es, this message translates to:
  /// **'PENDIENTE'**
  String get slope;

  /// Intensity stat label in tracking HUD
  ///
  /// In es, this message translates to:
  /// **'INTENSIDAD'**
  String get intensity;

  /// Stop button text while ride is saving
  ///
  /// In es, this message translates to:
  /// **'FINALIZANDO...'**
  String get finishing;

  /// Finish ride button text
  ///
  /// In es, this message translates to:
  /// **'FINALIZAR RUTA'**
  String get finishRoute;

  /// Retry button in caps
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get retryLabel;

  /// Empty state when no ride data
  ///
  /// In es, this message translates to:
  /// **'No hay ruta para mostrar'**
  String get noRideToShow;

  /// Go back button
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get goBack;

  /// Ride summary screen title
  ///
  /// In es, this message translates to:
  /// **'¡RUTA COMPLETADA!'**
  String get rideCompleted;

  /// Hint for ride name field
  ///
  /// In es, this message translates to:
  /// **'Nombre de la ruta (opcional)'**
  String get rideNameOptional;

  /// Hint for ride description field
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get rideDescOptional;

  /// Photos section title
  ///
  /// In es, this message translates to:
  /// **'Fotos'**
  String get photos;

  /// Add photos button
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// Uploading indicator text
  ///
  /// In es, this message translates to:
  /// **'Subiendo fotos...'**
  String get uploadingPhotos;

  /// Publish ride button (public)
  ///
  /// In es, this message translates to:
  /// **'Publicar'**
  String get publish;

  /// Save ride privately button
  ///
  /// In es, this message translates to:
  /// **'Guardar para mí'**
  String get saveForMe;

  /// Discard ride button
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get discard;

  /// Discard confirmation dialog title
  ///
  /// In es, this message translates to:
  /// **'¿Descartar ruta?'**
  String get confirmDiscardRide;

  /// Discard permanent warning
  ///
  /// In es, this message translates to:
  /// **'La ruta se eliminará permanentemente y no se podrá recuperar.'**
  String get discardWarning;

  /// GPS stream error
  ///
  /// In es, this message translates to:
  /// **'Error del GPS: {error}'**
  String gpsError(String error);

  /// Error when tracking fails to start
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar el seguimiento: {error}'**
  String trackingStartError(String error);

  /// Error when publishing ride fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo publicar la ruta: {error}'**
  String ridePublishError(String error);

  /// Error when saving private ride fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la ruta: {error}'**
  String rideSaveError(String error);

  /// Privacy zones screen title
  ///
  /// In es, this message translates to:
  /// **'Zonas de privacidad'**
  String get privacyZonesTitle;

  /// Snackbar when location permission denied
  ///
  /// In es, this message translates to:
  /// **'Se necesita acceso a la ubicación'**
  String get locationRequired;

  /// Snackbar when GPS fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener la ubicación'**
  String get locationFetchError;

  /// Default name for new privacy zone
  ///
  /// In es, this message translates to:
  /// **'Mi zona'**
  String get defaultZoneName;

  /// Dialog title for creating zone
  ///
  /// In es, this message translates to:
  /// **'Nueva zona de privacidad'**
  String get newZoneTitle;

  /// Zone name field label
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get zoneName;

  /// Zone radius field label
  ///
  /// In es, this message translates to:
  /// **'Radio (metros)'**
  String get radiusMeters;

  /// Meter abbreviation
  ///
  /// In es, this message translates to:
  /// **'m'**
  String get meterSuffix;

  /// Success snackbar after creating zone
  ///
  /// In es, this message translates to:
  /// **'Zona de privacidad creada'**
  String get zoneCreated;

  /// Error when zone creation fails
  ///
  /// In es, this message translates to:
  /// **'Error al crear la zona'**
  String get zoneCreateError;

  /// Empty state title for privacy zones
  ///
  /// In es, this message translates to:
  /// **'Sin zonas de privacidad'**
  String get noZones;

  /// Empty state description for privacy zones
  ///
  /// In es, this message translates to:
  /// **'Agrega zonas alrededor de tu casa, trabajo\no cualquier lugar sensible para ocultar\ntus rutas del mapa público.'**
  String get noZonesHint;

  /// Floating action button
  ///
  /// In es, this message translates to:
  /// **'Agregar zona'**
  String get addZone;

  /// Delete zone confirmation dialog title
  ///
  /// In es, this message translates to:
  /// **'Eliminar zona'**
  String get deleteZone;

  /// Delete zone confirmation — {name} is zone name
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"?\nLos segmentos de ruta en esta zona volverán a ser visibles en el mapa público.'**
  String confirmDeleteZone(String name);

  /// Success snackbar after deleting zone
  ///
  /// In es, this message translates to:
  /// **'Zona eliminada'**
  String get zoneDeleted;

  /// Error when zone deletion fails
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la zona'**
  String get zoneDeleteError;

  /// Empty state for debug log
  ///
  /// In es, this message translates to:
  /// **'No hay registros todavía.'**
  String get noLogs;

  /// Snackbar after copying log
  ///
  /// In es, this message translates to:
  /// **'Registro copiado al portapapeles'**
  String get logCopied;

  /// Export error
  ///
  /// In es, this message translates to:
  /// **'Error al exportar: {error}'**
  String logExportError(String error);

  /// Clear log dialog title
  ///
  /// In es, this message translates to:
  /// **'Limpiar registro'**
  String get clearLog;

  /// Clear log confirmation text
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar todo el historial de depuración?'**
  String get confirmClearLog;

  /// Text shown after log cleared
  ///
  /// In es, this message translates to:
  /// **'Registro limpiado.'**
  String get logCleared;

  /// Error when clearing log fails
  ///
  /// In es, this message translates to:
  /// **'Error al limpiar: {error}'**
  String logClearError(String error);

  /// Debug log screen title
  ///
  /// In es, this message translates to:
  /// **'Registro de depuración'**
  String get debugLogTitle;

  /// Export button tooltip
  ///
  /// In es, this message translates to:
  /// **'Exportar'**
  String get exportLog;

  /// Clear button tooltip
  ///
  /// In es, this message translates to:
  /// **'Limpiar'**
  String get clear;

  /// EULA screen title
  ///
  /// In es, this message translates to:
  /// **'Términos de Uso'**
  String get eulaTitle;

  /// Error when EULA fails to load
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar los términos de uso.'**
  String get eulaLoadError;

  /// Privacy policy screen title
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get privacyPolicyTitle;

  /// Error when privacy policy fails to load
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la política de privacidad.'**
  String get privacyPolicyLoadError;

  /// Feed screen header title
  ///
  /// In es, this message translates to:
  /// **'Hakuy'**
  String get feedTitle;

  /// Feed screen subtitle
  ///
  /// In es, this message translates to:
  /// **'Actividad de la comunidad'**
  String get feedSubtitle;

  /// Feed tab label
  ///
  /// In es, this message translates to:
  /// **'Feed'**
  String get tabFeed;

  /// Friends tab label
  ///
  /// In es, this message translates to:
  /// **'Amigos'**
  String get tabFriends;

  /// Groups tab label
  ///
  /// In es, this message translates to:
  /// **'Equipos'**
  String get tabGroups;

  /// Empty state for feed
  ///
  /// In es, this message translates to:
  /// **'Aún no hay actividad'**
  String get noActivity;

  /// Feed error state
  ///
  /// In es, this message translates to:
  /// **'Error: {error}'**
  String feedError(String error);

  /// Fallback display name
  ///
  /// In es, this message translates to:
  /// **'Anónimo'**
  String get anonymous;

  /// Time ago format — days
  ///
  /// In es, this message translates to:
  /// **'Hace {d} d'**
  String timeAgoDays(String d);

  /// Time ago format — hours
  ///
  /// In es, this message translates to:
  /// **'Hace {h} h'**
  String timeAgoHours(String h);

  /// Time ago format — minutes
  ///
  /// In es, this message translates to:
  /// **'Hace {m} m'**
  String timeAgoMinutes(String m);

  /// Time ago format — just now
  ///
  /// In es, this message translates to:
  /// **'Ahora'**
  String get timeAgoNow;

  /// Action tile — search users
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// Action tile — friend requests
  ///
  /// In es, this message translates to:
  /// **'Solicitudes'**
  String get requests;

  /// Action tile — blocked users
  ///
  /// In es, this message translates to:
  /// **'Bloqueados'**
  String get blocked;

  /// Empty state for friends list
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes amigos'**
  String get noFriends;

  /// Hint to find friends
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre de usuario y enviar solicitud'**
  String get noFriendsHint;

  /// Default user display name fallback
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get user;

  /// Remove friend action
  ///
  /// In es, this message translates to:
  /// **'Eliminar amigo'**
  String get removeFriend;

  /// Empty state for groups
  ///
  /// In es, this message translates to:
  /// **'Aún no perteneces a un equipo.'**
  String get noGroups;

  /// Hint to create/join group
  ///
  /// In es, this message translates to:
  /// **'Crea o únete a un equipo y juega en mancha.'**
  String get noGroupsHint;

  /// Create team button
  ///
  /// In es, this message translates to:
  /// **'Crear equipo'**
  String get createTeam;

  /// Group admin role label
  ///
  /// In es, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// Co-admin role label
  ///
  /// In es, this message translates to:
  /// **'Co-Admin'**
  String get roleCoAdmin;

  /// Member role label (English in current codebase)
  ///
  /// In es, this message translates to:
  /// **'Member'**
  String get roleMember;

  /// Search screen title
  ///
  /// In es, this message translates to:
  /// **'Buscar amigos'**
  String get searchFriends;

  /// Search field hint
  ///
  /// In es, this message translates to:
  /// **'Ingresa el nombre de usuario...'**
  String get searchHint;

  /// Empty search results
  ///
  /// In es, this message translates to:
  /// **'Ningún usuario encontrado'**
  String get noUsersFound;

  /// Send friend request button
  ///
  /// In es, this message translates to:
  /// **'Agregar'**
  String get addFriend;

  /// Pending friend request status
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get pendingStatus;

  /// Accepted friend status
  ///
  /// In es, this message translates to:
  /// **'Amigos'**
  String get friendsStatus;

  /// Blocked user status
  ///
  /// In es, this message translates to:
  /// **'Bloqueados'**
  String get blockedStatus;

  /// Invite screen title
  ///
  /// In es, this message translates to:
  /// **'Invitar miembros'**
  String get inviteMembers;

  /// Invite button with selected count
  ///
  /// In es, this message translates to:
  /// **'Invita ({count})'**
  String inviteButton(String count);

  /// Snackbar shown when all selected members were invited successfully
  ///
  /// In es, this message translates to:
  /// **'Se invitó a {count} miembros'**
  String inviteSuccess(String count);

  /// Snackbar shown when one or more invitations could not be sent
  ///
  /// In es, this message translates to:
  /// **'No se pudieron enviar {count} invitaciones'**
  String inviteFailure(String count);

  /// Requests screen title
  ///
  /// In es, this message translates to:
  /// **'Solicitudes'**
  String get requestsTitle;

  /// Received friend requests tab
  ///
  /// In es, this message translates to:
  /// **'Recibidas'**
  String get tabReceived;

  /// Sent friend requests tab
  ///
  /// In es, this message translates to:
  /// **'Enviadas'**
  String get tabSent;

  /// Group invitations tab
  ///
  /// In es, this message translates to:
  /// **'Invitaciones'**
  String get tabInvitations;

  /// Empty state for received requests
  ///
  /// In es, this message translates to:
  /// **'No tienes solicitudes pendientes'**
  String get noPendingRequests;

  /// Empty state for sent requests
  ///
  /// In es, this message translates to:
  /// **'No tienes solicitudes enviadas'**
  String get noSentRequests;

  /// Empty state for group invites
  ///
  /// In es, this message translates to:
  /// **'No tienes invitaciones'**
  String get noInvitations;

  /// Pending status label with ellipsis
  ///
  /// In es, this message translates to:
  /// **'Pendiente...'**
  String get pendingDot;

  /// Blocked users screen title
  ///
  /// In es, this message translates to:
  /// **'Usuarios bloqueados'**
  String get blockedUsersTitle;

  /// Empty state for blocked users
  ///
  /// In es, this message translates to:
  /// **'No hay usuarios bloqueados'**
  String get noBlockedUsers;

  /// Unblock user button
  ///
  /// In es, this message translates to:
  /// **'Desbloquear'**
  String get unblock;

  /// Label when users are already friends
  ///
  /// In es, this message translates to:
  /// **'Ya son amigos'**
  String get alreadyFriends;

  /// Block user action in menu
  ///
  /// In es, this message translates to:
  /// **'Bloquear'**
  String get blockUser;

  /// Send friend request on public profile
  ///
  /// In es, this message translates to:
  /// **'Agregar amigo'**
  String get addFriendLabel;

  /// User not found on public profile
  ///
  /// In es, this message translates to:
  /// **'Usuario no encontrado'**
  String get userNotFound;

  /// Leave team confirmation dialog title
  ///
  /// In es, this message translates to:
  /// **'¿Dejar equipo?'**
  String get confirmLeaveTeam;

  /// Leave team confirmation — {name} is team name
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro quieres dejar el equipo: {name}?'**
  String confirmLeaveTeamMsg(String name);

  /// Leave team action
  ///
  /// In es, this message translates to:
  /// **'Dejar equipo'**
  String get leaveTeam;

  /// Leave button
  ///
  /// In es, this message translates to:
  /// **'Dejar'**
  String get leave;

  /// Status for invited group members
  ///
  /// In es, this message translates to:
  /// **'Invitado'**
  String get invitedStatus;

  /// Kick member action
  ///
  /// In es, this message translates to:
  /// **'Botar'**
  String get kickMember;

  /// Demote co-admin to member
  ///
  /// In es, this message translates to:
  /// **'Convertir a miembro'**
  String get demoteToMember;

  /// Promote member to co-admin
  ///
  /// In es, this message translates to:
  /// **'Promover a co-admin'**
  String get promoteToCoAdmin;

  /// Transfer admin role action
  ///
  /// In es, this message translates to:
  /// **'Transferir admin'**
  String get transferAdmin;

  /// Team name field label
  ///
  /// In es, this message translates to:
  /// **'Nombre del equipo'**
  String get teamName;

  /// Leaderboard screen title
  ///
  /// In es, this message translates to:
  /// **'Rankings'**
  String get leaderboardTitle;

  /// Leaderboard speed category
  ///
  /// In es, this message translates to:
  /// **'Velocidad'**
  String get categorySpeed;

  /// Leaderboard distance category
  ///
  /// In es, this message translates to:
  /// **'Distancia'**
  String get categoryDistance;

  /// Leaderboard score category
  ///
  /// In es, this message translates to:
  /// **'Puntaje'**
  String get categoryScore;

  /// Empty leaderboard state
  ///
  /// In es, this message translates to:
  /// **'Aún no hay rankings este mes'**
  String get noRankings;

  /// Leaderboard error state
  ///
  /// In es, this message translates to:
  /// **'Error: {error}'**
  String leaderboardError(String error);

  /// Speed unit in leaderboard
  ///
  /// In es, this message translates to:
  /// **'km/h'**
  String get unitSpeed;

  /// Distance unit in leaderboard
  ///
  /// In es, this message translates to:
  /// **'km'**
  String get unitDistance;

  /// Score unit in leaderboard
  ///
  /// In es, this message translates to:
  /// **'pts'**
  String get unitScore;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Enero'**
  String get monthJanuary;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Febrero'**
  String get monthFebruary;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Marzo'**
  String get monthMarch;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Abril'**
  String get monthApril;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Mayo'**
  String get monthMay;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Junio'**
  String get monthJune;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Julio'**
  String get monthJuly;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Agosto'**
  String get monthAugust;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Septiembre'**
  String get monthSeptember;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Octubre'**
  String get monthOctober;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Noviembre'**
  String get monthNovember;

  /// Month name
  ///
  /// In es, this message translates to:
  /// **'Diciembre'**
  String get monthDecember;

  /// Dialog title for seed loading error
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get seedErrorTitle;

  /// Dialog content for seed error
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los shards. Error interno.'**
  String get seedErrorMessage;

  /// Acknowledge button
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get understood;

  /// Recovery dialog title — paused ride
  ///
  /// In es, this message translates to:
  /// **'Ruta pausada'**
  String get recoveryPaused;

  /// Recovery dialog title — in-progress ride
  ///
  /// In es, this message translates to:
  /// **'Ruta en progreso'**
  String get recoveryInProgress;

  /// Recovery dialog content — paused
  ///
  /// In es, this message translates to:
  /// **'Tienes una ruta pausada. ¿Quieres continuarla?'**
  String get recoveryPausedMsg;

  /// Recovery dialog content — not finished
  ///
  /// In es, this message translates to:
  /// **'Tienes una ruta que no se terminó. ¿Quieres continuarla?'**
  String get recoveryInProgressMsg;

  /// Continue button
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueAction;

  /// Dialog title — location denied
  ///
  /// In es, this message translates to:
  /// **'Acceso a ubicación requerido'**
  String get locationRequiredTitle;

  /// Dialog content — location denied
  ///
  /// In es, this message translates to:
  /// **'Para registrar rutas necesitamos acceso a tu ubicación. Ve a Configuración para habilitarlo.'**
  String get locationRequiredMsg;

  /// Open settings button
  ///
  /// In es, this message translates to:
  /// **'Ir a Configuración'**
  String get openSettings;

  /// Dialog title — background location
  ///
  /// In es, this message translates to:
  /// **'Ubicación en segundo plano'**
  String get backgroundLocationTitle;

  /// Dialog content — background location
  ///
  /// In es, this message translates to:
  /// **'Para registrar rutas cuando la app está en segundo plano, necesitamos acceso a ubicación siempre. Ve a Configuración para cambiarlo.'**
  String get backgroundLocationMsg;

  /// Beast mode badge indicator
  ///
  /// In es, this message translates to:
  /// **'⚡ BEAST'**
  String get beastBadge;

  /// Prisma rarity — gold
  ///
  /// In es, this message translates to:
  /// **'Oro'**
  String get prismaGold;

  /// Prisma rarity — silver
  ///
  /// In es, this message translates to:
  /// **'Plata'**
  String get prismaSilver;

  /// Prisma rarity — bronze
  ///
  /// In es, this message translates to:
  /// **'Bronce'**
  String get prismaBronze;

  /// Prisma status — on cooldown/collected
  ///
  /// In es, this message translates to:
  /// **'Ya recolectado'**
  String get prismaCollected;

  /// Prisma status — available
  ///
  /// In es, this message translates to:
  /// **'Disponible para recolectar'**
  String get prismaAvailable;

  /// Distance label in prisma sheet
  ///
  /// In es, this message translates to:
  /// **'Distancia:'**
  String get distanceLabel;

  /// Cooldown remaining label
  ///
  /// In es, this message translates to:
  /// **'Disponible en:'**
  String get availableIn;

  /// Ranked pit stop label
  ///
  /// In es, this message translates to:
  /// **'Pit Stop Competitivo'**
  String get pitStopCompetitive;

  /// Casual pit stop label
  ///
  /// In es, this message translates to:
  /// **'Pit Stop Casual'**
  String get pitStopCasual;

  /// Challenge description label in pit stop sheet
  ///
  /// In es, this message translates to:
  /// **'Desafío:'**
  String get challengeLabel;

  /// Pit stop radius — {radius} is dynamic integer
  ///
  /// In es, this message translates to:
  /// **'Radio: {radius} m'**
  String radiusLabel(String radius);

  /// Map screen HUD header
  ///
  /// In es, this message translates to:
  /// **'Hakuy'**
  String get mapHudTitle;

  /// Auto-generated ride title prefix — short ride (<5km)
  ///
  /// In es, this message translates to:
  /// **'Rutita'**
  String get rideTitleShort;

  /// Auto-generated ride title prefix — medium ride (5-20km)
  ///
  /// In es, this message translates to:
  /// **'Ruta'**
  String get rideTitleMedium;

  /// Auto-generated ride title prefix — long ride (>20km)
  ///
  /// In es, this message translates to:
  /// **'Rutaza'**
  String get rideTitleLong;

  /// Time phrase — midnight (00:00-00:59)
  ///
  /// In es, this message translates to:
  /// **'a la medianoche'**
  String get timeMidnight;

  /// Time phrase — early morning (01:00-05:59)
  ///
  /// In es, this message translates to:
  /// **'de madrugada'**
  String get timeEarlyMorning;

  /// Time phrase — morning (06:00-11:59)
  ///
  /// In es, this message translates to:
  /// **'en la mañana'**
  String get timeMorning;

  /// Time phrase — noon (12:00-13:59)
  ///
  /// In es, this message translates to:
  /// **'al mediodía'**
  String get timeNoon;

  /// Time phrase — afternoon (14:00-16:59)
  ///
  /// In es, this message translates to:
  /// **'en la tarde'**
  String get timeAfternoon;

  /// Time phrase — evening / sunset (17:00-18:59)
  ///
  /// In es, this message translates to:
  /// **'al atardecer'**
  String get timeEvening;

  /// Time phrase — night (19:00-23:59)
  ///
  /// In es, this message translates to:
  /// **'en la noche'**
  String get timeNight;

  /// Auto-generated ride title
  ///
  /// In es, this message translates to:
  /// **'{distancePrefix} {timePhrase} en {place}'**
  String autoRideTitle(String distancePrefix, String timePhrase, String place);

  /// Fallback place name when reverse geocoding fails
  ///
  /// In es, this message translates to:
  /// **'el mundo'**
  String get placeEarth;

  /// Forgot password link on login screen
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get forgotPassword;

  /// Forgot password screen title
  ///
  /// In es, this message translates to:
  /// **'Recuperar contraseña'**
  String get forgotPasswordTitle;

  /// Forgot password screen description
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu correo y te enviaremos un enlace para restablecer tu contraseña.'**
  String get forgotPasswordMessage;

  /// Send reset link button text
  ///
  /// In es, this message translates to:
  /// **'Enviar enlace'**
  String get sendResetLink;

  /// Snackbar after reset link email is sent
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un enlace de recuperación a tu correo.'**
  String get resetLinkSent;

  /// Reset password screen title
  ///
  /// In es, this message translates to:
  /// **'Nueva contraseña'**
  String get resetPasswordTitle;

  /// New password field label
  ///
  /// In es, this message translates to:
  /// **'Nueva contraseña'**
  String get newPasswordLabel;

  /// Confirm new password field label
  ///
  /// In es, this message translates to:
  /// **'Repite la nueva contraseña'**
  String get confirmNewPasswordLabel;

  /// Snackbar after password is successfully updated
  ///
  /// In es, this message translates to:
  /// **'Contraseña actualizada correctamente.'**
  String get passwordUpdated;

  /// Update password button text
  ///
  /// In es, this message translates to:
  /// **'Actualizar contraseña'**
  String get updatePassword;

  /// Success message after password reset
  ///
  /// In es, this message translates to:
  /// **'Tu contraseña ha sido actualizada.'**
  String get passwordResetSuccess;

  /// Route distance in save dialog — {distance} is the formatted number
  ///
  /// In es, this message translates to:
  /// **'Distancia: {distance} km'**
  String routeDistance(String distance);

  /// Estimated time to complete route — {time} is formatted duration
  ///
  /// In es, this message translates to:
  /// **'Tiempo estimado: {time}'**
  String estimatedTime(String time);

  /// Speed label in route save dialog
  ///
  /// In es, this message translates to:
  /// **'Velocidad'**
  String get speedLabel;

  /// Kilometers per hour unit
  ///
  /// In es, this message translates to:
  /// **'km/h'**
  String get unitKmh;

  /// Feed post text — ride completion
  ///
  /// In es, this message translates to:
  /// **'completó {distance} km de ruta'**
  String feedCompletedRoute(String distance);

  /// Feed post text — prisma discovery
  ///
  /// In es, this message translates to:
  /// **'encontró un Prisma {rarity}'**
  String feedFoundPrisma(String rarity);

  /// Group detail — number of members
  ///
  /// In es, this message translates to:
  /// **'{count} miembros'**
  String memberCount(String count);

  /// Loading text while ride is auto-saving
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get saving;

  /// Error shown when saving a ride fails
  ///
  /// In es, this message translates to:
  /// **'Error al guardar la ruta'**
  String get errorSavingRide;

  /// Snackbar when ride is published
  ///
  /// In es, this message translates to:
  /// **'Ruta publicada'**
  String get ridePublished;

  /// Snackbar when ride is saved privately
  ///
  /// In es, this message translates to:
  /// **'Ruta guardada como privada'**
  String get rideSavedPrivate;

  /// Error when debug log cannot be read
  ///
  /// In es, this message translates to:
  /// **'Error al leer el registro: {error}'**
  String errorReadingLog(String error);

  /// Fatal error shown when the server (Supabase) cannot be reached
  ///
  /// In es, this message translates to:
  /// **'Servidor no disponible.\nIntenta de nuevo más tarde.'**
  String get fatalErrorServerDown;

  /// Dialog title when mutual friend request is detected
  ///
  /// In es, this message translates to:
  /// **'¡Solicitud de amistad coincidida!'**
  String get friendRequestMutualTitle;

  /// Dialog message when mutual friend request auto-accepts — {name} is the other user's name
  ///
  /// In es, this message translates to:
  /// **'{name} ya te envió una solicitud. ¡Ahora son amigos!'**
  String friendRequestMutualMsg(String name);

  /// Snackbar when friend request is sent successfully
  ///
  /// In es, this message translates to:
  /// **'¡Solicitud de amistad enviada!'**
  String get friendRequestSent;

  /// Error message when friend request fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar la solicitud de amistad'**
  String get friendRequestError;

  /// Accept mutual friend request button
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get mutualRequestAccept;

  /// Banner shown when some data failed to load due to a server error
  ///
  /// In es, this message translates to:
  /// **'Algunos datos no se cargaron por un error del servidor.'**
  String get dataNotLoaded;

  /// Banner shown when some friend requests failed to load due to a server error
  ///
  /// In es, this message translates to:
  /// **'Algunas solicitudes de amistad no se cargaron por un error del servidor.'**
  String get friendRequestsNotLoaded;

  /// Title of the AlleyCat GPS scavenger-hunt minigame
  ///
  /// In es, this message translates to:
  /// **'AlleyCat'**
  String get alleycatTitle;

  /// Short explanation of the AlleyCat game
  ///
  /// In es, this message translates to:
  /// **'Carrera de sellos GPS: visita todas las estaciones y vuelve al inicio. ¡El más rápido gana!'**
  String get alleycatTagline;

  /// Error shown when the event list fails to load
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los eventos AlleyCat.'**
  String get alleycatLoadError;

  /// Empty state when there are no AlleyCat events
  ///
  /// In es, this message translates to:
  /// **'Aún no hay eventos AlleyCat. ¡Vuelve pronto!'**
  String get alleycatNoEvents;

  /// Chip for an open AlleyCat event
  ///
  /// In es, this message translates to:
  /// **'En vivo'**
  String get alleycatLive;

  /// Chip for a finished AlleyCat event
  ///
  /// In es, this message translates to:
  /// **'Finalizado'**
  String get alleycatFinished;

  /// Chip for a non-open (draft/cancelled) AlleyCat event
  ///
  /// In es, this message translates to:
  /// **'No abierto'**
  String get alleycatNotOpen;

  /// All-caps status shown in place of the CTA once an AlleyCat run is finished
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get alleycatCompleted;

  /// Event card subtitle showing the number of checkpoints
  ///
  /// In es, this message translates to:
  /// **'{count} estaciones'**
  String alleycatStations(int count);

  /// Badge on an event card while the user has an active run
  ///
  /// In es, this message translates to:
  /// **'Mi carrera en curso'**
  String get alleycatMyRunActive;

  /// Badge on an event card showing the user's best finished time
  ///
  /// In es, this message translates to:
  /// **'Mi mejor tiempo: {time}'**
  String alleycatMyRunFinished(String time);

  /// Button to leave the event detail screen
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get alleycatGoHome;

  /// Section header listing the event checkpoints
  ///
  /// In es, this message translates to:
  /// **'Manifiesto del rally'**
  String get alleycatManifest;

  /// Section header of the event leaderboard
  ///
  /// In es, this message translates to:
  /// **'Clasificación'**
  String get alleycatRankTitle;

  /// Primary button to join and start an AlleyCat run
  ///
  /// In es, this message translates to:
  /// **'Registrarme (estoy en la salida)'**
  String get alleycatJoin;

  /// First line of the collapsed-bar join button
  ///
  /// In es, this message translates to:
  /// **'Registrarme'**
  String get alleycatJoinPrimary;

  /// Second line of the collapsed-bar join button
  ///
  /// In es, this message translates to:
  /// **'(estoy en la salida)'**
  String get alleycatJoinSecondary;

  /// Hint below the join button
  ///
  /// In es, this message translates to:
  /// **'Debes estar físicamente en la estación de salida para comenzar.'**
  String get alleycatJoinHint;

  /// Button to resume an active AlleyCat run
  ///
  /// In es, this message translates to:
  /// **'Continuar mi carrera'**
  String get alleycatContinue;

  /// Warning when joining away from the start checkpoint
  ///
  /// In es, this message translates to:
  /// **'Estás a {meters} km de la salida. Acércate a la zona de salida.'**
  String alleycatNotNearStart(String meters);

  /// Error when the start RPC fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo registrar la salida: {error}'**
  String alleycatStartFailed(String error);

  /// Message when location permission is denied
  ///
  /// In es, this message translates to:
  /// **'Se necesita acceso a tu ubicación para participar en el rally.'**
  String get alleycatLocationDenied;

  /// Short label before the visited/total counter on the run screen
  ///
  /// In es, this message translates to:
  /// **'Sellos:'**
  String get alleycatStationsShort;

  /// Hint when all checkpoints are visited and the user must return to start
  ///
  /// In es, this message translates to:
  /// **'¡Ya sellaste todo! Vuelve al inicio para terminar.'**
  String get alleycatBackToStart;

  /// Message when the finish attempt happens with remaining stations
  ///
  /// In es, this message translates to:
  /// **'Te faltan estaciones por sellar.'**
  String get alleycatRemainingStations;

  /// Persistent hint at the bottom of the run screen
  ///
  /// In es, this message translates to:
  /// **'El reloj corre. Vuelve al punto de salida al terminar.'**
  String get alleycatBackToStartHint;

  /// Snack shown after the rally ride is saved
  ///
  /// In es, this message translates to:
  /// **'Recorrido guardado. ¡Buen rally!'**
  String get alleycatRideSavedNote;

  /// Snack shown right after registering at the start; the run happens on the event map
  ///
  /// In es, this message translates to:
  /// **'¡Rally iniciado! Sigue el mapa y sella todas las estaciones.'**
  String get alleycatRunStarted;

  /// Snack shown when resuming an active rally run
  ///
  /// In es, this message translates to:
  /// **'Retomando tu rally. El reloj sigue corriendo.'**
  String get alleycatRunResumed;

  /// Shown (PROD builds) when the anti-cheat gate blocks AlleyCat because mock location / emulator / root was detected
  ///
  /// In es, this message translates to:
  /// **'Rally no disponible: se detectó ubicación simulada o un dispositivo no confiable. Desactiva el GPS falso para participar.'**
  String get alleycatMockBlocked;

  /// Celebration message when the run finishes
  ///
  /// In es, this message translates to:
  /// **'¡Rally terminado!'**
  String get alleycatResultTitle;

  /// Confirmation when a checkpoint stamp verifies
  ///
  /// In es, this message translates to:
  /// **'Sello: {name}'**
  String alleycatStampDone(String name);

  /// Message when a stamp is rejected for being too soon
  ///
  /// In es, this message translates to:
  /// **'Muy rápido entre sellos. Sigue y reintenta.'**
  String get alleycatStampTooSoon;

  /// Message when a stamp is rejected by the speed sanity check
  ///
  /// In es, this message translates to:
  /// **'Movimiento no plausible detectado.'**
  String get alleycatStampTooFast;

  /// Message when a stamp attempt is outside the checkpoint radius
  ///
  /// In es, this message translates to:
  /// **'Sigue acercándote a la estación.'**
  String get alleycatStampOutside;

  /// Message when GPS accuracy is too low to stamp
  ///
  /// In es, this message translates to:
  /// **'Señal GPS imprecisa. Acércate más.'**
  String get alleycatStampAccuracy;

  /// Generic message when a stamp RPC fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo verificar el sello. Reintentando…'**
  String get alleycatStampError;

  /// Leaderboard summary line
  ///
  /// In es, this message translates to:
  /// **'{participants} participantes · {finished} finalistas'**
  String alleycatStats(int participants, int finished);

  /// Empty leaderboard message
  ///
  /// In es, this message translates to:
  /// **'Aún no hay finalistas en este rally.'**
  String get alleycatNoFinishers;

  /// Label shown next to the start/finish checkpoint
  ///
  /// In es, this message translates to:
  /// **'Inicio / Meta'**
  String get alleycatInicioMeta;

  /// Label for the start checkpoint of a point-to-point route
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get alleycatInicio;

  /// Label for the finish checkpoint of a point-to-point route
  ///
  /// In es, this message translates to:
  /// **'Meta'**
  String get alleycatMeta;

  /// Stamp text shown on the visited START station card (it has no previous location to split against)
  ///
  /// In es, this message translates to:
  /// **'PARTIDA'**
  String get alleycatPartida;

  /// Title of the event map bottom panel listing the checkpoints
  ///
  /// In es, this message translates to:
  /// **'Estaciones del rally'**
  String get alleycatStationsListTitle;

  /// Shown when registering cannot get a GPS fix (edge case)
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener tu posición. Verifica tu GPS e inténtalo de nuevo.'**
  String get alleycatLocationUnavailable;

  /// Shown when the rider tries to leave an active run while the event is live
  ///
  /// In es, this message translates to:
  /// **'No puedes salir a mitad del rally: termina el recorrido o espera a que cierre el evento.'**
  String get alleycatCannotLeave;

  /// Message when the event window closes while a run is active
  ///
  /// In es, this message translates to:
  /// **'El rally ha terminado. Tu recorrido ya no cuenta para la clasificación, pero puedes guardarlo.'**
  String get alleycatEventEnded;

  /// Button that saves the recorded ride and leaves a closed event run
  ///
  /// In es, this message translates to:
  /// **'Guardar recorrido y salir'**
  String get alleycatSaveAndExit;

  /// Title of the abandon safety guard shown before leaving an active run
  ///
  /// In es, this message translates to:
  /// **'¡AVISO!'**
  String get alleycatAbandonTitle;

  /// Body of the abandon safety guard shown before leaving an active run
  ///
  /// In es, this message translates to:
  /// **'Esto cuenta como abandonar el AlleyCat. Ve a tu ritmo, tranquilo.'**
  String get alleycatAbandonMessage;

  /// Confirm action of the abandon guard; quitting abandons the active run
  ///
  /// In es, this message translates to:
  /// **'¿Continuar igual?'**
  String get alleycatAbandonConfirm;

  /// Cancel action of the abandon guard; keeps the rider in the active run
  ///
  /// In es, this message translates to:
  /// **'Quedarme'**
  String get alleycatAbandonStay;

  /// Red, background-less carousel action that abandons an active run
  ///
  /// In es, this message translates to:
  /// **'ABANDONAR'**
  String get alleycatAbandonButton;

  /// Red carousel status shown once the rider has abandoned the rally
  ///
  /// In es, this message translates to:
  /// **'ABANDONASTE'**
  String get alleycatAbandoned;

  /// Shown when the abandon RPC fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo abandonar la carrera. Inténtalo de nuevo.'**
  String get alleycatAbandonFailed;

  /// Finish celebration title shown when the rider completes the rally
  ///
  /// In es, this message translates to:
  /// **'¡Felicidades por terminar!'**
  String get alleycatFinishedTitle;

  /// Finish celebration body shown when the rider completes the rally
  ///
  /// In es, this message translates to:
  /// **'Gracias por participar.'**
  String get alleycatFinishedMessage;

  /// Title of the participation conditions shown on Registrarme
  ///
  /// In es, this message translates to:
  /// **'Condiciones de participación'**
  String get alleycatJoinConditionsTitle;

  /// Participation conditions: public ride, abandoned ride is deleted, visits kept
  ///
  /// In es, this message translates to:
  /// **'Tu recorrido será público por defecto. Si abandonas a mitad de carrera, el recorrido se elimina y quedarás marcado como ABANDON. Las estaciones que ya visitaste se conservan. Las ubicaciones de los puntos de control se validan en el servidor para evitar trampas; por eso la participación no está cifrada de extremo a extremo.'**
  String get alleycatJoinConditionsMessage;

  /// Accept action of the participation conditions dialog
  ///
  /// In es, this message translates to:
  /// **'Registrarme'**
  String get alleycatJoinConditionsConfirm;

  /// Title of the tracking-screen finish warning while a rally is active
  ///
  /// In es, this message translates to:
  /// **'Estás en un AlleyCat'**
  String get alleycatFinishRouteTitle;

  /// Body of the tracking-screen finish warning while a rally is active
  ///
  /// In es, this message translates to:
  /// **'Finalizar la ruta aquí abandona la carrera: el recorrido se elimina y quedarás como ABANDON. Las estaciones visitadas se conservan.'**
  String get alleycatFinishRouteMessage;

  /// Title shown when opening AlleyCat while a plain tracking ride is recording
  ///
  /// In es, this message translates to:
  /// **'Ruta en curso'**
  String get alleycatRideActiveTitle;

  /// Body shown when opening AlleyCat while a plain tracking ride is recording
  ///
  /// In es, this message translates to:
  /// **'Tienes una ruta en curso. Finalízala, descártala o cancélala antes de entrar a un AlleyCat.'**
  String get alleycatRideActiveMessage;

  /// Admin console status for a player who abandoned the rally
  ///
  /// In es, this message translates to:
  /// **'ABANDON'**
  String get alleycatAdminStatusAbandoned;

  /// Title of the AlleyCat admin console
  ///
  /// In es, this message translates to:
  /// **'AlleyCat · Admin'**
  String get alleycatAdminTitle;

  /// Button to create a new AlleyCat event
  ///
  /// In es, this message translates to:
  /// **'Crear evento'**
  String get alleycatAdminCreateEvent;

  /// Admin event list load failure
  ///
  /// In es, this message translates to:
  /// **'Error al cargar los eventos.\n{error}'**
  String alleycatAdminEventsLoadError(String error);

  /// Empty admin event list
  ///
  /// In es, this message translates to:
  /// **'Aún no hay eventos.'**
  String get alleycatAdminNoEvents;

  /// Chip on an event card when QR is enabled
  ///
  /// In es, this message translates to:
  /// **'QR activo'**
  String get alleycatAdminQrActive;

  /// Admin event status chip: live
  ///
  /// In es, this message translates to:
  /// **'EN VIVO'**
  String get alleycatAdminStatusLive;

  /// Admin event status chip: finished
  ///
  /// In es, this message translates to:
  /// **'Finalizado'**
  String get alleycatAdminStatusFinished;

  /// Admin event status chip: cancelled
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get alleycatAdminStatusCancelled;

  /// Admin event status chip: draft
  ///
  /// In es, this message translates to:
  /// **'Borrador'**
  String get alleycatAdminStatusDraft;

  /// Validation: event/checkpoint name is required
  ///
  /// In es, this message translates to:
  /// **'El nombre es obligatorio.'**
  String get alleycatAdminNameRequired;

  /// Validation: name length
  ///
  /// In es, this message translates to:
  /// **'El nombre supera los 80 caracteres.'**
  String get alleycatAdminNameTooLong;

  /// Validation: description length
  ///
  /// In es, this message translates to:
  /// **'La descripción supera los 250 caracteres.'**
  String get alleycatAdminDescriptionTooLong;

  /// Validation: event window missing
  ///
  /// In es, this message translates to:
  /// **'Define la fecha de inicio y fin.'**
  String get alleycatAdminDatesRequired;

  /// Validation: event window ordering
  ///
  /// In es, this message translates to:
  /// **'El fin debe ser después del inicio.'**
  String get alleycatAdminEndAfterStart;

  /// Snack when creating an event fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear el evento. Revisa los datos.'**
  String get alleycatAdminCreateFailed;

  /// Snack when saving an event fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el evento.'**
  String get alleycatAdminSaveFailed;

  /// Dialog title before publishing an event
  ///
  /// In es, this message translates to:
  /// **'Publicar evento'**
  String get alleycatAdminPublishTitle;

  /// Dialog message before publishing an event
  ///
  /// In es, this message translates to:
  /// **'El evento pasará a estado EN VIVO. El QR quedará bloqueado.'**
  String get alleycatAdminPublishMessage;

  /// Confirm/action label to publish an event
  ///
  /// In es, this message translates to:
  /// **'Publicar'**
  String get alleycatAdminPublish;

  /// Dialog title before deleting a checkpoint
  ///
  /// In es, this message translates to:
  /// **'Eliminar estación'**
  String get alleycatAdminDeleteCheckpointTitle;

  /// Dialog message before deleting a checkpoint
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"? Esta acción no se puede deshacer.'**
  String alleycatAdminDeleteCheckpointMessage(String name);

  /// Snack when deleting a checkpoint fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar la estación.'**
  String get alleycatAdminDeleteCheckpointFailed;

  /// Dialog title before removing a staff member
  ///
  /// In es, this message translates to:
  /// **'Quitar staff'**
  String get alleycatAdminRemoveStaffTitle;

  /// Dialog message before removing a staff member
  ///
  /// In es, this message translates to:
  /// **'¿Quitar a {name} del evento?'**
  String alleycatAdminRemoveStaffMessage(String name);

  /// Confirm/action label to remove a staff member
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get alleycatAdminRemove;

  /// Snack when removing a staff member fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo quitar al staff.'**
  String get alleycatAdminRemoveStaffFailed;

  /// Shared event fetch failure message
  ///
  /// In es, this message translates to:
  /// **'Error al cargar el evento.\n{error}'**
  String alleycatEventLoadError(String error);

  /// Shown when an event id resolves to nothing
  ///
  /// In es, this message translates to:
  /// **'Evento no encontrado.'**
  String get alleycatEventNotFound;

  /// Semantic label for the participant map camera recenter control
  ///
  /// In es, this message translates to:
  /// **'Centrar en mi ubicación'**
  String get alleycatCameraRecenter;

  /// Event editor title in create mode
  ///
  /// In es, this message translates to:
  /// **'Nuevo evento'**
  String get alleycatAdminNewEvent;

  /// Event editor title in edit mode
  ///
  /// In es, this message translates to:
  /// **'Editar evento'**
  String get alleycatAdminEditEvent;

  /// Title/action label for scanning QR codes
  ///
  /// In es, this message translates to:
  /// **'Escanear'**
  String get alleycatScanTitle;

  /// Event/checkpoint name field label
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get alleycatAdminNameLabel;

  /// Event/checkpoint description field label
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get alleycatAdminDescriptionLabel;

  /// Event start field label
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get alleycatAdminStartLabel;

  /// Event end field label
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get alleycatAdminEndLabel;

  /// QR switch subtitle while editable
  ///
  /// In es, this message translates to:
  /// **'Los corredores necesitan un escaneo de staff.'**
  String get alleycatAdminQrStaffScanHint;

  /// QR switch subtitle when locked
  ///
  /// In es, this message translates to:
  /// **'Bloqueado: el evento ya no es borrador.'**
  String get alleycatAdminQrLockedHint;

  /// Note explaining when the QR switch can be changed
  ///
  /// In es, this message translates to:
  /// **'El QR se define al crear el evento o mientras está en borrador.'**
  String get alleycatAdminQrLockedNote;

  /// Label for the event route-type selector
  ///
  /// In es, this message translates to:
  /// **'Tipo de ruta'**
  String get alleycatAdminRouteType;

  /// Route type option: loop (start is the finish)
  ///
  /// In es, this message translates to:
  /// **'Circuito'**
  String get alleycatAdminRouteLoop;

  /// Route type option: point-to-point (start and finish differ)
  ///
  /// In es, this message translates to:
  /// **'Punto a punto'**
  String get alleycatAdminRoutePointToPoint;

  /// Route type subtitle while editable
  ///
  /// In es, this message translates to:
  /// **'Circuito: la meta es la salida. Punto a punto: la meta es una estación distinta.'**
  String get alleycatAdminRouteHint;

  /// Route type subtitle when locked
  ///
  /// In es, this message translates to:
  /// **'Bloqueado: el evento ya no es un borrador.'**
  String get alleycatAdminRouteLockedHint;

  /// Save button in event edit mode
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get alleycatAdminSaveChanges;

  /// Hint shown while creating an event
  ///
  /// In es, this message translates to:
  /// **'Guarda el evento para poder agregar estaciones y staff.'**
  String get alleycatAdminSaveEventHint;

  /// Section header for the checkpoint list
  ///
  /// In es, this message translates to:
  /// **'Estaciones'**
  String get alleycatAdminStationsSection;

  /// Checkpoint list load failure
  ///
  /// In es, this message translates to:
  /// **'Error al cargar estaciones.\n{error}'**
  String alleycatCheckpointsLoadError(String error);

  /// Empty checkpoint list
  ///
  /// In es, this message translates to:
  /// **'Sin estaciones todavía.'**
  String get alleycatAdminNoStations;

  /// Section header for the staff list
  ///
  /// In es, this message translates to:
  /// **'Staff'**
  String get alleycatAdminStaffSection;

  /// Staff list load failure
  ///
  /// In es, this message translates to:
  /// **'Error al cargar staff: {error}'**
  String alleycatAdminStaffLoadError(String error);

  /// Empty staff list
  ///
  /// In es, this message translates to:
  /// **'Sin staff asignado.'**
  String get alleycatAdminNoStaff;

  /// Add button tooltip
  ///
  /// In es, this message translates to:
  /// **'Agregar'**
  String get alleycatAdminAdd;

  /// Shown when an event date is not set
  ///
  /// In es, this message translates to:
  /// **'Sin definir'**
  String get alleycatAdminNoDate;

  /// Checkpoint summary line in the admin editor
  ///
  /// In es, this message translates to:
  /// **'Radio {radius} m · orden {order} · {qr}'**
  String alleycatAdminCheckpointMeta(int radius, int order, String qr);

  /// Inline QR label: inherits the event switch
  ///
  /// In es, this message translates to:
  /// **'QR hereda'**
  String get alleycatQrInheritInline;

  /// Inline QR label: requires a staff scan
  ///
  /// In es, this message translates to:
  /// **'requiere QR'**
  String get alleycatQrRequireInline;

  /// Inline QR label: QR disabled
  ///
  /// In es, this message translates to:
  /// **'sin QR'**
  String get alleycatQrDisableInline;

  /// Staff scope option: all checkpoints
  ///
  /// In es, this message translates to:
  /// **'Toda la prueba'**
  String get alleycatAdminScopeAll;

  /// Staff scope option: a single checkpoint
  ///
  /// In es, this message translates to:
  /// **'Estación'**
  String get alleycatAdminScopeStation;

  /// Staff row showing the assigned checkpoint name
  ///
  /// In es, this message translates to:
  /// **'Estación: {name}'**
  String alleycatAdminScopeStationNamed(String name);

  /// Snack after publishing an event
  ///
  /// In es, this message translates to:
  /// **'Evento publicado.'**
  String get alleycatAdminEventPublished;

  /// Snack when publishing fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo publicar el evento.'**
  String get alleycatAdminPublishFailed;

  /// Checkpoint editor title in edit mode
  ///
  /// In es, this message translates to:
  /// **'Editar estación'**
  String get alleycatAdminEditStation;

  /// Checkpoint editor title in create mode
  ///
  /// In es, this message translates to:
  /// **'Nueva estación'**
  String get alleycatAdminNewStation;

  /// Validation: checkpoint location required
  ///
  /// In es, this message translates to:
  /// **'Elige una ubicación para la estación.'**
  String get alleycatAdminStationLocationRequired;

  /// Validation: checkpoint sort order
  ///
  /// In es, this message translates to:
  /// **'El orden debe ser un número.'**
  String get alleycatAdminStationOrderInvalid;

  /// Snack when saving a checkpoint fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la estación. Revisa los datos.'**
  String get alleycatAdminStationSaveFailed;

  /// Checkpoint radius label
  ///
  /// In es, this message translates to:
  /// **'Radio: {meters} m'**
  String alleycatAdminRadiusLabel(int meters);

  /// Checkpoint sort-order field label
  ///
  /// In es, this message translates to:
  /// **'Orden'**
  String get alleycatAdminOrderLabel;

  /// Switch marking a checkpoint as start/finish
  ///
  /// In es, this message translates to:
  /// **'Es la salida / meta'**
  String get alleycatAdminIsStart;

  /// Switch marking a checkpoint as the finish (point-to-point)
  ///
  /// In es, this message translates to:
  /// **'Es la meta'**
  String get alleycatAdminIsFinish;

  /// Section label for the checkpoint QR override
  ///
  /// In es, this message translates to:
  /// **'QR en esta estación'**
  String get alleycatAdminQrOnStation;

  /// Save button in the checkpoint editor
  ///
  /// In es, this message translates to:
  /// **'Guardar estación'**
  String get alleycatAdminSaveStation;

  /// Shown when a checkpoint has no location yet
  ///
  /// In es, this message translates to:
  /// **'Sin ubicación'**
  String get alleycatAdminNoLocation;

  /// Checkpoint QR segmented option: inherit
  ///
  /// In es, this message translates to:
  /// **'Hereda'**
  String get alleycatQrInheritShort;

  /// Checkpoint QR label: required
  ///
  /// In es, this message translates to:
  /// **'Requiere QR'**
  String get alleycatQrRequired;

  /// Checkpoint QR label: disabled
  ///
  /// In es, this message translates to:
  /// **'Sin QR'**
  String get alleycatQrDisabled;

  /// Checkpoint picker QR label: inherited from the event
  ///
  /// In es, this message translates to:
  /// **'QR heredado'**
  String get alleycatQrInherited;

  /// Location picker sheet title
  ///
  /// In es, this message translates to:
  /// **'Elegir ubicación'**
  String get alleycatAdminPickLocation;

  /// Location picker mode: pasted link
  ///
  /// In es, this message translates to:
  /// **'Enlace'**
  String get alleycatAdminLinkTab;

  /// Location picker mode: raw coordinates
  ///
  /// In es, this message translates to:
  /// **'lat,lng'**
  String get alleycatAdminCoordsTab;

  /// Location picker mode: map crosshair
  ///
  /// In es, this message translates to:
  /// **'Mapa'**
  String get alleycatAdminMapTab;

  /// Location picker link-mode instructions
  ///
  /// In es, this message translates to:
  /// **'Pega un enlace de Google Maps o unas coordenadas.'**
  String get alleycatAdminLinkHint;

  /// Location picker coordinates-mode instructions
  ///
  /// In es, this message translates to:
  /// **'Escribe las coordenadas separadas por coma.'**
  String get alleycatAdminCoordsHint;

  /// Validation: empty location input
  ///
  /// In es, this message translates to:
  /// **'Pega un enlace o unas coordenadas.'**
  String get alleycatAdminPastePrompt;

  /// Validation: location input could not be parsed
  ///
  /// In es, this message translates to:
  /// **'No se pudieron leer las coordenadas.'**
  String get alleycatAdminResolveFailed;

  /// Location picker permission denial
  ///
  /// In es, this message translates to:
  /// **'Permiso de ubicación denegado.'**
  String get alleycatAdminLocationDenied;

  /// Location picker GPS failure
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener tu ubicación.'**
  String get alleycatAdminLocationUnavailable;

  /// Resolved coordinates preview
  ///
  /// In es, this message translates to:
  /// **'Coordenadas: {coords}'**
  String alleycatAdminCoordinates(String coords);

  /// Location picker resolve button
  ///
  /// In es, this message translates to:
  /// **'Resolver'**
  String get alleycatAdminResolve;

  /// Location picker use button
  ///
  /// In es, this message translates to:
  /// **'Usar'**
  String get alleycatAdminUse;

  /// Location picker map-mode instructions
  ///
  /// In es, this message translates to:
  /// **'Centra el mapa bajo la cruz y confirma.'**
  String get alleycatAdminMapHint;

  /// Confirm the map crosshair location
  ///
  /// In es, this message translates to:
  /// **'Usar esta ubicación'**
  String get alleycatAdminUseThisLocation;

  /// Snack when staff assignment fails
  ///
  /// In es, this message translates to:
  /// **'No se pudo asignar al staff.'**
  String get alleycatAdminAssignStaffFailed;

  /// Staff scope dialog title
  ///
  /// In es, this message translates to:
  /// **'Alcance para {username}'**
  String alleycatAdminScopeDialogTitle(String username);

  /// Staff scope dialog option: a single checkpoint
  ///
  /// In es, this message translates to:
  /// **'Una estación'**
  String get alleycatAdminScopeOneStation;

  /// Assign staff confirm button
  ///
  /// In es, this message translates to:
  /// **'Asignar'**
  String get alleycatAdminAssign;

  /// Staff picker title
  ///
  /// In es, this message translates to:
  /// **'Agregar staff'**
  String get alleycatAdminAddStaff;

  /// Staff picker search field hint
  ///
  /// In es, this message translates to:
  /// **'Buscar por usuario…'**
  String get alleycatAdminSearchUserHint;

  /// Staff picker empty state
  ///
  /// In es, this message translates to:
  /// **'Busca un usuario para asignarlo al evento.'**
  String get alleycatAdminSearchUserPrompt;

  /// Camera permission rationale
  ///
  /// In es, this message translates to:
  /// **'Necesitamos acceso a la cámara para escanear el código QR del corredor.'**
  String get alleycatScanCameraRationale;

  /// Camera permission settings dialog title
  ///
  /// In es, this message translates to:
  /// **'Permiso de cámara'**
  String get alleycatScanCameraSettingsTitle;

  /// Camera permission settings dialog body
  ///
  /// In es, this message translates to:
  /// **'La cámara está bloqueada. Ábrela en Ajustes para escanear códigos QR.'**
  String get alleycatScanCameraSettingsBody;

  /// Camera permission settings dialog action
  ///
  /// In es, this message translates to:
  /// **'Abrir Ajustes'**
  String get alleycatScanCameraSettingsAction;

  /// Scanner GPS fix failure
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener tu ubicación. Intenta de nuevo.'**
  String get alleycatScanLocationError;

  /// Scanner transport failure / error result
  ///
  /// In es, this message translates to:
  /// **'Error de conexión. Intenta de nuevo.'**
  String get alleycatScanNetworkError;

  /// Scanner camera unavailable panel
  ///
  /// In es, this message translates to:
  /// **'Cámara no disponible'**
  String get alleycatScanCameraUnavailable;

  /// Scanner camera denied panel
  ///
  /// In es, this message translates to:
  /// **'Permiso de cámara denegado'**
  String get alleycatScanCameraDenied;

  /// Scanner torch on tooltip
  ///
  /// In es, this message translates to:
  /// **'Encender linterna'**
  String get alleycatScanTorchOn;

  /// Scanner torch off tooltip
  ///
  /// In es, this message translates to:
  /// **'Apagar linterna'**
  String get alleycatScanTorchOff;

  /// Scanner overlay title when no checkpoint name is provided
  ///
  /// In es, this message translates to:
  /// **'Escanea el código QR'**
  String get alleycatScanPrompt;

  /// Scanner overlay hint
  ///
  /// In es, this message translates to:
  /// **'Apunta al código QR de la llegada del corredor.'**
  String get alleycatScanHint;

  /// Scanner processing banner
  ///
  /// In es, this message translates to:
  /// **'Procesando…'**
  String get alleycatScanProcessing;

  /// Confirmation shown after a staff scan / on the participant QR
  ///
  /// In es, this message translates to:
  /// **'Check-in confirmado'**
  String get alleycatCheckInConfirmed;

  /// Scan result: checkpoint was already confirmed
  ///
  /// In es, this message translates to:
  /// **'Ya estaba confirmado'**
  String get alleycatScanAlreadyConfirmed;

  /// Scan result: rider has not arrived
  ///
  /// In es, this message translates to:
  /// **'El corredor no ha llegado a esta estación'**
  String get alleycatScanNotArrived;

  /// Scan result: invalid QR code
  ///
  /// In es, this message translates to:
  /// **'Código inválido'**
  String get alleycatScanInvalidCode;

  /// Scan result: caller is not staff
  ///
  /// In es, this message translates to:
  /// **'No eres staff de este evento'**
  String get alleycatScanNotStaff;

  /// Scan result: staff tried to confirm their own run
  ///
  /// In es, this message translates to:
  /// **'No puedes escanear tu propio QR'**
  String get alleycatScanOwnRun;

  /// Scan result / QR state: event window closed
  ///
  /// In es, this message translates to:
  /// **'El evento está cerrado'**
  String get alleycatScanEventClosed;

  /// Scan result: code outside the ±1 window
  ///
  /// In es, this message translates to:
  /// **'El código está fuera de ventana'**
  String get alleycatScanNotInWindow;

  /// Staff scanner entry when the caller has no staff scope
  ///
  /// In es, this message translates to:
  /// **'No eres staff de este evento.'**
  String get alleycatStaffNotStaff;

  /// Staff entry for a non-QR event
  ///
  /// In es, this message translates to:
  /// **'Este evento no usa QR'**
  String get alleycatStaffQrDisabledTitle;

  /// Staff entry for a non-QR event (body)
  ///
  /// In es, this message translates to:
  /// **'Las estaciones se confirman por GPS, no hace falta escanear.'**
  String get alleycatStaffQrDisabledBody;

  /// Checkpoint picker empty state
  ///
  /// In es, this message translates to:
  /// **'No hay estaciones para escanear.'**
  String get alleycatScanNoCheckpoints;

  /// Checkpoint summary line in the staff picker
  ///
  /// In es, this message translates to:
  /// **'Radio {radius} m · {qr}'**
  String alleycatCheckpointMeta(int radius, String qr);

  /// QR sheet: participant has not arrived yet
  ///
  /// In es, this message translates to:
  /// **'Debes llegar primero'**
  String get alleycatQrMustArrive;

  /// QR sheet: approach the checkpoint
  ///
  /// In es, this message translates to:
  /// **'Acércate a {checkpoint} para generar tu código de check-in.'**
  String alleycatQrApproach(String checkpoint);

  /// QR sheet: event closed caption
  ///
  /// In es, this message translates to:
  /// **'Ya no se pueden confirmar estaciones.'**
  String get alleycatQrEventClosedCaption;

  /// QR sheet: QR disabled for this checkpoint
  ///
  /// In es, this message translates to:
  /// **'Check-in QR desactivado'**
  String get alleycatQrDisabledTitle;

  /// QR sheet: QR disabled caption
  ///
  /// In es, this message translates to:
  /// **'Esta estación no requiere escaneo QR.'**
  String get alleycatQrDisabledCaption;

  /// QR sheet: instructions while the rotating code is shown
  ///
  /// In es, this message translates to:
  /// **'Muestra este código al staff para confirmar tu llegada.'**
  String get alleycatQrShowStaff;

  /// Label under the pulsating check-in QR glyph
  ///
  /// In es, this message translates to:
  /// **'Check-in'**
  String get alleycatQrCheckIn;

  /// Label under the pulsating start-card QR before the rider registers (registers and checks in)
  ///
  /// In es, this message translates to:
  /// **'Registrarme y Check-in'**
  String get alleycatQrRegisterCheckIn;

  /// QR sheet title when the rally was abandoned (no code can be shown)
  ///
  /// In es, this message translates to:
  /// **'Abandonado'**
  String get alleycatQrAbandonedTitle;

  /// QR sheet body when the rally was abandoned
  ///
  /// In es, this message translates to:
  /// **'Abandonaste el rally. Ya no se puede mostrar el código.'**
  String get alleycatQrAbandonedCaption;

  /// QR sheet title when the current fix is outside the checkpoint radius
  ///
  /// In es, this message translates to:
  /// **'Acércate a la estación'**
  String get alleycatQrOutsideRadiusTitle;

  /// QR sheet body when the current fix is outside the checkpoint radius
  ///
  /// In es, this message translates to:
  /// **'Vuelve al punto para mostrar tu código.'**
  String get alleycatQrOutsideRadiusCaption;

  /// QR sheet title when the current fix is too imprecise to gate the code
  ///
  /// In es, this message translates to:
  /// **'Señal GPS débil'**
  String get alleycatQrAccuracyLowTitle;

  /// QR sheet body when the current fix is too imprecise
  ///
  /// In es, this message translates to:
  /// **'Espera una mejor señal para mostrar el código.'**
  String get alleycatQrAccuracyLowCaption;

  /// Compact finish-QR button label
  ///
  /// In es, this message translates to:
  /// **'QR meta'**
  String get alleycatQrFinishShort;

  /// Finish-QR button label
  ///
  /// In es, this message translates to:
  /// **'Mostrar QR de meta'**
  String get alleycatQrFinish;

  /// Arrival row before the arrival time is known
  ///
  /// In es, this message translates to:
  /// **'Check-in QR pendiente'**
  String get alleycatQrPending;

  /// Arrival row with the GPS arrival time
  ///
  /// In es, this message translates to:
  /// **'Llegada {time} · Check-in QR'**
  String alleycatQrArrivalWithTime(String time);

  /// Home header admin console tooltip
  ///
  /// In es, this message translates to:
  /// **'Admin'**
  String get alleycatAdminEntry;

  /// Home header staff scanner tooltip
  ///
  /// In es, this message translates to:
  /// **'Staff'**
  String get alleycatStaffEntry;

  /// Bottom sheet listing the events the user works as staff
  ///
  /// In es, this message translates to:
  /// **'Eventos de staff'**
  String get alleycatStaffEvents;

  /// Fallback event name when the joined name is missing
  ///
  /// In es, this message translates to:
  /// **'Evento'**
  String get alleycatEventFallback;

  /// Fallback display name when removing a staff member with no profile name
  ///
  /// In es, this message translates to:
  /// **'este usuario'**
  String get alleycatAdminThisUser;

  /// Title of the read-only admin event detail screen
  ///
  /// In es, this message translates to:
  /// **'Detalle del evento'**
  String get alleycatAdminEventDetailTitle;

  /// Section header for the registered players on the event detail
  ///
  /// In es, this message translates to:
  /// **'Inscritos'**
  String get alleycatAdminRegisteredSection;

  /// Empty registered players list on the event detail
  ///
  /// In es, this message translates to:
  /// **'Sin inscritos todavía.'**
  String get alleycatAdminNoRegistered;

  /// Status for a registered player who has not finished
  ///
  /// In es, this message translates to:
  /// **'En progreso'**
  String get alleycatAdminInProgress;

  /// Event detail meta chip when QR check-in is disabled
  ///
  /// In es, this message translates to:
  /// **'QR inactivo'**
  String get alleycatAdminQrInactive;

  /// Title of the dialog shown when leaving a create flow with unsaved input
  ///
  /// In es, this message translates to:
  /// **'Guardar como borrador'**
  String get alleycatAdminSaveDraftTitle;

  /// Message of the unsaved-create dialog
  ///
  /// In es, this message translates to:
  /// **'Tienes cambios sin guardar. ¿Quieres guardar el evento como borrador antes de salir?'**
  String get alleycatAdminSaveDraftMessage;

  /// Confirm action that saves the in-progress event as a draft
  ///
  /// In es, this message translates to:
  /// **'Guardar como borrador'**
  String get alleycatAdminSaveDraftConfirm;

  /// Action that leaves the create flow without saving
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get alleycatAdminSaveDraftDiscard;

  /// Feed card label when a non-public ride route cannot be rendered
  ///
  /// In es, this message translates to:
  /// **'Ruta oculta — visible solo para el autor'**
  String get feedPrivateRoute;

  /// Settings label — profile visibility
  ///
  /// In es, this message translates to:
  /// **'Visibilidad del perfil'**
  String get profileVisibility;

  /// Settings label — user handle
  ///
  /// In es, this message translates to:
  /// **'Nombre de usuario'**
  String get handleLabel;

  /// Settings label — cosmetic tail style
  ///
  /// In es, this message translates to:
  /// **'Estela'**
  String get trailStyleSetting;

  /// Tail style name — fire/ember
  ///
  /// In es, this message translates to:
  /// **'Ascua'**
  String get trailStyleFire;

  /// Tail style name — tron/light-saber
  ///
  /// In es, this message translates to:
  /// **'Sable'**
  String get trailStyleSaber;

  /// Tail style name — pulsating solid colour
  ///
  /// In es, this message translates to:
  /// **'Pulso'**
  String get trailStylePulse;

  /// Settings hint — premium tail style locked
  ///
  /// In es, this message translates to:
  /// **'Compra el paquete cosmético para desbloquear esta estela'**
  String get tailPackLocked;

  /// Button — purchase the cosmetic tail pack
  ///
  /// In es, this message translates to:
  /// **'Desbloquear paquete de estelas'**
  String get tailPackUnlock;

  /// Settings value — the cosmetic pack is owned
  ///
  /// In es, this message translates to:
  /// **'Paquete de estelas adquirido'**
  String get tailPackOwned;

  /// Button — restore previous purchases
  ///
  /// In es, this message translates to:
  /// **'Restaurar compras'**
  String get restorePurchases;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'sv',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
