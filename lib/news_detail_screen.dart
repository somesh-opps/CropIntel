import 'package:material_ui/material_ui.dart';
import 'gradient.dart';
import 'package:cropintel/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'translation/translated_text.dart';
import 'api_service.dart';

class NewsArticle {
  final String articleId;
  final String title;
  final String category;    // first entry in categories list (snake_case key)
  final String description; // replaces old 'summary'
  final String content;     // provider-supplied full text/snippet (if available)
  final String url;
  final String imageUrl;
  final String source;
  final String publishedAt;

  const NewsArticle({
    required this.articleId,
    required this.title,
    required this.category,
    required this.description,
    required this.content,
    required this.url,
    required this.imageUrl,
    required this.source,
    required this.publishedAt,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    // categories is a list; pick the first as the primary display category
    final catList = json['categories'];
    String cat = 'seasonal_tips';
    if (catList is List && catList.isNotEmpty) {
      cat = catList.first.toString();
    }
    return NewsArticle(
      articleId:   json['article_id']   ?? '',
      title:       json['title']        ?? '',
      category:    cat,
      description: json['description']  ?? '',
      content:     json['content']      ?? '',
      url:         json['url']          ?? '',
      imageUrl:    json['image_url']    ?? '',
      source:      json['source']       ?? '',
      publishedAt: json['published_at'] ?? '',
    );
  }

  String categoryLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    switch (category) {
      case 'disease_alert':
        return l10n.catDiseaseAlert;
      case 'weather':
        return l10n.catWeather;
      case 'market':
        return l10n.catMarket;
      case 'fertilizer':
        return l10n.catFertilizer;
      case 'seasonal_tips':
        return l10n.catSeasonalTips;
      case 'pest_control':
        return l10n.catPestControl;
      case 'technology':
        return l10n.catTechnology;
      case 'soil_health':
        return l10n.catSoilHealth;
      default:
        return category;
    }
  }

  String formattedDate(BuildContext context) {
    try {
      final dt = DateTime.parse(publishedAt).toLocal();
      final localeName = Localizations.localeOf(context).toLanguageTag();
      return DateFormat.yMMMd(localeName).format(dt);
    } catch (_) {
      return '';
    }
  }
}

class NewsDetailScreen extends StatefulWidget {
  final NewsArticle article;
  const NewsDetailScreen({super.key, required this.article});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;

  bool _isLoading = false;
  String? _content;
  String? _loadError;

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

    _loadFullArticle();
  }

  Future<void> _loadFullArticle() async {
    final id = widget.article.articleId.trim();
    if (id.isEmpty) {
      setState(() {
        _content = widget.article.content.isNotEmpty
            ? widget.article.content
            : widget.article.description;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    final result = await ApiService.getNewsArticle(id);
    if (!mounted) return;

    if (result['status'] == 'success' && result['article'] is Map<String, dynamic>) {
      final art = result['article'] as Map<String, dynamic>;
      final content = (art['content'] ?? '').toString().trim();
      setState(() {
        _content = content.isNotEmpty
            ? content
            : (widget.article.content.isNotEmpty ? widget.article.content : widget.article.description);
        _isLoading = false;
      });
    } else {
      setState(() {
        _loadError = (result['message'] ?? '').toString();
        _content = widget.article.content.isNotEmpty
            ? widget.article.content
            : widget.article.description;
        _isLoading = false;
      });
    }
  }

  Future<void> _openWebsite() async {
    final url = widget.article.url.trim();
    if (url.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No website URL available')),
        );
      }
      return;
    }

    try {
      // Ensure URL has proper scheme
      String finalUrl = url;
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        finalUrl = 'https://$url';
      }

      final uri = Uri.parse(finalUrl);
      
      // Check if URL is valid
      if (uri.host.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Invalid URL format')),
          );
        }
        return;
      }

      // Try to launch
      final canLaunch = await canLaunchUrl(uri);
      if (canLaunch) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Cannot open URL: $finalUrl')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cat  = widget.article.category;
    final deco = _categoryDeco(cat);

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
                  // ── Header ────────────────────────────────────────────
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
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: (deco['color'] as Color)
                                .withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: (deco['color'] as Color)
                                  .withValues(alpha: 0.35),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                deco['icon'] as IconData,
                                color: deco['color'] as Color,
                                size: 13,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                widget.article.categoryLabel(context),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: deco['color'] as Color,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── Content ───────────────────────────────────────────
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Icon banner
                          Container(
                            width: double.infinity,
                            height: 160,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                colors: [
                                  (deco['color'] as Color)
                                      .withValues(alpha: 0.25),
                                  (deco['color'] as Color)
                                      .withValues(alpha: 0.05),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              border: Border.all(
                                color: (deco['color'] as Color)
                                    .withValues(alpha: 0.20),
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                deco['icon'] as IconData,
                                color: (deco['color'] as Color)
                                    .withValues(alpha: 0.80),
                                size: 64,
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Title
                          TranslatedText(
                            widget.article.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.25,
                              letterSpacing: 0.1,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Source + Date meta row
                          Row(
                            children: [
                              if (widget.article.source.isNotEmpty) ...[
                                Icon(
                                  Icons.newspaper_rounded,
                                  size: 12,
                                  color: Colors.white.withValues(alpha: 0.40),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  widget.article.source,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white.withValues(alpha: 0.55),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                              if (widget.article.source.isNotEmpty &&
                                  widget.article.formattedDate(context).isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6),
                                  child: Text(
                                    '·',
                                    style: TextStyle(
                                      color: Colors.white
                                          .withValues(alpha: 0.30),
                                    ),
                                  ),
                                ),
                              if (widget.article.formattedDate(context).isNotEmpty) ...[
                                Icon(
                                  Icons.calendar_today_rounded,
                                  size: 11,
                                  color: Colors.white.withValues(alpha: 0.40),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  widget.article.formattedDate(context),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white.withValues(alpha: 0.55),
                                  ),
                                ),
                              ],
                            ],
                          ),

                          const SizedBox(height: 18),

                          // Description card
                          if (widget.article.description.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: (deco['color'] as Color)
                                    .withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: (deco['color'] as Color)
                                      .withValues(alpha: 0.20),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 3,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: deco['color'] as Color,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TranslatedText(
                                      widget.article.description,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white
                                            .withValues(alpha: 0.80),
                                        height: 1.60,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          const SizedBox(height: 24),

                          // Divider
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12),
                                child: Text(
                                  l10n.newsReadFullArticle,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white.withValues(alpha: 0.30),
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // Full article content (text only)
                          Expanded(
                            child: SingleChildScrollView(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.04),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.08),
                                    width: 1,
                                  ),
                                ),
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (_isLoading)
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 14,
                                            height: 14,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor: AlwaysStoppedAnimation<Color>(
                                                (deco['color'] as Color).withValues(alpha: 0.80),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    else if (_loadError != null && _loadError!.isNotEmpty)
                                      Text(
                                        _loadError!,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white.withValues(alpha: 0.50),
                                        ),
                                      )
                                    else if ((_content ?? '').trim().isNotEmpty)
                                      TranslatedText(
                                        (_content ?? '').trim(),
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white.withValues(alpha: 0.82),
                                          height: 1.65,
                                        ),
                                      )
                                    else
                                      Text(
                                        'No content available',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white.withValues(alpha: 0.40),
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Open Website button
                          if (widget.article.url.isNotEmpty)
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: _openWebsite,
                                icon: const Icon(Icons.open_in_new_rounded, size: 16),
                                label: Text(l10n.newsOpenWebsite),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: (deco['color'] as Color).withValues(alpha: 0.25),
                                  foregroundColor: deco['color'] as Color,
                                  side: BorderSide(
                                    color: (deco['color'] as Color).withValues(alpha: 0.50),
                                    width: 1.5,
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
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

  Map<String, dynamic> _categoryDeco(String category) {
    switch (category) {
      case 'disease_alert':
        return {
          'icon':  Icons.coronavirus_outlined,
          'color': const Color(0xFFE57373),
        };
      case 'weather':
        return {
          'icon':  Icons.wb_sunny_outlined,
          'color': const Color(0xFFFFB74D),
        };
      case 'market':
        return {
          'icon':  Icons.show_chart_rounded,
          'color': const Color(0xFF81C784),
        };
      case 'fertilizer':
        return {
          'icon':  Icons.science_outlined,
          'color': const Color(0xFF64B5F6),
        };
      case 'seasonal_tips':
        return {
          'icon':  Icons.eco_outlined,
          'color': const Color(0xFFAED581),
        };
      case 'pest_control':
        return {
          'icon':  Icons.pest_control_outlined,
          'color': const Color(0xFFFF8A65),
        };
      case 'technology':
        return {
          'icon':  Icons.memory_outlined,
          'color': const Color(0xFF9575CD),
        };
      case 'soil_health':
        return {
          'icon':  Icons.terrain_outlined,
          'color': const Color(0xFFA1887F),
        };
      default:
        return {
          'icon':  Icons.article_outlined,
          'color': const Color(0xFF00BFA5),
        };
    }
  }
}
