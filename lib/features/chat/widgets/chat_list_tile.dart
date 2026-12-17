// lib/features/chat/widgets/chat_list_tile.dart

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/conversation_model.dart';
import 'online_badge.dart';

const Color _kSurface = Color(0xFF141420);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);
const Color _kBorderColor = Color(0xFF2A2A3E);

class ChatListTile extends StatelessWidget {
  final ConversationModel conversation;
  final VoidCallback onTap;
  final VoidCallback? onDismissed;

  const ChatListTile({
    super.key,
    required this.conversation,
    required this.onTap,
    this.onDismissed,
  });

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 1) return 'now';
    if (diff.inHours < 1) return '${diff.inMinutes}m';
    if (diff.inDays < 1) return DateFormat('h:mm a').format(time);
    if (diff.inDays < 7) return DateFormat('EEE').format(time);
    return DateFormat('dd/MM').format(time);
  }

  String _messagePreview() {
    switch (conversation.lastMessageType) {
      case 'image':
        return '📷 Photo';
      case 'voice':
        return '🎵 Voice message';
      case 'video':
        return '🎬 Video';
      case 'file':
        return '📎 File';
      default:
        return conversation.lastMessageText;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tile = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _kSurface,
        border: Border(
          bottom: BorderSide(
            color: _kBorderColor.withValues(alpha: 0.4),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // Avatar with online badge
          OnlineBadge(
            isOnline: conversation.otherUserOnline,
            child: CircleAvatar(
              radius: 26,
              backgroundColor: _kAccent.withValues(alpha: 0.15),
              backgroundImage: conversation.otherUserAvatar != null
                  ? NetworkImage(conversation.otherUserAvatar!)
                  : null,
              child: conversation.otherUserAvatar == null
                  ? Text(
                      conversation.otherUserName.isNotEmpty
                          ? conversation.otherUserName[0].toUpperCase()
                          : '?',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: _kAccent,
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 14),
          // Name + message preview
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        conversation.otherUserName,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: conversation.unreadCount > 0
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: _kTextPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      _formatTime(conversation.lastMessageTime),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: conversation.unreadCount > 0
                            ? _kAccent
                            : _kTextSecondary,
                        fontWeight: conversation.unreadCount > 0
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _messagePreview(),
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: conversation.unreadCount > 0
                              ? _kTextPrimary.withValues(alpha: 0.8)
                              : _kTextSecondary,
                          fontWeight: conversation.unreadCount > 0
                              ? FontWeight.w500
                              : FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (conversation.unreadCount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _kAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          conversation.unreadCount > 99
                              ? '99+'
                              : '${conversation.unreadCount}',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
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
    );

    if (onDismissed != null) {
      return Dismissible(
        key: Key(conversation.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 24),
          color: Colors.red.shade800,
          child: const Icon(Icons.delete_rounded, color: Colors.white),
        ),
        onDismissed: (_) => onDismissed?.call(),
        child: GestureDetector(onTap: onTap, child: tile),
      );
    }

    return GestureDetector(onTap: onTap, child: tile);
  }
}
