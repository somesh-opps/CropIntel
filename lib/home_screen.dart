import 'package:material_ui/material_ui.dart';
import 'package:cropintel/l10n/app_localizations.dart';

import 'gradient.dart';
import 'ai_chat_screen.dart';
import 'profile_screen.dart';
import 'api_service.dart';
import 'user_session.dart';
import 'news_detail_screen.dart';
import 'translation/translated_text.dart';
import 'weather_screen.dart';
import 'features/chat/screens/chat_tab_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;

  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;

  List<NewsArticle> _articles = [];
  bool _isLoadingNews = true;
  String? _newsError;
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _slideUp = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
    _fetchNews();
    _loadProfileImage();
  }

  Future<void> _fetchNews() async {
    setState(() {
      _isLoadingNews = true;
      _newsError = null;
    });

    try {
      final result = await ApiService.getNewsFeed(
        userId: UserSession.instance.userId,
        category: 'all',
        page: 1,
        perPage: 10,
      );

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() {
          if (result['status'] == 'success') {
            final rawList = result['articles'] as List<dynamic>;
            _articles = rawList
                .map((e) => NewsArticle.fromJson(e as Map<String, dynamic>))
                .toList();
          } else {
            _newsError = result['message'] ?? l10n.homeFailedToLoadNews;
          }
          _isLoadingNews = false;
        });
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() {
          _newsError = l10n.homeNewsConnectionError;
          _isLoadingNews = false;
        });
      }
    }
  }

  Future<void> _loadProfileImage() async {
    // This loads the profile image URL from UserSession if available
    // When user uploads a new image in ProfileScreen, we fetch it here
    try {
      final session = UserSession.instance;
      // Profile image URL is typically set during login or profile update
      // For now, we'll try to fetch the personalization data which may include it
      final result = await ApiService.getPersonalization(
        email: session.email.isNotEmpty ? session.email : null,
        userId: session.userId.isNotEmpty ? session.userId : null,
      );

      if (mounted && result['status'] == 'success') {
        final data = result['data'] as Map<String, dynamic>?;
        final profileImage = data?['profile_image'] as Map<String, dynamic>?;
        final imageUrl = profileImage?['url'] as String?;

        if (imageUrl != null) {
          setState(() => _profileImageUrl = ApiService.profileImageUrl(imageUrl));
        }
      }
    } catch (e) {
      // Silently fail - profile image is optional
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ── Category decoration helper ─────────────────────────────────────────

  Map<String, dynamic> _categoryDeco(String category) {
    switch (category) {
      case 'disease_alert':
        return {
          'icon':  Icons.coronavirus_outlined,
          'color': const Color(0xFFE57373),
          'bg':    const Color(0xFF3A1A1A),
        };
      case 'weather':
        return {
          'icon':  Icons.wb_sunny_outlined,
          'color': const Color(0xFFFFB74D),
          'bg':    const Color(0xFF3A2A10),
        };
      case 'market':
        return {
          'icon':  Icons.show_chart_rounded,
          'color': const Color(0xFF81C784),
          'bg':    const Color(0xFF1A3020),
        };
      case 'fertilizer':
        return {
          'icon':  Icons.science_outlined,
          'color': const Color(0xFF64B5F6),
          'bg':    const Color(0xFF1A2840),
        };
      case 'seasonal_tips':
        return {
          'icon':  Icons.eco_outlined,
          'color': const Color(0xFFAED581),
          'bg':    const Color(0xFF1E2A10),
        };
      case 'pest_control':
        return {
          'icon':  Icons.pest_control_outlined,
          'color': const Color(0xFFFF8A65),
          'bg':    const Color(0xFF3A2010),
        };
      case 'technology':
        return {
          'icon':  Icons.memory_outlined,
          'color': const Color(0xFF9575CD),
          'bg':    const Color(0xFF221835),
        };
      case 'soil_health':
        return {
          'icon':  Icons.terrain_outlined,
          'color': const Color(0xFFA1887F),
          'bg':    const Color(0xFF2A1E18),
        };
      default:
        return {
          'icon':  Icons.article_outlined,
          'color': const Color(0xFF00BFA5),
          'bg':    const Color(0xFF0D2520),
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHomeBody(),
          const AiChatScreen(),
          const ChatTabScreen(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHomeBody() {
    final l10n = AppLocalizations.of(context);
    final firstName = UserSession.instance.name.isNotEmpty
        ? UserSession.instance.name.split(' ')[0]
        : 'User';

    return AuroraGradient(
      child: SafeArea(
        child: FadeTransition(
          opacity: _fadeIn,
          child: SlideTransition(
            position: _slideUp,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 18),
                        _buildTopBar(),
                        const SizedBox(height: 28),
                        _buildGreeting(l10n, firstName),
                        const SizedBox(height: 30),
                        _buildFeatureGrid(l10n),
                        const SizedBox(height: 34),
                        _buildNewsHeader(l10n),
                        const SizedBox(height: 16),
                        _buildNewsFeed(l10n),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _menuLine(22),
            const SizedBox(height: 5),
            _menuLine(16),
            const SizedBox(height: 5),
            _menuLine(19),
          ],
        ),
        Row(
          children: [
            _buildIconButton(Icons.wb_sunny_outlined, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WeatherScreen()));
            }),
            const SizedBox(width: 10),
            _buildProfileAvatar(46, true),
          ],
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46, height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.08),
          border: Border.all(color: const Color(0xFF00EFDF).withValues(alpha: 0.30), width: 1.5),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildProfileAvatar(double size, bool showBorder) {
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = 3),
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: showBorder ? Border.all(color: const Color(0xFF00EFDF).withValues(alpha: 0.30), width: 1.5) : null,
          boxShadow: showBorder ? [
            BoxShadow(
              color: const Color(0xFF3B5BA5).withValues(alpha: 0.45),
              blurRadius: 14, offset: const Offset(0, 4),
            ),
          ] : null,
          image: _profileImageUrl != null
              ? DecorationImage(image: NetworkImage(_profileImageUrl!), fit: BoxFit.cover)
              : null,
          gradient: _profileImageUrl == null
              ? const LinearGradient(colors: [Color(0xFF3B5BA5), Color(0xFF5270C0)], begin: Alignment.topLeft, end: Alignment.bottomRight)
              : null,
        ),
        child: _profileImageUrl == null
            ? Icon(Icons.person_rounded, color: Colors.white, size: size * 0.5)
            : null,
      ),
    );
  }

  Widget _buildGreeting(AppLocalizations l10n, String firstName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.homeHello(firstName),
            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.2, height: 1.1)),
        const SizedBox(height: 8),
        Text(l10n.homeHowAssist,
            style: const TextStyle(fontSize: 15, color: Color(0xFF8DAAB8), height: 1.4)),
      ],
    );
  }

  Widget _buildFeatureGrid(AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 45,
          child: _buildTalkCard(l10n),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 55,
          child: Column(
            children: [
              _buildSmallFeatureCard(l10n.homeChatWithCropIntel, Icons.send_rounded, const Color(0xFF2A3B28), const Color(0xFF4CAF50), const Color(0xFFBEE64B), () => setState(() => _currentIndex = 1)),
              const SizedBox(height: 8),
              _buildSmallFeatureCard(l10n.homeSearchByImage, Icons.document_scanner_outlined, const Color(0xFF2A2040), const Color(0xFF9C27B0), const Color(0xFFCE93D8), () {}),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTalkCard(AppLocalizations l10n) {
    return Container(
      height: 310,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(colors: [Color(0xFF4FC3F7), Color(0xFF2979FF), Color(0xFF9C27B0)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        boxShadow: [BoxShadow(color: const Color(0xFF2979FF).withValues(alpha: 0.40), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(width: 80, height: 80, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.22)),
                child: const Icon(Icons.mic_rounded, color: Colors.white, size: 38)),
            Align(alignment: Alignment.centerLeft, child: Text(l10n.homeTalkWithCropIntel,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white, height: 1.35))),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallFeatureCard(String label, IconData icon, Color bg, Color border, Color iconColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: _buildSmallCard(
        iconWidget: Container(
          width: 48, height: 48,
          decoration: BoxDecoration(shape: BoxShape.circle, color: bg, border: Border.all(color: border.withValues(alpha: 0.5), width: 1.5)),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        label: label,
      ),
    );
  }

  Widget _buildNewsHeader(AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(l10n.homeFarmNews, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.white)),
            if (_isLoadingNews) ...[
              const SizedBox(width: 10),
              const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF00BFA5))),
            ],
          ],
        ),
        GestureDetector(
          onTap: _isLoadingNews ? null : _fetchNews,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: const Color(0xFF00BFA5).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF00BFA5).withValues(alpha: 0.25))),
            child: Row(children: [
              Icon(Icons.refresh_rounded, color: _isLoadingNews ? Colors.white30 : const Color(0xFF00BFA5), size: 13),
              const SizedBox(width: 4),
              Text(l10n.homeRefresh, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _isLoadingNews ? Colors.white30 : const Color(0xFF00BFA5))),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildNewsFeed(AppLocalizations l10n) {
    if (_isLoadingNews) return _buildNewsSkeletons();
    if (_newsError != null) return _buildErrorWidget();
    if (_articles.isEmpty) return Padding(padding: const EdgeInsets.symmetric(vertical: 30), child: Center(child: Text(l10n.homeNoNews, style: const TextStyle(color: Colors.white54))));

    return Column(
      children: _articles.map((article) => Padding(padding: const EdgeInsets.only(bottom: 14), child: _buildNewsCard(article))).toList(),
    );
  }

  // ── News skeleton loading ────────────────────────────────────────────────

  Widget _buildNewsSkeletons() {
    return Column(
      children: List.generate(3, (i) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0xFF141E35),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 20, 16, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 10,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        Container(
                          height: 10,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        Container(
                          height: 10,
                          width: 140,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.04),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // ── News card ────────────────────────────────────────────────────────────

  Widget _buildNewsCard(NewsArticle article) {
    final deco = _categoryDeco(article.category);
    final Color color = deco['color'] as Color;
    final Color bg = deco['bg'] as Color;
    final IconData icon = deco['icon'] as IconData;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
              NewsDetailScreen(article: article),
          transitionsBuilder: (_, anim, __, child) => FadeTransition(
            opacity: anim,
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 350),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        decoration: BoxDecoration(
          color: const Color(0xFF141E35),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.06),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon block
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: color.withValues(alpha: 0.20),
                  width: 1,
                ),
              ),
              child: Icon(icon, color: color, size: 24),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category tag + arrow
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.13),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          article.categoryLabel(context),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: color,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 11,
                        color: Colors.white.withValues(alpha: 0.20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 7),

                  // Title
                  TranslatedText(
                    article.title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.35,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 5),

                  // Summary / description preview
                  TranslatedText(
                    article.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.50),
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 8),

                  // Read more hint
                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context).homeTapToReadFullArticle,
                        style: TextStyle(
                          fontSize: 11,
                          color: color.withValues(alpha: 0.70),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Error widget ─────────────────────────────────────────────────────────

  Widget _buildErrorWidget() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF3A1A1A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.red.withValues(alpha: 0.20),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          const Icon(Icons.cloud_off_rounded,
              color: Colors.redAccent, size: 36),
          const SizedBox(height: 12),
          Text(
            _newsError!,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: _fetchNews,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF00BFA5).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFF00BFA5).withValues(alpha: 0.35),
                  width: 1,
                ),
              ),
              child: Text(
                AppLocalizations.of(context).homeTryAgain,
                style: const TextStyle(
                  color: Color(0xFF00BFA5),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared helpers ───────────────────────────────────────────────────────

  Widget _menuLine(double width) {
    return Container(
      width: width,
      height: 2.5,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildSmallCard({
    required Widget iconWidget,
    required String label,
  }) {
    return Container(
      height: 148,
      decoration: BoxDecoration(
        color: const Color(0xFF141E35),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: iconWidget,
          ),
          const Spacer(),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 65,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF000000),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.08),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, assetPath: 'images/home-4-line.png'),
          _buildNavItem(1, assetPath: 'images/chat-ai-3-line.png'),
          _buildNavItem(2, assetPath: 'images/send-ins-line.png', showDot: true),
          _buildNavItem(3, assetPath: 'images/account-circle-2-line.png'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, {IconData? icon, String? assetPath, bool showDot = false}) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            width: 50,
            height: 50,
            child: Center(
              child: assetPath != null
                  ? Image.asset(
                      assetPath,
                      width: 24,
                      height: 24,
                      color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.6),
                    )
                  : Icon(
                      icon,
                      size: 28,
                      color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.6),
                    ),
            ),
          ),
          if (showDot)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 1.5),
                ),
              ),
            ),
        ],
      ),
    );
  }

}
