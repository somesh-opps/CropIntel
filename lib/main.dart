import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cropintel/l10n/app_localizations.dart';

import 'app_language_controller.dart';
import 'splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppLanguageController(),
      child: Consumer<AppLanguageController>(
        builder: (context, lang, _) {
          return MaterialApp(
            title: 'CropIntel',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
              scaffoldBackgroundColor: const Color(0xFF000000),
              canvasColor: const Color(0xFF000000),
            ),
            locale: lang.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}

