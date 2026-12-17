// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'भाषा चुनें';

  @override
  String get selectLanguageSubtitle => 'लॉगिन से पहले अपनी पसंदीदा भाषा चुनें।';

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get loginWelcomeBack => 'फिर से स्वागत है';

  @override
  String get loginSubtitle =>
      'CropIntel AI के साथ जारी रखने के लिए\nलॉगिन करें';

  @override
  String get loginEmailOrUsernameLabel => 'ईमेल या उपयोगकर्ता नाम';

  @override
  String get loginEmailOrUsernameHint => 'ईमेल या उपयोगकर्ता नाम';

  @override
  String get loginPasswordLabel => 'पासवर्ड';

  @override
  String get loginPasswordHint => 'पासवर्ड दर्ज करें';

  @override
  String get loginButton => 'लॉगिन';

  @override
  String get loginForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get loginNoAccount => 'खाता नहीं है?';

  @override
  String get loginSignUp => 'साइन अप';

  @override
  String get loginEnterCredentialsError => 'कृपया अपनी जानकारी दर्ज करें।';

  @override
  String get loginFailed => 'लॉगिन विफल हुआ।';

  @override
  String homeHello(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get homeHowAssist => 'अभी मैं आपकी कैसे मदद कर सकता/सकती हूँ?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel से\nबात करें';

  @override
  String get homeChatWithCropIntel => 'CropIntel के साथ\nचैट करें';

  @override
  String get homeSearchByImage => 'तस्वीर से\nखोजें';

  @override
  String get homeFarmNews => 'कृषि समाचार';

  @override
  String get homeRefresh => 'रिफ्रेश';

  @override
  String get homeNoNews => 'इस समय कोई समाचार उपलब्ध नहीं है।';

  @override
  String get homeTapToReadFullArticle => 'पूरा लेख पढ़ने के लिए टैप करें';

  @override
  String get homeTryAgain => 'फिर कोशिश करें';

  @override
  String get homeFailedToLoadNews => 'समाचार लोड नहीं हो पाए';

  @override
  String get homeNewsConnectionError =>
      'समाचार सर्वर से कनेक्ट नहीं हो सका।\nकृपया सुनिश्चित करें कि बैकएंड पोर्ट 5000 पर चल रहा है।';

  @override
  String get catDiseaseAlert => 'रोग चेतावनी';

  @override
  String get catWeather => 'मौसम';

  @override
  String get catMarket => 'बाज़ार';

  @override
  String get catFertilizer => 'उर्वरक';

  @override
  String get catSeasonalTips => 'मौसमी सुझाव';

  @override
  String get catPestControl => 'कीट नियंत्रण';

  @override
  String get catTechnology => 'तकनीक';

  @override
  String get catSoilHealth => 'मिट्टी स्वास्थ्य';

  @override
  String get weatherTitle => 'मौसम';

  @override
  String get weatherSectionAlerts => 'अलर्ट';

  @override
  String get weatherSectionToday => 'आज';

  @override
  String get weatherSectionForecast => 'पूर्वानुमान';

  @override
  String get weatherErrorLoadProfile => 'प्रोफ़ाइल लोड नहीं हो पाई।';

  @override
  String get weatherErrorSetRegion =>
      'मौसम देखने के लिए Personalization में अपना क्षेत्र/राज्य सेट करें।';

  @override
  String get weatherErrorLoadWeather => 'मौसम लोड नहीं हो सका।';

  @override
  String get weatherNoCurrentData => 'वर्तमान मौसम डेटा उपलब्ध नहीं है।';

  @override
  String get weatherCurrentConditions => 'वर्तमान स्थिति';

  @override
  String get weatherFeelsNoValue => 'महसूस —';

  @override
  String weatherFeels(int temp) {
    return 'महसूस $temp°C';
  }

  @override
  String get weatherMetricTemp => 'तापमान';

  @override
  String get weatherMetricHumidity => 'आर्द्रता';

  @override
  String get weatherMetricWind => 'हवा';

  @override
  String get weatherNoForecastData => 'पूर्वानुमान डेटा उपलब्ध नहीं है।';

  @override
  String weatherRain(String pop) {
    return 'बारिश $pop';
  }

  @override
  String get weatherAlertFallback => 'मौसम चेतावनी';

  @override
  String get newsReadFullArticle => 'पूरा लेख पढ़ें';

  @override
  String get newsOpenWebsite => 'पूरी वेबसाइट खोलें';

  @override
  String get newsPoweredBy => 'GNews द्वारा संचालित · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'स्रोत: $source · GNews द्वारा संचालित';
  }

  @override
  String get profileMyProfileTitle => 'मेरी प्रोफ़ाइल';

  @override
  String get profileEditButton => 'संपादित करें';

  @override
  String get profileSaveButton => 'सहेजें';

  @override
  String get profileSavedToast => 'प्रोफ़ाइल सहेजी गई!';

  @override
  String profileIdPrefix(String id) {
    return 'आईडी: $id';
  }

  @override
  String get profileAccountDetailsSection => 'खाता विवरण';

  @override
  String get profilePreferencesSection => 'पसंद';

  @override
  String get profileLanguageTitle => 'भाषा';

  @override
  String get profileLanguageSubtitle => 'ऐप की भाषा बदलें';

  @override
  String get profileUserIdLabel => 'यूज़र आईडी';

  @override
  String get profileFullNameLabel => 'पूरा नाम';

  @override
  String get profileEmailAddressLabel => 'ईमेल पता';

  @override
  String get profilePhoneNumberLabel => 'फ़ोन नंबर';

  @override
  String get profileLocationLabel => 'स्थान';

  @override
  String get profileEditPreferencesTitle => 'पसंद संपादित करें';

  @override
  String get profileEditPreferencesSubtitle => 'लिंग · आयु · श्रेणी';

  @override
  String get profileSignOutButton => 'साइन आउट';

  @override
  String get profileReadOnlyBadge => 'केवल पढ़ने योग्य';

  @override
  String get profilePhotoUpdatedToast => 'प्रोफ़ाइल फ़ोटो अपडेट हो गई!';

  @override
  String get profileUploadFailedToast => 'अपलोड विफल';

  @override
  String profileErrorToast(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel में स्वागत है';

  @override
  String get chatWelcomeMessage =>
      'नमस्ते! मैं CropIntel AI हूँ 🌿\nआज मैं आपकी फसलों में कैसे मदद कर सकता हूँ?';

  @override
  String get chatNewChatTitle => 'नई चैट';

  @override
  String get chatNewChatButton => 'नई चैट';

  @override
  String get chatTitleFallback => 'चैट';

  @override
  String get chatRecentLabel => 'हाल ही में';

  @override
  String get chatHintAskAboutCrops => 'अपनी फसलों के बारे में पूछें...';

  @override
  String get chatFarmerFallback => 'किसान';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चैट्स',
      one: '1 चैट',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'क्षमा करें, मैं उत्तर नहीं बना सका।';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI सर्वर ने त्रुटि लौटाई (HTTP $code). कृपया फिर से प्रयास करें।';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI सर्वर तक पहुँचा नहीं जा सका। सुनिश्चित करें कि लोकल सर्वर चल रहा है और इस नेटवर्क पर उपलब्ध है।';

  @override
  String chatErrorOccurred(String error) {
    return 'एक त्रुटि हुई: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'पौधे की छवि विश्लेषित करें';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'रोग निदान के लिए अपने पौधे की फोटो चुनें';

  @override
  String get chatTakePhoto => 'फोटो लें';

  @override
  String get chatChooseFromGallery => 'गैलरी से चुनें';

  @override
  String get chatPlantDiseaseScanTitle => 'पौधे की रोग जाँच';

  @override
  String get chatNoDiagnosisReturned => 'कोई निदान नहीं मिला।';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'छवि विश्लेषण में त्रुटि (HTTP $code).\nकृपया सर्वर लॉग देखें।';
  }

  @override
  String get chatImagePreviewTitle => 'छवि पूर्वावलोकन';

  @override
  String get chatAddInstructionLabel => 'निर्देश जोड़ें (वैकल्पिक)';

  @override
  String get chatInstructionPlaceholder =>
      'उदाहरण के लिए, \"बीमारी की जांच करें\", \"यह फसल क्या है?\"...';

  @override
  String get chatCancelButton => 'रद्द करें';

  @override
  String get chatSendButton => 'भेजें';

  @override
  String get forgotPasswordTitle => 'पासवर्ड रीसेट करें';

  @override
  String get forgotPasswordSubtitle => 'कुछ चरणों में अपना पासवर्ड रीसेट करें।';

  @override
  String get forgotPasswordEmailAddressLabel => 'ईमेल पता';

  @override
  String get forgotPasswordSendOtp => 'OTP भेजें';

  @override
  String get forgotPasswordEnter6DigitCode => '6 अंकों का कोड दर्ज करें';

  @override
  String get forgotPasswordResendOtp => 'OTP दोबारा भेजें';

  @override
  String get forgotPasswordVerifyOtp => 'OTP सत्यापित करें';

  @override
  String get forgotPasswordNewPasswordLabel => 'नया पासवर्ड';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'पासवर्ड की पुष्टि करें';

  @override
  String get forgotPasswordResetPassword => 'पासवर्ड रीसेट करें';

  @override
  String get forgotPasswordBackToLogin => 'लॉगिन पर वापस जाएँ';

  @override
  String get forgotPasswordErrorEnterEmail => 'कृपया अपना ईमेल दर्ज करें।';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP भेजने में विफल।';

  @override
  String get forgotPasswordErrorEnterCompleteOtp => 'कृपया पूरा OTP दर्ज करें।';

  @override
  String get forgotPasswordErrorInvalidOtp => 'अमान्य OTP।';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'कृपया दोनों पासवर्ड फ़ील्ड भरें।';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए।';

  @override
  String get forgotPasswordErrorResetFailed => 'पासवर्ड रीसेट करने में विफल।';

  @override
  String get signupTitleCreateAccount => 'खाता बनाएं';

  @override
  String get signupTitleVerifyEmail => 'ईमेल सत्यापित करें';

  @override
  String get signupSubtitleCreateAccount => 'शुरू करने के लिए अपना खाता बनाएं।';

  @override
  String signupSubtitleOtpSentTo(String email) {
    return 'हमने $email पर OTP भेजा है';
  }

  @override
  String get signupButtonSendOtp => 'OTP भेजें';

  @override
  String get signupButtonCreateAccount => 'खाता बनाएं';

  @override
  String get signupBackToEditDetails => 'विवरण संपादित करने के लिए वापस जाएँ';

  @override
  String get signupAlreadyHaveAccount => 'पहले से खाता है? ';

  @override
  String get signupLoginLink => 'लॉगिन';

  @override
  String get signupFullNameLabel => 'पूरा नाम';

  @override
  String get signupFullNameHint => 'अपना पूरा नाम दर्ज करें';

  @override
  String get signupUsernameLabel => 'उपयोगकर्ता नाम';

  @override
  String get signupUsernameHint => 'एक उपयोगकर्ता नाम चुनें';

  @override
  String get signupEmailLabel => 'ईमेल';

  @override
  String get signupEmailHint => 'अपना ईमेल दर्ज करें';

  @override
  String get signupPasswordHint => 'पासवर्ड दर्ज करें';

  @override
  String get signupErrorFillAllFields => 'कृपया सभी फ़ील्ड भरें।';

  @override
  String get signupErrorRegistrationFailed => 'पंजीकरण विफल हुआ।';

  @override
  String personalizationStepLabel(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get personalizationSkip => 'छोड़ें';

  @override
  String get personalizationSkipPersonalization => 'Personalization छोड़ें';

  @override
  String get personalizationSaveFinishButton => 'सहेजें और समाप्त करें';

  @override
  String get personalizationBasicInfoTitle => 'मूल जानकारी';

  @override
  String get personalizationBasicInfoSubtitle => 'अपने बारे में थोड़ा बताएं।';

  @override
  String get personalizationYourAgeLabel => 'आपकी आयु';

  @override
  String get personalizationAgeHint => 'अपनी आयु दर्ज करें';

  @override
  String get personalizationGenderLabel => 'लिंग';

  @override
  String get personalizationGenderMale => 'पुरुष';

  @override
  String get personalizationGenderFemale => 'महिला';

  @override
  String get personalizationGenderOther => 'अन्य';

  @override
  String get personalizationPrimaryCropTitle => 'मुख्य फसल';

  @override
  String get personalizationPrimaryCropSubtitle =>
      'आप जो सबसे अधिक उगाते हैं वह फसल चुनें।';

  @override
  String get personalizationCropRiceLabel => 'चावल';

  @override
  String get personalizationCropRiceDesc => 'धान/चावल की खेती';

  @override
  String get personalizationCropWheatLabel => 'गेहूँ';

  @override
  String get personalizationCropWheatDesc => 'गेहूँ और अन्य अनाज';

  @override
  String get personalizationCropMaizeLabel => 'मक्का';

  @override
  String get personalizationCropMaizeDesc => 'मक्का की फसल';

  @override
  String get personalizationCropSugarcaneLabel => 'गन्ना';

  @override
  String get personalizationCropSugarcaneDesc => 'गन्ना की खेती';

  @override
  String get personalizationCropCottonLabel => 'कपास';

  @override
  String get personalizationCropCottonDesc => 'कपास की फसल';

  @override
  String get personalizationCropPulsesLabel => 'दालें';

  @override
  String get personalizationCropPulsesDesc => 'दालें और फलीदार फसलें';

  @override
  String get personalizationCropOilseedsLabel => 'तिलहन';

  @override
  String get personalizationCropOilseedsDesc => 'सरसों, मूंगफली आदि तिलहन';

  @override
  String get personalizationCropVegetablesLabel => 'सब्ज़ियाँ';

  @override
  String get personalizationCropVegetablesDesc => 'सब्ज़ी की खेती';

  @override
  String get personalizationCropFruitsLabel => 'फल';

  @override
  String get personalizationCropFruitsDesc => 'फलों के बाग और खेती';

  @override
  String get personalizationCropOtherLabel => 'अन्य';

  @override
  String get personalizationCropOtherDesc => 'कोई अन्य फसल';

  @override
  String get personalizationRegionTitle => 'आपका क्षेत्र';

  @override
  String get personalizationRegionSubtitle =>
      'मौसम और सलाह को व्यक्तिगत बनाने में मदद करें।';

  @override
  String get personalizationRegionHint => 'अपना क्षेत्र/राज्य दर्ज करें';

  @override
  String get personalizationSoilTypeTitle => 'मिट्टी का प्रकार';

  @override
  String get personalizationSoilTypeSubtitle =>
      'अपने खेत की मिट्टी का प्रकार चुनें।';

  @override
  String get personalizationSoilAlluvialLabel => 'जलोढ़';

  @override
  String get personalizationSoilAlluvialDesc =>
      'नदी द्वारा लाई गई उपजाऊ मिट्टी';

  @override
  String get personalizationSoilBlackLabel => 'काली';

  @override
  String get personalizationSoilBlackDesc =>
      'काली कपास मिट्टी, चिकनी मिट्टी से भरपूर';

  @override
  String get personalizationSoilRedLabel => 'लाल';

  @override
  String get personalizationSoilRedDesc =>
      'लाल मिट्टी, अक्सर अच्छी जल निकासी वाली';

  @override
  String get personalizationSoilLateriteLabel => 'लेटराइट';

  @override
  String get personalizationSoilLateriteDesc => 'लेटराइट मिट्टी, लौह-समृद्ध';

  @override
  String get personalizationSoilSandyLabel => 'रेतीली';

  @override
  String get personalizationSoilSandyDesc => 'रेतीली मिट्टी, अधिक जल निकासी';

  @override
  String get personalizationSoilMountainLabel => 'पर्वतीय';

  @override
  String get personalizationSoilMountainDesc => 'पर्वतीय/पहाड़ी मिट्टी';

  @override
  String get personalizationErrorAgeAndGender =>
      'कृपया मान्य आयु दर्ज करें और लिंग चुनें।';

  @override
  String get personalizationErrorSelectCrop => 'कृपया फसल का प्रकार चुनें।';

  @override
  String get personalizationErrorEnterRegion => 'कृपया अपना क्षेत्र दर्ज करें।';

  @override
  String get personalizationErrorSelectSoil => 'कृपया मिट्टी का प्रकार चुनें।';

  @override
  String get personalizationErrorInvalidAge => 'कृपया मान्य आयु दर्ज करें।';

  @override
  String get personalizationErrorSaveFailedCanSkip =>
      'सहेजने में विफल। आप अभी भी Personalization छोड़ सकते हैं।';
}
