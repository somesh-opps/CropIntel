// lib/features/chat/models/join_request_model.dart

class JoinRequestModel {
  final String id;
  final String communityId;
  final String communityName;
  final String userId;
  final String username;
  final String? userAvatar;
  final String status; // "pending" | "accepted" | "rejected"
  final DateTime createdAt;

  JoinRequestModel({
    required this.id,
    required this.communityId,
    required this.communityName,
    required this.userId,
    required this.username,
    this.userAvatar,
    required this.status,
    required this.createdAt,
  });

  factory JoinRequestModel.fromJson(Map<String, dynamic> json) {
    return JoinRequestModel(
      id: json['_id'] ?? '',
      communityId: json['community_id'] ?? '',
      communityName: json['community_name'] ?? '',
      userId: json['user_id'] ?? '',
      username: json['username'] ?? '',
      userAvatar: json['user_avatar'],
      status: json['status'] ?? 'pending',
      createdAt:
          DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
    );
  }
}
