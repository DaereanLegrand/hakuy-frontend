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
  /// In en, this message translates to:
  /// **'Hakuy'**
  String get appName;

  /// App tagline shown on splash screen
  ///
  /// In en, this message translates to:
  /// **'Burn your trail.'**
  String get appTagline;

  /// Foreground service notification title
  ///
  /// In en, this message translates to:
  /// **'Hakuy'**
  String get serviceNotificationTitle;

  /// Foreground service notification content while tracking
  ///
  /// In en, this message translates to:
  /// **'Recording your route...'**
  String get serviceNotificationContent;

  /// Login screen greeting in login mode
  ///
  /// In en, this message translates to:
  /// **'Welcome back.'**
  String get welcomeBack;

  /// Login screen subtitle in signup mode
  ///
  /// In en, this message translates to:
  /// **'Create your account.'**
  String get createAccount;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// Sign in with Apple button label
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// Google sign-in button label
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// Divider label between social sign-in and the email form
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get authOrDivider;

  /// Email validation error
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get emailInvalid;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// Password minimum length validation error
  ///
  /// In en, this message translates to:
  /// **'Minimum 6 characters'**
  String get passwordMinLength;

  /// Password confirmation field label
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get confirmPasswordLabel;

  /// Password mismatch validation error
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// Rate limit error on signup
  ///
  /// In en, this message translates to:
  /// **'You recently tried to sign up. Try again in a couple of minutes.'**
  String get rateLimitError;

  /// Invalid credentials error on login
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials.'**
  String get invalidCredentials;

  /// Submit button in login mode
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// Submit button in signup mode
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// Toggle text to switch to signup mode
  ///
  /// In en, this message translates to:
  /// **'No account? Sign up'**
  String get toggleSignUp;

  /// Toggle text to switch to login mode
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get toggleSignIn;

  /// Divider text between email form and social buttons
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// Google sign-in button
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Apple sign-in button
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// OTP verification screen title
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// OTP sent message — email appended after this
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to'**
  String get otpSentMessage;

  /// OTP expiration note
  ///
  /// In en, this message translates to:
  /// **'Code expires in 1 hour'**
  String get otpExpiresIn;

  /// Verify OTP button
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// Resend OTP button
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// Back to login button on OTP screen
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// Validation error when OTP is not 6 digits
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get otpRequired;

  /// Error shown when OTP is wrong
  ///
  /// In en, this message translates to:
  /// **'Incorrect code.'**
  String get otpIncorrect;

  /// Snackbar after successful resend
  ///
  /// In en, this message translates to:
  /// **'New code sent to your email'**
  String get otpResent;

  /// Warning when resend cooldown is active
  ///
  /// In en, this message translates to:
  /// **'Resend limit reached.\nWait {cooldown} and try again.'**
  String otpResendLimit(String cooldown);

  /// Warning when blocked due to too many wrong attempts
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {time}.'**
  String otpTooManyAttempts(String time);

  /// Remaining OTP attempts — {count} is the number, singular assumed
  ///
  /// In en, this message translates to:
  /// **'{count} attempt remaining'**
  String otpAttemptsRemaining(String count);

  /// Onboarding step 1 title — activity type
  ///
  /// In en, this message translates to:
  /// **'What\'\'s your main activity?'**
  String get onboardingStep1Title;

  /// Onboarding step 1 description
  ///
  /// In en, this message translates to:
  /// **'Your main activity helps us personalize your experience.'**
  String get onboardingStep1Desc;

  /// Activity type option — cyclist
  ///
  /// In en, this message translates to:
  /// **'Cyclist'**
  String get activityCyclist;

  /// Activity type option — runner
  ///
  /// In en, this message translates to:
  /// **'Runner'**
  String get activityRunner;

  /// Activity type option — both
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get activityBoth;

  /// Onboarding step 2 title — theme preference
  ///
  /// In en, this message translates to:
  /// **'What\'\'s your visual style?'**
  String get onboardingStep2Title;

  /// Onboarding step 2 description
  ///
  /// In en, this message translates to:
  /// **'You can change it anytime in settings.'**
  String get onboardingStep2Desc;

  /// Theme option — auto
  ///
  /// In en, this message translates to:
  /// **'Auto (day/night)'**
  String get themeAuto;

  /// Theme option — light mode
  ///
  /// In en, this message translates to:
  /// **'Classic (light)'**
  String get themeLight;

  /// Theme option — dark mode
  ///
  /// In en, this message translates to:
  /// **'Dark (Dracula)'**
  String get themeDark;

  /// Onboarding step 3 title — privacy default
  ///
  /// In en, this message translates to:
  /// **'Do you want your routes to be public?'**
  String get onboardingStep3Title;

  /// Onboarding step 3 description
  ///
  /// In en, this message translates to:
  /// **'You\'\'re invisible by default. Only you see your trails.'**
  String get onboardingStep3Desc;

  /// Privacy option — visible only to me
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get privacyOnlyMe;

  /// Privacy option — visible to friends
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get privacyFriends;

  /// Privacy option — public by default
  ///
  /// In en, this message translates to:
  /// **'Public by default'**
  String get privacyPublicByDefault;

  /// Onboarding step 4 title — time obfuscation
  ///
  /// In en, this message translates to:
  /// **'How much to blur your times?'**
  String get onboardingStep4Title;

  /// Onboarding step 4 description
  ///
  /// In en, this message translates to:
  /// **'Protect your privacy by showing approximate times.'**
  String get onboardingStep4Desc;

  /// Time obfuscation option — 15 minutes
  ///
  /// In en, this message translates to:
  /// **'±15 minutes'**
  String get obfuscation15min;

  /// Time obfuscation option — 30 minutes
  ///
  /// In en, this message translates to:
  /// **'±30 minutes'**
  String get obfuscation30min;

  /// Time obfuscation option — 1 hour
  ///
  /// In en, this message translates to:
  /// **'±1 hour'**
  String get obfuscation1hour;

  /// Next button on onboarding
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Finish button on last onboarding step
  ///
  /// In en, this message translates to:
  /// **'Start Playing!'**
  String get startPlaying;

  /// Error shown when onboarding profile update fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t save your profile. Try again.'**
  String get onboardingSaveError;

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings section — visual
  ///
  /// In en, this message translates to:
  /// **'Visual'**
  String get sectionVisual;

  /// Theme setting label
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSetting;

  /// Theme value — auto (for settings screen)
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAutoShort;

  /// Theme preference label for light mode (settings)
  ///
  /// In en, this message translates to:
  /// **'Always Classic'**
  String get themeLightShort;

  /// Theme preference label for dark mode (settings)
  ///
  /// In en, this message translates to:
  /// **'Always Dark'**
  String get themeDarkShort;

  /// Settings section — privacy
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get sectionPrivacy;

  /// Public routes default setting label
  ///
  /// In en, this message translates to:
  /// **'Public routes by default'**
  String get publicRoutesDefault;

  /// Disabled state value
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// Time obfuscation setting label
  ///
  /// In en, this message translates to:
  /// **'Blur times'**
  String get timeObfuscation;

  /// Time obfuscation display value
  ///
  /// In en, this message translates to:
  /// **'±30 min'**
  String get timeObfuscationValue;

  /// Privacy zones setting label
  ///
  /// In en, this message translates to:
  /// **'Privacy zones'**
  String get privacyZones;

  /// Manage button label
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// Settings section — account
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// Team setting label
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No team value
  ///
  /// In en, this message translates to:
  /// **'No team'**
  String get noTeam;

  /// Sign out button
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// Settings section — legal
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get sectionLegal;

  /// Terms of use link
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// Privacy policy link
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Settings section — debug
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get sectionDebug;

  /// Debug log setting label
  ///
  /// In en, this message translates to:
  /// **'Debug log'**
  String get debugLog;

  /// View action label
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// Version and location footer
  ///
  /// In en, this message translates to:
  /// **'Hakuy {version} 🦅'**
  String versionFooter(String version);

  /// Default display name fallback
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get profileDefaultName;

  /// Activity type label — bike
  ///
  /// In en, this message translates to:
  /// **'Cyclist'**
  String get activityBike;

  /// Activity type label — run
  ///
  /// In en, this message translates to:
  /// **'Runner'**
  String get activityRun;

  /// Activity type label — both sports
  ///
  /// In en, this message translates to:
  /// **'Multisport'**
  String get activityMulti;

  /// Stat card label — monthly distance
  ///
  /// In en, this message translates to:
  /// **'km / month'**
  String get statsKmPerMonth;

  /// Stat card label — prisma shards
  ///
  /// In en, this message translates to:
  /// **'Shards'**
  String get statsShards;

  /// Stat card label — total rides
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get statsRides;

  /// Section title for prisma gallery
  ///
  /// In en, this message translates to:
  /// **'Prisma Collection'**
  String get prismaCollection;

  /// Prisma collection progress text
  ///
  /// In en, this message translates to:
  /// **'0 / 24'**
  String get prismaProgress;

  /// Empty state — no prismas collected
  ///
  /// In en, this message translates to:
  /// **'No prismas yet'**
  String get noPrismasYet;

  /// Empty state hint — how to get prismas
  ///
  /// In en, this message translates to:
  /// **'Complete rides to discover them on the map.'**
  String get noPrismasHint;

  /// Section title for planned routes
  ///
  /// In en, this message translates to:
  /// **'Planned routes'**
  String get plannedRoutes;

  /// Empty state — no planned routes
  ///
  /// In en, this message translates to:
  /// **'No planned routes'**
  String get noPlannedRoutes;

  /// Empty state hint — how to create routes
  ///
  /// In en, this message translates to:
  /// **'Plan your routes ahead of time\nto always have them ready.'**
  String get noPlannedRoutesHint;

  /// Section title for recent rides
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// Empty state — no recent rides
  ///
  /// In en, this message translates to:
  /// **'No recent activity'**
  String get noRecentActivity;

  /// Empty state hint for recent activity
  ///
  /// In en, this message translates to:
  /// **'Your upcoming rides will show up here.'**
  String get noRecentActivityHint;

  /// Edit display name dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get editName;

  /// Hint text for display name input
  ///
  /// In en, this message translates to:
  /// **'Your player name'**
  String get yourPlayerName;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button text
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Error when avatar image can't be read
  ///
  /// In en, this message translates to:
  /// **'Could not read the image.'**
  String get imageReadError;

  /// Error when avatar upload fails
  ///
  /// In en, this message translates to:
  /// **'Error changing avatar: {error}'**
  String avatarUploadError(String error);

  /// Delete planned route dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete route'**
  String get deleteRoute;

  /// Delete confirmation — {name} is route name
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String confirmDeleteRoute(String name);

  /// Success snackbar after deleting route
  ///
  /// In en, this message translates to:
  /// **'Route deleted'**
  String get routeDeleted;

  /// Error when route deletion fails
  ///
  /// In en, this message translates to:
  /// **'Error deleting route'**
  String get routeDeleteError;

  /// Profile subtitle with activity and rank
  ///
  /// In en, this message translates to:
  /// **'{activityLabel} • Rank V'**
  String profileRank(String activityLabel);

  /// Screen title — creating new route
  ///
  /// In en, this message translates to:
  /// **'New route'**
  String get newRoute;

  /// Screen title — editing route
  ///
  /// In en, this message translates to:
  /// **'Edit route'**
  String get editRoute;

  /// Validation error when saving route with insufficient points
  ///
  /// In en, this message translates to:
  /// **'You need at least a start and end point'**
  String get routeNeedsStartEnd;

  /// Default route name when empty
  ///
  /// In en, this message translates to:
  /// **'Unnamed route'**
  String get unnamedRoute;

  /// Success snackbar after saving route
  ///
  /// In en, this message translates to:
  /// **'Route saved'**
  String get routeSaved;

  /// Error when saving route fails
  ///
  /// In en, this message translates to:
  /// **'Error saving route'**
  String get routeSaveError;

  /// Save dialog title when creating route
  ///
  /// In en, this message translates to:
  /// **'Save route'**
  String get saveRoute;

  /// Hint for route name field
  ///
  /// In en, this message translates to:
  /// **'Route name'**
  String get routeName;

  /// Hint for description field
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// Instruction title when no points placed
  ///
  /// In en, this message translates to:
  /// **'Tap the map to add points'**
  String get tapMapToAddPoints;

  /// Instructions for route editor
  ///
  /// In en, this message translates to:
  /// **'First tap = start point\nNext taps = waypoints\nPress \"Set End\" for the finish point'**
  String get routeInstructions;

  /// Undo button
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Set end point button (when not end)
  ///
  /// In en, this message translates to:
  /// **'Set End'**
  String get setEnd;

  /// End point marker label
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get endPoint;

  /// Save dialog title when editing existing route
  ///
  /// In en, this message translates to:
  /// **'Edit route'**
  String get editRouteTitle;

  /// Default ride name when missing in detail sheet
  ///
  /// In en, this message translates to:
  /// **'Unnamed ride'**
  String get unnamedRide;

  /// Stat label — distance
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get statDistance;

  /// Stat label — duration
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get statDuration;

  /// Stat label — average speed
  ///
  /// In en, this message translates to:
  /// **'Avg speed'**
  String get statAvgSpeed;

  /// Stat label — maximum speed
  ///
  /// In en, this message translates to:
  /// **'Max speed'**
  String get statMaxSpeed;

  /// Stat label — elevation gain
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get statElevation;

  /// Stat label — beast mode
  ///
  /// In en, this message translates to:
  /// **'Beast mode'**
  String get statBeastMode;

  /// Yes (beast mode triggered)
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No (beast mode not triggered)
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Edit button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Delete ride confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete ride?'**
  String get confirmDeleteRide;

  /// Delete permanent warning text
  ///
  /// In en, this message translates to:
  /// **'It will be permanently deleted.'**
  String get deletePermanentWarning;

  /// Close button
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Retry button
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Not found message when ride data is null
  ///
  /// In en, this message translates to:
  /// **'Ride not found'**
  String get rideNotFound;

  /// Dialog title for editing ride name/description
  ///
  /// In en, this message translates to:
  /// **'Edit ride'**
  String get editRideTitle;

  /// Hint for ride name in edit dialog
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get rideName;

  /// Hint for ride description in edit dialog
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get rideDescription;

  /// Altitude stat label in tracking HUD
  ///
  /// In en, this message translates to:
  /// **'ALTITUDE'**
  String get altitude;

  /// Speed unit label
  ///
  /// In en, this message translates to:
  /// **'KM/H'**
  String get speedUnit;

  /// Distance stat label in tracking HUD
  ///
  /// In en, this message translates to:
  /// **'DISTANCE'**
  String get distance;

  /// Slope stat label in tracking HUD
  ///
  /// In en, this message translates to:
  /// **'SLOPE'**
  String get slope;

  /// Intensity stat label in tracking HUD
  ///
  /// In en, this message translates to:
  /// **'INTENSITY'**
  String get intensity;

  /// Stop button text while ride is saving
  ///
  /// In en, this message translates to:
  /// **'FINISHING...'**
  String get finishing;

  /// Finish ride button text
  ///
  /// In en, this message translates to:
  /// **'FINISH RIDE'**
  String get finishRoute;

  /// Retry button in caps
  ///
  /// In en, this message translates to:
  /// **'RETRY'**
  String get retryLabel;

  /// Empty state when no ride data
  ///
  /// In en, this message translates to:
  /// **'No ride to show'**
  String get noRideToShow;

  /// Go back button
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// Ride summary screen title
  ///
  /// In en, this message translates to:
  /// **'RIDE COMPLETE!'**
  String get rideCompleted;

  /// Hint for ride name field
  ///
  /// In en, this message translates to:
  /// **'Ride name (optional)'**
  String get rideNameOptional;

  /// Hint for ride description field
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get rideDescOptional;

  /// Photos section title
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// Add photos button
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// Uploading indicator text
  ///
  /// In en, this message translates to:
  /// **'Uploading photos...'**
  String get uploadingPhotos;

  /// Publish ride button (public)
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// Save ride privately button
  ///
  /// In en, this message translates to:
  /// **'Save for me'**
  String get saveForMe;

  /// Discard ride button
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// Discard confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Discard ride?'**
  String get confirmDiscardRide;

  /// Discard permanent warning
  ///
  /// In en, this message translates to:
  /// **'The ride will be permanently deleted and cannot be recovered.'**
  String get discardWarning;

  /// GPS stream error
  ///
  /// In en, this message translates to:
  /// **'GPS error: {error}'**
  String gpsError(String error);

  /// Error when tracking fails to start
  ///
  /// In en, this message translates to:
  /// **'Could not start tracking: {error}'**
  String trackingStartError(String error);

  /// Error when publishing ride fails
  ///
  /// In en, this message translates to:
  /// **'Could not publish ride: {error}'**
  String ridePublishError(String error);

  /// Error when saving private ride fails
  ///
  /// In en, this message translates to:
  /// **'Could not save ride: {error}'**
  String rideSaveError(String error);

  /// Privacy zones screen title
  ///
  /// In en, this message translates to:
  /// **'Privacy zones'**
  String get privacyZonesTitle;

  /// Snackbar when location permission denied
  ///
  /// In en, this message translates to:
  /// **'Location access required'**
  String get locationRequired;

  /// Snackbar when GPS fails
  ///
  /// In en, this message translates to:
  /// **'Could not get location'**
  String get locationFetchError;

  /// Default name for new privacy zone
  ///
  /// In en, this message translates to:
  /// **'My zone'**
  String get defaultZoneName;

  /// Dialog title for creating zone
  ///
  /// In en, this message translates to:
  /// **'New privacy zone'**
  String get newZoneTitle;

  /// Zone name field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get zoneName;

  /// Zone radius field label
  ///
  /// In en, this message translates to:
  /// **'Radius (meters)'**
  String get radiusMeters;

  /// Meter abbreviation
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get meterSuffix;

  /// Success snackbar after creating zone
  ///
  /// In en, this message translates to:
  /// **'Privacy zone created'**
  String get zoneCreated;

  /// Error when zone creation fails
  ///
  /// In en, this message translates to:
  /// **'Error creating zone'**
  String get zoneCreateError;

  /// Empty state title for privacy zones
  ///
  /// In en, this message translates to:
  /// **'No privacy zones'**
  String get noZones;

  /// Empty state description for privacy zones
  ///
  /// In en, this message translates to:
  /// **'Add zones around your home, work,\nor any sensitive place to hide\nyour routes from the public map.'**
  String get noZonesHint;

  /// Floating action button
  ///
  /// In en, this message translates to:
  /// **'Add zone'**
  String get addZone;

  /// Delete zone confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete zone'**
  String get deleteZone;

  /// Delete zone confirmation — {name} is zone name
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?\nRoute segments in this zone will become visible on the public map again.'**
  String confirmDeleteZone(String name);

  /// Success snackbar after deleting zone
  ///
  /// In en, this message translates to:
  /// **'Zone deleted'**
  String get zoneDeleted;

  /// Error when zone deletion fails
  ///
  /// In en, this message translates to:
  /// **'Error deleting zone'**
  String get zoneDeleteError;

  /// Empty state for debug log
  ///
  /// In en, this message translates to:
  /// **'No logs yet.'**
  String get noLogs;

  /// Snackbar after copying log
  ///
  /// In en, this message translates to:
  /// **'Log copied to clipboard'**
  String get logCopied;

  /// Export error
  ///
  /// In en, this message translates to:
  /// **'Export error: {error}'**
  String logExportError(String error);

  /// Clear log dialog title
  ///
  /// In en, this message translates to:
  /// **'Clear log'**
  String get clearLog;

  /// Clear log confirmation text
  ///
  /// In en, this message translates to:
  /// **'Delete all debug history?'**
  String get confirmClearLog;

  /// Text shown after log cleared
  ///
  /// In en, this message translates to:
  /// **'Log cleared.'**
  String get logCleared;

  /// Error when clearing log fails
  ///
  /// In en, this message translates to:
  /// **'Clear error: {error}'**
  String logClearError(String error);

  /// Debug log screen title
  ///
  /// In en, this message translates to:
  /// **'Debug log'**
  String get debugLogTitle;

  /// Export button tooltip
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportLog;

  /// Clear button tooltip
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// EULA screen title
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get eulaTitle;

  /// Error when EULA fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load terms of use.'**
  String get eulaLoadError;

  /// Privacy policy screen title
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// Error when privacy policy fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load privacy policy.'**
  String get privacyPolicyLoadError;

  /// Feed screen header title
  ///
  /// In en, this message translates to:
  /// **'Hakuy'**
  String get feedTitle;

  /// Feed screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Community activity'**
  String get feedSubtitle;

  /// Feed tab label
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get tabFeed;

  /// Friends tab label
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get tabFriends;

  /// Groups tab label
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get tabGroups;

  /// Empty state for feed
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get noActivity;

  /// Feed error state
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String feedError(String error);

  /// Fallback display name
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymous;

  /// Time ago format — days
  ///
  /// In en, this message translates to:
  /// **'{d}d ago'**
  String timeAgoDays(String d);

  /// Time ago format — hours
  ///
  /// In en, this message translates to:
  /// **'{h}h ago'**
  String timeAgoHours(String h);

  /// Time ago format — minutes
  ///
  /// In en, this message translates to:
  /// **'{m}m ago'**
  String timeAgoMinutes(String m);

  /// Time ago format — just now
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get timeAgoNow;

  /// Action tile — search users
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Action tile — friend requests
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// Action tile — blocked users
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blocked;

  /// Empty state for friends list
  ///
  /// In en, this message translates to:
  /// **'No friends yet'**
  String get noFriends;

  /// Hint to find friends
  ///
  /// In en, this message translates to:
  /// **'Search by username and send a request'**
  String get noFriendsHint;

  /// Default user display name fallback
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// Remove friend action
  ///
  /// In en, this message translates to:
  /// **'Remove friend'**
  String get removeFriend;

  /// Empty state for groups
  ///
  /// In en, this message translates to:
  /// **'You\'\'re not in a team yet.'**
  String get noGroups;

  /// Hint to create/join group
  ///
  /// In en, this message translates to:
  /// **'Create or join a team and play together.'**
  String get noGroupsHint;

  /// Create team button
  ///
  /// In en, this message translates to:
  /// **'Create team'**
  String get createTeam;

  /// Group admin role label
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// Co-admin role label
  ///
  /// In en, this message translates to:
  /// **'Co-Admin'**
  String get roleCoAdmin;

  /// Member role label (English in current codebase)
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get roleMember;

  /// Search screen title
  ///
  /// In en, this message translates to:
  /// **'Search friends'**
  String get searchFriends;

  /// Search field hint
  ///
  /// In en, this message translates to:
  /// **'Enter username...'**
  String get searchHint;

  /// Empty search results
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// Send friend request button
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addFriend;

  /// Pending friend request status
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingStatus;

  /// Accepted friend status
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friendsStatus;

  /// Blocked user status
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blockedStatus;

  /// Invite screen title
  ///
  /// In en, this message translates to:
  /// **'Invite members'**
  String get inviteMembers;

  /// Invite button with selected count
  ///
  /// In en, this message translates to:
  /// **'Invite ({count})'**
  String inviteButton(String count);

  /// Snackbar shown when all selected members were invited successfully
  ///
  /// In en, this message translates to:
  /// **'Invited {count} members'**
  String inviteSuccess(String count);

  /// Snackbar shown when one or more invitations could not be sent
  ///
  /// In en, this message translates to:
  /// **'Could not send {count} invitations'**
  String inviteFailure(String count);

  /// Requests screen title
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requestsTitle;

  /// Received friend requests tab
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get tabReceived;

  /// Sent friend requests tab
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get tabSent;

  /// Group invitations tab
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get tabInvitations;

  /// Empty state for received requests
  ///
  /// In en, this message translates to:
  /// **'No pending requests'**
  String get noPendingRequests;

  /// Empty state for sent requests
  ///
  /// In en, this message translates to:
  /// **'No sent requests'**
  String get noSentRequests;

  /// Empty state for group invites
  ///
  /// In en, this message translates to:
  /// **'No invitations'**
  String get noInvitations;

  /// Pending status label with ellipsis
  ///
  /// In en, this message translates to:
  /// **'Pending...'**
  String get pendingDot;

  /// Blocked users screen title
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get blockedUsersTitle;

  /// Empty state for blocked users
  ///
  /// In en, this message translates to:
  /// **'No blocked users'**
  String get noBlockedUsers;

  /// Unblock user button
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// Label when users are already friends
  ///
  /// In en, this message translates to:
  /// **'Already friends'**
  String get alreadyFriends;

  /// Block user action in menu
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockUser;

  /// Send friend request on public profile
  ///
  /// In en, this message translates to:
  /// **'Add friend'**
  String get addFriendLabel;

  /// User not found on public profile
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound;

  /// Leave team confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Leave team?'**
  String get confirmLeaveTeam;

  /// Leave team confirmation — {name} is team name
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave the team: {name}?'**
  String confirmLeaveTeamMsg(String name);

  /// Leave team action
  ///
  /// In en, this message translates to:
  /// **'Leave team'**
  String get leaveTeam;

  /// Leave button
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// Status for invited group members
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get invitedStatus;

  /// Kick member action
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get kickMember;

  /// Demote co-admin to member
  ///
  /// In en, this message translates to:
  /// **'Demote to member'**
  String get demoteToMember;

  /// Promote member to co-admin
  ///
  /// In en, this message translates to:
  /// **'Promote to co-admin'**
  String get promoteToCoAdmin;

  /// Transfer admin role action
  ///
  /// In en, this message translates to:
  /// **'Transfer admin'**
  String get transferAdmin;

  /// Team name field label
  ///
  /// In en, this message translates to:
  /// **'Team name'**
  String get teamName;

  /// Leaderboard screen title
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboardTitle;

  /// Leaderboard speed category
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get categorySpeed;

  /// Leaderboard distance category
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get categoryDistance;

  /// Leaderboard score category
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get categoryScore;

  /// Empty leaderboard state
  ///
  /// In en, this message translates to:
  /// **'No rankings this month yet'**
  String get noRankings;

  /// Leaderboard error state
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String leaderboardError(String error);

  /// Speed unit in leaderboard
  ///
  /// In en, this message translates to:
  /// **'km/h'**
  String get unitSpeed;

  /// Distance unit in leaderboard
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get unitDistance;

  /// Score unit in leaderboard
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get unitScore;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get monthJanuary;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get monthFebruary;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get monthMarch;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get monthApril;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthMay;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get monthJune;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get monthJuly;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get monthAugust;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get monthSeptember;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get monthOctober;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get monthNovember;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get monthDecember;

  /// Dialog title for seed loading error
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get seedErrorTitle;

  /// Dialog content for seed error
  ///
  /// In en, this message translates to:
  /// **'Could not load shards. Internal error.'**
  String get seedErrorMessage;

  /// Acknowledge button
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get understood;

  /// Recovery dialog title — paused ride
  ///
  /// In en, this message translates to:
  /// **'Ride paused'**
  String get recoveryPaused;

  /// Recovery dialog title — in-progress ride
  ///
  /// In en, this message translates to:
  /// **'Ride in progress'**
  String get recoveryInProgress;

  /// Recovery dialog content — paused
  ///
  /// In en, this message translates to:
  /// **'You have a paused ride. Would you like to continue?'**
  String get recoveryPausedMsg;

  /// Recovery dialog content — not finished
  ///
  /// In en, this message translates to:
  /// **'You have an unfinished ride. Would you like to continue?'**
  String get recoveryInProgressMsg;

  /// Continue button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// Dialog title — location denied
  ///
  /// In en, this message translates to:
  /// **'Location access required'**
  String get locationRequiredTitle;

  /// Dialog content — location denied
  ///
  /// In en, this message translates to:
  /// **'To record routes, we need access to your location. Go to Settings to enable it.'**
  String get locationRequiredMsg;

  /// Open settings button
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// Dialog title — background location
  ///
  /// In en, this message translates to:
  /// **'Background location'**
  String get backgroundLocationTitle;

  /// Dialog content — background location
  ///
  /// In en, this message translates to:
  /// **'To record routes while the app is in the background, we need location access at all times. Go to Settings to change it.'**
  String get backgroundLocationMsg;

  /// Beast mode badge indicator
  ///
  /// In en, this message translates to:
  /// **'⚡ BEAST'**
  String get beastBadge;

  /// Prisma rarity — gold
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get prismaGold;

  /// Prisma rarity — silver
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get prismaSilver;

  /// Prisma rarity — bronze
  ///
  /// In en, this message translates to:
  /// **'Bronze'**
  String get prismaBronze;

  /// Prisma status — on cooldown/collected
  ///
  /// In en, this message translates to:
  /// **'Already collected'**
  String get prismaCollected;

  /// Prisma status — available
  ///
  /// In en, this message translates to:
  /// **'Available to collect'**
  String get prismaAvailable;

  /// Distance label in prisma sheet
  ///
  /// In en, this message translates to:
  /// **'Distance:'**
  String get distanceLabel;

  /// Cooldown remaining label
  ///
  /// In en, this message translates to:
  /// **'Available in:'**
  String get availableIn;

  /// Ranked pit stop label
  ///
  /// In en, this message translates to:
  /// **'Competitive Pit Stop'**
  String get pitStopCompetitive;

  /// Casual pit stop label
  ///
  /// In en, this message translates to:
  /// **'Casual Pit Stop'**
  String get pitStopCasual;

  /// Challenge description label in pit stop sheet
  ///
  /// In en, this message translates to:
  /// **'Challenge:'**
  String get challengeLabel;

  /// Pit stop radius — {radius} is dynamic integer
  ///
  /// In en, this message translates to:
  /// **'Radius: {radius} m'**
  String radiusLabel(String radius);

  /// Map screen HUD header
  ///
  /// In en, this message translates to:
  /// **'Hakuy'**
  String get mapHudTitle;

  /// Auto-generated ride title prefix — short ride (<5km)
  ///
  /// In en, this message translates to:
  /// **'Shortie'**
  String get rideTitleShort;

  /// Auto-generated ride title prefix — medium ride (5-20km)
  ///
  /// In en, this message translates to:
  /// **'Ride'**
  String get rideTitleMedium;

  /// Auto-generated ride title prefix — long ride (>20km)
  ///
  /// In en, this message translates to:
  /// **'Epic'**
  String get rideTitleLong;

  /// Time phrase — midnight (00:00-00:59)
  ///
  /// In en, this message translates to:
  /// **'at midnight'**
  String get timeMidnight;

  /// Time phrase — early morning (01:00-05:59)
  ///
  /// In en, this message translates to:
  /// **'at dawn'**
  String get timeEarlyMorning;

  /// Time phrase — morning (06:00-11:59)
  ///
  /// In en, this message translates to:
  /// **'in the morning'**
  String get timeMorning;

  /// Time phrase — noon (12:00-13:59)
  ///
  /// In en, this message translates to:
  /// **'at noon'**
  String get timeNoon;

  /// Time phrase — afternoon (14:00-16:59)
  ///
  /// In en, this message translates to:
  /// **'in the afternoon'**
  String get timeAfternoon;

  /// Time phrase — evening / sunset (17:00-18:59)
  ///
  /// In en, this message translates to:
  /// **'at dusk'**
  String get timeEvening;

  /// Time phrase — night (19:00-23:59)
  ///
  /// In en, this message translates to:
  /// **'at night'**
  String get timeNight;

  /// Auto-generated ride title
  ///
  /// In en, this message translates to:
  /// **'{distancePrefix} {timePhrase} in {place}'**
  String autoRideTitle(String distancePrefix, String timePhrase, String place);

  /// Fallback place name when reverse geocoding fails
  ///
  /// In en, this message translates to:
  /// **'the world'**
  String get placeEarth;

  /// Forgot password link on login screen
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotPassword;

  /// Forgot password screen title
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get forgotPasswordTitle;

  /// Forgot password screen description
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'\'ll send you a link to reset your password.'**
  String get forgotPasswordMessage;

  /// Send reset link button text
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get sendResetLink;

  /// Snackbar after reset link email is sent
  ///
  /// In en, this message translates to:
  /// **'We\'\'ve sent a recovery link to your email.'**
  String get resetLinkSent;

  /// Reset password screen title
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get resetPasswordTitle;

  /// New password field label
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// Confirm new password field label
  ///
  /// In en, this message translates to:
  /// **'Repeat new password'**
  String get confirmNewPasswordLabel;

  /// Snackbar after password is successfully updated
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully.'**
  String get passwordUpdated;

  /// Update password button text
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePassword;

  /// Success message after password reset
  ///
  /// In en, this message translates to:
  /// **'Your password has been updated.'**
  String get passwordResetSuccess;

  /// Route distance in save dialog — {distance} is the formatted number
  ///
  /// In en, this message translates to:
  /// **'Distance: {distance} km'**
  String routeDistance(String distance);

  /// Estimated time to complete route — {time} is formatted duration
  ///
  /// In en, this message translates to:
  /// **'Estimated time: {time}'**
  String estimatedTime(String time);

  /// Speed label in route save dialog
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedLabel;

  /// Kilometers per hour unit
  ///
  /// In en, this message translates to:
  /// **'km/h'**
  String get unitKmh;

  /// Feed post text — ride completion
  ///
  /// In en, this message translates to:
  /// **'completed a {distance} km ride'**
  String feedCompletedRoute(String distance);

  /// Feed post text — prisma discovery
  ///
  /// In en, this message translates to:
  /// **'found a {rarity} Prisma'**
  String feedFoundPrisma(String rarity);

  /// Group detail — number of members
  ///
  /// In en, this message translates to:
  /// **'{count} members'**
  String memberCount(String count);

  /// Loading text while ride is auto-saving
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// Error shown when saving a ride fails
  ///
  /// In en, this message translates to:
  /// **'Error saving ride'**
  String get errorSavingRide;

  /// Snackbar when ride is published
  ///
  /// In en, this message translates to:
  /// **'Ride published'**
  String get ridePublished;

  /// Snackbar when ride is saved privately
  ///
  /// In en, this message translates to:
  /// **'Ride saved as private'**
  String get rideSavedPrivate;

  /// Error when debug log cannot be read
  ///
  /// In en, this message translates to:
  /// **'Error reading log: {error}'**
  String errorReadingLog(String error);

  /// Fatal error shown when the server (Supabase) cannot be reached
  ///
  /// In en, this message translates to:
  /// **'Server is down.\nPlease try again later.'**
  String get fatalErrorServerDown;

  /// Dialog title when mutual friend request is detected
  ///
  /// In en, this message translates to:
  /// **'Friend request matched!'**
  String get friendRequestMutualTitle;

  /// Dialog message when mutual friend request auto-accepts — {name} is the other user's name
  ///
  /// In en, this message translates to:
  /// **'{name} already sent you a friend request. You are now friends!'**
  String friendRequestMutualMsg(String name);

  /// Snackbar when friend request is sent successfully
  ///
  /// In en, this message translates to:
  /// **'Friend request sent!'**
  String get friendRequestSent;

  /// Error message when friend request fails
  ///
  /// In en, this message translates to:
  /// **'Could not send friend request'**
  String get friendRequestError;

  /// Accept mutual friend request button
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get mutualRequestAccept;

  /// Banner shown when some data failed to load due to a server error
  ///
  /// In en, this message translates to:
  /// **'Some data could not be loaded due to a server error.'**
  String get dataNotLoaded;

  /// Banner shown when some friend requests failed to load due to a server error
  ///
  /// In en, this message translates to:
  /// **'Some friend requests could not be loaded due to a server error.'**
  String get friendRequestsNotLoaded;

  /// Title of the AlleyCat admin console
  ///
  /// In en, this message translates to:
  /// **'AlleyCat · Admin'**
  String get alleycatAdminTitle;

  /// Button to create a new AlleyCat event
  ///
  /// In en, this message translates to:
  /// **'Create event'**
  String get alleycatAdminCreateEvent;

  /// Admin event list load failure
  ///
  /// In en, this message translates to:
  /// **'Could not load events.\n{error}'**
  String alleycatAdminEventsLoadError(String error);

  /// Empty admin event list
  ///
  /// In en, this message translates to:
  /// **'No events yet.'**
  String get alleycatAdminNoEvents;

  /// Chip on an event card when QR is enabled
  ///
  /// In en, this message translates to:
  /// **'QR on'**
  String get alleycatAdminQrActive;

  /// Admin event status chip: live
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get alleycatAdminStatusLive;

  /// Admin event status chip: finished
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get alleycatAdminStatusFinished;

  /// Admin event status chip: cancelled
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get alleycatAdminStatusCancelled;

  /// Admin event status chip: draft
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get alleycatAdminStatusDraft;

  /// Validation: event/checkpoint name is required
  ///
  /// In en, this message translates to:
  /// **'Name is required.'**
  String get alleycatAdminNameRequired;

  /// Validation: name length
  ///
  /// In en, this message translates to:
  /// **'Name exceeds 80 characters.'**
  String get alleycatAdminNameTooLong;

  /// Validation: description length
  ///
  /// In en, this message translates to:
  /// **'Description exceeds 250 characters.'**
  String get alleycatAdminDescriptionTooLong;

  /// Validation: event window missing
  ///
  /// In en, this message translates to:
  /// **'Set a start and end date.'**
  String get alleycatAdminDatesRequired;

  /// Validation: event window ordering
  ///
  /// In en, this message translates to:
  /// **'End must be after the start.'**
  String get alleycatAdminEndAfterStart;

  /// Snack when creating an event fails
  ///
  /// In en, this message translates to:
  /// **'Could not create the event. Check the data.'**
  String get alleycatAdminCreateFailed;

  /// Snack when saving an event fails
  ///
  /// In en, this message translates to:
  /// **'Could not save the event.'**
  String get alleycatAdminSaveFailed;

  /// Dialog title before publishing an event
  ///
  /// In en, this message translates to:
  /// **'Publish event'**
  String get alleycatAdminPublishTitle;

  /// Dialog message before publishing an event
  ///
  /// In en, this message translates to:
  /// **'The event will go LIVE. QR will be locked.'**
  String get alleycatAdminPublishMessage;

  /// Confirm/action label to publish an event
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get alleycatAdminPublish;

  /// Dialog title before deleting a checkpoint
  ///
  /// In en, this message translates to:
  /// **'Delete checkpoint'**
  String get alleycatAdminDeleteCheckpointTitle;

  /// Dialog message before deleting a checkpoint
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This action cannot be undone.'**
  String alleycatAdminDeleteCheckpointMessage(String name);

  /// Snack when deleting a checkpoint fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete the checkpoint.'**
  String get alleycatAdminDeleteCheckpointFailed;

  /// Dialog title before removing a staff member
  ///
  /// In en, this message translates to:
  /// **'Remove staff'**
  String get alleycatAdminRemoveStaffTitle;

  /// Dialog message before removing a staff member
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the event?'**
  String alleycatAdminRemoveStaffMessage(String name);

  /// Confirm/action label to remove a staff member
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get alleycatAdminRemove;

  /// Snack when removing a staff member fails
  ///
  /// In en, this message translates to:
  /// **'Could not remove the staff member.'**
  String get alleycatAdminRemoveStaffFailed;

  /// Shared event fetch failure message
  ///
  /// In en, this message translates to:
  /// **'Could not load the event.\n{error}'**
  String alleycatEventLoadError(String error);

  /// Shown when an event id resolves to nothing
  ///
  /// In en, this message translates to:
  /// **'Event not found.'**
  String get alleycatEventNotFound;

  /// Semantic label for the participant map camera recenter control
  ///
  /// In en, this message translates to:
  /// **'Recenter on my location'**
  String get alleycatCameraRecenter;

  /// First line of the collapsed-bar join button
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get alleycatJoinPrimary;

  /// Second line of the collapsed-bar join button
  ///
  /// In en, this message translates to:
  /// **'(I\'\'m at the start)'**
  String get alleycatJoinSecondary;

  /// Event editor title in create mode
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get alleycatAdminNewEvent;

  /// Event editor title in edit mode
  ///
  /// In en, this message translates to:
  /// **'Edit event'**
  String get alleycatAdminEditEvent;

  /// Title/action label for scanning QR codes
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get alleycatScanTitle;

  /// Event/checkpoint name field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get alleycatAdminNameLabel;

  /// Event/checkpoint description field label
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get alleycatAdminDescriptionLabel;

  /// Event start field label
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get alleycatAdminStartLabel;

  /// Event end field label
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get alleycatAdminEndLabel;

  /// QR switch subtitle while editable
  ///
  /// In en, this message translates to:
  /// **'Riders need a staff scan.'**
  String get alleycatAdminQrStaffScanHint;

  /// QR switch subtitle when locked
  ///
  /// In en, this message translates to:
  /// **'Locked: the event is no longer a draft.'**
  String get alleycatAdminQrLockedHint;

  /// Note explaining when the QR switch can be changed
  ///
  /// In en, this message translates to:
  /// **'QR is set when the event is created or while it is a draft.'**
  String get alleycatAdminQrLockedNote;

  /// Label for the event route-type selector
  ///
  /// In en, this message translates to:
  /// **'Route type'**
  String get alleycatAdminRouteType;

  /// Route type option: loop (start is the finish)
  ///
  /// In en, this message translates to:
  /// **'Loop'**
  String get alleycatAdminRouteLoop;

  /// Route type option: point-to-point (start and finish differ)
  ///
  /// In en, this message translates to:
  /// **'Point-to-point'**
  String get alleycatAdminRoutePointToPoint;

  /// Route type subtitle while editable
  ///
  /// In en, this message translates to:
  /// **'Loop: finish is the start. Point-to-point: finish is a distinct checkpoint.'**
  String get alleycatAdminRouteHint;

  /// Route type subtitle when locked
  ///
  /// In en, this message translates to:
  /// **'Locked: the event is no longer a draft.'**
  String get alleycatAdminRouteLockedHint;

  /// Save button in event edit mode
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get alleycatAdminSaveChanges;

  /// Hint shown while creating an event
  ///
  /// In en, this message translates to:
  /// **'Save the event to add checkpoints and staff.'**
  String get alleycatAdminSaveEventHint;

  /// Section header for the checkpoint list
  ///
  /// In en, this message translates to:
  /// **'Checkpoints'**
  String get alleycatAdminStationsSection;

  /// Checkpoint list load failure
  ///
  /// In en, this message translates to:
  /// **'Could not load checkpoints.\n{error}'**
  String alleycatCheckpointsLoadError(String error);

  /// Empty checkpoint list
  ///
  /// In en, this message translates to:
  /// **'No checkpoints yet.'**
  String get alleycatAdminNoStations;

  /// Section header for the staff list
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get alleycatAdminStaffSection;

  /// Staff list load failure
  ///
  /// In en, this message translates to:
  /// **'Could not load staff: {error}'**
  String alleycatAdminStaffLoadError(String error);

  /// Empty staff list
  ///
  /// In en, this message translates to:
  /// **'No staff assigned.'**
  String get alleycatAdminNoStaff;

  /// Add button tooltip
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get alleycatAdminAdd;

  /// Shown when an event date is not set
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get alleycatAdminNoDate;

  /// Checkpoint summary line in the admin editor
  ///
  /// In en, this message translates to:
  /// **'Radius {radius} m · order {order} · {qr}'**
  String alleycatAdminCheckpointMeta(int radius, int order, String qr);

  /// Inline QR label: inherits the event switch
  ///
  /// In en, this message translates to:
  /// **'inherits QR'**
  String get alleycatQrInheritInline;

  /// Inline QR label: requires a staff scan
  ///
  /// In en, this message translates to:
  /// **'requires QR'**
  String get alleycatQrRequireInline;

  /// Inline QR label: QR disabled
  ///
  /// In en, this message translates to:
  /// **'no QR'**
  String get alleycatQrDisableInline;

  /// Staff scope option: all checkpoints
  ///
  /// In en, this message translates to:
  /// **'Whole event'**
  String get alleycatAdminScopeAll;

  /// Staff scope option: a single checkpoint
  ///
  /// In en, this message translates to:
  /// **'Checkpoint'**
  String get alleycatAdminScopeStation;

  /// Staff row showing the assigned checkpoint name
  ///
  /// In en, this message translates to:
  /// **'Checkpoint: {name}'**
  String alleycatAdminScopeStationNamed(String name);

  /// Snack after publishing an event
  ///
  /// In en, this message translates to:
  /// **'Event published.'**
  String get alleycatAdminEventPublished;

  /// Snack when publishing fails
  ///
  /// In en, this message translates to:
  /// **'Could not publish the event.'**
  String get alleycatAdminPublishFailed;

  /// Checkpoint editor title in edit mode
  ///
  /// In en, this message translates to:
  /// **'Edit checkpoint'**
  String get alleycatAdminEditStation;

  /// Checkpoint editor title in create mode
  ///
  /// In en, this message translates to:
  /// **'New checkpoint'**
  String get alleycatAdminNewStation;

  /// Validation: checkpoint location required
  ///
  /// In en, this message translates to:
  /// **'Choose a location for the checkpoint.'**
  String get alleycatAdminStationLocationRequired;

  /// Validation: checkpoint sort order
  ///
  /// In en, this message translates to:
  /// **'Order must be a number.'**
  String get alleycatAdminStationOrderInvalid;

  /// Snack when saving a checkpoint fails
  ///
  /// In en, this message translates to:
  /// **'Could not save the checkpoint. Check the data.'**
  String get alleycatAdminStationSaveFailed;

  /// Checkpoint radius label
  ///
  /// In en, this message translates to:
  /// **'Radius: {meters} m'**
  String alleycatAdminRadiusLabel(int meters);

  /// Checkpoint sort-order field label
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get alleycatAdminOrderLabel;

  /// Switch marking a checkpoint as start/finish
  ///
  /// In en, this message translates to:
  /// **'Is the start / finish'**
  String get alleycatAdminIsStart;

  /// Switch marking a checkpoint as the finish (point-to-point)
  ///
  /// In en, this message translates to:
  /// **'Is the finish'**
  String get alleycatAdminIsFinish;

  /// Label shown next to the start/finish checkpoint
  ///
  /// In en, this message translates to:
  /// **'Start / Finish'**
  String get alleycatInicioMeta;

  /// Label for the start checkpoint of a point-to-point route
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get alleycatInicio;

  /// Label for the finish checkpoint of a point-to-point route
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get alleycatMeta;

  /// Section label for the checkpoint QR override
  ///
  /// In en, this message translates to:
  /// **'QR at this checkpoint'**
  String get alleycatAdminQrOnStation;

  /// Save button in the checkpoint editor
  ///
  /// In en, this message translates to:
  /// **'Save checkpoint'**
  String get alleycatAdminSaveStation;

  /// Shown when a checkpoint has no location yet
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get alleycatAdminNoLocation;

  /// Checkpoint QR segmented option: inherit
  ///
  /// In en, this message translates to:
  /// **'Inherit'**
  String get alleycatQrInheritShort;

  /// Checkpoint QR label: required
  ///
  /// In en, this message translates to:
  /// **'Requires QR'**
  String get alleycatQrRequired;

  /// Checkpoint QR label: disabled
  ///
  /// In en, this message translates to:
  /// **'No QR'**
  String get alleycatQrDisabled;

  /// Checkpoint picker QR label: inherited from the event
  ///
  /// In en, this message translates to:
  /// **'Inherited QR'**
  String get alleycatQrInherited;

  /// Location picker sheet title
  ///
  /// In en, this message translates to:
  /// **'Choose location'**
  String get alleycatAdminPickLocation;

  /// Location picker mode: pasted link
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get alleycatAdminLinkTab;

  /// Location picker mode: raw coordinates
  ///
  /// In en, this message translates to:
  /// **'lat,lng'**
  String get alleycatAdminCoordsTab;

  /// Location picker mode: map crosshair
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get alleycatAdminMapTab;

  /// Location picker link-mode instructions
  ///
  /// In en, this message translates to:
  /// **'Paste a Google Maps link or coordinates.'**
  String get alleycatAdminLinkHint;

  /// Location picker coordinates-mode instructions
  ///
  /// In en, this message translates to:
  /// **'Enter coordinates separated by a comma.'**
  String get alleycatAdminCoordsHint;

  /// Validation: empty location input
  ///
  /// In en, this message translates to:
  /// **'Paste a link or coordinates.'**
  String get alleycatAdminPastePrompt;

  /// Validation: location input could not be parsed
  ///
  /// In en, this message translates to:
  /// **'Could not read the coordinates.'**
  String get alleycatAdminResolveFailed;

  /// Location picker permission denial
  ///
  /// In en, this message translates to:
  /// **'Location permission denied.'**
  String get alleycatAdminLocationDenied;

  /// Location picker GPS failure
  ///
  /// In en, this message translates to:
  /// **'Could not get your location.'**
  String get alleycatAdminLocationUnavailable;

  /// Resolved coordinates preview
  ///
  /// In en, this message translates to:
  /// **'Coordinates: {coords}'**
  String alleycatAdminCoordinates(String coords);

  /// Location picker resolve button
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get alleycatAdminResolve;

  /// Location picker use button
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get alleycatAdminUse;

  /// Location picker map-mode instructions
  ///
  /// In en, this message translates to:
  /// **'Center the map under the crosshair and confirm.'**
  String get alleycatAdminMapHint;

  /// Confirm the map crosshair location
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get alleycatAdminUseThisLocation;

  /// Snack when staff assignment fails
  ///
  /// In en, this message translates to:
  /// **'Could not assign the staff member.'**
  String get alleycatAdminAssignStaffFailed;

  /// Staff scope dialog title
  ///
  /// In en, this message translates to:
  /// **'Scope for {username}'**
  String alleycatAdminScopeDialogTitle(String username);

  /// Staff scope dialog option: a single checkpoint
  ///
  /// In en, this message translates to:
  /// **'One checkpoint'**
  String get alleycatAdminScopeOneStation;

  /// Assign staff confirm button
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get alleycatAdminAssign;

  /// Staff picker title
  ///
  /// In en, this message translates to:
  /// **'Add staff'**
  String get alleycatAdminAddStaff;

  /// Staff picker search field hint
  ///
  /// In en, this message translates to:
  /// **'Search by user…'**
  String get alleycatAdminSearchUserHint;

  /// Staff picker empty state
  ///
  /// In en, this message translates to:
  /// **'Search for a user to assign to the event.'**
  String get alleycatAdminSearchUserPrompt;

  /// Camera permission rationale
  ///
  /// In en, this message translates to:
  /// **'We need camera access to scan the rider\'\'s QR code.'**
  String get alleycatScanCameraRationale;

  /// Camera permission settings dialog title
  ///
  /// In en, this message translates to:
  /// **'Camera permission'**
  String get alleycatScanCameraSettingsTitle;

  /// Camera permission settings dialog body
  ///
  /// In en, this message translates to:
  /// **'The camera is blocked. Open it in Settings to scan QR codes.'**
  String get alleycatScanCameraSettingsBody;

  /// Camera permission settings dialog action
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get alleycatScanCameraSettingsAction;

  /// Scanner GPS fix failure
  ///
  /// In en, this message translates to:
  /// **'Could not get your location. Try again.'**
  String get alleycatScanLocationError;

  /// Scanner transport failure / error result
  ///
  /// In en, this message translates to:
  /// **'Connection error. Try again.'**
  String get alleycatScanNetworkError;

  /// Scanner camera unavailable panel
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable'**
  String get alleycatScanCameraUnavailable;

  /// Scanner camera denied panel
  ///
  /// In en, this message translates to:
  /// **'Camera permission denied'**
  String get alleycatScanCameraDenied;

  /// Scanner torch on tooltip
  ///
  /// In en, this message translates to:
  /// **'Turn on flashlight'**
  String get alleycatScanTorchOn;

  /// Scanner torch off tooltip
  ///
  /// In en, this message translates to:
  /// **'Turn off flashlight'**
  String get alleycatScanTorchOff;

  /// Scanner overlay title when no checkpoint name is provided
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code'**
  String get alleycatScanPrompt;

  /// Scanner overlay hint
  ///
  /// In en, this message translates to:
  /// **'Point at the rider\'\'s arrival QR code.'**
  String get alleycatScanHint;

  /// Scanner processing banner
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get alleycatScanProcessing;

  /// Confirmation shown after a staff scan / on the participant QR
  ///
  /// In en, this message translates to:
  /// **'Check-in confirmed'**
  String get alleycatCheckInConfirmed;

  /// Scan result: checkpoint was already confirmed
  ///
  /// In en, this message translates to:
  /// **'Already confirmed'**
  String get alleycatScanAlreadyConfirmed;

  /// Scan result: rider has not arrived
  ///
  /// In en, this message translates to:
  /// **'The rider has not arrived at this checkpoint'**
  String get alleycatScanNotArrived;

  /// Scan result: invalid QR code
  ///
  /// In en, this message translates to:
  /// **'Invalid code'**
  String get alleycatScanInvalidCode;

  /// Scan result: caller is not staff
  ///
  /// In en, this message translates to:
  /// **'You are not staff for this event'**
  String get alleycatScanNotStaff;

  /// Scan result: staff tried to confirm their own run
  ///
  /// In en, this message translates to:
  /// **'You cannot scan your own QR'**
  String get alleycatScanOwnRun;

  /// Scan result / QR state: event window closed
  ///
  /// In en, this message translates to:
  /// **'The event is closed'**
  String get alleycatScanEventClosed;

  /// Scan result: code outside the ±1 window
  ///
  /// In en, this message translates to:
  /// **'The code is outside the window'**
  String get alleycatScanNotInWindow;

  /// Staff scanner entry when the caller has no staff scope
  ///
  /// In en, this message translates to:
  /// **'You are not staff for this event.'**
  String get alleycatStaffNotStaff;

  /// Staff entry for a non-QR event
  ///
  /// In en, this message translates to:
  /// **'This event does not use QR'**
  String get alleycatStaffQrDisabledTitle;

  /// Staff entry for a non-QR event (body)
  ///
  /// In en, this message translates to:
  /// **'Checkpoints are confirmed by GPS; no scan is needed.'**
  String get alleycatStaffQrDisabledBody;

  /// Checkpoint picker empty state
  ///
  /// In en, this message translates to:
  /// **'There are no checkpoints to scan.'**
  String get alleycatScanNoCheckpoints;

  /// Checkpoint summary line in the staff picker
  ///
  /// In en, this message translates to:
  /// **'Radius {radius} m · {qr}'**
  String alleycatCheckpointMeta(int radius, String qr);

  /// QR sheet: participant has not arrived yet
  ///
  /// In en, this message translates to:
  /// **'You must arrive first'**
  String get alleycatQrMustArrive;

  /// QR sheet: approach the checkpoint
  ///
  /// In en, this message translates to:
  /// **'Get closer to {checkpoint} to generate your check-in code.'**
  String alleycatQrApproach(String checkpoint);

  /// QR sheet: event closed caption
  ///
  /// In en, this message translates to:
  /// **'Checkpoints can no longer be confirmed.'**
  String get alleycatQrEventClosedCaption;

  /// QR sheet: QR disabled for this checkpoint
  ///
  /// In en, this message translates to:
  /// **'QR check-in disabled'**
  String get alleycatQrDisabledTitle;

  /// QR sheet: QR disabled caption
  ///
  /// In en, this message translates to:
  /// **'This checkpoint does not require a QR scan.'**
  String get alleycatQrDisabledCaption;

  /// QR sheet: instructions while the rotating code is shown
  ///
  /// In en, this message translates to:
  /// **'Show this code to staff to confirm your arrival.'**
  String get alleycatQrShowStaff;

  /// Label under the pulsating check-in QR glyph
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get alleycatQrCheckIn;

  /// Label under the pulsating start-card QR before the rider registers (registers and checks in)
  ///
  /// In en, this message translates to:
  /// **'Register and Check In'**
  String get alleycatQrRegisterCheckIn;

  /// QR sheet title when the rally was abandoned (no code can be shown)
  ///
  /// In en, this message translates to:
  /// **'Abandoned'**
  String get alleycatQrAbandonedTitle;

  /// QR sheet body when the rally was abandoned
  ///
  /// In en, this message translates to:
  /// **'You abandoned the rally. The code can no longer be shown.'**
  String get alleycatQrAbandonedCaption;

  /// QR sheet title when the current fix is outside the checkpoint radius
  ///
  /// In en, this message translates to:
  /// **'Move to the station'**
  String get alleycatQrOutsideRadiusTitle;

  /// QR sheet body when the current fix is outside the checkpoint radius
  ///
  /// In en, this message translates to:
  /// **'Return to the checkpoint to show your code.'**
  String get alleycatQrOutsideRadiusCaption;

  /// QR sheet title when the current fix is too imprecise to gate the code
  ///
  /// In en, this message translates to:
  /// **'Weak GPS signal'**
  String get alleycatQrAccuracyLowTitle;

  /// QR sheet body when the current fix is too imprecise
  ///
  /// In en, this message translates to:
  /// **'Wait for a better signal to show the code.'**
  String get alleycatQrAccuracyLowCaption;

  /// Compact finish-QR button label
  ///
  /// In en, this message translates to:
  /// **'Finish QR'**
  String get alleycatQrFinishShort;

  /// Finish-QR button label
  ///
  /// In en, this message translates to:
  /// **'Show finish QR'**
  String get alleycatQrFinish;

  /// Arrival row before the arrival time is known
  ///
  /// In en, this message translates to:
  /// **'QR check-in pending'**
  String get alleycatQrPending;

  /// Arrival row with the GPS arrival time
  ///
  /// In en, this message translates to:
  /// **'Arrival {time} · QR check-in'**
  String alleycatQrArrivalWithTime(String time);

  /// Home header admin console tooltip
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get alleycatAdminEntry;

  /// Home header staff scanner tooltip
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get alleycatStaffEntry;

  /// Bottom sheet listing the events the user works as staff
  ///
  /// In en, this message translates to:
  /// **'Staff events'**
  String get alleycatStaffEvents;

  /// Fallback event name when the joined name is missing
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get alleycatEventFallback;

  /// Fallback display name when removing a staff member with no profile name
  ///
  /// In en, this message translates to:
  /// **'this user'**
  String get alleycatAdminThisUser;

  /// Title of the read-only admin event detail screen
  ///
  /// In en, this message translates to:
  /// **'Event detail'**
  String get alleycatAdminEventDetailTitle;

  /// Section header for the registered players on the event detail
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get alleycatAdminRegisteredSection;

  /// Empty registered players list on the event detail
  ///
  /// In en, this message translates to:
  /// **'No registered players yet.'**
  String get alleycatAdminNoRegistered;

  /// Status for a registered player who has not finished
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get alleycatAdminInProgress;

  /// Event detail meta chip when QR check-in is disabled
  ///
  /// In en, this message translates to:
  /// **'QR inactive'**
  String get alleycatAdminQrInactive;

  /// Title of the dialog shown when leaving a create flow with unsaved input
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get alleycatAdminSaveDraftTitle;

  /// Message of the unsaved-create dialog
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Save the event as a draft before leaving?'**
  String get alleycatAdminSaveDraftMessage;

  /// Confirm action that saves the in-progress event as a draft
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get alleycatAdminSaveDraftConfirm;

  /// Action that leaves the create flow without saving
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get alleycatAdminSaveDraftDiscard;

  /// Title of the abandon safety guard shown before leaving an active run
  ///
  /// In en, this message translates to:
  /// **'BEWARE'**
  String get alleycatAbandonTitle;

  /// Body of the abandon safety guard shown before leaving an active run
  ///
  /// In en, this message translates to:
  /// **'This counts as abandoning the AlleyCat. Go at your rhythm, chill.'**
  String get alleycatAbandonMessage;

  /// Confirm action of the abandon guard; quitting abandons the active run
  ///
  /// In en, this message translates to:
  /// **'Continue anyway?'**
  String get alleycatAbandonConfirm;

  /// Cancel action of the abandon guard; keeps the rider in the active run
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get alleycatAbandonStay;

  /// Red, background-less carousel action that abandons an active run
  ///
  /// In en, this message translates to:
  /// **'ABANDON'**
  String get alleycatAbandonButton;

  /// Red carousel status shown once the rider has abandoned the rally
  ///
  /// In en, this message translates to:
  /// **'YOU ABANDONED'**
  String get alleycatAbandoned;

  /// Shown when the abandon RPC fails
  ///
  /// In en, this message translates to:
  /// **'Could not abandon the race. Try again.'**
  String get alleycatAbandonFailed;

  /// Finish celebration title shown when the rider completes the rally
  ///
  /// In en, this message translates to:
  /// **'Congrats on finishing!'**
  String get alleycatFinishedTitle;

  /// Finish celebration body shown when the rider completes the rally
  ///
  /// In en, this message translates to:
  /// **'Thanks for participating.'**
  String get alleycatFinishedMessage;

  /// Title of the participation conditions shown on Register
  ///
  /// In en, this message translates to:
  /// **'Participation conditions'**
  String get alleycatJoinConditionsTitle;

  /// Participation conditions: public ride, abandoned ride is deleted, visits kept
  ///
  /// In en, this message translates to:
  /// **'Your ride will be public by default. If you quit mid-race, the ride is deleted and you are marked ABANDON. The stations you already visited are kept. Check-in locations are validated server-side for anti-cheat; participation is therefore not end-to-end encrypted.'**
  String get alleycatJoinConditionsMessage;

  /// Accept action of the participation conditions dialog
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get alleycatJoinConditionsConfirm;

  /// Title of the tracking-screen finish warning while a rally is active
  ///
  /// In en, this message translates to:
  /// **'You are in an AlleyCat'**
  String get alleycatFinishRouteTitle;

  /// Body of the tracking-screen finish warning while a rally is active
  ///
  /// In en, this message translates to:
  /// **'Finishing the route here quits the race: the ride is deleted and you are marked ABANDON. Visited stations are kept.'**
  String get alleycatFinishRouteMessage;

  /// Title shown when opening AlleyCat while a plain tracking ride is recording
  ///
  /// In en, this message translates to:
  /// **'Ride in progress'**
  String get alleycatRideActiveTitle;

  /// Body shown when opening AlleyCat while a plain tracking ride is recording
  ///
  /// In en, this message translates to:
  /// **'You have a ride in progress. Finish, trash, or cancel it before entering an AlleyCat.'**
  String get alleycatRideActiveMessage;

  /// Admin console status for a player who abandoned the rally
  ///
  /// In en, this message translates to:
  /// **'ABANDON'**
  String get alleycatAdminStatusAbandoned;

  /// Feed card label when a non-public ride route cannot be rendered
  ///
  /// In en, this message translates to:
  /// **'Route hidden — visible to the author only'**
  String get feedPrivateRoute;

  /// Settings label — profile visibility
  ///
  /// In en, this message translates to:
  /// **'Profile visibility'**
  String get profileVisibility;

  /// Onboarding and settings label — the unique username
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get handleLabel;

  /// Settings label — cosmetic tail style
  ///
  /// In en, this message translates to:
  /// **'Trail'**
  String get trailStyleSetting;

  /// Tail style name — fire/ember
  ///
  /// In en, this message translates to:
  /// **'Ember'**
  String get trailStyleFire;

  /// Tail style name — tron/light-saber
  ///
  /// In en, this message translates to:
  /// **'Saber'**
  String get trailStyleSaber;

  /// Tail style name — pulsating solid colour
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get trailStylePulse;

  /// Settings hint — premium tail style locked
  ///
  /// In en, this message translates to:
  /// **'Buy the cosmetic pack to unlock this trail'**
  String get tailPackLocked;

  /// Button — purchase the cosmetic tail pack
  ///
  /// In en, this message translates to:
  /// **'Unlock trail pack'**
  String get tailPackUnlock;

  /// Settings value — the cosmetic pack is owned
  ///
  /// In en, this message translates to:
  /// **'Trail pack owned'**
  String get tailPackOwned;

  /// Button — restore previous purchases
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// Title of the AlleyCat GPS scavenger-hunt minigame
  ///
  /// In en, this message translates to:
  /// **'AlleyCat'**
  String get alleycatTitle;

  /// Short explanation of the AlleyCat game
  ///
  /// In en, this message translates to:
  /// **'GPS stamp hunt: visit every station and come back to the start. Fastest wins!'**
  String get alleycatTagline;

  /// Error shown when the event list fails to load
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t load the AlleyCat events.'**
  String get alleycatLoadError;

  /// Empty state when there are no AlleyCat events
  ///
  /// In en, this message translates to:
  /// **'No AlleyCat events yet. Check back soon!'**
  String get alleycatNoEvents;

  /// Chip for an open AlleyCat event
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get alleycatLive;

  /// Chip for a finished AlleyCat event
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get alleycatFinished;

  /// Chip for a non-open (draft/cancelled) AlleyCat event
  ///
  /// In en, this message translates to:
  /// **'Not open'**
  String get alleycatNotOpen;

  /// All-caps status shown in place of the CTA once an AlleyCat run is finished
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get alleycatCompleted;

  /// Event card subtitle showing the number of checkpoints
  ///
  /// In en, this message translates to:
  /// **'{count} stations'**
  String alleycatStations(int count);

  /// Badge on an event card while the user has an active run
  ///
  /// In en, this message translates to:
  /// **'My run in progress'**
  String get alleycatMyRunActive;

  /// Badge on an event card showing the user's best finished time
  ///
  /// In en, this message translates to:
  /// **'My best time: {time}'**
  String alleycatMyRunFinished(String time);

  /// Button to leave the event detail screen
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get alleycatGoHome;

  /// Section header listing the event checkpoints
  ///
  /// In en, this message translates to:
  /// **'Rally manifest'**
  String get alleycatManifest;

  /// Section header of the event leaderboard
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get alleycatRankTitle;

  /// Primary button to join and start an AlleyCat run
  ///
  /// In en, this message translates to:
  /// **'Register (I\'\'m at the start)'**
  String get alleycatJoin;

  /// Hint below the join button
  ///
  /// In en, this message translates to:
  /// **'You must be physically at the start station to begin.'**
  String get alleycatJoinHint;

  /// Button to resume an active AlleyCat run
  ///
  /// In en, this message translates to:
  /// **'Continue my run'**
  String get alleycatContinue;

  /// Warning when joining away from the start checkpoint
  ///
  /// In en, this message translates to:
  /// **'You are {meters} km from the start. Get closer to the start area.'**
  String alleycatNotNearStart(String meters);

  /// Error when the start RPC fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t register the start: {error}'**
  String alleycatStartFailed(String error);

  /// Message when location permission is denied
  ///
  /// In en, this message translates to:
  /// **'Location access is required to take part in the rally.'**
  String get alleycatLocationDenied;

  /// Short label before the visited/total counter on the run screen
  ///
  /// In en, this message translates to:
  /// **'Stamps:'**
  String get alleycatStationsShort;

  /// Hint when all checkpoints are visited and the user must return to start
  ///
  /// In en, this message translates to:
  /// **'You stamped everything! Head back to the start to finish.'**
  String get alleycatBackToStart;

  /// Message when the finish attempt happens with remaining stations
  ///
  /// In en, this message translates to:
  /// **'You still have stations to stamp.'**
  String get alleycatRemainingStations;

  /// Persistent hint at the bottom of the run screen
  ///
  /// In en, this message translates to:
  /// **'The clock is running. Return to the start line when you are done.'**
  String get alleycatBackToStartHint;

  /// Snack shown after the rally ride is saved
  ///
  /// In en, this message translates to:
  /// **'Ride saved. Good rally!'**
  String get alleycatRideSavedNote;

  /// Snack shown right after registering at the start; the run happens on the event map
  ///
  /// In en, this message translates to:
  /// **'Rally started! Follow the map and stamp every station.'**
  String get alleycatRunStarted;

  /// Snack shown when resuming an active rally run
  ///
  /// In en, this message translates to:
  /// **'Resuming your rally. The clock is still running.'**
  String get alleycatRunResumed;

  /// Shown (PROD builds) when the anti-cheat gate blocks AlleyCat because mock location / emulator / root was detected
  ///
  /// In en, this message translates to:
  /// **'Rally unavailable: mock location or an untrusted device was detected. Disable fake GPS to take part.'**
  String get alleycatMockBlocked;

  /// Celebration message when the run finishes
  ///
  /// In en, this message translates to:
  /// **'Rally finished!'**
  String get alleycatResultTitle;

  /// Confirmation when a checkpoint stamp verifies
  ///
  /// In en, this message translates to:
  /// **'Stamp: {name}'**
  String alleycatStampDone(String name);

  /// Message when a stamp is rejected for being too soon
  ///
  /// In en, this message translates to:
  /// **'Too fast between stamps. Keep going and try again.'**
  String get alleycatStampTooSoon;

  /// Message when a stamp is rejected by the speed sanity check
  ///
  /// In en, this message translates to:
  /// **'Implausible movement detected.'**
  String get alleycatStampTooFast;

  /// Message when a stamp attempt is outside the checkpoint radius
  ///
  /// In en, this message translates to:
  /// **'Keep getting closer to the station.'**
  String get alleycatStampOutside;

  /// Message when GPS accuracy is too low to stamp
  ///
  /// In en, this message translates to:
  /// **'Imprecise GPS signal. Get closer.'**
  String get alleycatStampAccuracy;

  /// Generic message when a stamp RPC fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t verify the stamp. Retrying…'**
  String get alleycatStampError;

  /// Leaderboard summary line
  ///
  /// In en, this message translates to:
  /// **'{participants} participants · {finished} finishers'**
  String alleycatStats(int participants, int finished);

  /// Empty leaderboard message
  ///
  /// In en, this message translates to:
  /// **'No finishers in this rally yet.'**
  String get alleycatNoFinishers;

  /// Stamp text shown on the visited START station card (it has no previous location to split against)
  ///
  /// In en, this message translates to:
  /// **'START'**
  String get alleycatPartida;

  /// Title of the event map bottom panel listing the checkpoints
  ///
  /// In en, this message translates to:
  /// **'Rally stations'**
  String get alleycatStationsListTitle;

  /// Shown when registering cannot get a GPS fix (edge case)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t get your position. Check your GPS and try again.'**
  String get alleycatLocationUnavailable;

  /// Shown when the rider tries to leave an active run while the event is live
  ///
  /// In en, this message translates to:
  /// **'You can\'\'t leave mid-rally: finish the route or wait for the event to close.'**
  String get alleycatCannotLeave;

  /// Message when the event window closes while a run is active
  ///
  /// In en, this message translates to:
  /// **'The rally has ended. Your ride no longer counts for the leaderboard, but you can save it.'**
  String get alleycatEventEnded;

  /// Button that saves the recorded ride and leaves a closed event run
  ///
  /// In en, this message translates to:
  /// **'Save ride and exit'**
  String get alleycatSaveAndExit;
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
