// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'மொழியை தேர்ந்தெடுக்கவும்';

  @override
  String get selectLanguageSubtitle =>
      'உள்நுழைவுக்கு முன் உங்கள் மொழியை தேர்ந்தெடுக்கவும்.';

  @override
  String get continueButton => 'தொடரவும்';

  @override
  String get loginWelcomeBack => 'மீண்டும் வரவேற்கிறோம்';

  @override
  String get loginSubtitle => 'CropIntel AI-யுடன் தொடர\nஉள்நுழையவும்';

  @override
  String get loginEmailOrUsernameLabel => 'மின்னஞ்சல் அல்லது பயனர் பெயர்';

  @override
  String get loginEmailOrUsernameHint => 'மின்னஞ்சல் அல்லது பயனர் பெயர்';

  @override
  String get loginPasswordLabel => 'கடவுச்சொல்';

  @override
  String get loginPasswordHint => 'கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get loginButton => 'உள்நுழை';

  @override
  String get loginForgotPassword => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get loginNoAccount => 'கணக்கு இல்லையா?';

  @override
  String get loginSignUp => 'பதிவு செய்யவும்';

  @override
  String get loginEnterCredentialsError =>
      'தயவுசெய்து உங்கள் விவரங்களை உள்ளிடவும்.';

  @override
  String get loginFailed => 'உள்நுழைவு தோல்வியடைந்தது.';

  @override
  String homeHello(String name) {
    return 'வணக்கம், $name';
  }

  @override
  String get homeHowAssist => 'இப்போது நான் எவ்வாறு உதவலாம்?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel-உடன்\nபேசுங்கள்';

  @override
  String get homeChatWithCropIntel => 'CropIntel-உடன்\nஅரட்டை';

  @override
  String get homeSearchByImage => 'படத்தின் மூலம்\nதேடு';

  @override
  String get homeFarmNews => 'வேளாண் செய்திகள்';

  @override
  String get homeRefresh => 'புதுப்பி';

  @override
  String get homeNoNews => 'தற்போது செய்திகள் இல்லை.';

  @override
  String get homeTapToReadFullArticle => 'முழு கட்டுரையை படிக்க தட்டவும்';

  @override
  String get homeTryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get homeFailedToLoadNews => 'செய்திகளை ஏற்ற முடியவில்லை';

  @override
  String get homeNewsConnectionError =>
      'செய்தி சேவையகத்துடன் இணைக்க முடியவில்லை.\nபின்னணி சேவை போர்ட் 5000-ல் இயங்குகிறதா என சரிபார்க்கவும்.';

  @override
  String get catDiseaseAlert => 'நோய் எச்சரிக்கை';

  @override
  String get catWeather => 'வானிலை';

  @override
  String get catMarket => 'சந்தை';

  @override
  String get catFertilizer => 'உரம்';

  @override
  String get catSeasonalTips => 'பருவ குறிப்புகள்';

  @override
  String get catPestControl => 'பூச்சி கட்டுப்பாடு';

  @override
  String get catTechnology => 'தொழில்நுட்பம்';

  @override
  String get catSoilHealth => 'மண் ஆரோக்கியம்';

  @override
  String get weatherTitle => 'வானிலை';

  @override
  String get weatherSectionAlerts => 'எச்சரிக்கைகள்';

  @override
  String get weatherSectionToday => 'இன்று';

  @override
  String get weatherSectionForecast => 'முன்னறிவிப்பு';

  @override
  String get weatherErrorLoadProfile => 'சுயவிவரத்தை ஏற்ற முடியவில்லை.';

  @override
  String get weatherErrorSetRegion =>
      'வானிலை பார்க்க Personalization இல் உங்கள் பகுதி/மாநிலத்தை அமைக்கவும்.';

  @override
  String get weatherErrorLoadWeather => 'வானிலையை ஏற்ற முடியவில்லை.';

  @override
  String get weatherNoCurrentData => 'தற்போதைய வானிலை தரவு இல்லை.';

  @override
  String get weatherCurrentConditions => 'தற்போதைய நிலை';

  @override
  String get weatherFeelsNoValue => 'உணர்வு —';

  @override
  String weatherFeels(int temp) {
    return 'உணர்வு $temp°C';
  }

  @override
  String get weatherMetricTemp => 'வெப்பநிலை';

  @override
  String get weatherMetricHumidity => 'ஈரப்பதம்';

  @override
  String get weatherMetricWind => 'காற்று';

  @override
  String get weatherNoForecastData => 'முன்னறிவிப்பு தரவு இல்லை.';

  @override
  String weatherRain(String pop) {
    return 'மழை $pop';
  }

  @override
  String get weatherAlertFallback => 'வானிலை எச்சரிக்கை';

  @override
  String get newsReadFullArticle => 'முழு கட்டுரையை படிக்கவும்';

  @override
  String get newsOpenWebsite => 'முழு வலைதளத்தை திறக்கவும்';

  @override
  String get newsPoweredBy => 'GNews மூலம் இயக்கப்படுகிறது · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'மூலம்: $source · GNews மூலம் இயக்கப்படுகிறது';
  }

  @override
  String get profileMyProfileTitle => 'என் சுயவிவரம்';

  @override
  String get profileEditButton => 'திருத்து';

  @override
  String get profileSaveButton => 'சேமி';

  @override
  String get profileSavedToast => 'சுயவிவரம் சேமிக்கப்பட்டது!';

  @override
  String profileIdPrefix(String id) {
    return 'அடையாளம்: $id';
  }

  @override
  String get profileAccountDetailsSection => 'கணக்கு விவரங்கள்';

  @override
  String get profilePreferencesSection => 'விருப்பங்கள்';

  @override
  String get profileLanguageTitle => 'மொழி';

  @override
  String get profileLanguageSubtitle => 'பயன்பாட்டு மொழியை மாற்றவும்';

  @override
  String get profileUserIdLabel => 'பயனர் ஐடி';

  @override
  String get profileFullNameLabel => 'முழுப் பெயர்';

  @override
  String get profileEmailAddressLabel => 'மின்னஞ்சல் முகவரி';

  @override
  String get profilePhoneNumberLabel => 'தொலைபேசி எண்';

  @override
  String get profileLocationLabel => 'இடம்';

  @override
  String get profileEditPreferencesTitle => 'விருப்பங்களை திருத்து';

  @override
  String get profileEditPreferencesSubtitle => 'பாலினம் · வயது · வகை';

  @override
  String get profileSignOutButton => 'வெளியேறு';

  @override
  String get profileReadOnlyBadge => 'வாசிப்பு மட்டும்';

  @override
  String get profilePhotoUpdatedToast => 'சுயவிவரப் படம் புதுப்பிக்கப்பட்டது!';

  @override
  String get profileUploadFailedToast => 'பதிவேற்றம் தோல்வியடைந்தது';

  @override
  String profileErrorToast(String error) {
    return 'பிழை: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel-க்கு வரவேற்கிறோம்';

  @override
  String get chatWelcomeMessage =>
      'வணக்கம்! நான் CropIntel AI 🌿\nஇன்று உங்கள் பயிர்களுக்கு நான் எவ்வாறு உதவலாம்?';

  @override
  String get chatNewChatTitle => 'புதிய அரட்டை';

  @override
  String get chatNewChatButton => 'புதிய அரட்டை';

  @override
  String get chatTitleFallback => 'அரட்டை';

  @override
  String get chatRecentLabel => 'சமீபத்தியவை';

  @override
  String get chatHintAskAboutCrops => 'உங்கள் பயிர்கள் பற்றி கேளுங்கள்...';

  @override
  String get chatFarmerFallback => 'விவசாயி';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அரட்டைகள்',
      one: '1 அரட்டை',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'மன்னிக்கவும், பதிலளிக்க முடியவில்லை.';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI சேவையகம் பிழை திருப்பியது (HTTP $code). தயவுசெய்து மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI சேவையகத்தை அணுக முடியவில்லை. உள்ளூர் சேவையகம் இயங்குகிறதா மற்றும் இந்த வலையத்தில் அணுகக்கூடியதா என்பதை உறுதிசெய்யவும்.';

  @override
  String chatErrorOccurred(String error) {
    return 'ஒரு பிழை ஏற்பட்டது: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle =>
      'தாவரப் படத்தை பகுப்பாய்வு செய்யவும்';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI நோய் கண்டறிதலுக்காக உங்கள் தாவரத்தின் புகைப்படத்தை தேர்ந்தெடுக்கவும்';

  @override
  String get chatTakePhoto => 'புகைப்படம் எடுக்கவும்';

  @override
  String get chatChooseFromGallery => 'கேலரியில் இருந்து தேர்ந்தெடுக்கவும்';

  @override
  String get chatPlantDiseaseScanTitle => 'தாவர நோய் ஸ்கேன்';

  @override
  String get chatNoDiagnosisReturned => 'கண்டறிதல் கிடைக்கவில்லை.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'படத்தை பகுப்பாய்வு செய்வதில் பிழை (HTTP $code).\nசேவையக பதிவுகளை சரிபார்க்கவும்.';
  }

  @override
  String get chatImagePreviewTitle => 'படப் புரோதாட்சணம்';

  @override
  String get chatAddInstructionLabel => 'வழிமுறைகளை சேர்க்கவும் (விரும்பினால்)';

  @override
  String get chatInstructionPlaceholder =>
      'எ.கா., \"நோய் பரிசோதிக்கவும்\", \"இது என்ன பயிர்?\"...';

  @override
  String get chatCancelButton => 'ரத்துசெய்';

  @override
  String get chatSendButton => 'அனுப்பவும்';

  @override
  String get forgotPasswordTitle => 'கடவுச்சொல்லை மீட்டமைக்கவும்';

  @override
  String get forgotPasswordSubtitle =>
      'சில படிகளில் உங்கள் கடவுச்சொல்லை மீட்டமைக்கவும்.';

  @override
  String get forgotPasswordEmailAddressLabel => 'மின்னஞ்சல் முகவரி';

  @override
  String get forgotPasswordSendOtp => 'OTP அனுப்பவும்';

  @override
  String get forgotPasswordEnter6DigitCode => '6 இலக்க குறியீட்டை உள்ளிடவும்';

  @override
  String get forgotPasswordResendOtp => 'OTP மீண்டும் அனுப்பவும்';

  @override
  String get forgotPasswordVerifyOtp => 'OTP சரிபார்க்கவும்';

  @override
  String get forgotPasswordNewPasswordLabel => 'புதிய கடவுச்சொல்';

  @override
  String get forgotPasswordConfirmPasswordLabel =>
      'கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get forgotPasswordResetPassword => 'கடவுச்சொல்லை மீட்டமைக்கவும்';

  @override
  String get forgotPasswordBackToLogin => 'உள்நுழைவிற்கு திரும்பவும்';

  @override
  String get forgotPasswordErrorEnterEmail =>
      'தயவுசெய்து உங்கள் மின்னஞ்சலை உள்ளிடவும்.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP அனுப்ப முடியவில்லை.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'தயவுசெய்து முழு OTP-யையும் உள்ளிடவும்.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'தவறான OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'தயவுசெய்து இரு கடவுச்சொல் புலங்களையும் நிரப்பவும்.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch =>
      'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்.';

  @override
  String get forgotPasswordErrorResetFailed =>
      'கடவுச்சொல்லை மீட்டமைக்க முடியவில்லை.';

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
