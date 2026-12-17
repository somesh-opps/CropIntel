// lib/features/chat/screens/community_list_screen.dart

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cropintel/user_session.dart';
import '../models/community_model.dart';
import '../models/message_model.dart';
import '../services/chat_service.dart';
import '../services/socket_service.dart';
import '../widgets/community_tile.dart';
import 'community_chat_screen.dart';
import 'create_community_screen.dart';

const Color _kBackground = Color(0xFF0A0A0F);
const Color _kSurface = Color(0xFF141420);
const Color _kSurfaceLight = Color(0xFF1E1E2E);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);
const Color _kBorderColor = Color(0xFF2A2A3E);

class CommunityListScreen extends StatefulWidget {
  const CommunityListScreen({super.key});

  @override
  State<CommunityListScreen> createState() => _CommunityListScreenState();
}

class _CommunityListScreenState extends State<CommunityListScreen>
    with AutomaticKeepAliveClientMixin {
  final ChatService _chatService = ChatService();
  final SocketService _socketService = SocketService();

  dynamic Function(dynamic)? _communityMessageHandler;
  dynamic Function(dynamic)? _communityReadHandler;

  bool _showMyCommunities = true;
  List<CommunityModel> _myCommunities = [];
  List<CommunityModel> _discoverCommunities = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    final me = UserSession.instance.userId;
    if (me.isNotEmpty) {
      _socketService.connect(me);
    }
    _registerRealtimeListeners();
    _loadMyCommunities();
    _loadDiscoverCommunities();
  }

  @override
  void dispose() {
    _unregisterRealtimeListeners();
    _searchController.dispose();
    super.dispose();
  }

  void _registerRealtimeListeners() {
    _communityMessageHandler = _socketService.onNewCommunityMessage((data) {
      if (!mounted) return;
      final me = UserSession.instance.userId;
      final msg = MessageModel.fromJson(data, me);
      final communityId = msg.communityId ?? '';
      if (communityId.isEmpty) return;

      final isActive = _socketService.activeCommunityId == communityId;

      final idx = _myCommunities.indexWhere((c) => c.id == communityId);
      if (idx == -1) return;

      final existing = _myCommunities[idx];
      final updated = CommunityModel(
        id: existing.id,
        name: existing.name,
        description: existing.description,
        adminId: existing.adminId,
        adminIds: existing.adminIds,
        bannerUrl: existing.bannerUrl,
        membersCount: existing.membersCount,
        createdAt: existing.createdAt,
        isMember: existing.isMember,
        isAdmin: existing.isAdmin,
        lastMessage: msg.content,
        lastMessageTime: msg.timestamp,
        unreadCount: (msg.isMe || isActive) ? 0 : (existing.unreadCount + 1),
      );

      setState(() {
        _myCommunities[idx] = updated;
      });
    });

    _communityReadHandler = _socketService.onCommunityRead((payload) {
      if (!mounted) return;
      final communityId = (payload['community_id'] ?? '').toString();
      if (communityId.isEmpty) return;

      final idx = _myCommunities.indexWhere((c) => c.id == communityId);
      if (idx == -1) return;

      final existing = _myCommunities[idx];
      setState(() {
        _myCommunities[idx] = CommunityModel(
          id: existing.id,
          name: existing.name,
          description: existing.description,
          adminId: existing.adminId,
          adminIds: existing.adminIds,
          bannerUrl: existing.bannerUrl,
          membersCount: existing.membersCount,
          createdAt: existing.createdAt,
          isMember: existing.isMember,
          isAdmin: existing.isAdmin,
          lastMessage: existing.lastMessage,
          lastMessageTime: existing.lastMessageTime,
          unreadCount: 0,
        );
      });
    });
  }

  void _unregisterRealtimeListeners() {
    if (_communityMessageHandler != null) {
      _socketService.off('new_community_message', _communityMessageHandler);
      _communityMessageHandler = null;
    }

    if (_communityReadHandler != null) {
      _socketService.off('community_read', _communityReadHandler);
      _communityReadHandler = null;
    }
  }

  Future<void> _loadMyCommunities() async {
    setState(() => _isLoading = true);
    try {
      final me = UserSession.instance.userId;
      final data = await _chatService.getMyCommunities(me);
      if (mounted) {
        setState(() {
          _myCommunities = data
              .map((json) => CommunityModel.fromJson(json, me))
              .toList();
          _isLoading = false;
        });

        // Join rooms so new_community_message arrives while on the list.
        for (final c in _myCommunities) {
          _socketService.joinCommunityRoom(c.id);
        }
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _loadDiscoverCommunities({String query = ''}) async {
    try {
      final me = UserSession.instance.userId;
      final data = await _chatService.discoverCommunities(query, me);
      if (mounted) {
        setState(() {
          _discoverCommunities = data
              .map((json) => CommunityModel.fromJson(json, me))
              .toList();
        });
      }
    } catch (_) {}
  }

  Future<void> _requestToJoin(CommunityModel community) async {
    try {
      final me = UserSession.instance.userId;
      await _chatService.requestToJoin(community.id, me);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Request sent to ${community.name}!',
                style: GoogleFonts.poppins()),
            backgroundColor: _kAccent,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send request',
                style: GoogleFonts.poppins()),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: _kBackground,
      body: Column(
        children: [
          // Toggle buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                _pillButton('My Communities', _showMyCommunities, () {
                  setState(() => _showMyCommunities = true);
                }),
                const SizedBox(width: 10),
                _pillButton('Discover', !_showMyCommunities, () {
                  setState(() => _showMyCommunities = false);
                }),
              ],
            ),
          ),
          // Content
          Expanded(
            child: _showMyCommunities
                ? _buildMyCommunities()
                : _buildDiscover(),
          ),
        ],
      ),
      floatingActionButton: _showMyCommunities
          ? FloatingActionButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateCommunityScreen()),
                );
                _loadMyCommunities();
              },
              backgroundColor: _kAccent,
              child: const Icon(Icons.add_rounded, color: Colors.white),
            )
          : null,
    );
  }

  Widget _pillButton(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? _kAccent : _kSurfaceLight,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isActive ? _kAccent : _kBorderColor,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isActive ? _kTextPrimary : _kTextSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildMyCommunities() {
    if (_isLoading) return _buildShimmer();
    if (_myCommunities.isEmpty) return _buildEmptyMy();

    return RefreshIndicator(
      color: _kAccent,
      backgroundColor: _kSurface,
      onRefresh: _loadMyCommunities,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _myCommunities.length,
        itemBuilder: (_, index) {
          final community = _myCommunities[index];
          return CommunityTile(
            community: community,
            onTap: () {
              if (community.unreadCount != 0) {
                setState(() {
                  final existing = _myCommunities[index];
                  _myCommunities[index] = CommunityModel(
                    id: existing.id,
                    name: existing.name,
                    description: existing.description,
                    adminId: existing.adminId,
                    adminIds: existing.adminIds,
                    bannerUrl: existing.bannerUrl,
                    membersCount: existing.membersCount,
                    createdAt: existing.createdAt,
                    isMember: existing.isMember,
                    isAdmin: existing.isAdmin,
                    lastMessage: existing.lastMessage,
                    lastMessageTime: existing.lastMessageTime,
                    unreadCount: 0,
                  );
                });
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CommunityChatScreen(community: community),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildDiscover() {
    return Column(
      children: [
        // Search
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Container(
            decoration: BoxDecoration(
              color: _kSurfaceLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _kBorderColor, width: 1),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (q) => _loadDiscoverCommunities(query: q),
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: _kTextPrimary,
              ),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search_rounded,
                    color: _kTextSecondary.withValues(alpha: 0.6)),
                hintText: 'Search communities...',
                hintStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  color: _kTextSecondary.withValues(alpha: 0.5),
                ),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
          ),
        ),
        Expanded(
          child: _discoverCommunities.isEmpty
              ? Center(
                  child: Text(
                    'No communities found',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: _kTextSecondary),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: _discoverCommunities.length,
                  itemBuilder: (_, index) {
                    final c = _discoverCommunities[index];
                    return _discoverCard(c);
                  },
                ),
        ),
      ],
    );
  }

  Widget _discoverCard(CommunityModel community) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _kBorderColor.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  _kAccent.withValues(alpha: 0.3),
                  const Color(0xFF7B61FF).withValues(alpha: 0.2),
                ],
              ),
            ),
            child: Center(
              child: Text(
                community.name.isNotEmpty
                    ? community.name[0].toUpperCase()
                    : 'C',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: _kAccent,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            community.name,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _kTextPrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            '${community.membersCount} members',
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: _kTextSecondary,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: community.isMember
                  ? null
                  : () => _requestToJoin(community),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: community.isMember
                      ? _kSurfaceLight
                      : _kAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    community.isMember ? 'Member' : 'Request to Join',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: community.isMember
                          ? _kTextSecondary
                          : _kTextPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyMy() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _kAccent.withValues(alpha: 0.1),
            ),
            child: Icon(
              Icons.groups_rounded,
              color: _kAccent.withValues(alpha: 0.5),
              size: 36,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'No communities yet',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: _kTextPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create or join a farming community',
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: 4,
        itemBuilder: (_, __) => Container(
          margin: const EdgeInsets.only(bottom: 10),
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
