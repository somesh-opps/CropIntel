// lib/features/chat/models/community_member_model.dart

class CommunityMemberModel {
  final String userId;
  final String username;
  final String? avatar;
  final String role; // "admin" | "member"
  final DateTime joinedAt;

  CommunityMemberModel({
    required this.userId,
    required this.username,
    this.avatar,
    required this.role,
    required this.joinedAt,
  });

  factory CommunityMemberModel.fromJson(Map<String, dynamic> json) {
    return CommunityMemberModel(
      userId: json['user_id'] ?? '',
      username: json['username'] ?? '',
      avatar: json['avatar'],
      role: json['role'] ?? 'member',
      joinedAt:
          DateTime.tryParse(json['joined_at'] ?? '') ?? DateTime.now(),
    );
  }
}
