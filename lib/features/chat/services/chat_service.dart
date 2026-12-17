// lib/features/chat/services/chat_service.dart
// All REST API calls for chat/community.

import 'dart:convert';

import 'package:cropintel/api_service.dart';
import 'package:http/http.dart' as http;

class ChatService {
  static String get _base => '${ApiService.baseUrl}/api';

  Map<String, String> _headers(String userId) => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-User-Id': userId,
      };

  Never _httpError(http.Response res) {
    String message = 'HTTP ${res.statusCode}';
    try {
      final decoded = jsonDecode(res.body);
      if (decoded is Map && decoded['error'] != null) {
        message = decoded['error'].toString();
      } else if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      }
    } catch (_) {}
    throw Exception(message);
  }

  // ── USER SEARCH ──────────────────────────────────────────────────

  /// GET /api/users/search?q={query}
  Future<List<Map<String, dynamic>>> searchUsers(
      String query, String currentUserId) async {
    final uri = Uri.parse('$_base/users/search')
        .replace(queryParameters: {'q': query});
    final res = await http.get(uri, headers: _headers(currentUserId));
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  // ── CONVERSATIONS ────────────────────────────────────────────────

  /// GET /api/conversations
  Future<List<Map<String, dynamic>>> getConversations(String userId) async {
    final res = await http.get(
      Uri.parse('$_base/conversations'),
      headers: _headers(userId),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  /// POST /api/conversations {other_user_id}
  Future<Map<String, dynamic>> getOrCreateConversation(
      String myId, String otherUserId) async {
    final res = await http.post(
      Uri.parse('$_base/conversations'),
      headers: _headers(myId),
      body: jsonEncode({'other_user_id': otherUserId}),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  /// GET /api/conversations/{convId}/messages?skip={skip}
  Future<List<Map<String, dynamic>>> getMessages(
    String convId,
    String userId, {
    int skip = 0,
  }) async {
    final uri = Uri.parse('$_base/conversations/$convId/messages')
        .replace(queryParameters: {'skip': '$skip'});
    final res = await http.get(uri, headers: _headers(userId));
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  // ── COMMUNITIES ──────────────────────────────────────────────────

  /// GET /api/communities/mine
  Future<List<Map<String, dynamic>>> getMyCommunities(String userId) async {
    final res = await http.get(
      Uri.parse('$_base/communities/mine'),
      headers: _headers(userId),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  /// GET /api/communities/discover?q={query}
  Future<List<Map<String, dynamic>>> discoverCommunities(
      String query, String userId) async {
    final uri = Uri.parse('$_base/communities/discover')
        .replace(queryParameters: {'q': query});
    final res = await http.get(uri, headers: _headers(userId));
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  /// POST /api/communities body: {name, description, banner_url?}
  Future<Map<String, dynamic>> createCommunity(
      Map<String, dynamic> data, String userId) async {
    final res = await http.post(
      Uri.parse('$_base/communities'),
      headers: _headers(userId),
      body: jsonEncode(data),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  /// POST /api/communities/{communityId}/join
  Future<void> requestToJoin(String communityId, String userId) async {
    final res = await http.post(
      Uri.parse('$_base/communities/$communityId/join'),
      headers: _headers(userId),
      body: jsonEncode({}),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
  }

  /// GET /api/communities/{communityId}/messages?skip={skip}
  Future<List<Map<String, dynamic>>> getCommunityMessages(
    String communityId,
    String userId, {
    int skip = 0,
  }) async {
    final uri = Uri.parse('$_base/communities/$communityId/messages')
        .replace(queryParameters: {'skip': '$skip'});
    final res = await http.get(uri, headers: _headers(userId));
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  /// GET /api/communities/{communityId}/join-requests
  Future<List<Map<String, dynamic>>> getJoinRequests(
      String communityId, String userId) async {
    final res = await http.get(
      Uri.parse('$_base/communities/$communityId/join-requests'),
      headers: _headers(userId),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
    final decoded = jsonDecode(res.body);
    return List<Map<String, dynamic>>.from(decoded as List);
  }

  /// PATCH /api/join-requests/{requestId} {action: accept|reject}
  Future<void> handleJoinRequest(
      String requestId, String action, String userId) async {
    final res = await http.patch(
      Uri.parse('$_base/join-requests/$requestId'),
      headers: _headers(userId),
      body: jsonEncode({'action': action}),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) _httpError(res);
  }
}
