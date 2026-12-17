import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'app_language_controller.dart';
import 'api_service.dart';
import 'gradient.dart';
import 'translation/cloud_translation_service.dart';
import 'user_session.dart';
import 'package:cropintel/l10n/app_localizations.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen>
    with SingleTickerProviderStateMixin {
  bool _loading = true;
  String? _error;

  Map<String, dynamic>? _location;
  Map<String, dynamic>? _data;

  String? _translatedCurrentSummary;
  List<String?> _translatedForecastSummaries = const <String?>[];
  List<Map<String, String?>> _translatedAlerts = const <Map<String, String?>>[];
  String? _lastLanguageCode;
  bool _translating = false;

  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _slideUp = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _load();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final lang = context.read<AppLanguageController>();
    final code = lang.locale.languageCode;

    _lastLanguageCode ??= code;
    if (_lastLanguageCode == code) return;

    _lastLanguageCode = code;

    if (_data != null && !_loading && !lang.isPreparing) {
      _translateDynamicTextIfNeeded();
      return;
    }

    setState(() {
      _translatedCurrentSummary = null;
      _translatedForecastSummaries = const <String?>[];
      _translatedAlerts = const <Map<String, String?>>[];
    });
  }

  Future<void> _load() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final session = UserSession.instance;

      final profile = await ApiService.getPersonalization(
        email: session.email.isNotEmpty ? session.email : null,
        userId: session.userId.isNotEmpty ? session.userId : null,
      );

      if (!mounted) return;
      final l10n = AppLocalizations.of(context);

      if (profile['status'] != 'success') {
        setState(() {
          _loading = false;
          _error = profile['message']?.toString() ?? l10n.weatherErrorLoadProfile;
        });
        return;
      }

      final data = profile['data'];
      final region =
          (data is Map<String, dynamic>) ? (data['region'] as String?) : null;

      if (region == null || region.trim().isEmpty) {
        setState(() {
          _loading = false;
          _error = l10n.weatherErrorSetRegion;
        });
        return;
      }

      final res = await ApiService.getWeatherDashboard(region: region.trim());
      if (!mounted) return;

      if (res['status'] == 'success') {
        setState(() {
          _loading = false;
          _location = res['location'] as Map<String, dynamic>?;
          _data = res['data'] as Map<String, dynamic>?;
        });

        _translateDynamicTextIfNeeded();
      } else {
        setState(() {
          _loading = false;
          _error = res['message']?.toString() ?? l10n.weatherErrorLoadWeather;
        });
      }
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.weatherErrorLoadWeather;
      });
    }
  }

  Future<void> _translateDynamicTextIfNeeded() async {
    if (!mounted) return;
    if (_data == null) return;
    if (_translating) return;

    final lang = context.read<AppLanguageController>();
    if (lang.isPreparing) return;

    final code = lang.locale.languageCode;
    final requestedCode = code;
    if (code == 'en') {
      setState(() {
        _translatedCurrentSummary = null;
        _translatedForecastSummaries = const <String?>[];
        _translatedAlerts = const <Map<String, String?>>[];
      });
      return;
    }

    Future<String> translateOne(String text) {
      if (lang.translator.enabled) {
        return lang.translator.translate(text);
      }
      return CloudTranslationService.instance.translate(text: text, to: code, from: 'en');
    }

    final current = _data?['current'];
    String currentSummary = '';
    if (current is Map) {
      final weatherList = current['weather'];
      if (weatherList is List && weatherList.isNotEmpty && weatherList.first is Map) {
        final first = weatherList.first as Map;
        currentSummary = (first['description'] ?? first['main'] ?? '').toString();
      }
    }

    final dailyRaw = _data?['daily'];
    final daily = (dailyRaw is List) ? dailyRaw.take(6).toList() : const <dynamic>[];

    final alertsRaw = _data?['alerts'];
    final alerts = (alertsRaw is List) ? alertsRaw.take(3).toList() : const <dynamic>[];

    setState(() {
      _translating = true;
    });

    try {
      final futures = <Future<void>>[];

      String? translatedCurrent;
      if (currentSummary.trim().isNotEmpty) {
        futures.add(() async {
          translatedCurrent = await translateOne(currentSummary);
        }());
      }

      final forecastOut = List<String?>.filled(daily.length, null);
      for (int i = 0; i < daily.length; i++) {
        final item = daily[i];
        if (item is! Map) continue;
        final w = item['weather'];
        String summary = '';
        if (w is List && w.isNotEmpty && w.first is Map) {
          summary = ((w.first as Map)['description'] ?? (w.first as Map)['main'] ?? '').toString();
        }
        if (summary.trim().isEmpty) continue;
        futures.add(() async {
          forecastOut[i] = await translateOne(summary);
        }());
      }

      final alertOut = List<Map<String, String?>>.generate(
        alerts.length,
        (_) => <String, String?>{'event': null, 'description': null},
      );
      for (int i = 0; i < alerts.length; i++) {
        final a = alerts[i];
        if (a is! Map) continue;

        final event = (a['event'] ?? '').toString();
        final desc = (a['description'] ?? '').toString();

        if (event.trim().isNotEmpty) {
          futures.add(() async {
            alertOut[i]['event'] = await translateOne(event);
          }());
        }
        if (desc.trim().isNotEmpty) {
          futures.add(() async {
            alertOut[i]['description'] = await translateOne(desc);
          }());
        }
      }

      await Future.wait(futures);
      if (!mounted) return;

      final currentCode = context.read<AppLanguageController>().locale.languageCode;
      if (currentCode != requestedCode) {
        setState(() {
          _translating = false;
        });
        return;
      }

      setState(() {
        _translatedCurrentSummary = translatedCurrent;
        _translatedForecastSummaries = forecastOut;
        _translatedAlerts = alertOut;
        _translating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _translating = false;
      });
    }
  }

  IconData _iconForWeather(dynamic weatherList) {
    try {
      if (weatherList is List && weatherList.isNotEmpty && weatherList.first is Map) {
        final m = (weatherList.first as Map);
        final main = (m['main'] ?? '').toString().toLowerCase();
        final desc = (m['description'] ?? '').toString().toLowerCase();

        if (main.contains('thunder') || desc.contains('thunder')) {
          return Icons.thunderstorm_rounded;
        }
        if (main.contains('rain') || desc.contains('rain') || desc.contains('shower')) {
          return Icons.grain_rounded;
        }
        if (main.contains('drizzle')) {
          return Icons.water_drop_rounded;
        }
        if (main.contains('snow')) {
          return Icons.ac_unit_rounded;
        }
        if (main.contains('mist') || main.contains('fog') || main.contains('haze') || main.contains('smoke')) {
          return Icons.foggy;
        }
        if (main.contains('cloud')) {
          return Icons.cloud_rounded;
        }
        if (main.contains('clear')) {
          return Icons.wb_sunny_rounded;
        }
      }
    } catch (_) {}
    return Icons.wb_sunny_outlined;
  }

  String _fmtDay(num? unixSeconds) {
    if (unixSeconds == null) return '';
    final dt = DateTime.fromMillisecondsSinceEpoch(unixSeconds.toInt() * 1000).toLocal();
    return DateFormat('EEE, d MMM').format(dt);
  }

  String _fmtTimeRange(num? start, num? end) {
    if (start == null || end == null) return '';
    final s = DateTime.fromMillisecondsSinceEpoch(start.toInt() * 1000).toLocal();
    final e = DateTime.fromMillisecondsSinceEpoch(end.toInt() * 1000).toLocal();
    return '${DateFormat('d MMM, h:mm a').format(s)} → ${DateFormat('d MMM, h:mm a').format(e)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locName = _location == null
        ? l10n.weatherTitle
        : [
            _location?['name']?.toString() ?? '',
            _location?['state']?.toString() ?? '',
          ].where((e) => e.trim().isNotEmpty).join(', ');

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: AuroraGradient(
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeIn,
            child: SlideTransition(
              position: _slideUp,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.maybePop(context),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.08),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.10),
                                width: 1,
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            locName.isEmpty ? l10n.weatherTitle : locName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _loading ? null : _load,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.08),
                              border: Border.all(
                                color: const Color(0xFF00EFDF).withValues(alpha: 0.30),
                                width: 1.2,
                              ),
                            ),
                            child: Icon(
                              Icons.refresh_rounded,
                              color: Colors.white.withValues(alpha: 0.9),
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                      child: _buildBody(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final l10n = AppLocalizations.of(context);
    if (_loading) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 60),
          child: CircularProgressIndicator(
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
      );
    }

    if (_error != null) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.10),
            width: 1,
          ),
        ),
        child: Text(
          _error!,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.90),
            fontSize: 13,
            height: 1.4,
          ),
        ),
      );
    }

    final current = _data?['current'];
    final daily = _data?['daily'];
    final alerts = _data?['alerts'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (alerts is List && alerts.isNotEmpty) ...[
          _sectionTitle(l10n.weatherSectionAlerts),
          const SizedBox(height: 10),
          for (int i = 0; i < alerts.length && i < 3; i++) _alertCard(alerts[i], i),
          const SizedBox(height: 18),
        ],

        _sectionTitle(l10n.weatherSectionToday),
        const SizedBox(height: 10),
        _currentCard(current),
        const SizedBox(height: 18),

        _sectionTitle(l10n.weatherSectionForecast),
        const SizedBox(height: 10),
        _forecastCard(daily),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.92),
        fontSize: 14,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _currentCard(dynamic current) {
    final l10n = AppLocalizations.of(context);
    if (current is! Map) {
      return _emptyCard(l10n.weatherNoCurrentData);
    }

    final temp = current['temp'];
    final feels = current['feels_like'];
    final humidity = current['humidity'];
    final wind = current['wind_speed'];
    final weatherList = current['weather'];
    String summary = '';
    if (weatherList is List && weatherList.isNotEmpty) {
      final first = weatherList.first;
      if (first is Map) {
        summary = (first['description'] ?? first['main'] ?? '').toString();
      }
    }

    final translatedSummary = _translatedCurrentSummary;
    if (translatedSummary != null && translatedSummary.trim().isNotEmpty) {
      summary = translatedSummary;
    }

    final icon = _iconForWeather(weatherList);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withValues(alpha: 0.07),
            Colors.white.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF00EFDF).withValues(alpha: 0.18),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00C896), Color(0xFF00EFDF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00EFDF).withValues(alpha: 0.22),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white.withValues(alpha: 0.95), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.isEmpty ? l10n.weatherCurrentConditions : summary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          temp == null ? '—' : '${(temp as num).round()}°',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.98),
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00EFDF).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: const Color(0xFF00EFDF).withValues(alpha: 0.25),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            feels == null
                                ? l10n.weatherFeelsNoValue
                                : l10n.weatherFeels((feels as num).round()),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              _metricChip(l10n.weatherMetricTemp, temp == null ? '—' : '${(temp as num).round()}°C'),
              _metricChip(
                l10n.weatherMetricHumidity,
                humidity == null ? '—' : '${humidity.toString()}%',
              ),
              _metricChip(
                l10n.weatherMetricWind,
                wind == null ? '—' : '${wind.toString()} m/s',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metricChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.55),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.95),
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _forecastCard(dynamic daily) {
    final l10n = AppLocalizations.of(context);
    if (daily is! List || daily.isEmpty) {
      return _emptyCard(l10n.weatherNoForecastData);
    }

    final days = daily.take(6).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withValues(alpha: 0.06),
            Colors.white.withValues(alpha: 0.04),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          for (int i = 0; i < days.length; i++) ...[
            _forecastRow(days[i], i),
            if (i != days.length - 1)
              Divider(color: Colors.white.withValues(alpha: 0.08), height: 16),
          ],
        ],
      ),
    );
  }

  Widget _forecastRow(dynamic item, int index) {
    final l10n = AppLocalizations.of(context);
    if (item is! Map) {
      return const SizedBox.shrink();
    }

    final dt = item['dt'];
    final temp = item['temp'];
    final minT = (temp is Map) ? temp['min'] : null;
    final maxT = (temp is Map) ? temp['max'] : null;
    final pop = item['pop'];

    String summary = '';
    final w = item['weather'];
    if (w is List && w.isNotEmpty && w.first is Map) {
      summary = ((w.first as Map)['description'] ?? (w.first as Map)['main'] ?? '').toString();
    }

    if (index >= 0 && index < _translatedForecastSummaries.length) {
      final translated = _translatedForecastSummaries[index];
      if (translated != null && translated.trim().isNotEmpty) {
        summary = translated;
      }
    }

    final popText = (pop is num) ? '${(pop * 100).round()}%' : '—';

    final icon = _iconForWeather(w);
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF00EFDF).withValues(alpha: 0.10),
            border: Border.all(
              color: const Color(0xFF00EFDF).withValues(alpha: 0.18),
              width: 1,
            ),
          ),
          child: Icon(icon, color: Colors.white.withValues(alpha: 0.90), size: 16),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _fmtDay(dt),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                summary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.55),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: const Color(0xFF00EFDF).withValues(alpha: 0.14),
              width: 1,
            ),
          ),
          child: Text(
            l10n.weatherRain(popText),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.70),
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${maxT == null ? '—' : (maxT as num).round()}° / ${minT == null ? '—' : (minT as num).round()}°',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.95),
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  Widget _alertCard(dynamic alert, int index) {
    final l10n = AppLocalizations.of(context);
    if (alert is! Map) {
      return const SizedBox.shrink();
    }

    var event = (alert['event'] ?? l10n.weatherAlertFallback).toString();
    final sender = (alert['sender_name'] ?? '').toString();
    var desc = (alert['description'] ?? '').toString();
    final start = alert['start'];
    final end = alert['end'];

    if (index >= 0 && index < _translatedAlerts.length) {
      final t = _translatedAlerts[index];
      final te = t['event'];
      final td = t['description'];
      if (te != null && te.trim().isNotEmpty) event = te;
      if (td != null && td.trim().isNotEmpty) desc = td;
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF00EFDF).withValues(alpha: 0.22),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded,
                  color: Colors.white.withValues(alpha: 0.92), size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  event,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.95),
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (start != null && end != null)
            Text(
              _fmtTimeRange(start as num?, end as num?),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.55),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          if (sender.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              sender,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.55),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (desc.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              desc,
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 12,
                height: 1.35,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _emptyCard(String msg) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: 1,
        ),
      ),
      child: Text(
        msg,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.80),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
