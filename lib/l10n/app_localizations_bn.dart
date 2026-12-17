// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'ভাষা নির্বাচন করুন';

  @override
  String get selectLanguageSubtitle =>
      'লগইনের আগে আপনার পছন্দের ভাষা নির্বাচন করুন।';

  @override
  String get continueButton => 'চালিয়ে যান';

  @override
  String get loginWelcomeBack => 'আবার স্বাগতম';

  @override
  String get loginSubtitle => 'CropIntel AI ব্যবহার করতে\nলগইন করুন';

  @override
  String get loginEmailOrUsernameLabel => 'ইমেইল বা ইউজারনেম';

  @override
  String get loginEmailOrUsernameHint => 'ইমেইল বা ইউজারনেম';

  @override
  String get loginPasswordLabel => 'পাসওয়ার্ড';

  @override
  String get loginPasswordHint => 'পাসওয়ার্ড লিখুন';

  @override
  String get loginButton => 'লগইন';

  @override
  String get loginForgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get loginNoAccount => 'অ্যাকাউন্ট নেই?';

  @override
  String get loginSignUp => 'সাইন আপ';

  @override
  String get loginEnterCredentialsError => 'অনুগ্রহ করে আপনার তথ্য দিন।';

  @override
  String get loginFailed => 'লগইন ব্যর্থ হয়েছে।';

  @override
  String homeHello(String name) {
    return 'হ্যালো, $name';
  }

  @override
  String get homeHowAssist => 'এখন আমি কীভাবে সাহায্য করতে পারি?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel-এর সাথে\nকথা বলুন';

  @override
  String get homeChatWithCropIntel => 'CropIntel-এর সাথে\nচ্যাট';

  @override
  String get homeSearchByImage => 'ছবি দিয়ে\nখুঁজুন';

  @override
  String get homeFarmNews => 'কৃষি সংবাদ';

  @override
  String get homeRefresh => 'রিফ্রেশ';

  @override
  String get homeNoNews => 'এই মুহূর্তে কোনো সংবাদ নেই।';

  @override
  String get homeTapToReadFullArticle => 'সম্পূর্ণ লেখা পড়তে ট্যাপ করুন';

  @override
  String get homeTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get homeFailedToLoadNews => 'সংবাদ লোড করা যায়নি';

  @override
  String get homeNewsConnectionError =>
      'সংবাদ সার্ভারে সংযোগ করা যায়নি।\nব্যাকএন্ড সার্ভার 5000 পোর্টে চলছে কিনা দেখুন।';

  @override
  String get catDiseaseAlert => 'রোগ সতর্কতা';

  @override
  String get catWeather => 'আবহাওয়া';

  @override
  String get catMarket => 'বাজার';

  @override
  String get catFertilizer => 'সার';

  @override
  String get catSeasonalTips => 'ঋতুভিত্তিক টিপস';

  @override
  String get catPestControl => 'পোকা নিয়ন্ত্রণ';

  @override
  String get catTechnology => 'প্রযুক্তি';

  @override
  String get catSoilHealth => 'মাটির স্বাস্থ্য';

  @override
  String get weatherTitle => 'আবহাওয়া';

  @override
  String get weatherSectionAlerts => 'সতর্কতা';

  @override
  String get weatherSectionToday => 'আজ';

  @override
  String get weatherSectionForecast => 'পূর্বাভাস';

  @override
  String get weatherErrorLoadProfile => 'প্রোফাইল লোড করা যায়নি।';

  @override
  String get weatherErrorSetRegion =>
      'আবহাওয়া দেখার জন্য Personalization-এ আপনার অঞ্চল/রাজ্য সেট করুন।';

  @override
  String get weatherErrorLoadWeather => 'আবহাওয়া লোড করা যায়নি।';

  @override
  String get weatherNoCurrentData => 'বর্তমান আবহাওয়ার ডেটা নেই।';

  @override
  String get weatherCurrentConditions => 'বর্তমান অবস্থা';

  @override
  String get weatherFeelsNoValue => 'অনুভূত —';

  @override
  String weatherFeels(int temp) {
    return 'অনুভূত $temp°C';
  }

  @override
  String get weatherMetricTemp => 'তাপমাত্রা';

  @override
  String get weatherMetricHumidity => 'আর্দ্রতা';

  @override
  String get weatherMetricWind => 'বাতাস';

  @override
  String get weatherNoForecastData => 'পূর্বাভাস ডেটা নেই।';

  @override
  String weatherRain(String pop) {
    return 'বৃষ্টি $pop';
  }

  @override
  String get weatherAlertFallback => 'আবহাওয়া সতর্কতা';

  @override
  String get newsReadFullArticle => 'সম্পূর্ণ লেখা পড়ুন';

  @override
  String get newsOpenWebsite => 'সম্পূর্ণ ওয়েবসাইট খুলুন';

  @override
  String get newsPoweredBy => 'GNews দ্বারা চালিত · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'সূত্র: $source · GNews দ্বারা চালিত';
  }

  @override
  String get profileMyProfileTitle => 'আমার প্রোফাইল';

  @override
  String get profileEditButton => 'সম্পাদনা';

  @override
  String get profileSaveButton => 'সংরক্ষণ';

  @override
  String get profileSavedToast => 'প্রোফাইল সংরক্ষিত হয়েছে!';

  @override
  String profileIdPrefix(String id) {
    return 'আইডি: $id';
  }

  @override
  String get profileAccountDetailsSection => 'অ্যাকাউন্টের বিস্তারিত';

  @override
  String get profilePreferencesSection => 'পছন্দসমূহ';

  @override
  String get profileLanguageTitle => 'ভাষা';

  @override
  String get profileLanguageSubtitle => 'অ্যাপের ভাষা পরিবর্তন করুন';

  @override
  String get profileUserIdLabel => 'ইউজার আইডি';

  @override
  String get profileFullNameLabel => 'পূর্ণ নাম';

  @override
  String get profileEmailAddressLabel => 'ইমেইল ঠিকানা';

  @override
  String get profilePhoneNumberLabel => 'ফোন নম্বর';

  @override
  String get profileLocationLabel => 'অবস্থান';

  @override
  String get profileEditPreferencesTitle => 'পছন্দ সম্পাদনা';

  @override
  String get profileEditPreferencesSubtitle => 'লিঙ্গ · বয়স · বিভাগ';

  @override
  String get profileSignOutButton => 'সাইন আউট';

  @override
  String get profileReadOnlyBadge => 'শুধু পড়ার জন্য';

  @override
  String get profilePhotoUpdatedToast => 'প্রোফাইল ছবি আপডেট হয়েছে!';

  @override
  String get profileUploadFailedToast => 'আপলোড ব্যর্থ হয়েছে';

  @override
  String profileErrorToast(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel-এ স্বাগতম';

  @override
  String get chatWelcomeMessage =>
      'হ্যালো! আমি CropIntel AI 🌿\nআজ আপনার ফসল সম্পর্কে কীভাবে সাহায্য করতে পারি?';

  @override
  String get chatNewChatTitle => 'নতুন চ্যাট';

  @override
  String get chatNewChatButton => 'নতুন চ্যাট';

  @override
  String get chatTitleFallback => 'চ্যাট';

  @override
  String get chatRecentLabel => 'সাম্প্রতিক';

  @override
  String get chatHintAskAboutCrops => 'আপনার ফসল সম্পর্কে জিজ্ঞাসা করুন...';

  @override
  String get chatFarmerFallback => 'কৃষক';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি চ্যাট',
      one: '1টি চ্যাট',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'দুঃখিত, আমি কোনো উত্তর তৈরি করতে পারিনি।';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI সার্ভার একটি ত্রুটি ফেরত দিয়েছে (HTTP $code). অনুগ্রহ করে আবার চেষ্টা করুন।';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI সার্ভারে পৌঁছানো যায়নি। নিশ্চিত করুন লোকাল সার্ভার চলছে এবং এই নেটওয়ার্কে অ্যাক্সেসযোগ্য।';

  @override
  String chatErrorOccurred(String error) {
    return 'একটি ত্রুটি হয়েছে: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'গাছের ছবি বিশ্লেষণ করুন';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI রোগ নির্ণয়ের জন্য আপনার গাছের একটি ছবি নির্বাচন করুন';

  @override
  String get chatTakePhoto => 'ছবি তুলুন';

  @override
  String get chatChooseFromGallery => 'গ্যালারি থেকে বাছুন';

  @override
  String get chatPlantDiseaseScanTitle => 'গাছের রোগ স্ক্যান';

  @override
  String get chatNoDiagnosisReturned => 'কোনো নির্ণয় পাওয়া যায়নি।';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'ছবি বিশ্লেষণে ত্রুটি (HTTP $code).\nঅনুগ্রহ করে সার্ভার লগ দেখুন।';
  }

  @override
  String get chatImagePreviewTitle => 'ছবির পূর্বরূপ';

  @override
  String get chatAddInstructionLabel => 'নির্দেশনা যোগ করুন (ঐচ্ছিক)';

  @override
  String get chatInstructionPlaceholder =>
      'উদাহরণ, \"রোগের জন্য পরীক্ষা করুন\", \"এটি কী ফসল?\"...';

  @override
  String get chatCancelButton => 'বাতিল করুন';

  @override
  String get chatSendButton => 'পাঠান';

  @override
  String get forgotPasswordTitle => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get forgotPasswordSubtitle =>
      'কয়েকটি ধাপে আপনার পাসওয়ার্ড রিসেট করুন।';

  @override
  String get forgotPasswordEmailAddressLabel => 'ইমেইল ঠিকানা';

  @override
  String get forgotPasswordSendOtp => 'ওটিপি পাঠান';

  @override
  String get forgotPasswordEnter6DigitCode => '৬-সংখ্যার কোড লিখুন';

  @override
  String get forgotPasswordResendOtp => 'ওটিপি আবার পাঠান';

  @override
  String get forgotPasswordVerifyOtp => 'ওটিপি যাচাই করুন';

  @override
  String get forgotPasswordNewPasswordLabel => 'নতুন পাসওয়ার্ড';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get forgotPasswordResetPassword => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get forgotPasswordBackToLogin => 'লগইনে ফিরে যান';

  @override
  String get forgotPasswordErrorEnterEmail => 'অনুগ্রহ করে আপনার ইমেইল লিখুন।';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'ওটিপি পাঠাতে ব্যর্থ হয়েছে।';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'অনুগ্রহ করে সম্পূর্ণ ওটিপি লিখুন।';

  @override
  String get forgotPasswordErrorInvalidOtp => 'অবৈধ ওটিপি।';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'অনুগ্রহ করে উভয় পাসওয়ার্ড ফিল্ড পূরণ করুন।';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch => 'পাসওয়ার্ড মিলছে না।';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে।';

  @override
  String get forgotPasswordErrorResetFailed =>
      'পাসওয়ার্ড রিসেট করতে ব্যর্থ হয়েছে।';

  @override
  String get signupTitleCreateAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get signupTitleVerifyEmail => 'ইমেইল যাচাই করুন';

  @override
  String get signupSubtitleCreateAccount =>
      'শুরু করতে আপনার অ্যাকাউন্ট তৈরি করুন।';

  @override
  String signupSubtitleOtpSentTo(String email) {
    return 'আমরা $email-এ ওটিপি পাঠিয়েছি';
  }

  @override
  String get signupButtonSendOtp => 'ওটিপি পাঠান';

  @override
  String get signupButtonCreateAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get signupBackToEditDetails => 'তথ্য সম্পাদনা করতে ফিরে যান';

  @override
  String get signupAlreadyHaveAccount => 'আগে থেকেই অ্যাকাউন্ট আছে? ';

  @override
  String get signupLoginLink => 'লগইন';

  @override
  String get signupFullNameLabel => 'পূর্ণ নাম';

  @override
  String get signupFullNameHint => 'আপনার পূর্ণ নাম লিখুন';

  @override
  String get signupUsernameLabel => 'ইউজারনেম';

  @override
  String get signupUsernameHint => 'একটি ইউজারনেম বেছে নিন';

  @override
  String get signupEmailLabel => 'ইমেইল';

  @override
  String get signupEmailHint => 'আপনার ইমেইল লিখুন';

  @override
  String get signupPasswordHint => 'পাসওয়ার্ড লিখুন';

  @override
  String get signupErrorFillAllFields => 'অনুগ্রহ করে সব ঘর পূরণ করুন।';

  @override
  String get signupErrorRegistrationFailed => 'রেজিস্ট্রেশন ব্যর্থ হয়েছে।';

  @override
  String personalizationStepLabel(int step, int total) {
    return 'ধাপ $step / $total';
  }

  @override
  String get personalizationSkip => 'এড়িয়ে যান';

  @override
  String get personalizationSkipPersonalization =>
      'পার্সোনালাইজেশন এড়িয়ে যান';

  @override
  String get personalizationSaveFinishButton => 'সংরক্ষণ করুন ও শেষ করুন';

  @override
  String get personalizationBasicInfoTitle => 'মৌলিক তথ্য';

  @override
  String get personalizationBasicInfoSubtitle => 'আপনার সম্পর্কে কিছু বলুন।';

  @override
  String get personalizationYourAgeLabel => 'আপনার বয়স';

  @override
  String get personalizationAgeHint => 'আপনার বয়স লিখুন';

  @override
  String get personalizationGenderLabel => 'লিঙ্গ';

  @override
  String get personalizationGenderMale => 'পুরুষ';

  @override
  String get personalizationGenderFemale => 'মহিলা';

  @override
  String get personalizationGenderOther => 'অন্যান্য';

  @override
  String get personalizationPrimaryCropTitle => 'প্রধান ফসল';

  @override
  String get personalizationPrimaryCropSubtitle =>
      'আপনি যে ফসলটি সবচেয়ে বেশি চাষ করেন তা নির্বাচন করুন।';

  @override
  String get personalizationCropRiceLabel => 'ধান';

  @override
  String get personalizationCropRiceDesc => 'ধান/চালের চাষ';

  @override
  String get personalizationCropWheatLabel => 'গম';

  @override
  String get personalizationCropWheatDesc => 'গম ও অনুরূপ শস্য';

  @override
  String get personalizationCropMaizeLabel => 'ভুট্টা';

  @override
  String get personalizationCropMaizeDesc => 'ভুট্টা চাষ';

  @override
  String get personalizationCropSugarcaneLabel => 'আখ';

  @override
  String get personalizationCropSugarcaneDesc => 'আখ চাষ';

  @override
  String get personalizationCropCottonLabel => 'কাপাস';

  @override
  String get personalizationCropCottonDesc => 'কাপাস চাষ';

  @override
  String get personalizationCropPulsesLabel => 'ডাল';

  @override
  String get personalizationCropPulsesDesc => 'মসুর, ডাল ও শিম জাতীয়';

  @override
  String get personalizationCropOilseedsLabel => 'তেলবীজ';

  @override
  String get personalizationCropOilseedsDesc => 'সরিষা, চিনাবাদাম ও তেলবীজ ফসল';

  @override
  String get personalizationCropVegetablesLabel => 'সবজি';

  @override
  String get personalizationCropVegetablesDesc => 'সবজি চাষ';

  @override
  String get personalizationCropFruitsLabel => 'ফল';

  @override
  String get personalizationCropFruitsDesc => 'ফল বাগান ও চাষ';

  @override
  String get personalizationCropOtherLabel => 'অন্যান্য';

  @override
  String get personalizationCropOtherDesc => 'অন্যান্য ফসল';

  @override
  String get personalizationRegionTitle => 'আপনার অঞ্চল';

  @override
  String get personalizationRegionSubtitle =>
      'আবহাওয়া ও পরামর্শ ব্যক্তিগত করতে সাহায্য করুন।';

  @override
  String get personalizationRegionHint => 'আপনার অঞ্চল/রাজ্য লিখুন';

  @override
  String get personalizationSoilTypeTitle => 'মাটির ধরন';

  @override
  String get personalizationSoilTypeSubtitle =>
      'আপনার জমির মাটির ধরন নির্বাচন করুন।';

  @override
  String get personalizationSoilAlluvialLabel => 'পলল';

  @override
  String get personalizationSoilAlluvialDesc => 'নদীর পলল জমা উর্বর মাটি';

  @override
  String get personalizationSoilBlackLabel => 'কালো';

  @override
  String get personalizationSoilBlackDesc => 'কালো তুলা মাটি, কাদামাটি সমৃদ্ধ';

  @override
  String get personalizationSoilRedLabel => 'লাল';

  @override
  String get personalizationSoilRedDesc =>
      'লাল মাটি, সাধারণত ভালো নিষ্কাশনযুক্ত';

  @override
  String get personalizationSoilLateriteLabel => 'ল্যাটেরাইট';

  @override
  String get personalizationSoilLateriteDesc => 'ল্যাটেরাইট মাটি, লোহা সমৃদ্ধ';

  @override
  String get personalizationSoilSandyLabel => 'বালুকাময়';

  @override
  String get personalizationSoilSandyDesc => 'বালুকাময় মাটি, বেশি নিষ্কাশন';

  @override
  String get personalizationSoilMountainLabel => 'পাহাড়ি';

  @override
  String get personalizationSoilMountainDesc => 'পাহাড়ি/পর্বতীয় মাটি';

  @override
  String get personalizationErrorAgeAndGender =>
      'অনুগ্রহ করে সঠিক বয়স লিখুন এবং লিঙ্গ নির্বাচন করুন।';

  @override
  String get personalizationErrorSelectCrop =>
      'অনুগ্রহ করে একটি ফসলের ধরন নির্বাচন করুন।';

  @override
  String get personalizationErrorEnterRegion =>
      'অনুগ্রহ করে আপনার অঞ্চল লিখুন।';

  @override
  String get personalizationErrorSelectSoil =>
      'অনুগ্রহ করে মাটির ধরন নির্বাচন করুন।';

  @override
  String get personalizationErrorInvalidAge => 'অনুগ্রহ করে সঠিক বয়স লিখুন।';

  @override
  String get personalizationErrorSaveFailedCanSkip =>
      'সংরক্ষণ ব্যর্থ হয়েছে। আপনি এখনও পার্সোনালাইজেশন এড়িয়ে যেতে পারেন।';
}
