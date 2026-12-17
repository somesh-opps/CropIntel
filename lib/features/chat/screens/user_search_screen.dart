// lib/features/chat/screens/user_search_screen.dart

import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cropintel/user_session.dart';
import '../services/chat_service.dart';
import 'chat_screen.dart';

const Color _kBackground = Color(0xFF0A0A0F);
const Color _kSurface = Color(0xFF141420);
const Color _kSurfaceLight = Color(0xFF1E1E2E);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);
const Color _kBorderColor = Color(0xFF2A2A3E);

class UserSearchScreen extends StatefulWidget {
  const UserSearchScreen({super.key});

  @override
  State<UserSearchScreen> createState() => _UserSearchScreenState();
}

class _UserSearchScreenState extends State<UserSearchScreen> {
  final ChatService _chatService = ChatService();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  List<Map<String, dynamic>> _results = [];
  bool _isSearching = false;
  bool _hasSearched = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      setState(() {
        _results = [];
        _hasSearched = false;
        _isSearching = false;
      });
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 400), () {
      _search(query.trim());
    });
  }

  Future<void> _search(String query) async {
    setState(() => _isSearching = true);
    try {
      final me = UserSession.instance.userId;
      final data = await _chatService.searchUsers(query, me);
      if (mounted) {
        setState(() {
          _results = data;
          _hasSearched = true;
          _isSearching = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSearching = false;
          _hasSearched = true;
        });
      }
    }
  }

  Future<void> _startChat(Map<String, dynamic> user) async {
    try {
      final me = UserSession.instance.userId;
      final otherId = user['user_id'] ?? user['_id'];
      final conv = await _chatService.getOrCreateConversation(
          me, (otherId ?? '').toString());
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DmChatScreen(
              conversationId: conv['_id'] ?? '',
              otherUserName: user['name'] ?? user['user_id'] ?? '',
              otherUserAvatar: user['profile_pic'],
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to start chat',
                style: GoogleFonts.poppins()),
            backgroundColor: _kAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBackground,
      appBar: AppBar(
        backgroundColor: _kBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: _kTextPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'New Chat',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: _kTextPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Container(
              decoration: BoxDecoration(
                color: _kSurfaceLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _kBorderColor, width: 1),
              ),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocus,
                onChanged: _onSearchChanged,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: _kTextPrimary,
                ),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded,
                      color: _kTextSecondary.withValues(alpha: 0.6)),
                  hintText: 'Search by name or username',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 14,
                    color: _kTextSecondary.withValues(alpha: 0.5),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          // Results
          Expanded(
            child: _isSearching
                ? _buildShimmer()
                : !_hasSearched
                    ? _buildHint()
                    : _results.isEmpty
                        ? _buildNoResults()
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _results.length,
                            itemBuilder: (_, index) {
                              final user = _results[index];
                              return _userTile(user);
                            },
                          ),
          ),
        ],
      ),
    );
  }

  Widget _userTile(Map<String, dynamic> user) {
    return GestureDetector(
      onTap: () => _startChat(user),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _kSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _kBorderColor.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: _kAccent.withValues(alpha: 0.15),
              backgroundImage: user['profile_pic'] != null
                  ? NetworkImage(user['profile_pic'])
                  : null,
              child: user['profile_pic'] == null
                  ? Text(
                      ((user['name'] as String?) ?? (user['user_id'] as String?) ?? '?')[0]
                          .toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: _kAccent,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user['name'] ?? user['user_id'] ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _kTextPrimary,
                    ),
                  ),
                  Text(
                    '@${user['user_id'] ?? ''}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _kTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (user['farmer_type'] != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _kAccent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _kAccent.withValues(alpha: 0.25),
                    width: 1,
                  ),
                ),
                child: Text(
                  user['farmer_type'],
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: _kAccent,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHint() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.person_search_rounded,
            size: 48,
            color: _kTextSecondary.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 12),
          Text(
            'Search by name or username',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: _kTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 48,
            color: _kTextSecondary.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 12),
          Text(
            'No farmers found for \'${_searchController.text}\'',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: _kTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: _kSurface,
      highlightColor: _kSurfaceLight,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (_, __) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          height: 68,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
