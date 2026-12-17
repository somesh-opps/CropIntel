// lib/features/chat/widgets/message_bubble.dart

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../models/message_model.dart';

const Color kBubbleSelf = Color(0xFF00C6A7);
const Color kBubbleOther = Color(0xFF1E1E2E);
const Color kAccent = Color(0xFF00C6A7);
const Color kTextPrimary = Color(0xFFFFFFFF);
const Color kTextSecondary = Color(0xFF9E9EB8);

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool showSenderName;

  const MessageBubble({
    super.key,
    required this.message,
    this.showSenderName = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxWidth = screenWidth * 0.75;
    final isMe = message.isMe;
    final timeStr = DateFormat('h:mm a').format(message.timestamp);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && showSenderName)
            Padding(
              padding: const EdgeInsets.only(right: 6, bottom: 2),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: kAccent.withValues(alpha: 0.2),
                child: Text(
                  message.senderName.isNotEmpty
                      ? message.senderName[0].toUpperCase()
                      : '?',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: kAccent,
                  ),
                ),
              ),
            ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: _buildBubbleContent(isMe, timeStr),
          ),
        ],
      ),
    );
  }

  Widget _buildBubbleContent(bool isMe, String timeStr) {
    switch (message.type) {
      case MessageType.image:
        return _buildImageBubble(isMe, timeStr);
      case MessageType.voice:
        return _buildVoiceBubble(isMe, timeStr);
      case MessageType.file:
        return _buildFileBubble(isMe, timeStr);
      default:
        return _buildTextBubble(isMe, timeStr);
    }
  }

  Widget _buildTextBubble(bool isMe, String timeStr) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
      decoration: BoxDecoration(
        color: isMe ? kBubbleSelf : kBubbleOther,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(18),
          topRight: const Radius.circular(18),
          bottomLeft: Radius.circular(isMe ? 18 : 4),
          bottomRight: Radius.circular(isMe ? 4 : 18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSenderName && !isMe)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                message.senderName,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: kAccent,
                ),
              ),
            ),
          Text(
            message.content,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: kTextPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                timeStr,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: isMe
                      ? kTextPrimary.withValues(alpha: 0.6)
                      : kTextSecondary.withValues(alpha: 0.6),
                ),
              ),
              if (isMe) ...[
                const SizedBox(width: 4),
                Icon(
                  message.readBy.length > 1
                      ? Icons.done_all_rounded
                      : Icons.done_rounded,
                  size: 14,
                  color: message.readBy.length > 1
                      ? kAccent
                      : kTextPrimary.withValues(alpha: 0.5),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImageBubble(bool isMe, String timeStr) {
    return Container(
      decoration: BoxDecoration(
        color: isMe ? kBubbleSelf : kBubbleOther,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(18),
          topRight: const Radius.circular(18),
          bottomLeft: Radius.circular(isMe ? 18 : 4),
          bottomRight: Radius.circular(isMe ? 4 : 18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSenderName && !isMe)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
              child: Text(
                message.senderName,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: kAccent,
                ),
              ),
            ),
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(
                  showSenderName && !isMe ? 0 : 18),
              topRight: Radius.circular(
                  showSenderName && !isMe ? 0 : 18),
            ),
            child: message.mediaUrl != null
                ? CachedNetworkImage(
                    imageUrl: message.mediaUrl!,
                    width: 220,
                    height: 180,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 220,
                      height: 180,
                      color: const Color(0xFF2A2A3E),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: kAccent,
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: 220,
                      height: 180,
                      color: const Color(0xFF2A2A3E),
                      child: const Icon(Icons.broken_image,
                          color: kTextSecondary),
                    ),
                  )
                : Container(
                    width: 220,
                    height: 180,
                    color: const Color(0xFF2A2A3E),
                    child: const Icon(Icons.image, color: kTextSecondary),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timeStr,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: isMe
                        ? kTextPrimary.withValues(alpha: 0.6)
                        : kTextSecondary.withValues(alpha: 0.6),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.done_all_rounded,
                    size: 14,
                    color: kAccent,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceBubble(bool isMe, String timeStr) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 14, 8),
      decoration: BoxDecoration(
        color: isMe ? kBubbleSelf : kBubbleOther,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(18),
          topRight: const Radius.circular(18),
          bottomLeft: Radius.circular(isMe ? 18 : 4),
          bottomRight: Radius.circular(isMe ? 4 : 18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSenderName && !isMe)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                message.senderName,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: kAccent,
                ),
              ),
            ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isMe
                      ? kTextPrimary.withValues(alpha: 0.2)
                      : kAccent.withValues(alpha: 0.2),
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: isMe ? kTextPrimary : kAccent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              // Fake waveform bars
              Row(
                children: List.generate(12, (i) {
                  final heights = [8, 14, 10, 18, 6, 16, 12, 20, 8, 14, 10, 6];
                  return Container(
                    width: 3,
                    height: heights[i].toDouble(),
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: isMe
                          ? kTextPrimary.withValues(alpha: 0.5)
                          : kAccent.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  );
                }),
              ),
              const SizedBox(width: 10),
              Text(
                '0:23',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: isMe
                      ? kTextPrimary.withValues(alpha: 0.7)
                      : kTextSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              timeStr,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: isMe
                    ? kTextPrimary.withValues(alpha: 0.6)
                    : kTextSecondary.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileBubble(bool isMe, String timeStr) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
      decoration: BoxDecoration(
        color: isMe ? kBubbleSelf : kBubbleOther,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(18),
          topRight: const Radius.circular(18),
          bottomLeft: Radius.circular(isMe ? 18 : 4),
          bottomRight: Radius.circular(isMe ? 4 : 18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSenderName && !isMe)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                message.senderName,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: kAccent,
                ),
              ),
            ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: isMe
                      ? kTextPrimary.withValues(alpha: 0.15)
                      : kAccent.withValues(alpha: 0.15),
                ),
                child: Icon(
                  Icons.insert_drive_file_rounded,
                  color: isMe ? kTextPrimary : kAccent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  message.content.isNotEmpty ? message.content : 'Document',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: kTextPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.download_rounded,
                size: 20,
                color: isMe
                    ? kTextPrimary.withValues(alpha: 0.7)
                    : kAccent,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              timeStr,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: isMe
                    ? kTextPrimary.withValues(alpha: 0.6)
                    : kTextSecondary.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
