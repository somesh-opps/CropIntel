// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get selectLanguageSubtitle => 'ਲੌਗਿਨ ਤੋਂ ਪਹਿਲਾਂ ਆਪਣੀ ਭਾਸ਼ਾ ਚੁਣੋ।';

  @override
  String get continueButton => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get loginWelcomeBack => 'ਮੁੜ ਜੀ ਆਇਆ ਨੂੰ';

  @override
  String get loginSubtitle => 'CropIntel AI ਨਾਲ ਜਾਰੀ ਰੱਖਣ ਲਈ\nਲੌਗਿਨ ਕਰੋ';

  @override
  String get loginEmailOrUsernameLabel => 'ਈਮੇਲ ਜਾਂ ਯੂਜ਼ਰਨੇਮ';

  @override
  String get loginEmailOrUsernameHint => 'ਈਮੇਲ ਜਾਂ ਯੂਜ਼ਰਨੇਮ';

  @override
  String get loginPasswordLabel => 'ਪਾਸਵਰਡ';

  @override
  String get loginPasswordHint => 'ਪਾਸਵਰਡ ਦਰਜ ਕਰੋ';

  @override
  String get loginButton => 'ਲੌਗਿਨ';

  @override
  String get loginForgotPassword => 'ਪਾਸਵਰਡ ਭੁੱਲ ਗਏ?';

  @override
  String get loginNoAccount => 'ਖਾਤਾ ਨਹੀਂ ਹੈ?';

  @override
  String get loginSignUp => 'ਸਾਈਨ ਅੱਪ';

  @override
  String get loginEnterCredentialsError => 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣੀ ਜਾਣਕਾਰੀ ਦਰਜ ਕਰੋ।';

  @override
  String get loginFailed => 'ਲੌਗਿਨ ਫੇਲ੍ਹ ਹੋ ਗਿਆ।';

  @override
  String homeHello(String name) {
    return 'ਹੈਲੋ, $name';
  }

  @override
  String get homeHowAssist => 'ਹੁਣ ਮੈਂ ਕਿਵੇਂ ਮਦਦ ਕਰ ਸਕਦਾ/ਸਕਦੀ ਹਾਂ?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel ਨਾਲ\nਗੱਲ ਕਰੋ';

  @override
  String get homeChatWithCropIntel => 'CropIntel ਨਾਲ\nਚੈਟ';

  @override
  String get homeSearchByImage => 'ਤਸਵੀਰ ਨਾਲ\nਖੋਜੋ';

  @override
  String get homeFarmNews => 'ਖੇਤੀਬਾੜੀ ਖ਼ਬਰਾਂ';

  @override
  String get homeRefresh => 'ਰਿਫ੍ਰੈਸ਼';

  @override
  String get homeNoNews => 'ਇਸ ਵੇਲੇ ਕੋਈ ਖ਼ਬਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get homeTapToReadFullArticle => 'ਪੂਰਾ ਲੇਖ ਪੜ੍ਹਨ ਲਈ ਟੈਪ ਕਰੋ';

  @override
  String get homeTryAgain => 'ਫੇਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get homeFailedToLoadNews => 'ਖ਼ਬਰਾਂ ਲੋਡ ਨਹੀਂ ਹੋਈਆਂ';

  @override
  String get homeNewsConnectionError =>
      'ਨਿਊਜ਼ ਸਰਵਰ ਨਾਲ ਕਨੈਕਟ ਨਹੀਂ ਹੋ ਸਕਿਆ।\nਦੇਖੋ ਕਿ ਬੈਕਐਂਡ 5000 ਪੋਰਟ ‘ਤੇ ਚੱਲ ਰਿਹਾ ਹੈ।';

  @override
  String get catDiseaseAlert => 'ਬਿਮਾਰੀ ਚੇਤਾਵਨੀ';

  @override
  String get catWeather => 'ਮੌਸਮ';

  @override
  String get catMarket => 'ਬਾਜ਼ਾਰ';

  @override
  String get catFertilizer => 'ਖਾਦ';

  @override
  String get catSeasonalTips => 'ਮੌਸਮੀ ਸੁਝਾਅ';

  @override
  String get catPestControl => 'ਕੀੜੇ ਨਿਯੰਤਰਣ';

  @override
  String get catTechnology => 'ਤਕਨੀਕ';

  @override
  String get catSoilHealth => 'ਮਿੱਟੀ ਸਿਹਤ';

  @override
  String get weatherTitle => 'ਮੌਸਮ';

  @override
  String get weatherSectionAlerts => 'ਅਲਰਟ';

  @override
  String get weatherSectionToday => 'ਅੱਜ';

  @override
  String get weatherSectionForecast => 'ਪੂਰਵਾਨੁਮਾਨ';

  @override
  String get weatherErrorLoadProfile => 'ਪ੍ਰੋਫ਼ਾਈਲ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ।';

  @override
  String get weatherErrorSetRegion =>
      'ਮੌਸਮ ਵੇਖਣ ਲਈ Personalization ਵਿੱਚ ਆਪਣਾ ਖੇਤਰ/ਰਾਜ ਸੈੱਟ ਕਰੋ।';

  @override
  String get weatherErrorLoadWeather => 'ਮੌਸਮ ਲੋਡ ਨਹੀਂ ਹੋਇਆ।';

  @override
  String get weatherNoCurrentData => 'ਮੌਜੂਦਾ ਮੌਸਮ ਡਾਟਾ ਉਪਲਬਧ ਨਹੀਂ।';

  @override
  String get weatherCurrentConditions => 'ਮੌਜੂਦਾ ਹਾਲਤ';

  @override
  String get weatherFeelsNoValue => 'ਮਹਿਸੂਸ —';

  @override
  String weatherFeels(int temp) {
    return 'ਮਹਿਸੂਸ $temp°C';
  }

  @override
  String get weatherMetricTemp => 'ਤਾਪਮਾਨ';

  @override
  String get weatherMetricHumidity => 'ਨਮੀ';

  @override
  String get weatherMetricWind => 'ਹਵਾ';

  @override
  String get weatherNoForecastData => 'ਪੂਰਵਾਨੁਮਾਨ ਡਾਟਾ ਉਪਲਬਧ ਨਹੀਂ।';

  @override
  String weatherRain(String pop) {
    return 'ਮੀਂਹ $pop';
  }

  @override
  String get weatherAlertFallback => 'ਮੌਸਮ ਚੇਤਾਵਨੀ';

  @override
  String get newsReadFullArticle => 'ਪੂਰਾ ਲੇਖ ਪੜ੍ਹੋ';

  @override
  String get newsOpenWebsite => 'ਪੂਰੀ ਵੈਬਸਾਈਟ ਖੋਲ੍ਹੋ';

  @override
  String get newsPoweredBy => 'GNews ਦੁਆਰਾ ਚਲਾਇਆ ਗਿਆ · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'ਸਰੋਤ: $source · GNews ਦੁਆਰਾ ਚਲਾਇਆ ਗਿਆ';
  }

  @override
  String get profileMyProfileTitle => 'ਮੇਰਾ ਪ੍ਰੋਫ਼ਾਈਲ';

  @override
  String get profileEditButton => 'ਸੋਧੋ';

  @override
  String get profileSaveButton => 'ਸੇਵ ਕਰੋ';

  @override
  String get profileSavedToast => 'ਪ੍ਰੋਫ਼ਾਈਲ ਸੇਵ ਹੋ ਗਿਆ!';

  @override
  String profileIdPrefix(String id) {
    return 'ਆਈਡੀ: $id';
  }

  @override
  String get profileAccountDetailsSection => 'ਖਾਤੇ ਦੇ ਵੇਰਵੇ';

  @override
  String get profilePreferencesSection => 'ਪਸੰਦਾਂ';

  @override
  String get profileLanguageTitle => 'ਭਾਸ਼ਾ';

  @override
  String get profileLanguageSubtitle => 'ਐਪ ਦੀ ਭਾਸ਼ਾ ਬਦਲੋ';

  @override
  String get profileUserIdLabel => 'ਯੂਜ਼ਰ ਆਈਡੀ';

  @override
  String get profileFullNameLabel => 'ਪੂਰਾ ਨਾਮ';

  @override
  String get profileEmailAddressLabel => 'ਈਮੇਲ ਪਤਾ';

  @override
  String get profilePhoneNumberLabel => 'ਫੋਨ ਨੰਬਰ';

  @override
  String get profileLocationLabel => 'ਟਿਕਾਣਾ';

  @override
  String get profileEditPreferencesTitle => 'ਪਸੰਦਾਂ ਸੋਧੋ';

  @override
  String get profileEditPreferencesSubtitle => 'ਲਿੰਗ · ਉਮਰ · ਸ਼੍ਰੇਣੀ';

  @override
  String get profileSignOutButton => 'ਸਾਈਨ ਆਉਟ';

  @override
  String get profileReadOnlyBadge => 'ਸਿਰਫ਼ ਪੜ੍ਹਨ ਲਈ';

  @override
  String get profilePhotoUpdatedToast => 'ਪ੍ਰੋਫ਼ਾਈਲ ਫੋਟੋ ਅਪਡੇਟ ਹੋ ਗਈ!';

  @override
  String get profileUploadFailedToast => 'ਅਪਲੋਡ ਫੇਲ੍ਹ';

  @override
  String profileErrorToast(String error) {
    return 'ਗਲਤੀ: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel ਵਿੱਚ ਜੀ ਆਇਆਂ ਨੂੰ';

  @override
  String get chatWelcomeMessage =>
      'ਹੈਲੋ! ਮੈਂ CropIntel AI 🌿\nਅੱਜ ਤੁਹਾਡੇ ਫਸਲਾਂ ਬਾਰੇ ਮੈਂ ਕਿਵੇਂ ਮਦਦ ਕਰ ਸਕਦਾ/ਸਕਦੀ ਹਾਂ?';

  @override
  String get chatNewChatTitle => 'ਨਵੀਂ ਚੈਟ';

  @override
  String get chatNewChatButton => 'ਨਵੀਂ ਚੈਟ';

  @override
  String get chatTitleFallback => 'ਚੈਟ';

  @override
  String get chatRecentLabel => 'ਤਾਜ਼ਾ';

  @override
  String get chatHintAskAboutCrops => 'ਆਪਣੀਆਂ ਫਸਲਾਂ ਬਾਰੇ ਪੁੱਛੋ...';

  @override
  String get chatFarmerFallback => 'ਕਿਸਾਨ';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੈਟਾਂ',
      one: '1 ਚੈਟ',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse =>
      'ਮਾਫ਼ ਕਰਨਾ, ਮੈਂ ਜਵਾਬ ਤਿਆਰ ਨਹੀਂ ਕਰ ਸਕਿਆ/ਸਕਈ।';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI ਸਰਵਰ ਨੇ ਗਲਤੀ ਵਾਪਸ ਕੀਤੀ (HTTP $code). ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI ਸਰਵਰ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਹੋ ਸਕੀ। ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਲੋਕਲ ਸਰਵਰ ਚੱਲ ਰਿਹਾ ਹੈ ਅਤੇ ਇਸ ਨੈੱਟਵਰਕ ‘ਤੇ ਪਹੁੰਚਯੋਗ ਹੈ।';

  @override
  String chatErrorOccurred(String error) {
    return 'ਇੱਕ ਗਲਤੀ ਹੋਈ: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'ਪੌਦੇ ਦੀ ਤਸਵੀਰ ਵਿਸ਼ਲੇਸ਼ਣ ਕਰੋ';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI ਰੋਗ ਨਿਰਧਾਰਨ ਲਈ ਆਪਣੇ ਪੌਦੇ ਦੀ ਫੋਟੋ ਚੁਣੋ';

  @override
  String get chatTakePhoto => 'ਫੋਟੋ ਖਿੱਚੋ';

  @override
  String get chatChooseFromGallery => 'ਗੈਲਰੀ ਤੋਂ ਚੁਣੋ';

  @override
  String get chatPlantDiseaseScanTitle => 'ਪੌਦਾ ਰੋਗ ਸਕੈਨ';

  @override
  String get chatNoDiagnosisReturned => 'ਕੋਈ ਨਿਰਧਾਰਨ ਨਹੀਂ ਮਿਲਿਆ।';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'ਤਸਵੀਰ ਵਿਸ਼ਲੇਸ਼ਣ ਵਿੱਚ ਗਲਤੀ (HTTP $code).\nਕਿਰਪਾ ਕਰਕੇ ਸਰਵਰ ਲੋਗਜ਼ ਚੈੱਕ ਕਰੋ।';
  }

  @override
  String get chatImagePreviewTitle => 'ਤਸਵੀਰ ਪ੍ਰਿਵਿਊ';

  @override
  String get chatAddInstructionLabel => 'ਨਿਰਦੇਸ਼ ਸ਼ਾਮਲ ਕਰੋ (ਵਿਕਲਪ)';

  @override
  String get chatInstructionPlaceholder =>
      'ਉਦਾ., \"ਬਿਮਾਰੀ ਲਈ ਚੈੱਕ ਕਰੋ\", \"ਇਹ ਕਿਹੜੀ ਫਸਲ ਹੈ?\"...';

  @override
  String get chatCancelButton => 'ਰੱਦ ਕਰੋ';

  @override
  String get chatSendButton => 'ਭੇਜੋ';

  @override
  String get forgotPasswordTitle => 'ਪਾਸਵਰਡ ਰੀਸੈੱਟ ਕਰੋ';

  @override
  String get forgotPasswordSubtitle => 'ਕੁਝ ਕਦਮਾਂ ਵਿੱਚ ਆਪਣਾ ਪਾਸਵਰਡ ਰੀਸੈੱਟ ਕਰੋ।';

  @override
  String get forgotPasswordEmailAddressLabel => 'ਈਮੇਲ ਪਤਾ';

  @override
  String get forgotPasswordSendOtp => 'OTP ਭੇਜੋ';

  @override
  String get forgotPasswordEnter6DigitCode => '6 ਅੰਕਾਂ ਵਾਲਾ ਕੋਡ ਦਾਖਲ ਕਰੋ';

  @override
  String get forgotPasswordResendOtp => 'OTP ਦੁਬਾਰਾ ਭੇਜੋ';

  @override
  String get forgotPasswordVerifyOtp => 'OTP ਤਸਦੀਕ ਕਰੋ';

  @override
  String get forgotPasswordNewPasswordLabel => 'ਨਵਾਂ ਪਾਸਵਰਡ';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'ਪਾਸਵਰਡ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get forgotPasswordResetPassword => 'ਪਾਸਵਰਡ ਰੀਸੈੱਟ ਕਰੋ';

  @override
  String get forgotPasswordBackToLogin => 'ਲਾਗਇਨ ਵੱਲ ਵਾਪਸ';

  @override
  String get forgotPasswordErrorEnterEmail => 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਈਮੇਲ ਦਰਜ ਕਰੋ।';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP ਭੇਜਣ ਵਿੱਚ ਅਸਫਲ।';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'ਕਿਰਪਾ ਕਰਕੇ ਪੂਰਾ OTP ਦਰਜ ਕਰੋ।';

  @override
  String get forgotPasswordErrorInvalidOtp => 'ਅਵੈਧ OTP।';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'ਕਿਰਪਾ ਕਰਕੇ ਦੋਵੇਂ ਪਾਸਵਰਡ ਖੇਤਰ ਭਰੋ।';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch => 'ਪਾਸਵਰਡ ਮਿਲਦੇ ਨਹੀਂ।';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'ਪਾਸਵਰਡ ਘੱਟੋ-ਘੱਟ 6 ਅੱਖਰਾਂ ਦਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get forgotPasswordErrorResetFailed => 'ਪਾਸਵਰਡ ਰੀਸੈੱਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ।';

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
