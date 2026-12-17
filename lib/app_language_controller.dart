import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:google_mlkit_translation/google_mlkit_translation.dart';

import 'translation/mlkit_translation_service.dart';

class AppLanguageOption {
  final Locale locale;
  final String displayName;

  const AppLanguageOption({required this.locale, required this.displayName});
}

const List<AppLanguageOption> kAppLanguageOptions = <AppLanguageOption>[
  AppLanguageOption(locale: Locale('en'), displayName: 'English'),
  AppLanguageOption(locale: Locale('hi'), displayName: 'हिन्दी'),
  AppLanguageOption(locale: Locale('ta'), displayName: 'தமிழ்'),
  AppLanguageOption(locale: Locale('bn'), displayName: 'বাংলা'),
  AppLanguageOption(locale: Locale('te'), displayName: 'తెలుగు'),
  AppLanguageOption(locale: Locale('mr'), displayName: 'मराठी'),
  AppLanguageOption(locale: Locale('kn'), displayName: 'ಕನ್ನಡ'),
  AppLanguageOption(locale: Locale('gu'), displayName: 'ગુજરાતી'),
  AppLanguageOption(locale: Locale('ml'), displayName: 'മലയാളം'),
  AppLanguageOption(locale: Locale('as'), displayName: 'অসমীয়া'),
  AppLanguageOption(locale: Locale('pa'), displayName: 'ਪੰਜਾਬੀ'),
];

String appLanguageDisplayName(Locale locale) {
  for (final option in kAppLanguageOptions) {
    if (option.locale.languageCode == locale.languageCode) {
      return option.displayName;
    }
  }
  return locale.languageCode.toUpperCase();
}

class AppLanguageController extends ChangeNotifier {
  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  MlkitTranslationService _translator = MlkitTranslationService.disabled();
  MlkitTranslationService get translator => _translator;

  bool _isPreparing = false;
  bool get isPreparing => _isPreparing;

  static bool get _mlkitTranslationSupported {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  static TranslateLanguage? _mlkitTargetFor(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return TranslateLanguage.english;
      case 'hi':
        return TranslateLanguage.hindi;
      case 'ta':
        return TranslateLanguage.tamil;
      case 'bn':
        return TranslateLanguage.bengali;
      case 'te':
        return TranslateLanguage.telugu;
      case 'mr':
        return TranslateLanguage.marathi;
      case 'kn':
        return TranslateLanguage.kannada;
      case 'gu':
        return TranslateLanguage.gujarati;
      // Assamese is supported for UI localization (locale: 'as'),
      // but ML Kit on-device translation does not currently expose an Assamese model.
      // Same for Malayalam ('ml') and Punjabi ('pa') in the currently used plugin.
      case 'ml':
      case 'pa':
      case 'as':
      default:
        return null;
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;

    _isPreparing = true;
    notifyListeners();

    _locale = locale;

    // Tear down previous translator (if any) and prepare new one.
    _translator.dispose();

    if (!_mlkitTranslationSupported) {
      _translator = MlkitTranslationService.disabled();
      _isPreparing = false;
      notifyListeners();
      return;
    }

    final target = _mlkitTargetFor(locale);
    if (target == null || target == TranslateLanguage.english) {
      _translator = MlkitTranslationService.disabled();
    } else {
      final service = MlkitTranslationService(
        sourceLanguage: TranslateLanguage.english,
        targetLanguage: target,
      );
      await service.prepare();
      _translator = service;
    }

    _isPreparing = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _translator.dispose();
    super.dispose();
  }
}
