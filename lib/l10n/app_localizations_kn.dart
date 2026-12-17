// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get selectLanguageSubtitle =>
      'ಲಾಗಿನ್ ಮಾಡುವ ಮೊದಲು ನಿಮ್ಮ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get continueButton => 'ಮುಂದುವರಿಸಿ';

  @override
  String get loginWelcomeBack => 'ಮತ್ತೆ ಸ್ವಾಗತ';

  @override
  String get loginSubtitle => 'CropIntel AI ಜೊತೆ ಮುಂದುವರಿಸಲು\nಲಾಗಿನ್ ಮಾಡಿ';

  @override
  String get loginEmailOrUsernameLabel => 'ಇಮೇಲ್ ಅಥವಾ ಬಳಕೆದಾರ ಹೆಸರು';

  @override
  String get loginEmailOrUsernameHint => 'ಇಮೇಲ್ ಅಥವಾ ಬಳಕೆದಾರ ಹೆಸರು';

  @override
  String get loginPasswordLabel => 'ಪಾಸ್ವರ್ಡ್';

  @override
  String get loginPasswordHint => 'ಪಾಸ್ವರ್ಡ್ ನಮೂದಿಸಿ';

  @override
  String get loginButton => 'ಲಾಗಿನ್';

  @override
  String get loginForgotPassword => 'ಪಾಸ್ವರ್ಡ್ ಮರೆತಿರಾ?';

  @override
  String get loginNoAccount => 'ಖಾತೆ ಇಲ್ಲವೇ?';

  @override
  String get loginSignUp => 'ಸೈನ್ ಅಪ್';

  @override
  String get loginEnterCredentialsError => 'ದಯವಿಟ್ಟು ನಿಮ್ಮ ವಿವರಗಳನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get loginFailed => 'ಲಾಗಿನ್ ವಿಫಲವಾಗಿದೆ.';

  @override
  String homeHello(String name) {
    return 'ಹಲೋ, $name';
  }

  @override
  String get homeHowAssist => 'ಈಗ ನಾನು ಹೇಗೆ ಸಹಾಯ ಮಾಡಬಹುದು?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel ಜೊತೆ\nಮಾತನಾಡಿ';

  @override
  String get homeChatWithCropIntel => 'CropIntel ಜೊತೆ\nಚಾಟ್';

  @override
  String get homeSearchByImage => 'ಚಿತ್ರದ ಮೂಲಕ\nಹುಡುಕಿ';

  @override
  String get homeFarmNews => 'ಕೃಷಿ ಸುದ್ದಿ';

  @override
  String get homeRefresh => 'ರಿಫ್ರೆಶ್';

  @override
  String get homeNoNews => 'ಈ ಸಮಯದಲ್ಲಿ ಯಾವುದೇ ಸುದ್ದಿ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get homeTapToReadFullArticle => 'ಪೂರ್ಣ ಲೇಖನ ಓದಲು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get homeTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get homeFailedToLoadNews => 'ಸುದ್ದಿ ಲೋಡ್ ಆಗಲಿಲ್ಲ';

  @override
  String get homeNewsConnectionError =>
      'ನ್ಯೂಸ್ ಸರ್ವರ್‌ಗೆ ಸಂಪರ್ಕ ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.\nಬ್ಯಾಕ್‌ಎಂಡ್ 5000 ಪೋರ್ಟ್‌ನಲ್ಲಿ ಚಾಲನೆಯಲ್ಲಿದೆಯೇ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get catDiseaseAlert => 'ರೋಗ ಎಚ್ಚರಿಕೆ';

  @override
  String get catWeather => 'ಹವಾಮಾನ';

  @override
  String get catMarket => 'ಮಾರುಕಟ್ಟೆ';

  @override
  String get catFertilizer => 'ಸಾರ';

  @override
  String get catSeasonalTips => 'ಋತು ಸಲಹೆಗಳು';

  @override
  String get catPestControl => 'ಕೀಟ ನಿಯಂತ್ರಣ';

  @override
  String get catTechnology => 'ತಂತ್ರಜ್ಞಾನ';

  @override
  String get catSoilHealth => 'ಮಣ್ಣಿನ ಆರೋಗ್ಯ';

  @override
  String get weatherTitle => 'ಹವಾಮಾನ';

  @override
  String get weatherSectionAlerts => 'ಎಚ್ಚರಿಕೆಗಳು';

  @override
  String get weatherSectionToday => 'ಇಂದು';

  @override
  String get weatherSectionForecast => 'ಮುನ್ಸೂಚನೆ';

  @override
  String get weatherErrorLoadProfile => 'ಪ್ರೊಫೈಲ್ ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಿಲ್ಲ.';

  @override
  String get weatherErrorSetRegion =>
      'ಹವಾಮಾನ ನೋಡಲು Personalization ನಲ್ಲಿ ನಿಮ್ಮ ಪ್ರದೇಶ/ರಾಜ್ಯವನ್ನು ಸೆಟ್ ಮಾಡಿ.';

  @override
  String get weatherErrorLoadWeather => 'ಹವಾಮಾನ ಲೋಡ್ ಆಗಲಿಲ್ಲ.';

  @override
  String get weatherNoCurrentData => 'ಪ್ರಸ್ತುತ ಹವಾಮಾನ ಡೇಟಾ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get weatherCurrentConditions => 'ಪ್ರಸ್ತುತ ಸ್ಥಿತಿ';

  @override
  String get weatherFeelsNoValue => 'ಅನುಭವ —';

  @override
  String weatherFeels(int temp) {
    return 'ಅನುಭವ $temp°C';
  }

  @override
  String get weatherMetricTemp => 'ತಾಪಮಾನ';

  @override
  String get weatherMetricHumidity => 'ಆರ್ದ್ರತೆ';

  @override
  String get weatherMetricWind => 'ಗಾಳಿ';

  @override
  String get weatherNoForecastData => 'ಮುನ್ಸೂಚನೆ ಡೇಟಾ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String weatherRain(String pop) {
    return 'ಮಳೆ $pop';
  }

  @override
  String get weatherAlertFallback => 'ಹವಾಮಾನ ಎಚ್ಚರಿಕೆ';

  @override
  String get newsReadFullArticle => 'ಪೂರ್ಣ ಲೇಖನ ಓದಿ';

  @override
  String get newsOpenWebsite => 'ಸಂಪೂರ್ಣ ವೆಬ್‌ಸೈಟ್ ತೆರೆಯಿರಿ';

  @override
  String get newsPoweredBy => 'GNews ಮೂಲಕ ಚಾಲಿತ · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'ಮೂಲ: $source · GNews ಮೂಲಕ ಚಾಲಿತ';
  }

  @override
  String get profileMyProfileTitle => 'ನನ್ನ ಪ್ರೊಫೈಲ್';

  @override
  String get profileEditButton => 'ಸಂಪಾದಿಸಿ';

  @override
  String get profileSaveButton => 'ಉಳಿಸಿ';

  @override
  String get profileSavedToast => 'ಪ್ರೊಫೈಲ್ ಉಳಿಸಲಾಗಿದೆ!';

  @override
  String profileIdPrefix(String id) {
    return 'ಐಡಿ: $id';
  }

  @override
  String get profileAccountDetailsSection => 'ಖಾತೆ ವಿವರಗಳು';

  @override
  String get profilePreferencesSection => 'ಆದ್ಯತೆಗಳು';

  @override
  String get profileLanguageTitle => 'ಭಾಷೆ';

  @override
  String get profileLanguageSubtitle => 'ಆ್ಯಪ್ ಭಾಷೆಯನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get profileUserIdLabel => 'ಬಳಕೆದಾರ ಐಡಿ';

  @override
  String get profileFullNameLabel => 'ಪೂರ್ಣ ಹೆಸರು';

  @override
  String get profileEmailAddressLabel => 'ಇಮೇಲ್ ವಿಳಾಸ';

  @override
  String get profilePhoneNumberLabel => 'ಫೋನ್ ಸಂಖ್ಯೆ';

  @override
  String get profileLocationLabel => 'ಸ್ಥಳ';

  @override
  String get profileEditPreferencesTitle => 'ಆದ್ಯತೆಗಳನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get profileEditPreferencesSubtitle => 'ಲಿಂಗ · ವಯಸ್ಸು · ವರ್ಗ';

  @override
  String get profileSignOutButton => 'ಸೈನ್ ಔಟ್';

  @override
  String get profileReadOnlyBadge => 'ಓದಲು ಮಾತ್ರ';

  @override
  String get profilePhotoUpdatedToast => 'ಪ್ರೊಫೈಲ್ ಫೋಟೋ ಅಪ್‌ಡೇಟ್ ಆಯಿತು!';

  @override
  String get profileUploadFailedToast => 'ಅಪ್‌ಲೋಡ್ ವಿಫಲವಾಯಿತು';

  @override
  String profileErrorToast(String error) {
    return 'ದೋಷ: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel ಗೆ ಸ್ವಾಗತ';

  @override
  String get chatWelcomeMessage =>
      'ಹಲೋ! ನಾನು CropIntel AI 🌿\nಇಂದು ನಿಮ್ಮ ಬೆಳೆಗಳಿಗೆ ನಾನು ಹೇಗೆ ಸಹಾಯ ಮಾಡಬಹುದು?';

  @override
  String get chatNewChatTitle => 'ಹೊಸ ಚಾಟ್';

  @override
  String get chatNewChatButton => 'ಹೊಸ ಚಾಟ್';

  @override
  String get chatTitleFallback => 'ಚಾಟ್';

  @override
  String get chatRecentLabel => 'ಇತ್ತೀಚಿನವು';

  @override
  String get chatHintAskAboutCrops => 'ನಿಮ್ಮ ಬೆಳೆಗಳ ಬಗ್ಗೆ ಕೇಳಿ...';

  @override
  String get chatFarmerFallback => 'ರೈತ';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚಾಟ್‌ಗಳು',
      one: '1 ಚಾಟ್',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse =>
      'ಕ್ಷಮಿಸಿ, ನಾನು ಪ್ರತಿಕ್ರಿಯೆಯನ್ನು ರಚಿಸಲಾಗಲಿಲ್ಲ.';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI ಸರ್ವರ್ ದೋಷವನ್ನು ಮರಳಿಸಿದೆ (HTTP $code). ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI ಸರ್ವರ್‌ಗೆ ತಲುಪಲಾಗಲಿಲ್ಲ. ಸ್ಥಳೀಯ ಸರ್ವರ್ ಚಾಲನೆಯಲ್ಲಿದೆಯೇ ಮತ್ತು ಈ ನೆಟ್‌ವರ್ಕ್‌ನಲ್ಲಿ ಲಭ್ಯವಿದೆಯೇ ಪರಿಶೀಲಿಸಿ.';

  @override
  String chatErrorOccurred(String error) {
    return 'ದೋಷ ಸಂಭವಿಸಿದೆ: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'ಸಸ್ಯದ ಚಿತ್ರ ವಿಶ್ಲೇಷಿಸಿ';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI ರೋಗ ನಿರ್ಣಯಕ್ಕಾಗಿ ನಿಮ್ಮ ಸಸ್ಯದ ಫೋಟೋ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get chatTakePhoto => 'ಫೋಟೋ ತೆಗೆದುಕೊಳ್ಳಿ';

  @override
  String get chatChooseFromGallery => 'ಗ್ಯಾಲರಿ ಇಂದ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get chatPlantDiseaseScanTitle => 'ಸಸ್ಯ ರೋಗ ಸ್ಕ್ಯಾನ್';

  @override
  String get chatNoDiagnosisReturned => 'ಯಾವುದೇ ನಿರ್ಣಯ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'ಚಿತ್ರ ವಿಶ್ಲೇಷಣೆಯಲ್ಲಿ ದೋಷ (HTTP $code).\nದಯವಿಟ್ಟು ಸರ್ವರ್ ಲಾಗ್‌ಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
  }

  @override
  String get chatImagePreviewTitle => 'ಚಿತ್ರ ಪೂರ್ವಾವಲೋಕನ';

  @override
  String get chatAddInstructionLabel => 'ಸೂಚನೆಗಳನ್ನು ಸೇರಿಸಿ (ಐಚ್ಛಿಕ)';

  @override
  String get chatInstructionPlaceholder =>
      'ಉದಾ., \"ರೋಗಕ್ಕಾಗಿ ಪರಿಶೀಲಿಸಿ\", \"ಇದು ಯಾವ ಸಸ್ಯ?\"...';

  @override
  String get chatCancelButton => 'ರದ್ದುಮಾಡಿ';

  @override
  String get chatSendButton => 'ಕಳುಹಿಸಿ';

  @override
  String get forgotPasswordTitle => 'ಪಾಸ್ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ';

  @override
  String get forgotPasswordSubtitle =>
      'ಕೆಲವು ಹಂತಗಳಲ್ಲಿ ನಿಮ್ಮ ಪಾಸ್ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ.';

  @override
  String get forgotPasswordEmailAddressLabel => 'ಇಮೇಲ್ ವಿಳಾಸ';

  @override
  String get forgotPasswordSendOtp => 'OTP ಕಳುಹಿಸಿ';

  @override
  String get forgotPasswordEnter6DigitCode => '6 ಅಂಕಿಯ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get forgotPasswordResendOtp => 'OTP ಮರುಕಳುಹಿಸಿ';

  @override
  String get forgotPasswordVerifyOtp => 'OTP ಪರಿಶೀಲಿಸಿ';

  @override
  String get forgotPasswordNewPasswordLabel => 'ಹೊಸ ಪಾಸ್ವರ್ಡ್';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'ಪಾಸ್ವರ್ಡ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get forgotPasswordResetPassword => 'ಪಾಸ್ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ';

  @override
  String get forgotPasswordBackToLogin => 'ಲಾಗಿನ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get forgotPasswordErrorEnterEmail => 'ದಯವಿಟ್ಟು ನಿಮ್ಮ ಇಮೇಲ್ ನಮೂದಿಸಿ.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP ಕಳುಹಿಸಲು ವಿಫಲವಾಗಿದೆ.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'ದಯವಿಟ್ಟು ಸಂಪೂರ್ಣ OTP ನಮೂದಿಸಿ.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'ಅಮಾನ್ಯ OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'ದಯವಿಟ್ಟು ಎರಡೂ ಪಾಸ್ವರ್ಡ್ ಕ್ಷೇತ್ರಗಳನ್ನು ತುಂಬಿ.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch =>
      'ಪಾಸ್ವರ್ಡ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'ಪಾಸ್ವರ್ಡ್ ಕನಿಷ್ಠ 6 ಅಕ್ಷರಗಳಿರಬೇಕು.';

  @override
  String get forgotPasswordErrorResetFailed =>
      'ಪಾಸ್ವರ್ಡ್ ಮರುಹೊಂದಿಸಲು ವಿಫಲವಾಗಿದೆ.';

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
