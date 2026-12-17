// lib/features/chat/models/conversation_model.dart

class ConversationModel {
  final String id;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserAvatar;
  final bool otherUserOnline;
  final String lastMessageText;
  final DateTime lastMessageTime;
  final int unreadCount;
  final String lastMessageType;

  ConversationModel({
    required this.id,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserAvatar,
    this.otherUserOnline = false,
    required this.lastMessageText,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.lastMessageType = 'text',
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    final other = (json['other_user'] as Map?)?.cast<String, dynamic>() ?? {};
    return ConversationModel(
      id: json['_id'] ?? '',
      otherUserId: other['user_id'] ?? other['_id'] ?? '',
      otherUserName: other['name'] ?? other['user_id'] ?? 'User',
      otherUserAvatar: other['profile_pic'] ?? other['profile_image'],
      otherUserOnline: other['is_online'] ?? false,
      lastMessageText: json['last_message']?['content'] ?? '',
      lastMessageTime:
          DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
      unreadCount: json['unread_count'] ?? 0,
      lastMessageType: json['last_message']?['msg_type'] ?? 'text',
    );
  }
}
