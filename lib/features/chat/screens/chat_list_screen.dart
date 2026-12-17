// lib/features/chat/screens/chat_list_screen.dart

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cropintel/user_session.dart';
import '../models/conversation_model.dart';
import '../models/message_model.dart';
import '../services/chat_service.dart';
import '../services/socket_service.dart';
import '../widgets/chat_list_tile.dart';
import 'chat_screen.dart';
import 'user_search_screen.dart';

const Color _kBackground = Color(0xFF0A0A0F);
const Color _kSurface = Color(0xFF141420);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with AutomaticKeepAliveClientMixin {
  final ChatService _chatService = ChatService();
  final SocketService _socketService = SocketService();

  dynamic Function(dynamic)? _inboxHandler;
  dynamic Function(dynamic)? _conversationReadHandler;
  dynamic Function(dynamic)? _userStatusHandler;
  List<ConversationModel> _conversations = [];
  bool _isLoading = true;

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
    _loadConversations();
  }

  @override
  void dispose() {
    _unregisterRealtimeListeners();
    super.dispose();
  }

  void _registerRealtimeListeners() {
    _inboxHandler = _socketService.onInboxMessage((payload) {
      if (!mounted) return;
      final me = UserSession.instance.userId;

      final convId = (payload['conversation_id'] ?? '').toString();
      final msgJson = payload['message'];
      if (convId.isEmpty || msgJson is! Map) return;

      final msg = MessageModel.fromJson(Map<String, dynamic>.from(msgJson), me);

      final isActive = _socketService.activeConversationId == convId;

      final idx = _conversations.indexWhere((c) => c.id == convId);
      if (idx == -1) {
        // New conversation or stale list; refresh.
        _loadConversations();
        return;
      }

      final existing = _conversations[idx];
      final updated = ConversationModel(
        id: existing.id,
        otherUserId: existing.otherUserId,
        otherUserName: existing.otherUserName,
        otherUserAvatar: existing.otherUserAvatar,
        otherUserOnline: existing.otherUserOnline,
        lastMessageText: msg.content,
        lastMessageTime: msg.timestamp,
        unreadCount: (msg.isMe || isActive) ? 0 : (existing.unreadCount + 1),
        lastMessageType: msg.type.value,
      );

      setState(() {
        _conversations[idx] = updated;
      });
    });

    _conversationReadHandler = _socketService.onConversationRead((payload) {
      if (!mounted) return;
      final convId = (payload['conversation_id'] ?? '').toString();
      if (convId.isEmpty) return;

      final idx = _conversations.indexWhere((c) => c.id == convId);
      if (idx == -1) return;

      final existing = _conversations[idx];
      setState(() {
        _conversations[idx] = ConversationModel(
          id: existing.id,
          otherUserId: existing.otherUserId,
          otherUserName: existing.otherUserName,
          otherUserAvatar: existing.otherUserAvatar,
          otherUserOnline: existing.otherUserOnline,
          lastMessageText: existing.lastMessageText,
          lastMessageTime: existing.lastMessageTime,
          unreadCount: 0,
          lastMessageType: existing.lastMessageType,
        );
      });
    });

    _userStatusHandler = _socketService.onUserStatusChange((payload) {
      if (!mounted) return;
      final statusUserId = (payload['user_id'] ?? '').toString();
      final isOnline = payload['is_online'] ?? false;
      if (statusUserId.isEmpty) return;

      // Find all conversations with this user and update their online status
      final idx = _conversations.indexWhere((c) => c.otherUserId == statusUserId);
      if (idx == -1) return; // User not in our conversations list

      final existing = _conversations[idx];
      setState(() {
        _conversations[idx] = ConversationModel(
          id: existing.id,
          otherUserId: existing.otherUserId,
          otherUserName: existing.otherUserName,
          otherUserAvatar: existing.otherUserAvatar,
          otherUserOnline: isOnline,
          lastMessageText: existing.lastMessageText,
          lastMessageTime: existing.lastMessageTime,
          unreadCount: existing.unreadCount,
          lastMessageType: existing.lastMessageType,
        );
      });
    });
  }

  void _unregisterRealtimeListeners() {
    if (_inboxHandler != null) {
      _socketService.off('inbox_message', _inboxHandler);
      _inboxHandler = null;
    }

    if (_conversationReadHandler != null) {
      _socketService.off('conversation_read', _conversationReadHandler);
      _conversationReadHandler = null;
    }

    if (_userStatusHandler != null) {
      _socketService.off('user_status_change', _userStatusHandler);
      _userStatusHandler = null;
    }
  }

  Future<void> _loadConversations() async {
    setState(() => _isLoading = true);
    try {
      final userId = UserSession.instance.userId;
      final data = await _chatService.getConversations(userId);
      if (mounted) {
        setState(() {
          _conversations =
              data.map((json) => ConversationModel.fromJson(json)).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: _kBackground,
      body: _isLoading
          ? _buildShimmer()
          : _conversations.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  color: _kAccent,
                  backgroundColor: _kSurface,
                  onRefresh: _loadConversations,
                  child: ListView.builder(
                    itemCount: _conversations.length,
                    itemBuilder: (context, index) {
                      final conv = _conversations[index];
                      return ChatListTile(
                        conversation: conv,
                        onTap: () => _openChat(conv),
                        onDismissed: () {
                          setState(() => _conversations.removeAt(index));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Chat deleted',
                                style: GoogleFonts.poppins(),
                              ),
                              backgroundColor: _kAccent,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const UserSearchScreen()),
        ),
        backgroundColor: _kAccent,
        child: const Icon(Icons.edit_rounded, color: Colors.white),
      ),
    );
  }

  void _openChat(ConversationModel conv) {
    // Clear unread badge instantly when opening.
    final idx = _conversations.indexWhere((c) => c.id == conv.id);
    if (idx != -1 && _conversations[idx].unreadCount != 0) {
      final existing = _conversations[idx];
      setState(() {
        _conversations[idx] = ConversationModel(
          id: existing.id,
          otherUserId: existing.otherUserId,
          otherUserName: existing.otherUserName,
          otherUserAvatar: existing.otherUserAvatar,
          otherUserOnline: existing.otherUserOnline,
          lastMessageText: existing.lastMessageText,
          lastMessageTime: existing.lastMessageTime,
          unreadCount: 0,
          lastMessageType: existing.lastMessageType,
        );
      });
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DmChatScreen(
          conversationId: conv.id,
          otherUserName: conv.otherUserName,
          otherUserAvatar: conv.otherUserAvatar,
          otherUserOnline: conv.otherUserOnline,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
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
              Icons.chat_bubble_outline_rounded,
              color: _kAccent.withValues(alpha: 0.5),
              size: 36,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'No conversations yet',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: _kTextPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find farmers to chat with',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: _kTextSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UserSearchScreen()),
            ),
            icon: const Icon(Icons.search_rounded, size: 18),
            label: Text(
              'Find Farmers',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _kAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: _kSurface,
      highlightColor: const Color(0xFF1E1E2E),
      child: ListView.builder(
        itemCount: 6,
        itemBuilder: (_, __) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const CircleAvatar(radius: 26),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 10,
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
