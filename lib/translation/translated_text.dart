import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_language_controller.dart';
import 'cloud_translation_service.dart';

class TranslatedText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const TranslatedText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AppLanguageController>(
      builder: (context, controller, _) {
        final translator = controller.translator;
        final lang = controller.locale.languageCode;
        if (!translator.enabled) {
          if (lang == 'en') {
            return Text(
              text,
              style: style,
              textAlign: textAlign,
              maxLines: maxLines,
              overflow: overflow,
            );
          }

          return FutureBuilder<String>(
            future: CloudTranslationService.instance
                .translate(text: text, to: lang, from: 'en'),
            builder: (context, snapshot) {
              final value = snapshot.data ?? text;
              return Text(
                value,
                style: style,
                textAlign: textAlign,
                maxLines: maxLines,
                overflow: overflow,
              );
            },
          );
        }

        if (lang == 'en') {
          return Text(
            text,
            style: style,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
          );
        }

        return FutureBuilder<String>(
          future: translator.translate(text),
          builder: (context, snapshot) {
            final value = snapshot.data ?? text;
            return Text(
              value,
              style: style,
              textAlign: textAlign,
              maxLines: maxLines,
              overflow: overflow,
            );
          },
        );
      },
    );
  }
}
