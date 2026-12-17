// lib/features/chat/models/message_model.dart

class MessageModel {
  final String id;
  final String conversationId;
  final String? communityId;
  final String senderId;
  final String senderName;
  final String? senderAvatar;
  final String content;
  final MessageType type;
  final String? mediaUrl;
  final DateTime timestamp;
  final List<String> readBy;
  final bool isMe;

  MessageModel({
    required this.id,
    required this.conversationId,
    this.communityId,
    required this.senderId,
    required this.senderName,
    this.senderAvatar,
    required this.content,
    required this.type,
    this.mediaUrl,
    required this.timestamp,
    required this.readBy,
    required this.isMe,
  });

  factory MessageModel.fromJson(
      Map<String, dynamic> json, String currentUserId) {
    return MessageModel(
      id: json['_id'] ?? '',
      conversationId: json['conversation_id'] ?? '',
      communityId: json['community_id'],
      senderId: json['sender_id'] ?? '',
      senderName: json['sender_name'] ?? '',
      senderAvatar: json['sender_avatar'],
      content: json['content'] ?? '',
      type: MessageType.fromString(json['msg_type'] ?? 'text'),
      mediaUrl: json['media_url'],
      timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
      readBy: List<String>.from(json['read_by'] ?? []),
      isMe: (json['sender_id'] ?? '') == currentUserId,
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'conversation_id': conversationId,
        'community_id': communityId,
        'sender_id': senderId,
        'sender_name': senderName,
        'sender_avatar': senderAvatar,
        'content': content,
        'msg_type': type.value,
        'media_url': mediaUrl,
        'timestamp': timestamp.toIso8601String(),
        'read_by': readBy,
      };
}

enum MessageType {
  text,
  image,
  voice,
  video,
  file;

  static MessageType fromString(String s) {
    return MessageType.values
        .firstWhere((e) => e.name == s, orElse: () => MessageType.text);
  }

  String get value => name;
}
