import 'dart:collection';

import 'package:translator/translator.dart';

class CloudTranslationService {
  CloudTranslationService._();

  static final CloudTranslationService instance = CloudTranslationService._();

  final GoogleTranslator _translator = GoogleTranslator();
  final Map<String, String> _cache = HashMap<String, String>();

  Future<String> translate({
    required String text,
    required String to,
    String from = 'en',
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return text;

    final target = to.trim().toLowerCase();
    if (target.isEmpty || target == 'en') return text;

    final key = '$from|$target|$trimmed';
    final cached = _cache[key];
    if (cached != null) return cached;

    try {
      final out = await _translator.translate(trimmed, from: from, to: target);
      final value = out.text;
      _cache[key] = value;
      return value;
    } catch (_) {
      return text;
    }
  }

  void clearCache() => _cache.clear();
}
