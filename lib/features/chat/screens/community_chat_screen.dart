// lib/features/chat/screens/community_chat_screen.dart

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cropintel/user_session.dart';
import '../models/message_model.dart';
import '../models/community_model.dart';
import '../services/chat_service.dart';
import '../services/socket_service.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/typing_indicator.dart';
import 'join_requests_screen.dart';

const Color _kBg = Color(0xFF0A0A0F);
const Color _kSf = Color(0xFF141420);
const Color _kSl = Color(0xFF1E1E2E);
const Color _kAc = Color(0xFF00C6A7);
const Color _kTp = Color(0xFFFFFFFF);
const Color _kTs = Color(0xFF9E9EB8);
const Color _kBr = Color(0xFF2A2A3E);

class CommunityChatScreen extends StatefulWidget {
  final CommunityModel community;
  const CommunityChatScreen({super.key, required this.community});

  @override
  State<CommunityChatScreen> createState() => _CommunityChatScreenState();
}

class _CommunityChatScreenState extends State<CommunityChatScreen> {
  final ChatService _chatService = ChatService();
  final SocketService _socketService = SocketService();
  final ScrollController _scrollCtrl = ScrollController();
  List<MessageModel> _msgs = [];
  bool _loading = true;
  final bool _typing = false;

  dynamic Function(dynamic)? _newCommunityMessageHandler;

  @override
  void initState() {
    super.initState();
    final userId = UserSession.instance.userId;
    if (userId.isNotEmpty) {
      _socketService.connect(userId);
    }
    _socketService.setActiveCommunity(widget.community.id);
    _load();
    _socketService.joinCommunityRoom(widget.community.id);

    _newCommunityMessageHandler = _socketService.onNewCommunityMessage((data) {
      if (!mounted) return;
      final me = UserSession.instance.userId;
      setState(() => _msgs.add(MessageModel.fromJson(data, me)));
      _autoScroll();
    });
  }

  @override
  void dispose() {
    if (_newCommunityMessageHandler != null) {
      _socketService.off('new_community_message', _newCommunityMessageHandler);
      _newCommunityMessageHandler = null;
    }
    _socketService.clearActiveCommunity(widget.community.id);
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _load({int skip = 0}) async {
    if (skip == 0) setState(() => _loading = true);
    try {
      final me = UserSession.instance.userId;
      final data = await _chatService.getCommunityMessages(
          widget.community.id, me, skip: skip);
      if (mounted) {
        final fetched = data.map((j) => MessageModel.fromJson(j, me)).toList();
        setState(() {
          skip == 0 ? _msgs = fetched : _msgs.insertAll(0, fetched);
          _loading = false;
        });
        if (skip == 0) _scrollToEnd();
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _scrollToEnd() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  void _autoScroll() {
    if (_scrollCtrl.hasClients) {
      final max = _scrollCtrl.position.maxScrollExtent;
      if (max - _scrollCtrl.position.pixels < 150) _scrollToEnd();
    }
  }

  void _send(String text) {
    final me = UserSession.instance;
    if (me.userId.isEmpty) return;
    setState(() => _msgs.add(MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      conversationId: '', communityId: widget.community.id,
      senderId: me.userId,
      senderName: me.name.isNotEmpty ? me.name : me.userId,
      content: text,
      type: MessageType.text, timestamp: DateTime.now(),
      readBy: [me.userId],
      isMe: true,
    )));
    _scrollToEnd();
    _socketService.sendCommunityMessage(
        communityId: widget.community.id, senderId: me.userId, text: text);
  }

  void _showInfo() {
    showModalBottomSheet(
      context: context, backgroundColor: _kSf,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.5, maxChildSize: 0.85, minChildSize: 0.3,
        expand: false,
        builder: (_, sc) => SingleChildScrollView(
          controller: sc, padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 40, height: 4,
                decoration: BoxDecoration(color: _kBr, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            Text(widget.community.name, style: GoogleFonts.poppins(
                fontSize: 22, fontWeight: FontWeight.w600, color: _kTp)),
            const SizedBox(height: 8),
            Text(widget.community.description, style: GoogleFonts.poppins(
                fontSize: 14, color: _kTs, height: 1.5)),
            const SizedBox(height: 16),
            Row(children: [
              Icon(Icons.group_rounded, color: _kAc, size: 18),
              const SizedBox(width: 8),
              Text('${widget.community.membersCount} members',
                  style: GoogleFonts.poppins(fontSize: 14, color: _kTp)),
            ]),
            if (widget.community.isAdmin) ...[
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () { Navigator.pop(context); Navigator.push(context,
                    MaterialPageRoute(builder: (_) => JoinRequestsScreen(
                        communityId: widget.community.id,
                        communityName: widget.community.name))); },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(color: _kSl, borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _kBr)),
                  child: Row(children: [
                    Icon(Icons.person_add_rounded, color: _kAc, size: 20),
                    const SizedBox(width: 12),
                    Text('Pending Requests', style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w500, color: _kTp)),
                    const Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded, color: _kTs, size: 14),
                  ]),
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded,
            color: _kTp, size: 20), onPressed: () => Navigator.pop(context)),
        titleSpacing: 0,
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.community.name, style: GoogleFonts.poppins(
              fontSize: 15, fontWeight: FontWeight.w600, color: _kTp)),
          Text('${widget.community.membersCount} members',
              style: GoogleFonts.poppins(fontSize: 11, color: _kTs)),
        ]),
        actions: [IconButton(icon: const Icon(Icons.info_outline_rounded,
            color: _kTs), onPressed: _showInfo)],
      ),
      body: Column(children: [
        Expanded(child: _loading
            ? Shimmer.fromColors(baseColor: _kSf, highlightColor: _kSl,
                child: ListView.builder(itemCount: 8, padding: const EdgeInsets.all(12),
                    itemBuilder: (_, i) => Align(
                        alignment: i % 3 == 1 ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(margin: const EdgeInsets.symmetric(vertical: 4),
                            height: 48, width: 160 + (i % 3) * 40.0,
                            decoration: BoxDecoration(color: Colors.white,
                                borderRadius: BorderRadius.circular(18))))))
            : ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                itemCount: _msgs.length + (_typing ? 1 : 0),
                itemBuilder: (_, i) {
                  if (i == _msgs.length && _typing) return const TypingIndicator();
                  return MessageBubble(message: _msgs[i], showSenderName: true);
                })),
        ChatInputBar(onSendText: _send),
      ]),
    );
  }
}
