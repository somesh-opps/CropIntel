// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'భాషను ఎంచుకోండి';

  @override
  String get selectLanguageSubtitle => 'లాగిన్‌కి ముందు మీ భాషను ఎంచుకోండి.';

  @override
  String get continueButton => 'కొనసాగించండి';

  @override
  String get loginWelcomeBack => 'మళ్లీ స్వాగతం';

  @override
  String get loginSubtitle => 'CropIntel AI‌తో కొనసాగడానికి\nలాగిన్ చేయండి';

  @override
  String get loginEmailOrUsernameLabel => 'ఇమెయిల్ లేదా యూజర్ నేమ్';

  @override
  String get loginEmailOrUsernameHint => 'ఇమెయిల్ లేదా యూజర్ నేమ్';

  @override
  String get loginPasswordLabel => 'పాస్‌వర్డ్';

  @override
  String get loginPasswordHint => 'పాస్‌వర్డ్ నమోదు చేయండి';

  @override
  String get loginButton => 'లాగిన్';

  @override
  String get loginForgotPassword => 'పాస్‌వర్డ్ మరిచిపోయారా?';

  @override
  String get loginNoAccount => 'ఖాతా లేనా?';

  @override
  String get loginSignUp => 'సైన్ అప్';

  @override
  String get loginEnterCredentialsError => 'దయచేసి మీ వివరాలు నమోదు చేయండి.';

  @override
  String get loginFailed => 'లాగిన్ విఫలమైంది.';

  @override
  String homeHello(String name) {
    return 'హలో, $name';
  }

  @override
  String get homeHowAssist => 'ఇప్పుడే నేను ఎలా సహాయం చేయగలను?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel‌తో\nమాట్లాడండి';

  @override
  String get homeChatWithCropIntel => 'CropIntel‌తో\nచాట్';

  @override
  String get homeSearchByImage => 'చిత్రంతో\nవెతకండి';

  @override
  String get homeFarmNews => 'వ్యవసాయ వార్తలు';

  @override
  String get homeRefresh => 'రిఫ్రెష్';

  @override
  String get homeNoNews => 'ప్రస్తుతం వార్తలు లేవు.';

  @override
  String get homeTapToReadFullArticle =>
      'పూర్తి వ్యాసం చదవడానికి ట్యాప్ చేయండి';

  @override
  String get homeTryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get homeFailedToLoadNews => 'వార్తలను లోడ్ చేయలేకపోయాం';

  @override
  String get homeNewsConnectionError =>
      'న్యూస్ సర్వర్‌కు కనెక్ట్ కాలేకపోయాం.\nబ్యాక్‌ఎండ్ 5000 పోర్ట్‌లో నడుస్తుందో లేదో చూడండి.';

  @override
  String get catDiseaseAlert => 'రోగ హెచ్చరిక';

  @override
  String get catWeather => 'వాతావరణం';

  @override
  String get catMarket => 'మార్కెట్';

  @override
  String get catFertilizer => 'ఎరువు';

  @override
  String get catSeasonalTips => 'సీజనల్ సూచనలు';

  @override
  String get catPestControl => 'పురుగు నియంత్రణ';

  @override
  String get catTechnology => 'సాంకేతికత';

  @override
  String get catSoilHealth => 'మట్టి ఆరోగ్యం';

  @override
  String get weatherTitle => 'వాతావరణం';

  @override
  String get weatherSectionAlerts => 'హెచ్చరికలు';

  @override
  String get weatherSectionToday => 'నేడు';

  @override
  String get weatherSectionForecast => 'అంచనా';

  @override
  String get weatherErrorLoadProfile => 'ప్రొఫైల్ లోడ్ చేయలేకపోయాం.';

  @override
  String get weatherErrorSetRegion =>
      'వాతావరణం చూడడానికి Personalization లో మీ ప్రాంతం/రాష్ట్రాన్ని సెట్ చేయండి.';

  @override
  String get weatherErrorLoadWeather => 'వాతావరణాన్ని లోడ్ చేయలేకపోయాం.';

  @override
  String get weatherNoCurrentData => 'ప్రస్తుత వాతావరణ డేటా లేదు.';

  @override
  String get weatherCurrentConditions => 'ప్రస్తుత స్థితి';

  @override
  String get weatherFeelsNoValue => 'అనిపిస్తుంది —';

  @override
  String weatherFeels(int temp) {
    return 'అనిపిస్తుంది $temp°C';
  }

  @override
  String get weatherMetricTemp => 'ఉష్ణోగ్రత';

  @override
  String get weatherMetricHumidity => 'ఆర్ద్రత';

  @override
  String get weatherMetricWind => 'గాలి';

  @override
  String get weatherNoForecastData => 'అంచనా డేటా లేదు.';

  @override
  String weatherRain(String pop) {
    return 'వర్షం $pop';
  }

  @override
  String get weatherAlertFallback => 'వాతావరణ హెచ్చరిక';

  @override
  String get newsReadFullArticle => 'పూర్తి వ్యాసం చదవండి';

  @override
  String get newsOpenWebsite => 'పూర్తి వెబ్‌సైట్‌ని తెరవండి';

  @override
  String get newsPoweredBy => 'GNews ద్వారా శక్తినిస్తోంది · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'మూలం: $source · GNews ద్వారా శక్తినిస్తోంది';
  }

  @override
  String get profileMyProfileTitle => 'నా ప్రొఫైల్';

  @override
  String get profileEditButton => 'సవరించు';

  @override
  String get profileSaveButton => 'సేవ్';

  @override
  String get profileSavedToast => 'ప్రొఫైల్ సేవ్ అయింది!';

  @override
  String profileIdPrefix(String id) {
    return 'ఐడి: $id';
  }

  @override
  String get profileAccountDetailsSection => 'ఖాతా వివరాలు';

  @override
  String get profilePreferencesSection => 'అభిరుచులు';

  @override
  String get profileLanguageTitle => 'భాష';

  @override
  String get profileLanguageSubtitle => 'యాప్ భాషను మార్చండి';

  @override
  String get profileUserIdLabel => 'యూజర్ ఐడి';

  @override
  String get profileFullNameLabel => 'పూర్తి పేరు';

  @override
  String get profileEmailAddressLabel => 'ఇమెయిల్ చిరునామా';

  @override
  String get profilePhoneNumberLabel => 'ఫోన్ నంబర్';

  @override
  String get profileLocationLabel => 'స్థానం';

  @override
  String get profileEditPreferencesTitle => 'అభిరుచులు సవరించండి';

  @override
  String get profileEditPreferencesSubtitle => 'లింగం · వయస్సు · వర్గం';

  @override
  String get profileSignOutButton => 'సైన్ అవుట్';

  @override
  String get profileReadOnlyBadge => 'చదవడానికి మాత్రమే';

  @override
  String get profilePhotoUpdatedToast => 'ప్రొఫైల్ ఫోటో నవీకరించబడింది!';

  @override
  String get profileUploadFailedToast => 'అప్‌లోడ్ విఫలమైంది';

  @override
  String profileErrorToast(String error) {
    return 'లోపం: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel‌కు స్వాగతం';

  @override
  String get chatWelcomeMessage =>
      'హలో! నేను CropIntel AI 🌿\nఈరోజు మీ పంటల విషయంలో ఎలా సహాయం చేయగలను?';

  @override
  String get chatNewChatTitle => 'కొత్త చాట్';

  @override
  String get chatNewChatButton => 'కొత్త చాట్';

  @override
  String get chatTitleFallback => 'చాట్';

  @override
  String get chatRecentLabel => 'ఇటీవలి';

  @override
  String get chatHintAskAboutCrops => 'మీ పంటల గురించి అడగండి...';

  @override
  String get chatFarmerFallback => 'రైతు';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చాట్లు',
      one: '1 చాట్',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'క్షమించండి, స్పందనను రూపొందించలేకపోయాను.';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI సర్వర్ లోపాన్ని తిరిగి పంపింది (HTTP $code). దయచేసి మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI సర్వర్‌ను చేరుకోలేకపోయాం. లోకల్ సర్వర్ నడుస్తోందో మరియు ఈ నెట్‌వర్క్‌లో అందుబాటులో ఉందో నిర్ధారించండి.';

  @override
  String chatErrorOccurred(String error) {
    return 'లోపం జరిగింది: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'మొక్క చిత్రాన్ని విశ్లేషించండి';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI రోగ నిర్ధారణ కోసం మీ మొక్క ఫోటోను ఎంచుకోండి';

  @override
  String get chatTakePhoto => 'ఫోటో తీయండి';

  @override
  String get chatChooseFromGallery => 'గ్యాలరీ నుండి ఎంచుకోండి';

  @override
  String get chatPlantDiseaseScanTitle => 'మొక్క వ్యాధి స్కాన్';

  @override
  String get chatNoDiagnosisReturned => 'నిర్ధారణ రాలేదు.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'చిత్ర విశ్లేషణలో లోపం (HTTP $code).\nదయచేసి సర్వర్ లాగ్‌లను పరిశీలించండి.';
  }

  @override
  String get chatImagePreviewTitle => 'చిత్ర పూర్వదర్శన';

  @override
  String get chatAddInstructionLabel => 'సూచనలను జోడించండి (ఐచ్ఛికం)';

  @override
  String get chatInstructionPlaceholder =>
      'ఉదా., \"వ్యాధి కోసం తనిఖీ చేయండి\", \"ఇది ఏ పంట?\"...';

  @override
  String get chatCancelButton => 'రద్దు చేయండి';

  @override
  String get chatSendButton => 'పంపండి';

  @override
  String get forgotPasswordTitle => 'పాస్వర్డ్ రీసెట్ చేయండి';

  @override
  String get forgotPasswordSubtitle =>
      'కొన్ని దశల్లో మీ పాస్వర్డ్‌ను రీసెట్ చేయండి.';

  @override
  String get forgotPasswordEmailAddressLabel => 'ఇమెయిల్ చిరునామా';

  @override
  String get forgotPasswordSendOtp => 'OTP పంపండి';

  @override
  String get forgotPasswordEnter6DigitCode => '6 అంకెల కోడ్‌ను నమోదు చేయండి';

  @override
  String get forgotPasswordResendOtp => 'OTP మళ్లీ పంపండి';

  @override
  String get forgotPasswordVerifyOtp => 'OTP ధృవీకరించండి';

  @override
  String get forgotPasswordNewPasswordLabel => 'కొత్త పాస్వర్డ్';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'పాస్వర్డ్ నిర్ధారించండి';

  @override
  String get forgotPasswordResetPassword => 'పాస్వర్డ్ రీసెట్ చేయండి';

  @override
  String get forgotPasswordBackToLogin => 'లాగిన్‌కు తిరిగి వెళ్లండి';

  @override
  String get forgotPasswordErrorEnterEmail =>
      'దయచేసి మీ ఇమెయిల్‌ను నమోదు చేయండి.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP పంపడం విఫలమైంది.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'దయచేసి పూర్తి OTP నమోదు చేయండి.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'చెల్లని OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'దయచేసి రెండు పాస్వర్డ్ ఫీల్డ్‌లను పూరించండి.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch =>
      'పాస్వర్డ్‌లు సరిపోలడం లేదు.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'పాస్వర్డ్ కనీసం 6 అక్షరాలు ఉండాలి.';

  @override
  String get forgotPasswordErrorResetFailed =>
      'పాస్వర్డ్ రీసెట్ చేయడం విఫలమైంది.';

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
