// lib/features/chat/screens/join_requests_screen.dart

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cropintel/user_session.dart';
import '../models/join_request_model.dart';
import '../services/chat_service.dart';
import '../widgets/join_request_tile.dart';

const Color _kBg = Color(0xFF0A0A0F);
const Color _kSf = Color(0xFF141420);
const Color _kSl = Color(0xFF1E1E2E);
const Color _kAc = Color(0xFF00C6A7);
const Color _kTp = Color(0xFFFFFFFF);
const Color _kTs = Color(0xFF9E9EB8);

class JoinRequestsScreen extends StatefulWidget {
  final String communityId;
  final String communityName;

  const JoinRequestsScreen({
    super.key,
    required this.communityId,
    required this.communityName,
  });

  @override
  State<JoinRequestsScreen> createState() => _JoinRequestsScreenState();
}

class _JoinRequestsScreenState extends State<JoinRequestsScreen> {
  final ChatService _chatService = ChatService();
  List<JoinRequestModel> _requests = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final me = UserSession.instance.userId;
      final data =
          await _chatService.getJoinRequests(widget.communityId, me);
      if (mounted) {
        setState(() {
          _requests =
              data.map((j) => JoinRequestModel.fromJson(j)).toList();
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _handle(String reqId, String action, int index) async {
    try {
      final me = UserSession.instance.userId;
      await _chatService.handleJoinRequest(reqId, action, me);
      if (mounted) {
        setState(() => _requests.removeAt(index));
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              action == 'accept' ? 'Request accepted' : 'Request rejected',
              style: GoogleFonts.poppins()),
          backgroundColor: _kAc,
        ));
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: _kTp, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Join Requests',
            style: GoogleFonts.poppins(
                fontSize: 18, fontWeight: FontWeight.w600, color: _kTp)),
      ),
      body: _loading
          ? Shimmer.fromColors(
              baseColor: _kSf,
              highlightColor: _kSl,
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: 4,
                itemBuilder: (_, __) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            )
          : _requests.isEmpty
              ? _emptyState()
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  itemCount: _requests.length,
                  itemBuilder: (_, index) {
                    final req = _requests[index];
                    return JoinRequestTile(
                      request: req,
                      onAccept: () => _handle(req.id, 'accept', index),
                      onReject: () => _handle(req.id, 'reject', index),
                    );
                  },
                ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _kAc.withValues(alpha: 0.1),
            ),
            child: Icon(Icons.check_circle_outline_rounded,
                color: _kAc.withValues(alpha: 0.5), size: 36),
          ),
          const SizedBox(height: 20),
          Text('No pending requests',
              style: GoogleFonts.poppins(
                  fontSize: 18, fontWeight: FontWeight.w600, color: _kTp)),
          const SizedBox(height: 8),
          Text("You're all caught up!",
              style: GoogleFonts.poppins(fontSize: 14, color: _kTs)),
        ],
      ),
    );
  }
}
