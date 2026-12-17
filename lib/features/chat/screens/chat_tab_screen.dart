// lib/features/chat/screens/chat_tab_screen.dart
// Root screen for the Chat tab — TabBar switching between DMs and Communities

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cropintel/user_session.dart';
import 'chat_list_screen.dart';
import 'community_list_screen.dart';
import 'user_search_screen.dart';
import '../services/socket_service.dart';

const Color _kBg = Color(0xFF0A0A0F);
const Color _kAc = Color(0xFF00C6A7);
const Color _kTp = Color(0xFFFFFFFF);
const Color _kTs = Color(0xFF9E9EB8);

class ChatTabScreen extends StatefulWidget {
  const ChatTabScreen({super.key});

  @override
  State<ChatTabScreen> createState() => _ChatTabScreenState();
}

class _ChatTabScreenState extends State<ChatTabScreen> {
  final SocketService _socketService = SocketService();

  @override
  void initState() {
    super.initState();
    final userId = UserSession.instance.userId;
    if (userId.isNotEmpty) {
      _socketService.connect(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: _kBg,
        appBar: AppBar(
          backgroundColor: _kBg,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text('Chat',
              style: GoogleFonts.poppins(
                  color: _kTp, fontWeight: FontWeight.w600, fontSize: 22)),
          actions: [
            IconButton(
              icon: const Icon(Icons.search_rounded, color: _kTs),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const UserSearchScreen())),
            ),
          ],
          bottom: TabBar(
            indicatorColor: _kAc,
            indicatorWeight: 3,
            labelColor: _kAc,
            unselectedLabelColor: _kTs,
            labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
            unselectedLabelStyle:
                GoogleFonts.poppins(fontWeight: FontWeight.w400),
            tabs: const [
              Tab(text: 'Messages'),
              Tab(text: 'Communities'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChatListScreen(),
            CommunityListScreen(),
          ],
        ),
      ),
    );
  }
}
