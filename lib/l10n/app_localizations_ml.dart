// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get selectLanguageSubtitle =>
      'ലോഗിൻ ചെയ്യുന്നതിന് മുമ്പ് നിങ്ങളുടെ ഭാഷ തിരഞ്ഞെടുക്കുക.';

  @override
  String get continueButton => 'തുടരുക';

  @override
  String get loginWelcomeBack => 'വീണ്ടും സ്വാഗതം';

  @override
  String get loginSubtitle => 'CropIntel AI ഉപയോഗിക്കാൻ\nലോഗിൻ ചെയ്യുക';

  @override
  String get loginEmailOrUsernameLabel => 'ഇമെയിൽ അല്ലെങ്കിൽ യൂസർനെയിം';

  @override
  String get loginEmailOrUsernameHint => 'ഇമെയിൽ അല്ലെങ്കിൽ യൂസർനെയിം';

  @override
  String get loginPasswordLabel => 'പാസ്‌വേഡ്';

  @override
  String get loginPasswordHint => 'പാസ്‌വേഡ് നൽകുക';

  @override
  String get loginButton => 'ലോഗിൻ';

  @override
  String get loginForgotPassword => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get loginNoAccount => 'അക്കൗണ്ട് ഇല്ലേ?';

  @override
  String get loginSignUp => 'സൈൻ അപ്';

  @override
  String get loginEnterCredentialsError => 'ദയവായി നിങ്ങളുടെ വിവരങ്ങൾ നൽകുക.';

  @override
  String get loginFailed => 'ലോഗിൻ പരാജയപ്പെട്ടു.';

  @override
  String homeHello(String name) {
    return 'ഹലോ, $name';
  }

  @override
  String get homeHowAssist => 'ഇപ്പോൾ ഞാൻ എങ്ങനെ സഹായിക്കാം?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel-ുമായി\nസംസാരിക്കുക';

  @override
  String get homeChatWithCropIntel => 'CropIntel-ുമായി\nചാറ്റ്';

  @override
  String get homeSearchByImage => 'ചിത്രത്തിലൂടെ\nതിരയുക';

  @override
  String get homeFarmNews => 'കൃഷി വാർത്തകൾ';

  @override
  String get homeRefresh => 'റിഫ്രെഷ്';

  @override
  String get homeNoNews => 'ഇപ്പോൾ വാർത്തകൾ ലഭ്യമല്ല.';

  @override
  String get homeTapToReadFullArticle =>
      'പൂർണ്ണ ലേഖനം വായിക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get homeTryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get homeFailedToLoadNews => 'വാർത്തകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get homeNewsConnectionError =>
      'ന്യൂസ് സർവറുമായി കണക്റ്റ് ചെയ്യാനായില്ല.\nബാക്ക്‌എൻഡ് 5000 പോർട്ടിൽ പ്രവർത്തിക്കുന്നുണ്ടെന്ന് ഉറപ്പാക്കുക.';

  @override
  String get catDiseaseAlert => 'രോഗ മുന്നറിയിപ്പ്';

  @override
  String get catWeather => 'കാലാവസ്ഥ';

  @override
  String get catMarket => 'മാർക്കറ്റ്';

  @override
  String get catFertilizer => 'വളം';

  @override
  String get catSeasonalTips => 'സീസണൽ ടിപ്പുകൾ';

  @override
  String get catPestControl => 'കീട നിയന്ത്രണം';

  @override
  String get catTechnology => 'സാങ്കേതികവിദ്യ';

  @override
  String get catSoilHealth => 'മണ്ണിന്റെ ആരോഗ്യ';

  @override
  String get weatherTitle => 'കാലാവസ്ഥ';

  @override
  String get weatherSectionAlerts => 'മുന്നറിയിപ്പുകൾ';

  @override
  String get weatherSectionToday => 'ഇന്ന്';

  @override
  String get weatherSectionForecast => 'പ്രവചനം';

  @override
  String get weatherErrorLoadProfile => 'പ്രൊഫൈൽ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get weatherErrorSetRegion =>
      'കാലാവസ്ഥ കാണാൻ Personalization ൽ നിങ്ങളുടെ പ്രദേശം/സംസ്ഥാനം സെറ്റ് ചെയ്യുക.';

  @override
  String get weatherErrorLoadWeather => 'കാലാവസ്ഥ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get weatherNoCurrentData => 'നിലവിലെ കാലാവസ്ഥ ഡാറ്റ ലഭ്യമല്ല.';

  @override
  String get weatherCurrentConditions => 'നിലവിലെ നില';

  @override
  String get weatherFeelsNoValue => 'അനുഭവം —';

  @override
  String weatherFeels(int temp) {
    return 'അനുഭവം $temp°C';
  }

  @override
  String get weatherMetricTemp => 'താപനില';

  @override
  String get weatherMetricHumidity => 'ഈർപ്പം';

  @override
  String get weatherMetricWind => 'കാറ്റ്';

  @override
  String get weatherNoForecastData => 'പ്രവചന ഡാറ്റ ലഭ്യമല്ല.';

  @override
  String weatherRain(String pop) {
    return 'മഴ $pop';
  }

  @override
  String get weatherAlertFallback => 'കാലാവസ്ഥ മുന്നറിയിപ്പ്';

  @override
  String get newsReadFullArticle => 'പൂർണ്ണ ലേഖനം വായിക്കുക';

  @override
  String get newsOpenWebsite => 'സമ്പൂർണ്ണ വെബ്‌സൈറ്റ് തുറക്കുക';

  @override
  String get newsPoweredBy => 'GNews വഴി പ്രവർത്തിക്കുന്നു · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'മൂലം: $source · GNews വഴി പ്രവർത്തിക്കുന്നു';
  }

  @override
  String get profileMyProfileTitle => 'എൻ്റെ പ്രൊഫൈൽ';

  @override
  String get profileEditButton => 'തിരുത്തുക';

  @override
  String get profileSaveButton => 'സംരക്ഷിക്കുക';

  @override
  String get profileSavedToast => 'പ്രൊഫൈൽ സംരക്ഷിച്ചു!';

  @override
  String profileIdPrefix(String id) {
    return 'ഐഡി: $id';
  }

  @override
  String get profileAccountDetailsSection => 'അക്കൗണ്ട് വിശദാംശങ്ങൾ';

  @override
  String get profilePreferencesSection => 'പ്രാധാന്യങ്ങൾ';

  @override
  String get profileLanguageTitle => 'ഭാഷ';

  @override
  String get profileLanguageSubtitle => 'ആപ്പിന്റെ ഭാഷ മാറ്റുക';

  @override
  String get profileUserIdLabel => 'യൂസർ ഐഡി';

  @override
  String get profileFullNameLabel => 'പൂർണ്ണ പേര്';

  @override
  String get profileEmailAddressLabel => 'ഇമെയിൽ വിലാസം';

  @override
  String get profilePhoneNumberLabel => 'ഫോൺ നമ്പർ';

  @override
  String get profileLocationLabel => 'സ്ഥലം';

  @override
  String get profileEditPreferencesTitle => 'പ്രാധാന്യങ്ങൾ തിരുത്തുക';

  @override
  String get profileEditPreferencesSubtitle => 'ലിംഗം · വയസ് · വിഭാഗം';

  @override
  String get profileSignOutButton => 'സൈൻ ഔട്ട്';

  @override
  String get profileReadOnlyBadge => 'വായിക്കാൻ മാത്രം';

  @override
  String get profilePhotoUpdatedToast => 'പ്രൊഫൈൽ ഫോട്ടോ അപ്‌ഡേറ്റ് ചെയ്തു!';

  @override
  String get profileUploadFailedToast => 'അപ്‌ലോഡ് പരാജയപ്പെട്ടു';

  @override
  String profileErrorToast(String error) {
    return 'പിശക്: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel-ലേക്ക് സ്വാഗതം';

  @override
  String get chatWelcomeMessage =>
      'ഹലോ! ഞാൻ CropIntel AI 🌿\nഇന്ന് നിങ്ങളുടെ വിളകൾക്കായി എങ്ങനെ സഹായിക്കാം?';

  @override
  String get chatNewChatTitle => 'പുതിയ ചാറ്റ്';

  @override
  String get chatNewChatButton => 'പുതിയ ചാറ്റ്';

  @override
  String get chatTitleFallback => 'ചാറ്റ്';

  @override
  String get chatRecentLabel => 'സമീപകാലം';

  @override
  String get chatHintAskAboutCrops => 'നിങ്ങളുടെ വിളകളെക്കുറിച്ച് ചോദിക്കൂ...';

  @override
  String get chatFarmerFallback => 'കർഷകൻ';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചാറ്റുകൾ',
      one: '1 ചാറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse =>
      'ക്ഷമിക്കുക, പ്രതികരണം സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല.';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI സർവർ പിശക് തിരികെ നൽകി (HTTP $code). ദയവായി വീണ്ടും ശ്രമിക്കുക.';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI സർവറിലെത്താൻ കഴിഞ്ഞില്ല. ലോക്കൽ സർവർ പ്രവർത്തിക്കുന്നുണ്ടെന്നും ഈ നെറ്റ്‌വർക്കിൽ ആക്‌സസ് ചെയ്യാനാകുന്നതെന്നും ഉറപ്പാക്കുക.';

  @override
  String chatErrorOccurred(String error) {
    return 'ഒരു പിശക് സംഭവിച്ചു: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'സസ്യ ചിത്രം വിശകലനം ചെയ്യുക';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI രോഗ നിർണയത്തിനായി നിങ്ങളുടെ സസ്യത്തിന്റെ ഫോട്ടോ തിരഞ്ഞെടുക്കുക';

  @override
  String get chatTakePhoto => 'ഫോട്ടോ എടുക്കുക';

  @override
  String get chatChooseFromGallery => 'ഗാലറിയിൽ നിന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get chatPlantDiseaseScanTitle => 'സസ്യ രോഗ സ്കാൻ';

  @override
  String get chatNoDiagnosisReturned => 'നിർണയം ലഭിച്ചില്ല.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'ചിത്രം വിശകലനം ചെയ്യുന്നതിൽ പിശക് (HTTP $code).\nദയവായി സർവർ ലോഗുകൾ പരിശോധിക്കുക.';
  }

  @override
  String get chatImagePreviewTitle => 'ചിത്ര പൂർവദർശനം';

  @override
  String get chatAddInstructionLabel => 'നിർദ്ദേശനങ്ങൾ ചേർക്കുക (ഓപ്ഷണൽ)';

  @override
  String get chatInstructionPlaceholder =>
      'ഉദാ., \"രോഗത്തിനായി പരിശോധിക്കുക\", \"ഇത് എന്ത് വിള?\"...';

  @override
  String get chatCancelButton => 'റദ്ദാക്കുക';

  @override
  String get chatSendButton => 'അയയ്‌ക്കുക';

  @override
  String get forgotPasswordTitle => 'പാസ്‌വേഡ് റീസെറ്റ് ചെയ്യുക';

  @override
  String get forgotPasswordSubtitle =>
      'കുറച്ച് ഘട്ടങ്ങളിൽ നിങ്ങളുടെ പാസ്‌വേഡ് റീസെറ്റ് ചെയ്യുക.';

  @override
  String get forgotPasswordEmailAddressLabel => 'ഇമെയിൽ വിലാസം';

  @override
  String get forgotPasswordSendOtp => 'OTP അയക്കുക';

  @override
  String get forgotPasswordEnter6DigitCode => '6 അക്ക കോഡ് നൽകുക';

  @override
  String get forgotPasswordResendOtp => 'OTP വീണ്ടും അയക്കുക';

  @override
  String get forgotPasswordVerifyOtp => 'OTP സ്ഥിരീകരിക്കുക';

  @override
  String get forgotPasswordNewPasswordLabel => 'പുതിയ പാസ്‌വേഡ്';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get forgotPasswordResetPassword => 'പാസ്‌വേഡ് റീസെറ്റ് ചെയ്യുക';

  @override
  String get forgotPasswordBackToLogin => 'ലോഗിൻത്തിലേക്ക് മടങ്ങുക';

  @override
  String get forgotPasswordErrorEnterEmail => 'ദയവായി നിങ്ങളുടെ ഇമെയിൽ നൽകുക.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP അയക്കാൻ പരാജയപ്പെട്ടു.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp => 'ദയവായി മുഴുവൻ OTP നൽകുക.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'അസാധുവായ OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'ദയവായി രണ്ട് പാസ്‌വേഡ് ഫീൽഡുകളും പൂരിപ്പിക്കുക.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch =>
      'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'പാസ്‌വേഡ് കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ ആയിരിക്കണം.';

  @override
  String get forgotPasswordErrorResetFailed =>
      'പാസ്‌വേഡ് റീസെറ്റ് ചെയ്യാൻ പരാജയപ്പെട്ടു.';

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
