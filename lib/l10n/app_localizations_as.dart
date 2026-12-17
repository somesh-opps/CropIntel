// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Assamese (`as`).
class AppLocalizationsAs extends AppLocalizations {
  AppLocalizationsAs([String locale = 'as']) : super(locale);

  @override
  String get appTitle => 'CropIntel';

  @override
  String get selectLanguageTitle => 'ভাষা বাছনি কৰক';

  @override
  String get selectLanguageSubtitle => 'লগইন কৰাৰ আগতে আপোনাৰ ভাষা বাছনি কৰক।';

  @override
  String get continueButton => 'আগবঢ়ক';

  @override
  String get loginWelcomeBack => 'পুনৰ স্বাগতম';

  @override
  String get loginSubtitle => 'CropIntel AI ব্যৱহাৰ কৰিবলৈ\nলগইন কৰক';

  @override
  String get loginEmailOrUsernameLabel => 'ইমেইল বা ইউজাৰনেম';

  @override
  String get loginEmailOrUsernameHint => 'ইমেইল বা ইউজাৰনেম';

  @override
  String get loginPasswordLabel => 'পাছৱৰ্ড';

  @override
  String get loginPasswordHint => 'পাছৱৰ্ড লিখক';

  @override
  String get loginButton => 'লগইন';

  @override
  String get loginForgotPassword => 'পাছৱৰ্ড পাহৰিলে?';

  @override
  String get loginNoAccount => 'একাউন্ট নাই?';

  @override
  String get loginSignUp => 'সাইন আপ';

  @override
  String get loginEnterCredentialsError => 'অনুগ্ৰহ কৰি আপোনাৰ তথ্য লিখক।';

  @override
  String get loginFailed => 'লগইন ব্যৰ্থ হৈছে।';

  @override
  String homeHello(String name) {
    return 'হেল্ল\' , $name';
  }

  @override
  String get homeHowAssist => 'এতিয়া মই কেনেকৈ সহায় কৰিব পাৰোঁ?';

  @override
  String get homeTalkWithCropIntel => 'CropIntel-ৰ সৈতে\nকথা পাতক';

  @override
  String get homeChatWithCropIntel => 'CropIntel-ৰ সৈতে\nচ্যাট';

  @override
  String get homeSearchByImage => 'ছবিৰে\nসন্ধান';

  @override
  String get homeFarmNews => 'কৃষি বাতৰি';

  @override
  String get homeRefresh => 'ৰিফ্ৰেশ';

  @override
  String get homeNoNews => 'এই মুহূৰ্তত কোনো বাতৰি নাই।';

  @override
  String get homeTapToReadFullArticle => 'সম্পূৰ্ণ প্ৰবন্ধ পঢ়িবলৈ টেপ কৰক';

  @override
  String get homeTryAgain => 'পুনৰ চেষ্টা কৰক';

  @override
  String get homeFailedToLoadNews => 'বাতৰি ল\'ড কৰিব পৰা নগ\'ল';

  @override
  String get homeNewsConnectionError =>
      'নিউজ ছাৰ্ভাৰৰ সৈতে সংযোগ স্থাপন কৰিব পৰা নগ\'ল।\nবেকএণ্ড 5000 প\'ৰ্টত চলি আছে নে চাওক।';

  @override
  String get catDiseaseAlert => 'ৰোগ সতৰ্কতা';

  @override
  String get catWeather => 'বতৰ';

  @override
  String get catMarket => 'বজাৰ';

  @override
  String get catFertilizer => 'সাৰ';

  @override
  String get catSeasonalTips => 'ঋতুভিত্তিক পৰামৰ্শ';

  @override
  String get catPestControl => 'কীট নিয়ন্ত্ৰণ';

  @override
  String get catTechnology => 'প্ৰযুক্তি';

  @override
  String get catSoilHealth => 'মাটিৰ স্বাস্থ্য';

  @override
  String get weatherTitle => 'বতৰ';

  @override
  String get weatherSectionAlerts => 'সতৰ্কতা';

  @override
  String get weatherSectionToday => 'আজি';

  @override
  String get weatherSectionForecast => 'পূৰ্বাভাস';

  @override
  String get weatherErrorLoadProfile => 'প্ৰ\'ফাইল ল\'ড কৰিব পৰা নগ\'ল।';

  @override
  String get weatherErrorSetRegion =>
      'বতৰ চাবলৈ Personalizationত আপোনাৰ অঞ্চল/ৰাজ্য ছেট কৰক।';

  @override
  String get weatherErrorLoadWeather => 'বতৰ ল\'ড কৰিব পৰা নগ\'ল।';

  @override
  String get weatherNoCurrentData => 'বৰ্তমান বতৰ ডাটা উপলব্ধ নহয়।';

  @override
  String get weatherCurrentConditions => 'বৰ্তমান অৱস্থা';

  @override
  String get weatherFeelsNoValue => 'অনুভৱ —';

  @override
  String weatherFeels(int temp) {
    return 'অনুভৱ $temp°C';
  }

  @override
  String get weatherMetricTemp => 'তাপমাত্রা';

  @override
  String get weatherMetricHumidity => 'আৰ্দ্ৰতা';

  @override
  String get weatherMetricWind => 'বতাহ';

  @override
  String get weatherNoForecastData => 'পূৰ্বাভাস ডাটা উপলব্ধ নহয়।';

  @override
  String weatherRain(String pop) {
    return 'বৰষুণ $pop';
  }

  @override
  String get weatherAlertFallback => 'বতৰ সতৰ্কতা';

  @override
  String get newsReadFullArticle => 'সম্পূৰ্ণ প্ৰবন্ধ পঢ়ক';

  @override
  String get newsOpenWebsite => 'সম্পূৰ্ণ ওয়েবছাইট খোলক';

  @override
  String get newsPoweredBy => 'GNews দ্বাৰা চালিত · CropIntel';

  @override
  String newsSourcePoweredBy(String source) {
    return 'উৎস: $source · GNews দ্বাৰা চালিত';
  }

  @override
  String get profileMyProfileTitle => 'মোৰ প্ৰ\'ফাইল';

  @override
  String get profileEditButton => 'সম্পাদনা';

  @override
  String get profileSaveButton => 'সংৰক্ষণ';

  @override
  String get profileSavedToast => 'প্ৰ\'ফাইল সংৰক্ষিত!';

  @override
  String profileIdPrefix(String id) {
    return 'আইডি: $id';
  }

  @override
  String get profileAccountDetailsSection => 'একাউণ্টৰ বিৱৰণ';

  @override
  String get profilePreferencesSection => 'পছন্দসমূহ';

  @override
  String get profileLanguageTitle => 'ভাষা';

  @override
  String get profileLanguageSubtitle => 'এপৰ ভাষা সলনি কৰক';

  @override
  String get profileUserIdLabel => 'ইউজাৰ আইডি';

  @override
  String get profileFullNameLabel => 'সম্পূৰ্ণ নাম';

  @override
  String get profileEmailAddressLabel => 'ইমেইল ঠিকনা';

  @override
  String get profilePhoneNumberLabel => 'ফোন নম্বৰ';

  @override
  String get profileLocationLabel => 'অৱস্থান';

  @override
  String get profileEditPreferencesTitle => 'পছন্দ সম্পাদনা';

  @override
  String get profileEditPreferencesSubtitle => 'লিংগ · বয়স · শ্ৰেণী';

  @override
  String get profileSignOutButton => 'চাইন আউট';

  @override
  String get profileReadOnlyBadge => 'কেৱল পঢ়িবলৈ';

  @override
  String get profilePhotoUpdatedToast => 'প্ৰ\'ফাইল ফটো আপডেট হৈছে!';

  @override
  String get profileUploadFailedToast => 'আপলোড বিফল';

  @override
  String profileErrorToast(String error) {
    return 'ত্ৰুটি: $error';
  }

  @override
  String get chatHeaderTitle => 'CropIntel AI';

  @override
  String get chatWelcomeTitle => 'CropIntel লৈ স্বাগতম';

  @override
  String get chatWelcomeMessage =>
      'হেল্ল\'! মই CropIntel AI 🌿\nআজি আপোনাৰ শস্য সম্পর্কে কেনেকৈ সহায় কৰিব পাৰোঁ?';

  @override
  String get chatNewChatTitle => 'নতুন চ্যাট';

  @override
  String get chatNewChatButton => 'নতুন চ্যাট';

  @override
  String get chatTitleFallback => 'চ্যাট';

  @override
  String get chatRecentLabel => 'সাম্প্ৰতিক';

  @override
  String get chatHintAskAboutCrops => 'আপোনাৰ শস্য সম্পর্কে সোধক...';

  @override
  String get chatFarmerFallback => 'কৃষক';

  @override
  String chatCountChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count চ্যাটসমূহ',
      one: '1 চ্যাট',
    );
    return '$_temp0';
  }

  @override
  String get chatSorryNoResponse => 'দুঃখিত, মই এটা উত্তৰ সৃষ্টি কৰিব পৰা নাই।';

  @override
  String chatAiServerHttpError(int code) {
    return 'AI ছাৰ্ভাৰে ত্ৰুটি ঘূৰাই দিলে (HTTP $code). অনুগ্ৰহ কৰি পুনৰ চেষ্টা কৰক।';
  }

  @override
  String get chatAiServerUnreachable =>
      'AI ছাৰ্ভাৰলৈ সংযোগ কৰিব পৰা নাই। লোকেল ছাৰ্ভাৰ চলি আছে আৰু এই নেটৱৰ্কত উপলব্ধ আছে নে নিশ্চিত কৰক।';

  @override
  String chatErrorOccurred(String error) {
    return 'এটা ত্ৰুটি ঘটিল: $error';
  }

  @override
  String get chatAnalyzePlantImageTitle => 'গছৰ ছবি বিশ্লেষণ কৰক';

  @override
  String get chatAnalyzePlantImageSubtitle =>
      'AI ৰোগ নিৰ্ণয়ৰ বাবে আপোনাৰ গছৰ এখন ফটো বাছনি কৰক';

  @override
  String get chatTakePhoto => 'ফটো তোলক';

  @override
  String get chatChooseFromGallery => 'গেলাৰীৰ পৰা বাছনি কৰক';

  @override
  String get chatPlantDiseaseScanTitle => 'গছৰ ৰোগ স্কেন';

  @override
  String get chatNoDiagnosisReturned => 'কোনো নিৰ্ণয় পোৱা নগ\'ল।';

  @override
  String chatAnalyzeImageHttpError(int code) {
    return 'ছবি বিশ্লেষণত ত্ৰুটি (HTTP $code).\nঅনুগ্ৰহ কৰি ছাৰ্ভাৰ লগ চাওক।';
  }

  @override
  String get chatImagePreviewTitle => 'ছবিৰ প্ৰাক্‌-দৃশ্য';

  @override
  String get chatAddInstructionLabel => 'নিৰ্দেশনা যোগ কৰক (ঐচ্ছিক)';

  @override
  String get chatInstructionPlaceholder =>
      'উৰ্দ্ধ.ও., \"ৰোগৰ বাবে পৰীক্ষা কৰক\", \"এটা কি ফসল?\"...';

  @override
  String get chatCancelButton => 'বাতিল কৰক';

  @override
  String get chatSendButton => 'পাঠাওক';

  @override
  String get forgotPasswordTitle => 'পাছৱৰ্ড পাহৰিলে?';

  @override
  String get forgotPasswordSubtitle =>
      'কেইটামান ধাপত আপোনাৰ পাছৱৰ্ড পুনৰ ছেট কৰক।';

  @override
  String get forgotPasswordEmailAddressLabel => 'ইমেইল ঠিকনা';

  @override
  String get forgotPasswordSendOtp => 'OTP পঠিয়াওক';

  @override
  String get forgotPasswordEnter6DigitCode => '৬-অংকৰ কোড লিখক';

  @override
  String get forgotPasswordResendOtp => 'OTP পুনৰ পঠিয়াওক';

  @override
  String get forgotPasswordVerifyOtp => 'OTP যাচাই কৰক';

  @override
  String get forgotPasswordNewPasswordLabel => 'নতুন পাছৱৰ্ড';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'পাছৱৰ্ড নিশ্চিত কৰক';

  @override
  String get forgotPasswordResetPassword => 'পাছৱৰ্ড পুনৰ ছেট কৰক';

  @override
  String get forgotPasswordBackToLogin => 'লগইনলৈ উভতি যাওক';

  @override
  String get forgotPasswordErrorEnterEmail => 'অনুগ্ৰহ কৰি আপোনাৰ ইমেইল লিখক।';

  @override
  String get forgotPasswordErrorSendOtpFailed => 'OTP পঠিয়াব পৰা নগ\'ল।';

  @override
  String get forgotPasswordErrorEnterCompleteOtp =>
      'অনুগ্ৰহ কৰি সম্পূৰ্ণ OTP লিখক।';

  @override
  String get forgotPasswordErrorInvalidOtp => 'অবৈধ OTP।';

  @override
  String get forgotPasswordErrorFillBothPasswords =>
      'অনুগ্ৰহ কৰি দুয়োটা পাছৱৰ্ড ক্ষেত্ৰ পূৰণ কৰক।';

  @override
  String get forgotPasswordErrorPasswordsDoNotMatch => 'পাছৱৰ্ড দুটা মিল নাই।';

  @override
  String get forgotPasswordErrorPasswordTooShort =>
      'পাছৱৰ্ড অন্তত 6 অক্ষৰ হ\'ব লাগিব।';

  @override
  String get forgotPasswordErrorResetFailed =>
      'পাছৱৰ্ড পুনৰ ছেট কৰিব পৰা নগ\'ল।';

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
