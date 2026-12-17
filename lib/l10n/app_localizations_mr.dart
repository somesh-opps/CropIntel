// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'भाषा निवडा';

  @override
  String get selectLanguageSubtitle => 'लॉगिन करण्यापूर्वी आपली भाषा निवडा.';

  @override
  String get continueButton => 'पुढे जा';

  @override
  String get loginWelcomeBack => 'पुन्हा स्वागत आहे';

  @override
  String get loginSubtitle => 'CropIntel AI वापरण्यासाठी\nलॉगिन करा';

  @override
  String get loginEmailOrUsernameLabel => 'ईमेल किंवा वापरकर्ता नाव';

  @override
  String get loginEmailOrUsernameHint => 'ईमेल किंवा वापरकर्ता नाव';

  @override
  String get loginPasswordLabel => 'पासवर्ड';

  @override
  String get loginPasswordHint => 'पासवर्ड टाका';

  @override
  String get loginButton => 'लॉगिन';

  @override
  String get loginForgotPassword => 'पासवर्ड विसरलात?';

  @override
  String get loginNoAccount => 'खाते नाही?';

  @override
  String get loginSignUp => 'साइन अप';

  @override
  String get loginEnterCredentialsError => 'कृपया आपली माहिती टाका.';

  @override
  String get loginFailed => 'लॉगिन अयशस्वी.';

  @override
  String homeHello(String name) {
    return 'नमस्कार, $name';
  }

  @override
  String get homeHowAssist => 'आता मी कशी मदत करू?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel सोबत\nबोला';

  @override
  String get homeChatWithCropIntel => 'CropIntel सोबत\nचॅट';

  @override
  String get homeSearchByImage => 'प्रतिमेद्वारे\nशोधा';

  @override
  String get homeFarmNews => 'कृषी बातम्या';

  @override
  String get homeRefresh => 'रिफ्रेश';

  @override
  String get homeNoNews => 'सध्या कोणतीही बातमी उपलब्ध नाही.';

  @override
  String get homeTapToReadFullArticle => 'पूर्ण लेख वाचण्यासाठी टॅप करा';

  @override
  String get homeTryAgain => 'पुन्हा प्रयत्न करा';

  @override
  String get homeFailedToLoadNews => 'बातम्या लोड होऊ शकल्या नाहीत';

  @override
  String get homeNewsConnectionError =>
      'न्यूज सर्व्हरशी कनेक्ट होऊ शकले नाही.\nबॅकएंड 5000 पोर्टवर चालू आहे का तपासा.';

  @override
  String get catDiseaseAlert => 'रोग सूचना';

  @override
  String get catWeather => 'हवामान';

  @override
  String get catMarket => 'बाजार';

  @override
  String get catFertilizer => 'खत';

  @override
  String get catSeasonalTips => 'हंगामी टिप्स';

  @override
  String get catPestControl => 'कीड नियंत्रण';

  @override
  String get catTechnology => 'तंत्रज्ञान';

  @override
  String get catSoilHealth => 'माती आरोग्य';

  @override
  String get weatherTitle => 'हवामान';

  @override
  String get weatherSectionAlerts => 'सूचना';

  @override
  String get weatherSectionToday => 'आज';

  @override
  String get weatherSectionForecast => 'अंदाज';

  @override
  String get weatherErrorLoadProfile => 'प्रोफाइल लोड होऊ शकले नाही.';

  @override
  String get weatherErrorSetRegion =>
      'हवामान पाहण्यासाठी Personalization मध्ये तुमचा प्रदेश/राज्य सेट करा.';

  @override
  String get weatherErrorLoadWeather => 'हवामान लोड होऊ शकले नाही.';

  @override
  String get weatherNoCurrentData => 'सध्याचा हवामान डेटा उपलब्ध नाही.';

  @override
  String get weatherCurrentConditions => 'सध्याची स्थिती';

  @override
  String get weatherFeelsNoValue => 'जाणवते —';

  @override
  String weatherFeels(int temp) {
    return 'जाणवते $temp°C';
  }

  @override
  String get weatherMetricTemp => 'तापमान';

  @override
  String get weatherMetricHumidity => 'आर्द्रता';

  @override
  String get weatherMetricWind => 'वारा';

  @override
  String get weatherNoForecastData => 'अंदाज डेटा उपलब्ध नाही.';

  @override
  String weatherRain(String pop) {
    return 'पाऊस $pop';
  }

  @override
  String get weatherAlertFallback => 'हवामान सूचना';

  @override
  String get newsReadFullArticle => 'पूर्ण लेख वाचा';

  @override
  String get newsOpenWebsite => 'संपूर्ण वेबसाइट उघडा';

  @override
  String get newsPoweredBy => 'GNews द्वारे समर्थित · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'स्रोत: $source · GNews द्वारे समर्थित';
  }

  @override
  String get profileMyProfileTitle => 'माझे प्रोफाईल';

  @override
  String get profileEditButton => 'संपादित करा';

  @override
  String get profileSaveButton => 'जतन करा';

  @override
  String get profileSavedToast => 'प्रोफाईल जतन झाले!';

  @override
  String profileIdPrefix(String id) {
    return 'आयडी: $id';
  }

  @override
  String get profileAccountDetailsSection => 'खाते तपशील';

  @override
  String get profilePreferencesSection => 'प्राधान्ये';

  @override
  String get profileLanguageTitle => 'भाषा';

  @override
  String get profileLanguageSubtitle => 'अॅपची भाषा बदला';

  @override
  String get profileUserIdLabel => 'वापरकर्ता आयडी';

  @override
  String get profileFullNameLabel => 'पूर्ण नाव';

  @override
  String get profileEmailAddressLabel => 'ईमेल पत्ता';

  @override
  String get profilePhoneNumberLabel => 'फोन नंबर';

  @override
  String get profileLocationLabel => 'स्थान';

  @override
  String get profileEditPreferencesTitle => 'प्राधान्ये संपादित करा';

  @override
  String get profileEditPreferencesSubtitle => 'लिंग · वय · श्रेणी';

  @override
  String get profileSignOutButton => 'साइन आउट';

  @override
  String get profileReadOnlyBadge => 'फक्त वाचण्यासाठी';

  @override
  String get profilePhotoUpdatedToast => 'प्रोफाईल फोटो अपडेट झाला!';

  @override
  String get profileUploadFailedToast => 'अपलोड अयशस्वी';

  @override
  String profileErrorToast(String error) {
    return 'त्रुटी: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel मध्ये स्वागत';

  @override
  String get chatWelcomeMessage =>
      'नमस्कार! मी CropIntel AI 🌿\nआज तुमच्या पिकांबद्दल मी कशी मदत करू?';

  @override
  String get chatNewChatTitle => 'नवीन चॅट';

  @override
  String get chatNewChatButton => 'नवीन चॅट';

  @override
  String get chatTitleFallback => 'चॅट';

  @override
  String get chatRecentLabel => 'अलीकडील';

  @override
  String get chatHintAskAboutCrops => 'तुमच्या पिकांबद्दल विचारा...';

  @override
  String get chatFarmerFallback => 'शेतकरी';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चॅट्स',
      one: '1 चॅट',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'क्षमस्व, मी प्रतिसाद तयार करू शकलो नाही.';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI सर्व्हरने त्रुटी परत केली (HTTP $code). कृपया पुन्हा प्रयत्न करा.';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI सर्व्हरपर्यंत पोहोचू शकलो नाही. स्थानिक सर्व्हर चालू आहे आणि या नेटवर्कवर उपलब्ध आहे का तपासा.';

  @override
  String chatErrorOccurred(String error) {
    return 'त्रुटी झाली: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'वनस्पतीचे चित्र विश्लेषित करा';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI रोग निदानासाठी तुमच्या वनस्पतीचा फोटो निवडा';

  @override
  String get chatTakePhoto => 'फोटो काढा';

  @override
  String get chatChooseFromGallery => 'गॅलरीमधून निवडा';

  @override
  String get chatPlantDiseaseScanTitle => 'वनस्पती रोग स्कॅन';

  @override
  String get chatNoDiagnosisReturned => 'कोणतेही निदान मिळाले नाही.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'चित्र विश्लेषणात त्रुटी (HTTP $code).\nकृपया सर्व्हर लॉग तपासा.';
  }

  @override
  String get chatImagePreviewTitle => 'चित्र पूर्वावलोकन';

  @override
  String get chatAddInstructionLabel => 'सूचना जोडा (वैकल्पिक)';

  @override
  String get chatInstructionPlaceholder =>
      'उदा., \"रोगसाठी तपासा\", \"हे कोणती पीक आहे?\"...';

  @override
  String get chatCancelButton => 'रद्द करा';

  @override
  String get chatSendButton => 'पाठवा';

  @override
  String get forgotPasswordTitle => 'पासवर्ड रीसेट करा';

  @override
  String get forgotPasswordSubtitle =>
      'काही टप्प्यांत तुमचा पासवर्ड रीसेट करा.';

  @override
  String get forgotPasswordEmailAddressLabel => 'ईमेल पत्ता';

  @override
  String get forgotPasswordSendOtp => 'OTP पाठवा';

  @override
  String get forgotPasswordEnter6DigitCode => '६ अंकी कोड टाका';

  @override
  String get forgotPasswordResendOtp => 'OTP पुन्हा पाठवा';

  @override
  String get forgotPasswordVerifyOtp => 'OTP पडताळा';

  @override
  String get forgotPasswordNewPasswordLabel => 'नवीन पासवर्ड';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'पासवर्डची पुष्टी करा';

  @override
  String get forgotPasswordResetPassword => 'पासवर्ड रीसेट करा';

  @override
  String get forgotPasswordBackToLogin => 'लॉगिनला परत जा';

  @override
  String get forgotPasswordErrorEnterEmail => 'कृपया तुमचा ईमेल टाका.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP पाठवण्यात अयशस्वी.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp => 'कृपया पूर्ण OTP टाका.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'अवैध OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'कृपया दोन्ही पासवर्ड फील्ड भरा.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch => 'पासवर्ड जुळत नाहीत.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'पासवर्ड किमान 6 अक्षरांचा असावा.';

  @override
  String get forgotPasswordErrorResetFailed => 'पासवर्ड रीसेट करण्यात अयशस्वी.';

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
