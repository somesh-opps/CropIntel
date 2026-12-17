import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app_language_controller.dart';
import 'gradient.dart';
import 'login_screen.dart';
import 'package:cropintel/l10n/app_localizations.dart';

class LanguageSelectionScreen extends StatefulWidget {
  final bool returnToPrevious;
  const LanguageSelectionScreen({super.key, this.returnToPrevious = false});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  Locale? _selected;

  @override
  void initState() {
    super.initState();
    final current = context.read<AppLanguageController>().locale;
    _selected = current;
  }

  Future<void> _continue() async {
    final selected = _selected;
    if (selected == null) return;

    final controller = context.read<AppLanguageController>();
    await controller.setLocale(selected);

    if (!mounted) return;

    if (widget.returnToPrevious) {
      Navigator.of(context).pop();
      return;
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = context.watch<AppLanguageController>();

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: AuroraGradient(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Text(
                  l10n.selectLanguageTitle,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.selectLanguageSubtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8DAAB8),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 18),

                Expanded(
                  child: ListView.separated(
                    itemCount: kAppLanguageOptions.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final opt = kAppLanguageOptions[index];
                      final isSelected = _selected?.languageCode == opt.locale.languageCode;

                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: controller.isPreparing
                            ? null
                            : () => setState(() => _selected = opt.locale),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF141E35),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF00EFDF).withValues(alpha: 0.45)
                                  : Colors.white.withValues(alpha: 0.06),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                                color: isSelected ? const Color(0xFF00EFDF) : Colors.white54,
                                size: 18,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  opt.displayName,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Text(
                                opt.locale.languageCode.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.40),
                                  fontWeight: FontWeight.w600,
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: controller.isPreparing ? null : _continue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00BFA5),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: controller.isPreparing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            l10n.continueButton,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
