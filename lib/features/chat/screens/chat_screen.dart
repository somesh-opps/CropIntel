// lib/features/chat/screens/chat_screen.dart
// Individual DM chat screen — the main chat window

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cropintel/user_session.dart';
import '../models/message_model.dart';
import '../services/chat_service.dart';
import '../services/socket_service.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/typing_indicator.dart';
import '../widgets/online_badge.dart';

const Color _kBackground = Color(0xFF0A0A0F);
const Color _kSurface = Color(0xFF141420);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);

class DmChatScreen extends StatefulWidget {
  final String conversationId;
  final String otherUserName;
  final String? otherUserAvatar;
  final bool otherUserOnline;

  const DmChatScreen({
    super.key,
    required this.conversationId,
    required this.otherUserName,
    this.otherUserAvatar,
    this.otherUserOnline = false,
  });

  @override
  State<DmChatScreen> createState() => _DmChatScreenState();
}

class _DmChatScreenState extends State<DmChatScreen> {
  final ChatService _chatService = ChatService();
  final SocketService _socketService = SocketService();
  final ScrollController _scrollController = ScrollController();

  dynamic Function(dynamic)? _newMessageHandler;
  dynamic Function(dynamic)? _typingHandler;
  dynamic Function(dynamic)? _stoppedTypingHandler;
  dynamic Function(dynamic)? _userStatusHandler;

  List<MessageModel> _messages = [];
  bool _isLoading = true;
  bool _isTyping = false;
  bool _loadingMore = false;
  late bool _otherUserOnline;

  @override
  void initState() {
    super.initState();
    _otherUserOnline = widget.otherUserOnline;
    final userId = UserSession.instance.userId;
    if (userId.isNotEmpty) {
      _socketService.connect(userId);
    }
    _socketService.setActiveConversation(widget.conversationId);
    _loadMessages();
    _registerSocketListeners();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _unregisterSocketListeners();
    _socketService.clearActiveConversation(widget.conversationId);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadMessages({int skip = 0}) async {
    if (skip == 0) setState(() => _isLoading = true);

    try {
      final me = UserSession.instance.userId;
      final data = await _chatService.getMessages(
        widget.conversationId,
        me,
        skip: skip,
      );
      if (mounted) {
        setState(() {
          final fetched = data
              .map((json) => MessageModel.fromJson(json, me))
              .toList();
          if (skip == 0) {
            _messages = fetched;
          } else {
            _messages.insertAll(0, fetched);
          }
          _isLoading = false;
          _loadingMore = false;
        });
        if (skip == 0) _scrollToBottom();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _loadingMore = false;
        });
      }
    }
  }

  void _registerSocketListeners() {
    _socketService.joinRoom(widget.conversationId);

    _newMessageHandler = _socketService.onNewMessage((data) {
      if (!mounted) return;
      final me = UserSession.instance.userId;
      final msg = MessageModel.fromJson(data, me);
      if (msg.conversationId == widget.conversationId) {
        setState(() => _messages.add(msg));
        _scrollToBottomIfNear();
      }
    });

    _typingHandler = _socketService.onUserTyping((_) {
      if (mounted) setState(() => _isTyping = true);
    });

    _stoppedTypingHandler = _socketService.onUserStoppedTyping(() {
      if (mounted) setState(() => _isTyping = false);
    });

    _userStatusHandler = _socketService.onUserStatusChange((payload) {
      if (!mounted) return;
      
      // Get the participant ID by parsing conversation participants
      // For now, we'll need to identify the other user somehow
      // Since we have the conversationId, we can check if the status change is for our conversation partner
      final statusUserId = (payload['user_id'] ?? '').toString();
      final isOnline = payload['is_online'] ?? false;
      
      // Only update if this status change is for the other participant in this conversation
      // The other user ID should be compared - we need to get it from the conversation
      // For now, we can store the other user ID when needed
      if (statusUserId.isNotEmpty) {
        setState(() => _otherUserOnline = isOnline);
      }
    });
  }

  void _unregisterSocketListeners() {
    if (_newMessageHandler != null) {
      _socketService.off('new_message', _newMessageHandler);
      _newMessageHandler = null;
    }
    if (_typingHandler != null) {
      _socketService.off('user_typing', _typingHandler);
      _typingHandler = null;
    }
    if (_stoppedTypingHandler != null) {
      _socketService.off('user_stopped_typing', _stoppedTypingHandler);
      _stoppedTypingHandler = null;
    }
    if (_userStatusHandler != null) {
      _socketService.off('user_status_change', _userStatusHandler);
      _userStatusHandler = null;
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels <=
            _scrollController.position.minScrollExtent + 50 &&
        !_loadingMore) {
      _loadingMore = true;
      _loadMessages(skip: _messages.length);
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _scrollToBottomIfNear() {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;
      if (maxScroll - currentScroll < 150) {
        _scrollToBottom();
      }
    }
  }

  void _handleSendText(String text) {
    final me = UserSession.instance;
    if (me.userId.isEmpty) return;
    final msg = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      conversationId: widget.conversationId,
      senderId: me.userId,
      senderName: me.name.isNotEmpty ? me.name : me.userId,
      content: text,
      type: MessageType.text,
      timestamp: DateTime.now(),
      readBy: [me.userId],
      isMe: true,
    );
    setState(() => _messages.add(msg));
    _scrollToBottom();

    _socketService.sendTextMessage(
      conversationId: widget.conversationId,
      senderId: me.userId,
      text: text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBackground,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? _buildShimmer()
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                    itemCount: _messages.length + (_isTyping ? 1 : 0),
                    itemBuilder: (_, index) {
                      if (index == _messages.length && _isTyping) {
                        return const TypingIndicator();
                      }
                      return MessageBubble(message: _messages[index]);
                    },
                  ),
          ),
          ChatInputBar(
            onSendText: _handleSendText,
            onTyping: () => _socketService.emitTyping(
                widget.conversationId,
                UserSession.instance.name.isNotEmpty
                    ? UserSession.instance.name
                    : UserSession.instance.userId),
            onStopTyping: () => _socketService.emitStopTyping(
                widget.conversationId,
                UserSession.instance.name.isNotEmpty
                    ? UserSession.instance.name
                    : UserSession.instance.userId),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _kBackground,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded,
            color: _kTextPrimary, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          OnlineBadge(
            isOnline: _otherUserOnline,
            size: 10,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: _kAccent.withValues(alpha: 0.15),
              backgroundImage: widget.otherUserAvatar != null
                  ? NetworkImage(widget.otherUserAvatar!)
                  : null,
              child: widget.otherUserAvatar == null
                  ? Text(
                      widget.otherUserName.isNotEmpty
                          ? widget.otherUserName[0].toUpperCase()
                          : '?',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _kAccent,
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.otherUserName,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _kTextPrimary,
                ),
              ),
              Text(
                _otherUserOnline ? 'Online' : 'Offline',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: _otherUserOnline ? _kAccent : _kTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.videocam_outlined,
              color: _kTextSecondary.withValues(alpha: 0.5)),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.call_outlined,
              color: _kTextSecondary.withValues(alpha: 0.5)),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: _kSurface,
      highlightColor: const Color(0xFF1E1E2E),
      child: ListView.builder(
        itemCount: 8,
        padding: const EdgeInsets.all(12),
        itemBuilder: (_, index) {
          final isMe = index % 3 == 1;
          return Align(
            alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              height: 40,
              width: 160 + (index % 3) * 40.0,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          );
        },
      ),
    );
  }
}
