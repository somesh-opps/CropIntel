// lib/features/chat/models/community_model.dart

class CommunityModel {
  final String id;
  final String name;
  final String description;
  final String adminId;
  final List<String> adminIds;
  final String? bannerUrl;
  final int membersCount;
  final DateTime createdAt;
  final bool isMember;
  final bool isAdmin;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;

  CommunityModel({
    required this.id,
    required this.name,
    required this.description,
    required this.adminId,
    required this.adminIds,
    this.bannerUrl,
    required this.membersCount,
    required this.createdAt,
    this.isMember = false,
    this.isAdmin = false,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
  });

  factory CommunityModel.fromJson(
      Map<String, dynamic> json, String currentUserId) {
    final admins = List<String>.from(json['admins'] ?? []);
    return CommunityModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      adminId: json['admin_id'] ?? (admins.isNotEmpty ? admins.first : ''),
      adminIds: admins,
      bannerUrl: json['banner_url'],
      membersCount: json['members_count'] ?? 0,
      createdAt:
          DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      isMember: json['is_member'] ?? false,
      isAdmin: (json['is_admin'] ?? false) || admins.contains(currentUserId),
      lastMessage: json['last_message']?['content'],
      lastMessageTime: json['last_message'] != null
          ? DateTime.tryParse(json['last_message']['timestamp'] ?? '')
          : null,
      unreadCount: json['unread_count'] ?? 0,
    );
  }
}
