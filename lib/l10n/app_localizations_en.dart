// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'Select language';

  @override
  String get selectLanguageSubtitle =>
      'Choose your preferred language before login.';

  @override
  String get continueButton => 'Continue';

  @override
  String get loginWelcomeBack => 'Welcome Back';

  @override
  String get loginSubtitle => 'Log in to continue with\nCropIntel AI';

  @override
  String get loginEmailOrUsernameLabel => 'Email or Username';

  @override
  String get loginEmailOrUsernameHint => 'Email or username';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordHint => 'Enter password';

  @override
  String get loginButton => 'Log In';

  @override
  String get loginForgotPassword => 'Forgot Password?';

  @override
  String get loginNoAccount => 'Don’t have an account?';

  @override
  String get loginSignUp => 'Sign Up';

  @override
  String get loginEnterCredentialsError => 'Please enter your credentials.';

  @override
  String get loginFailed => 'Login failed.';

  @override
  String homeHello(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeHowAssist => 'How can I assist you right now?';

  @override
  String get homeTalkWithCropIntel => 'Talk with\nCropIntel';

  @override
  String get homeChatWithCropIntel => 'Chat with\nCropIntel';

  @override
  String get homeSearchByImage => 'Search By\nImage';

  @override
  String get homeFarmNews => 'Farm News';

  @override
  String get homeRefresh => 'Refresh';

  @override
  String get homeNoNews => 'No news available at the moment.';

  @override
  String get homeTapToReadFullArticle => 'Tap to read full article';

  @override
  String get homeTryAgain => 'Try Again';

  @override
  String get homeFailedToLoadNews => 'Failed to load news';

  @override
  String get homeNewsConnectionError =>
      'Could not connect to the news server.\nMake sure the backend is running on port 5000.';

  @override
  String get catDiseaseAlert => 'Disease Alert';

  @override
  String get catWeather => 'Weather';

  @override
  String get catMarket => 'Market';

  @override
  String get catFertilizer => 'Fertilizer';

  @override
  String get catSeasonalTips => 'Seasonal Tips';

  @override
  String get catPestControl => 'Pest Control';

  @override
  String get catTechnology => 'Technology';

  @override
  String get catSoilHealth => 'Soil Health';

  @override
  String get weatherTitle => 'Weather';

  @override
  String get weatherSectionAlerts => 'Alerts';

  @override
  String get weatherSectionToday => 'Today';

  @override
  String get weatherSectionForecast => 'Forecast';

  @override
  String get weatherErrorLoadProfile => 'Unable to load profile.';

  @override
  String get weatherErrorSetRegion =>
      'Please set your Region/State in Personalization to view weather.';

  @override
  String get weatherErrorLoadWeather => 'Failed to load weather.';

  @override
  String get weatherNoCurrentData => 'No current weather data.';

  @override
  String get weatherCurrentConditions => 'Current conditions';

  @override
  String get weatherFeelsNoValue => 'Feels —';

  @override
  String weatherFeels(int temp) {
    return 'Feels $temp°C';
  }

  @override
  String get weatherMetricTemp => 'Temp';

  @override
  String get weatherMetricHumidity => 'Humidity';

  @override
  String get weatherMetricWind => 'Wind';

  @override
  String get weatherNoForecastData => 'No forecast data.';

  @override
  String weatherRain(String pop) {
    return 'Rain $pop';
  }

  @override
  String get weatherAlertFallback => 'Weather Alert';

  @override
  String get newsReadFullArticle => 'Read Full Article';

  @override
  String get newsOpenWebsite => 'Open Full Website';

  @override
  String get newsPoweredBy => 'Powered by GNews · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'Source: $source · Powered by GNews';
  }

  @override
  String get profileMyProfileTitle => 'My Profile';

  @override
  String get profileEditButton => 'Edit';

  @override
  String get profileSaveButton => 'Save';

  @override
  String get profileSavedToast => 'Profile saved!';

  @override
  String profileIdPrefix(String id) {
    return 'ID: $id';
  }

  @override
  String get profileAccountDetailsSection => 'Account Details';

  @override
  String get profilePreferencesSection => 'Preferences';

  @override
  String get profileLanguageTitle => 'Language';

  @override
  String get profileLanguageSubtitle => 'Change app language';

  @override
  String get profileUserIdLabel => 'User ID';

  @override
  String get profileFullNameLabel => 'Full Name';

  @override
  String get profileEmailAddressLabel => 'Email Address';

  @override
  String get profilePhoneNumberLabel => 'Phone Number';

  @override
  String get profileLocationLabel => 'Location';

  @override
  String get profileEditPreferencesTitle => 'Edit Preferences';

  @override
  String get profileEditPreferencesSubtitle => 'Gender · Age · Category';

  @override
  String get profileSignOutButton => 'Sign Out';

  @override
  String get profileReadOnlyBadge => 'READ ONLY';

  @override
  String get profilePhotoUpdatedToast => 'Profile photo updated!';

  @override
  String get profileUploadFailedToast => 'Upload failed';

  @override
  String profileErrorToast(String error) {
    return 'Error: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'Welcome to CropIntel';

  @override
  String get chatWelcomeMessage =>
      'Hello! I\'m CropIntel AI 🌿\nHow can I help you with your crops today?';

  @override
  String get chatNewChatTitle => 'New Chat';

  @override
  String get chatNewChatButton => 'New Chat';

  @override
  String get chatTitleFallback => 'Chat';

  @override
  String get chatRecentLabel => 'RECENT';

  @override
  String get chatHintAskAboutCrops => 'Ask about your crops...';

  @override
  String get chatFarmerFallback => 'Farmer';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
      one: '1 chat',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'Sorry, I could not generate a response.';

  @override
  String chatAiServerHttpError(int code) {
    return 'The AI server returned an error (HTTP $code). Please try again.';
  }

  @override
  String get chatAiServerUnreachable =>
      'Could not reach the AI server. Make sure the local server is running and accessible on this network.';

  @override
  String chatErrorOccurred(String error) {
    return 'An error occurred: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'Analyze Plant Image';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'Select a photo of your plant for AI disease diagnosis';

  @override
  String get chatTakePhoto => 'Take a Photo';

  @override
  String get chatChooseFromGallery => 'Choose from Gallery';

  @override
  String get chatPlantDiseaseScanTitle => 'Plant Disease Scan';

  @override
  String get chatNoDiagnosisReturned => 'No diagnosis returned.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'Error analyzing image (HTTP $code).\nPlease check the server logs.';
  }

  @override
  String get chatImagePreviewTitle => 'Image Preview';

  @override
  String get chatAddInstructionLabel => 'Add instructions (optional)';

  @override
  String get chatInstructionPlaceholder =>
      'E.g., \"Check for disease\", \"What crop is this?\"...';

  @override
  String get chatCancelButton => 'Cancel';

  @override
  String get chatSendButton => 'Send';

  @override
  String get forgotPasswordTitle => 'Forgot Password';

  @override
  String get forgotPasswordSubtitle => 'Reset your password in a few steps.';

  @override
  String get forgotPasswordEmailAddressLabel => 'Email Address';

  @override
  String get forgotPasswordSendOtp => 'Send OTP';

  @override
  String get forgotPasswordEnter6DigitCode => 'Enter the 6-digit code';

  @override
  String get forgotPasswordResendOtp => 'Resend OTP';

  @override
  String get forgotPasswordVerifyOtp => 'Verify OTP';

  @override
  String get forgotPasswordNewPasswordLabel => 'New Password';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'Confirm Password';

  @override
  String get forgotPasswordResetPassword => 'Reset Password';

  @override
  String get forgotPasswordBackToLogin => 'Back to Login';

  @override
  String get forgotPasswordErrorEnterEmail => 'Please enter your email.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'Failed to send OTP.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'Please enter the complete OTP.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'Invalid OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'Please fill in both password fields.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch =>
      'Passwords do not match.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'Password must be at least 6 characters.';

  @override
  String get forgotPasswordErrorResetFailed => 'Failed to reset password.';

  @override
  String get signupTitleCreateAccount => 'Create Account';

  @override
  String get signupTitleVerifyEmail => 'Verify Email';

  @override
  String get signupSubtitleCreateAccount =>
      'Create your account to get started.';

  @override
  String signupSubtitleOtpSentTo(String email) {
    return 'We sent an OTP to $email';
  }

  @override
  String get signupButtonSendOtp => 'Send OTP';

  @override
  String get signupButtonCreateAccount => 'Create Account';

  @override
  String get signupBackToEditDetails => 'Back to edit details';

  @override
  String get signupAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get signupLoginLink => 'Log In';

  @override
  String get signupFullNameLabel => 'Full Name';

  @override
  String get signupFullNameHint => 'Enter your full name';

  @override
  String get signupUsernameLabel => 'Username';

  @override
  String get signupUsernameHint => 'Choose a username';

  @override
  String get signupEmailLabel => 'Email';

  @override
  String get signupEmailHint => 'Enter your email';

  @override
  String get signupPasswordHint => 'Enter password';

  @override
  String get signupErrorFillAllFields => 'Please fill in all fields.';

  @override
  String get signupErrorRegistrationFailed => 'Registration failed.';

  @override
  String personalizationStepLabel(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get personalizationSkip => 'Skip';

  @override
  String get personalizationSkipPersonalization => 'Skip Personalization';

  @override
  String get personalizationSaveFinishButton => 'Save & Finish';

  @override
  String get personalizationBasicInfoTitle => 'Basic Information';

  @override
  String get personalizationBasicInfoSubtitle => 'Tell us a bit about you.';

  @override
  String get personalizationYourAgeLabel => 'Your Age';

  @override
  String get personalizationAgeHint => 'Enter your age';

  @override
  String get personalizationGenderLabel => 'Gender';

  @override
  String get personalizationGenderMale => 'Male';

  @override
  String get personalizationGenderFemale => 'Female';

  @override
  String get personalizationGenderOther => 'Other';

  @override
  String get personalizationPrimaryCropTitle => 'Primary Crop';

  @override
  String get personalizationPrimaryCropSubtitle =>
      'Select the crop you grow most.';

  @override
  String get personalizationCropRiceLabel => 'Rice';

  @override
  String get personalizationCropRiceDesc => 'Paddy and rice cultivation';

  @override
  String get personalizationCropWheatLabel => 'Wheat';

  @override
  String get personalizationCropWheatDesc => 'Wheat and similar cereals';

  @override
  String get personalizationCropMaizeLabel => 'Maize';

  @override
  String get personalizationCropMaizeDesc => 'Corn and maize crops';

  @override
  String get personalizationCropSugarcaneLabel => 'Sugarcane';

  @override
  String get personalizationCropSugarcaneDesc => 'Sugarcane cultivation';

  @override
  String get personalizationCropCottonLabel => 'Cotton';

  @override
  String get personalizationCropCottonDesc => 'Cotton crop';

  @override
  String get personalizationCropPulsesLabel => 'Pulses';

  @override
  String get personalizationCropPulsesDesc => 'Lentils, beans, and pulses';

  @override
  String get personalizationCropOilseedsLabel => 'Oilseeds';

  @override
  String get personalizationCropOilseedsDesc =>
      'Mustard, groundnut, and oilseed crops';

  @override
  String get personalizationCropVegetablesLabel => 'Vegetables';

  @override
  String get personalizationCropVegetablesDesc => 'Vegetable farming';

  @override
  String get personalizationCropFruitsLabel => 'Fruits';

  @override
  String get personalizationCropFruitsDesc => 'Fruit orchards and cultivation';

  @override
  String get personalizationCropOtherLabel => 'Other';

  @override
  String get personalizationCropOtherDesc => 'Any other crop';

  @override
  String get personalizationRegionTitle => 'Your Region';

  @override
  String get personalizationRegionSubtitle =>
      'Help us personalize weather and advice.';

  @override
  String get personalizationRegionHint => 'Enter your region/state';

  @override
  String get personalizationSoilTypeTitle => 'Soil Type';

  @override
  String get personalizationSoilTypeSubtitle =>
      'Select the soil type in your fields.';

  @override
  String get personalizationSoilAlluvialLabel => 'Alluvial';

  @override
  String get personalizationSoilAlluvialDesc => 'Fertile river-deposited soil';

  @override
  String get personalizationSoilBlackLabel => 'Black';

  @override
  String get personalizationSoilBlackDesc => 'Black cotton soil, rich in clay';

  @override
  String get personalizationSoilRedLabel => 'Red';

  @override
  String get personalizationSoilRedDesc => 'Red soil, often well-drained';

  @override
  String get personalizationSoilLateriteLabel => 'Laterite';

  @override
  String get personalizationSoilLateriteDesc => 'Laterite soil, iron-rich';

  @override
  String get personalizationSoilSandyLabel => 'Sandy';

  @override
  String get personalizationSoilSandyDesc => 'Sandy soil with high drainage';

  @override
  String get personalizationSoilMountainLabel => 'Mountain';

  @override
  String get personalizationSoilMountainDesc => 'Mountain/hill soil';

  @override
  String get personalizationErrorAgeAndGender =>
      'Please enter a valid age and select a gender.';

  @override
  String get personalizationErrorSelectCrop => 'Please select a crop type.';

  @override
  String get personalizationErrorEnterRegion => 'Please enter your region.';

  @override
  String get personalizationErrorSelectSoil => 'Please select a soil type.';

  @override
  String get personalizationErrorInvalidAge => 'Please enter a valid age.';

  @override
  String get personalizationErrorSaveFailedCanSkip =>
      'Failed to save. You can still skip personalization.';
}
