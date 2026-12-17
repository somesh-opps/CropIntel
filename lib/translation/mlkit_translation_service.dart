import 'dart:collection';

import 'package:google_mlkit_translation/google_mlkit_translation.dart';

class MlkitTranslationService {
  final bool enabled;
  final TranslateLanguage sourceLanguage;
  final TranslateLanguage targetLanguage;
  final bool isWifiRequiredForModelDownload;

  final OnDeviceTranslatorModelManager _modelManager;
  final Map<String, String> _cache;

  OnDeviceTranslator? _translator;
  Future<void>? _prepareFuture;

  MlkitTranslationService._disabled()
      : enabled = false,
        sourceLanguage = TranslateLanguage.english,
        targetLanguage = TranslateLanguage.english,
        isWifiRequiredForModelDownload = true,
        _modelManager = OnDeviceTranslatorModelManager(),
        _cache = HashMap();

  factory MlkitTranslationService.disabled() => MlkitTranslationService._disabled();

  MlkitTranslationService({
    required this.sourceLanguage,
    required this.targetLanguage,
    this.isWifiRequiredForModelDownload = true,
  })  : enabled = true,
        _modelManager = OnDeviceTranslatorModelManager(),
        _cache = HashMap();

  Future<void> prepare() {
    if (!enabled) return Future.value();

    final existing = _prepareFuture;
    if (existing != null) return existing;

    final future = _prepareInternal();
    _prepareFuture = future;
    return future;
  }

  Future<void> _prepareInternal() async {
    // Ensure models are available on device. (The manager is idempotent; it will
    // return quickly if already downloaded.)
    await _modelManager.downloadModel(
      sourceLanguage.bcpCode,
      isWifiRequired: isWifiRequiredForModelDownload,
    );
    await _modelManager.downloadModel(
      targetLanguage.bcpCode,
      isWifiRequired: isWifiRequiredForModelDownload,
    );

    _translator ??= OnDeviceTranslator(
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
    );
  }

  Future<String> translate(String text) async {
    if (!enabled) return text;

    final trimmed = text.trim();
    if (trimmed.isEmpty) return text;

    final cached = _cache[trimmed];
    if (cached != null) return cached;

    try {
      await prepare();
      final translator = _translator;
      if (translator == null) return text;

      final out = await translator.translateText(trimmed);
      _cache[trimmed] = out;
      return out;
    } catch (_) {
      return text;
    }
  }

  void dispose() {
    final translator = _translator;
    _translator = null;
    _prepareFuture = null;
    _cache.clear();
    translator?.close();
  }
}
