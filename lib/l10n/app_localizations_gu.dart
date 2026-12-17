// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'ભાષા પસંદ કરો';

  @override
  String get selectLanguageSubtitle => 'લૉગિન પહેલાં તમારી ભાષા પસંદ કરો.';

  @override
  String get continueButton => 'ચાલુ રાખો';

  @override
  String get loginWelcomeBack => 'ફરીથી સ્વાગત છે';

  @override
  String get loginSubtitle => 'CropIntel AI સાથે ચાલુ રાખવા માટે\nલૉગિન કરો';

  @override
  String get loginEmailOrUsernameLabel => 'ઇમેઇલ અથવા યુઝરનેમ';

  @override
  String get loginEmailOrUsernameHint => 'ઇમેઇલ અથવા યુઝરનેમ';

  @override
  String get loginPasswordLabel => 'પાસવર્ડ';

  @override
  String get loginPasswordHint => 'પાસવર્ડ દાખલ કરો';

  @override
  String get loginButton => 'લૉગિન';

  @override
  String get loginForgotPassword => 'પાસવર્ડ ભૂલ્યા?';

  @override
  String get loginNoAccount => 'એકાઉન્ટ નથી?';

  @override
  String get loginSignUp => 'સાઇન અપ';

  @override
  String get loginEnterCredentialsError => 'કૃપા કરીને તમારી વિગતો દાખલ કરો.';

  @override
  String get loginFailed => 'લૉગિન નિષ્ફળ થયું.';

  @override
  String homeHello(String name) {
    return 'હેલો, $name';
  }

  @override
  String get homeHowAssist => 'હમણાં હું કેવી રીતે મદદ કરી શકું?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel સાથે\nવાત કરો';

  @override
  String get homeChatWithCropIntel => 'CropIntel સાથે\nચેટ';

  @override
  String get homeSearchByImage => 'છબીથી\nશોધો';

  @override
  String get homeFarmNews => 'કૃષિ સમાચાર';

  @override
  String get homeRefresh => 'રીફ્રેશ';

  @override
  String get homeNoNews => 'હમણાં કોઈ સમાચાર ઉપલબ્ધ નથી.';

  @override
  String get homeTapToReadFullArticle => 'પૂરો લેખ વાંચવા ટેપ કરો';

  @override
  String get homeTryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get homeFailedToLoadNews => 'સમાચાર લોડ થઇ શક્યા નથી';

  @override
  String get homeNewsConnectionError =>
      'ન્યુઝ સર્વર સાથે કનેક્ટ થઈ શક્યું નથી.\nબેકએન્ડ 5000 પોર્ટ પર ચાલી રહ્યું છે કે નહીં તપાસો.';

  @override
  String get catDiseaseAlert => 'રોગ ચેતવણી';

  @override
  String get catWeather => 'હવામાન';

  @override
  String get catMarket => 'બજાર';

  @override
  String get catFertilizer => 'ખાતર';

  @override
  String get catSeasonalTips => 'મોસમી ટીપ્સ';

  @override
  String get catPestControl => 'જીવાત નિયંત્રણ';

  @override
  String get catTechnology => 'તંત્રજ્ઞાન';

  @override
  String get catSoilHealth => 'માટી આરોગ્ય';

  @override
  String get weatherTitle => 'હવામાન';

  @override
  String get weatherSectionAlerts => 'ચેતવણીઓ';

  @override
  String get weatherSectionToday => 'આજ';

  @override
  String get weatherSectionForecast => 'અનુમાન';

  @override
  String get weatherErrorLoadProfile => 'પ્રોફાઇલ લોડ કરી શકાયું નથી.';

  @override
  String get weatherErrorSetRegion =>
      'હવામાન જોવા માટે Personalization માં તમારું પ્રદેશ/રાજ્ય સેટ કરો.';

  @override
  String get weatherErrorLoadWeather => 'હવામાન લોડ કરવામાં નિષ્ફળ.';

  @override
  String get weatherNoCurrentData => 'વર્તમાન હવામાન માહિતી ઉપલબ્ધ નથી.';

  @override
  String get weatherCurrentConditions => 'વર્તમાન સ્થિતિ';

  @override
  String get weatherFeelsNoValue => 'લાગે —';

  @override
  String weatherFeels(int temp) {
    return 'લાગે $temp°C';
  }

  @override
  String get weatherMetricTemp => 'તાપમાન';

  @override
  String get weatherMetricHumidity => 'ભેજ';

  @override
  String get weatherMetricWind => 'પવન';

  @override
  String get weatherNoForecastData => 'અનુમાન માહિતી ઉપલબ્ધ નથી.';

  @override
  String weatherRain(String pop) {
    return 'વરસાદ $pop';
  }

  @override
  String get weatherAlertFallback => 'હવામાન ચેતવણી';

  @override
  String get newsReadFullArticle => 'પૂરો લેખ વાંચો';

  @override
  String get newsOpenWebsite => 'આખી વેબસાઈટ ખોલો';

  @override
  String get newsPoweredBy => 'GNews દ્વારા સંચાલિત · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'સ્ત્રોત: $source · GNews દ્વારા સંચાલિત';
  }

  @override
  String get profileMyProfileTitle => 'મારો પ્રોફાઇલ';

  @override
  String get profileEditButton => 'એડિટ';

  @override
  String get profileSaveButton => 'સેવ';

  @override
  String get profileSavedToast => 'પ્રોફાઇલ સેવ થઈ ગયો!';

  @override
  String profileIdPrefix(String id) {
    return 'આઈડી: $id';
  }

  @override
  String get profileAccountDetailsSection => 'ખાતાની વિગતો';

  @override
  String get profilePreferencesSection => 'પસંદગીઓ';

  @override
  String get profileLanguageTitle => 'ભાષા';

  @override
  String get profileLanguageSubtitle => 'એપની ભાષા બદલો';

  @override
  String get profileUserIdLabel => 'યૂઝર આઈડી';

  @override
  String get profileFullNameLabel => 'પૂરું નામ';

  @override
  String get profileEmailAddressLabel => 'ઈમેઇલ સરનામું';

  @override
  String get profilePhoneNumberLabel => 'ફોન નંબર';

  @override
  String get profileLocationLabel => 'સ્થાન';

  @override
  String get profileEditPreferencesTitle => 'પસંદગીઓ એડિટ કરો';

  @override
  String get profileEditPreferencesSubtitle => 'લિંગ · વય · કેટેગરી';

  @override
  String get profileSignOutButton => 'સાઇન આઉટ';

  @override
  String get profileReadOnlyBadge => 'માત્ર વાંચવા';

  @override
  String get profilePhotoUpdatedToast => 'પ્રોફાઇલ ફોટો અપડેટ થયો!';

  @override
  String get profileUploadFailedToast => 'અપલોડ નિષ્ફળ';

  @override
  String profileErrorToast(String error) {
    return 'ભૂલ: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel માં સ્વાગત';

  @override
  String get chatWelcomeMessage =>
      'હેલો! હું CropIntel AI 🌿\nઆજે તમારી પાક માટે હું કેવી રીતે મદદ કરી શકું?';

  @override
  String get chatNewChatTitle => 'નવી ચેટ';

  @override
  String get chatNewChatButton => 'નવી ચેટ';

  @override
  String get chatTitleFallback => 'ચેટ';

  @override
  String get chatRecentLabel => 'તાજેતરની';

  @override
  String get chatHintAskAboutCrops => 'તમારા પાક વિશે પૂછો...';

  @override
  String get chatFarmerFallback => 'ખેડૂત';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ચેટ્સ',
      one: '1 ચેટ',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'માફ કરશો, હું પ્રતિભાવ બનાવી શક્યો નહીં.';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI સર્વરે ભૂલ પરત કરી (HTTP $code). કૃપા કરીને ફરી પ્રયાસ કરો.';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI સર્વર સુધી પહોંચી શકાયું નહીં. લોકલ સર્વર ચાલી રહ્યું છે અને આ નેટવર્ક પર ઉપલબ્ધ છે તેની ખાતરી કરો.';

  @override
  String chatErrorOccurred(String error) {
    return 'ભૂલ થઈ: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'છોડની છબી વિશ્લેષણ કરો';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI રોગ નિદાન માટે તમારા છોડનો ફોટો પસંદ કરો';

  @override
  String get chatTakePhoto => 'ફોટો લો';

  @override
  String get chatChooseFromGallery => 'ગેલેરીમાંથી પસંદ કરો';

  @override
  String get chatPlantDiseaseScanTitle => 'છોડ રોગ સ્કેન';

  @override
  String get chatNoDiagnosisReturned => 'કોઈ નિદાન મળ્યું નથી.';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'છબી વિશ્લેષણમાં ભૂલ (HTTP $code).\nકૃપા કરીને સર્વર લોગ્સ તપાસો.';
  }

  @override
  String get chatImagePreviewTitle => 'છબી પૂર્વાવલોકન';

  @override
  String get chatAddInstructionLabel => 'સૂચનો ઉમેરો (વૈકલ્પિક)';

  @override
  String get chatInstructionPlaceholder => 'આખી વેબસાઈટ ખોલો';

  @override
  String get chatCancelButton => 'રદ્દ કરો';

  @override
  String get chatSendButton => 'મોકલો';

  @override
  String get forgotPasswordTitle => 'પાસવર્ડ રીસેટ કરો';

  @override
  String get forgotPasswordSubtitle => 'થોડા પગલામાં તમારું પાસવર્ડ રીસેટ કરો.';

  @override
  String get forgotPasswordEmailAddressLabel => 'ઇમેઇલ સરનામું';

  @override
  String get forgotPasswordSendOtp => 'OTP મોકલો';

  @override
  String get forgotPasswordEnter6DigitCode => '6 અંકનો કોડ દાખલ કરો';

  @override
  String get forgotPasswordResendOtp => 'OTP ફરી મોકલો';

  @override
  String get forgotPasswordVerifyOtp => 'OTP ચકાસો';

  @override
  String get forgotPasswordNewPasswordLabel => 'નવો પાસવર્ડ';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'પાસવર્ડ ખાતરી કરો';

  @override
  String get forgotPasswordResetPassword => 'પાસવર્ડ રીસેટ કરો';

  @override
  String get forgotPasswordBackToLogin => 'લૉગિન પર પાછા જાઓ';

  @override
  String get forgotPasswordErrorEnterEmail =>
      'કૃપા કરીને તમારું ઇમેઇલ દાખલ કરો.';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP મોકલવામાં નિષ્ફળ.';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'કૃપા કરીને સંપૂર્ણ OTP દાખલ કરો.';

  @override
  String get forgotPasswordErrorInvalidOtp => 'અમાન્ય OTP.';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'કૃપા કરીને બંને પાસવર્ડ ફીલ્ડ ભરો.';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch =>
      'પાસવર્ડ્સ મેળ ખાતા નથી.';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'પાસવર્ડ ઓછામાં ઓછો 6 અક્ષરોનો હોવો જોઈએ.';

  @override
  String get forgotPasswordErrorResetFailed => 'પાસવર્ડ રીસેટ કરવામાં નિષ્ફળ.';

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
