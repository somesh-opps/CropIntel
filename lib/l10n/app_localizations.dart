import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_as.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('as'),
    Locale('bn'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('pa'),
    Locale('ta'),
    Locale('te'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'CropIntel'**
  String get appTitle;

  /// No description provided for @selectLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get selectLanguageTitle;

  /// No description provided for @selectLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language before login.'**
  String get selectLanguageSubtitle;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @loginWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get loginWelcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to continue with\nCropIntel AI'**
  String get loginSubtitle;

  /// No description provided for @loginEmailOrUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Email or Username'**
  String get loginEmailOrUsernameLabel;

  /// No description provided for @loginEmailOrUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Email or username'**
  String get loginEmailOrUsernameHint;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get loginPasswordHint;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get loginButton;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get loginForgotPassword;

  /// No description provided for @loginNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get loginNoAccount;

  /// No description provided for @loginSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get loginSignUp;

  /// No description provided for @loginEnterCredentialsError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your credentials.'**
  String get loginEnterCredentialsError;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed.'**
  String get loginFailed;

  /// No description provided for @homeHello.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeHello(String name);

  /// No description provided for @homeHowAssist.
  ///
  /// In en, this message translates to:
  /// **'How can I assist you right now?'**
  String get homeHowAssist;

  /// No description provided for @homeTalkWithCropIntel.
  ///
  /// In en, this message translates to:
  /// **'Talk with\nCropIntel'**
  String get homeTalkWithCropIntel;

  /// No description provided for @homeChatWithCropIntel.
  ///
  /// In en, this message translates to:
  /// **'Chat with\nCropIntel'**
  String get homeChatWithCropIntel;

  /// No description provided for @homeSearchByImage.
  ///
  /// In en, this message translates to:
  /// **'Search By\nImage'**
  String get homeSearchByImage;

  /// No description provided for @homeFarmNews.
  ///
  /// In en, this message translates to:
  /// **'Farm News'**
  String get homeFarmNews;

  /// No description provided for @homeRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get homeRefresh;

  /// No description provided for @homeNoNews.
  ///
  /// In en, this message translates to:
  /// **'No news available at the moment.'**
  String get homeNoNews;

  /// No description provided for @homeTapToReadFullArticle.
  ///
  /// In en, this message translates to:
  /// **'Tap to read full article'**
  String get homeTapToReadFullArticle;

  /// No description provided for @homeTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get homeTryAgain;

  /// No description provided for @homeFailedToLoadNews.
  ///
  /// In en, this message translates to:
  /// **'Failed to load news'**
  String get homeFailedToLoadNews;

  /// No description provided for @homeNewsConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the news server.\nMake sure the backend is running on port 5000.'**
  String get homeNewsConnectionError;

  /// No description provided for @catDiseaseAlert.
  ///
  /// In en, this message translates to:
  /// **'Disease Alert'**
  String get catDiseaseAlert;

  /// No description provided for @catWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get catWeather;

  /// No description provided for @catMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get catMarket;

  /// No description provided for @catFertilizer.
  ///
  /// In en, this message translates to:
  /// **'Fertilizer'**
  String get catFertilizer;

  /// No description provided for @catSeasonalTips.
  ///
  /// In en, this message translates to:
  /// **'Seasonal Tips'**
  String get catSeasonalTips;

  /// No description provided for @catPestControl.
  ///
  /// In en, this message translates to:
  /// **'Pest Control'**
  String get catPestControl;

  /// No description provided for @catTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get catTechnology;

  /// No description provided for @catSoilHealth.
  ///
  /// In en, this message translates to:
  /// **'Soil Health'**
  String get catSoilHealth;

  /// No description provided for @weatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weatherTitle;

  /// No description provided for @weatherSectionAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get weatherSectionAlerts;

  /// No description provided for @weatherSectionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get weatherSectionToday;

  /// No description provided for @weatherSectionForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get weatherSectionForecast;

  /// No description provided for @weatherErrorLoadProfile.
  ///
  /// In en, this message translates to:
  /// **'Unable to load profile.'**
  String get weatherErrorLoadProfile;

  /// No description provided for @weatherErrorSetRegion.
  ///
  /// In en, this message translates to:
  /// **'Please set your Region/State in Personalization to view weather.'**
  String get weatherErrorSetRegion;

  /// No description provided for @weatherErrorLoadWeather.
  ///
  /// In en, this message translates to:
  /// **'Failed to load weather.'**
  String get weatherErrorLoadWeather;

  /// No description provided for @weatherNoCurrentData.
  ///
  /// In en, this message translates to:
  /// **'No current weather data.'**
  String get weatherNoCurrentData;

  /// No description provided for @weatherCurrentConditions.
  ///
  /// In en, this message translates to:
  /// **'Current conditions'**
  String get weatherCurrentConditions;

  /// No description provided for @weatherFeelsNoValue.
  ///
  /// In en, this message translates to:
  /// **'Feels —'**
  String get weatherFeelsNoValue;

  /// No description provided for @weatherFeels.
  ///
  /// In en, this message translates to:
  /// **'Feels {temp}°C'**
  String weatherFeels(int temp);

  /// No description provided for @weatherMetricTemp.
  ///
  /// In en, this message translates to:
  /// **'Temp'**
  String get weatherMetricTemp;

  /// No description provided for @weatherMetricHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get weatherMetricHumidity;

  /// No description provided for @weatherMetricWind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get weatherMetricWind;

  /// No description provided for @weatherNoForecastData.
  ///
  /// In en, this message translates to:
  /// **'No forecast data.'**
  String get weatherNoForecastData;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain {pop}'**
  String weatherRain(String pop);

  /// No description provided for @weatherAlertFallback.
  ///
  /// In en, this message translates to:
  /// **'Weather Alert'**
  String get weatherAlertFallback;

  /// No description provided for @newsReadFullArticle.
  ///
  /// In en, this message translates to:
  /// **'Read Full Article'**
  String get newsReadFullArticle;

  /// No description provided for @newsOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Open Full Website'**
  String get newsOpenWebsite;

  /// No description provided for @newsPoweredBy.
  ///
  /// In en, this message translates to:
  /// **'Powered by GNews · CropIntel'**
  String get newsPoweredBy;

  /// No description provided for @newsSourcePoweredBy.
  ///
  /// In en, this message translates to:
  /// **'Source: {source} · Powered by GNews'**
  String newsSourcePoweredBy(String source);

  /// No description provided for @profileMyProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get profileMyProfileTitle;

  /// No description provided for @profileEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get profileEditButton;

  /// No description provided for @profileSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSaveButton;

  /// No description provided for @profileSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Profile saved!'**
  String get profileSavedToast;

  /// No description provided for @profileIdPrefix.
  ///
  /// In en, this message translates to:
  /// **'ID: {id}'**
  String profileIdPrefix(String id);

  /// No description provided for @profileAccountDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Account Details'**
  String get profileAccountDetailsSection;

  /// No description provided for @profilePreferencesSection.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profilePreferencesSection;

  /// No description provided for @profileLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguageTitle;

  /// No description provided for @profileLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change app language'**
  String get profileLanguageSubtitle;

  /// No description provided for @profileUserIdLabel.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get profileUserIdLabel;

  /// No description provided for @profileFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get profileFullNameLabel;

  /// No description provided for @profileEmailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get profileEmailAddressLabel;

  /// No description provided for @profilePhoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get profilePhoneNumberLabel;

  /// No description provided for @profileLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get profileLocationLabel;

  /// No description provided for @profileEditPreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Preferences'**
  String get profileEditPreferencesTitle;

  /// No description provided for @profileEditPreferencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gender · Age · Category'**
  String get profileEditPreferencesSubtitle;

  /// No description provided for @profileSignOutButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get profileSignOutButton;

  /// No description provided for @profileReadOnlyBadge.
  ///
  /// In en, this message translates to:
  /// **'READ ONLY'**
  String get profileReadOnlyBadge;

  /// No description provided for @profilePhotoUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated!'**
  String get profilePhotoUpdatedToast;

  /// No description provided for @profileUploadFailedToast.
  ///
  /// In en, this message translates to:
  /// **'Upload failed'**
  String get profileUploadFailedToast;

  /// No description provided for @profileErrorToast.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String profileErrorToast(String error);

  /// No description provided for @chatHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'CropIntel AI'**
  String get chatHeaderTitle;

  /// No description provided for @chatWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CropIntel'**
  String get chatWelcomeTitle;

  /// No description provided for @chatWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello! I\'m CropIntel AI 🌿\nHow can I help you with your crops today?'**
  String get chatWelcomeMessage;

  /// No description provided for @chatNewChatTitle.
  ///
  /// In en, this message translates to:
  /// **'New Chat'**
  String get chatNewChatTitle;

  /// No description provided for @chatNewChatButton.
  ///
  /// In en, this message translates to:
  /// **'New Chat'**
  String get chatNewChatButton;

  /// No description provided for @chatTitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatTitleFallback;

  /// No description provided for @chatRecentLabel.
  ///
  /// In en, this message translates to:
  /// **'RECENT'**
  String get chatRecentLabel;

  /// No description provided for @chatHintAskAboutCrops.
  ///
  /// In en, this message translates to:
  /// **'Ask about your crops...'**
  String get chatHintAskAboutCrops;

  /// No description provided for @chatFarmerFallback.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get chatFarmerFallback;

  /// No description provided for @chatCountChats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chat} other{{count} chats}}'**
  String chatCountChats(int count);

  /// No description provided for @chatSorryNoResponse.
  ///
  /// In en, this message translates to:
  /// **'Sorry, I could not generate a response.'**
  String get chatSorryNoResponse;

  /// No description provided for @chatAiServerHttpError.
  ///
  /// In en, this message translates to:
  /// **'The AI server returned an error (HTTP {code}). Please try again.'**
  String chatAiServerHttpError(int code);

  /// No description provided for @chatAiServerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the AI server. Make sure the local server is running and accessible on this network.'**
  String get chatAiServerUnreachable;

  /// No description provided for @chatErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred: {error}'**
  String chatErrorOccurred(String error);

  /// No description provided for @chatAnalyzePlantImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyze Plant Image'**
  String get chatAnalyzePlantImageTitle;

  /// No description provided for @chatAnalyzePlantImageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select a photo of your plant for AI disease diagnosis'**
  String get chatAnalyzePlantImageSubtitle;

  /// No description provided for @chatTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get chatTakePhoto;

  /// No description provided for @chatChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chatChooseFromGallery;

  /// No description provided for @chatPlantDiseaseScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plant Disease Scan'**
  String get chatPlantDiseaseScanTitle;

  /// No description provided for @chatNoDiagnosisReturned.
  ///
  /// In en, this message translates to:
  /// **'No diagnosis returned.'**
  String get chatNoDiagnosisReturned;

  /// No description provided for @chatAnalyzeImageHttpError.
  ///
  /// In en, this message translates to:
  /// **'Error analyzing image (HTTP {code}).\nPlease check the server logs.'**
  String chatAnalyzeImageHttpError(int code);

  /// No description provided for @chatImagePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Image Preview'**
  String get chatImagePreviewTitle;

  /// No description provided for @chatAddInstructionLabel.
  ///
  /// In en, this message translates to:
  /// **'Add instructions (optional)'**
  String get chatAddInstructionLabel;

  /// No description provided for @chatInstructionPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'E.g., \"Check for disease\", \"What crop is this?\"...'**
  String get chatInstructionPlaceholder;

  /// No description provided for @chatCancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get chatCancelButton;

  /// No description provided for @chatSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSendButton;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password in a few steps.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @forgotPasswordEmailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get forgotPasswordEmailAddressLabel;

  /// No description provided for @forgotPasswordSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get forgotPasswordSendOtp;

  /// No description provided for @forgotPasswordEnter6DigitCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get forgotPasswordEnter6DigitCode;

  /// No description provided for @forgotPasswordResendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get forgotPasswordResendOtp;

  /// No description provided for @forgotPasswordVerifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get forgotPasswordVerifyOtp;

  /// No description provided for @forgotPasswordNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get forgotPasswordNewPasswordLabel;

  /// No description provided for @forgotPasswordConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get forgotPasswordConfirmPasswordLabel;

  /// No description provided for @forgotPasswordResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get forgotPasswordResetPassword;

  /// No description provided for @forgotPasswordBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get forgotPasswordBackToLogin;

  /// No description provided for @forgotPasswordErrorEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email.'**
  String get forgotPasswordErrorEnterEmail;

  /// No description provided for @forgotPasswordErrorSendOtpFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send OTP.'**
  String get forgotPasswordErrorSendOtpFailed;

  /// No description provided for @forgotPasswordErrorEnterCompleteOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter the complete OTP.'**
  String get forgotPasswordErrorEnterCompleteOtp;

  /// No description provided for @forgotPasswordErrorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP.'**
  String get forgotPasswordErrorInvalidOtp;

  /// No description provided for @forgotPasswordErrorFillBothPasswords.
  ///
  /// In en, this message translates to:
  /// **'Please fill in both password fields.'**
  String get forgotPasswordErrorFillBothPasswords;

  /// No description provided for @forgotPasswordErrorPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get forgotPasswordErrorPasswordsDoNotMatch;

  /// No description provided for @forgotPasswordErrorPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get forgotPasswordErrorPasswordTooShort;

  /// No description provided for @forgotPasswordErrorResetFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to reset password.'**
  String get forgotPasswordErrorResetFailed;

  /// No description provided for @signupTitleCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signupTitleCreateAccount;

  /// No description provided for @signupTitleVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify Email'**
  String get signupTitleVerifyEmail;

  /// No description provided for @signupSubtitleCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account to get started.'**
  String get signupSubtitleCreateAccount;

  /// No description provided for @signupSubtitleOtpSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent an OTP to {email}'**
  String signupSubtitleOtpSentTo(String email);

  /// No description provided for @signupButtonSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get signupButtonSendOtp;

  /// No description provided for @signupButtonCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signupButtonCreateAccount;

  /// No description provided for @signupBackToEditDetails.
  ///
  /// In en, this message translates to:
  /// **'Back to edit details'**
  String get signupBackToEditDetails;

  /// No description provided for @signupAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get signupAlreadyHaveAccount;

  /// No description provided for @signupLoginLink.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get signupLoginLink;

  /// No description provided for @signupFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get signupFullNameLabel;

  /// No description provided for @signupFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get signupFullNameHint;

  /// No description provided for @signupUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get signupUsernameLabel;

  /// No description provided for @signupUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a username'**
  String get signupUsernameHint;

  /// No description provided for @signupEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signupEmailLabel;

  /// No description provided for @signupEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get signupEmailHint;

  /// No description provided for @signupPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get signupPasswordHint;

  /// No description provided for @signupErrorFillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get signupErrorFillAllFields;

  /// No description provided for @signupErrorRegistrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed.'**
  String get signupErrorRegistrationFailed;

  /// No description provided for @personalizationStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String personalizationStepLabel(int step, int total);

  /// No description provided for @personalizationSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get personalizationSkip;

  /// No description provided for @personalizationSkipPersonalization.
  ///
  /// In en, this message translates to:
  /// **'Skip Personalization'**
  String get personalizationSkipPersonalization;

  /// No description provided for @personalizationSaveFinishButton.
  ///
  /// In en, this message translates to:
  /// **'Save & Finish'**
  String get personalizationSaveFinishButton;

  /// No description provided for @personalizationBasicInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get personalizationBasicInfoTitle;

  /// No description provided for @personalizationBasicInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us a bit about you.'**
  String get personalizationBasicInfoSubtitle;

  /// No description provided for @personalizationYourAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Age'**
  String get personalizationYourAgeLabel;

  /// No description provided for @personalizationAgeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your age'**
  String get personalizationAgeHint;

  /// No description provided for @personalizationGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get personalizationGenderLabel;

  /// No description provided for @personalizationGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get personalizationGenderMale;

  /// No description provided for @personalizationGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get personalizationGenderFemale;

  /// No description provided for @personalizationGenderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get personalizationGenderOther;

  /// No description provided for @personalizationPrimaryCropTitle.
  ///
  /// In en, this message translates to:
  /// **'Primary Crop'**
  String get personalizationPrimaryCropTitle;

  /// No description provided for @personalizationPrimaryCropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select the crop you grow most.'**
  String get personalizationPrimaryCropSubtitle;

  /// No description provided for @personalizationCropRiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Rice'**
  String get personalizationCropRiceLabel;

  /// No description provided for @personalizationCropRiceDesc.
  ///
  /// In en, this message translates to:
  /// **'Paddy and rice cultivation'**
  String get personalizationCropRiceDesc;

  /// No description provided for @personalizationCropWheatLabel.
  ///
  /// In en, this message translates to:
  /// **'Wheat'**
  String get personalizationCropWheatLabel;

  /// No description provided for @personalizationCropWheatDesc.
  ///
  /// In en, this message translates to:
  /// **'Wheat and similar cereals'**
  String get personalizationCropWheatDesc;

  /// No description provided for @personalizationCropMaizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Maize'**
  String get personalizationCropMaizeLabel;

  /// No description provided for @personalizationCropMaizeDesc.
  ///
  /// In en, this message translates to:
  /// **'Corn and maize crops'**
  String get personalizationCropMaizeDesc;

  /// No description provided for @personalizationCropSugarcaneLabel.
  ///
  /// In en, this message translates to:
  /// **'Sugarcane'**
  String get personalizationCropSugarcaneLabel;

  /// No description provided for @personalizationCropSugarcaneDesc.
  ///
  /// In en, this message translates to:
  /// **'Sugarcane cultivation'**
  String get personalizationCropSugarcaneDesc;

  /// No description provided for @personalizationCropCottonLabel.
  ///
  /// In en, this message translates to:
  /// **'Cotton'**
  String get personalizationCropCottonLabel;

  /// No description provided for @personalizationCropCottonDesc.
  ///
  /// In en, this message translates to:
  /// **'Cotton crop'**
  String get personalizationCropCottonDesc;

  /// No description provided for @personalizationCropPulsesLabel.
  ///
  /// In en, this message translates to:
  /// **'Pulses'**
  String get personalizationCropPulsesLabel;

  /// No description provided for @personalizationCropPulsesDesc.
  ///
  /// In en, this message translates to:
  /// **'Lentils, beans, and pulses'**
  String get personalizationCropPulsesDesc;

  /// No description provided for @personalizationCropOilseedsLabel.
  ///
  /// In en, this message translates to:
  /// **'Oilseeds'**
  String get personalizationCropOilseedsLabel;

  /// No description provided for @personalizationCropOilseedsDesc.
  ///
  /// In en, this message translates to:
  /// **'Mustard, groundnut, and oilseed crops'**
  String get personalizationCropOilseedsDesc;

  /// No description provided for @personalizationCropVegetablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get personalizationCropVegetablesLabel;

  /// No description provided for @personalizationCropVegetablesDesc.
  ///
  /// In en, this message translates to:
  /// **'Vegetable farming'**
  String get personalizationCropVegetablesDesc;

  /// No description provided for @personalizationCropFruitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get personalizationCropFruitsLabel;

  /// No description provided for @personalizationCropFruitsDesc.
  ///
  /// In en, this message translates to:
  /// **'Fruit orchards and cultivation'**
  String get personalizationCropFruitsDesc;

  /// No description provided for @personalizationCropOtherLabel.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get personalizationCropOtherLabel;

  /// No description provided for @personalizationCropOtherDesc.
  ///
  /// In en, this message translates to:
  /// **'Any other crop'**
  String get personalizationCropOtherDesc;

  /// No description provided for @personalizationRegionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Region'**
  String get personalizationRegionTitle;

  /// No description provided for @personalizationRegionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Help us personalize weather and advice.'**
  String get personalizationRegionSubtitle;

  /// No description provided for @personalizationRegionHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your region/state'**
  String get personalizationRegionHint;

  /// No description provided for @personalizationSoilTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Type'**
  String get personalizationSoilTypeTitle;

  /// No description provided for @personalizationSoilTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select the soil type in your fields.'**
  String get personalizationSoilTypeSubtitle;

  /// No description provided for @personalizationSoilAlluvialLabel.
  ///
  /// In en, this message translates to:
  /// **'Alluvial'**
  String get personalizationSoilAlluvialLabel;

  /// No description provided for @personalizationSoilAlluvialDesc.
  ///
  /// In en, this message translates to:
  /// **'Fertile river-deposited soil'**
  String get personalizationSoilAlluvialDesc;

  /// No description provided for @personalizationSoilBlackLabel.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get personalizationSoilBlackLabel;

  /// No description provided for @personalizationSoilBlackDesc.
  ///
  /// In en, this message translates to:
  /// **'Black cotton soil, rich in clay'**
  String get personalizationSoilBlackDesc;

  /// No description provided for @personalizationSoilRedLabel.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get personalizationSoilRedLabel;

  /// No description provided for @personalizationSoilRedDesc.
  ///
  /// In en, this message translates to:
  /// **'Red soil, often well-drained'**
  String get personalizationSoilRedDesc;

  /// No description provided for @personalizationSoilLateriteLabel.
  ///
  /// In en, this message translates to:
  /// **'Laterite'**
  String get personalizationSoilLateriteLabel;

  /// No description provided for @personalizationSoilLateriteDesc.
  ///
  /// In en, this message translates to:
  /// **'Laterite soil, iron-rich'**
  String get personalizationSoilLateriteDesc;

  /// No description provided for @personalizationSoilSandyLabel.
  ///
  /// In en, this message translates to:
  /// **'Sandy'**
  String get personalizationSoilSandyLabel;

  /// No description provided for @personalizationSoilSandyDesc.
  ///
  /// In en, this message translates to:
  /// **'Sandy soil with high drainage'**
  String get personalizationSoilSandyDesc;

  /// No description provided for @personalizationSoilMountainLabel.
  ///
  /// In en, this message translates to:
  /// **'Mountain'**
  String get personalizationSoilMountainLabel;

  /// No description provided for @personalizationSoilMountainDesc.
  ///
  /// In en, this message translates to:
  /// **'Mountain/hill soil'**
  String get personalizationSoilMountainDesc;

  /// No description provided for @personalizationErrorAgeAndGender.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid age and select a gender.'**
  String get personalizationErrorAgeAndGender;

  /// No description provided for @personalizationErrorSelectCrop.
  ///
  /// In en, this message translates to:
  /// **'Please select a crop type.'**
  String get personalizationErrorSelectCrop;

  /// No description provided for @personalizationErrorEnterRegion.
  ///
  /// In en, this message translates to:
  /// **'Please enter your region.'**
  String get personalizationErrorEnterRegion;

  /// No description provided for @personalizationErrorSelectSoil.
  ///
  /// In en, this message translates to:
  /// **'Please select a soil type.'**
  String get personalizationErrorSelectSoil;

  /// No description provided for @personalizationErrorInvalidAge.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid age.'**
  String get personalizationErrorInvalidAge;

  /// No description provided for @personalizationErrorSaveFailedCanSkip.
  ///
  /// In en, this message translates to:
  /// **'Failed to save. You can still skip personalization.'**
  String get personalizationErrorSaveFailedCanSkip;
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
    'as',
    'bn',
    'en',
    'gu',
    'hi',
    'kn',
    'ml',
    'mr',
    'pa',
    'ta',
    'te',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'as':
      return AppLocalizationsAs();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'pa':
      return AppLocalizationsPa();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
