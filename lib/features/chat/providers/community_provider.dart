// lib/features/chat/providers/community_provider.dart

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cropintel/user_session.dart';
import '../models/message_model.dart';
import '../models/community_model.dart';
import '../models/join_request_model.dart';
import '../services/chat_service.dart';
import '../services/socket_service.dart';

class CommunityProvider extends ChangeNotifier {
  final ChatService _chatService = ChatService();
  final SocketService _socketService = SocketService();

  dynamic Function(dynamic)? _newCommunityMessageHandler;

  List<CommunityModel> _myCommunities = [];
  List<CommunityModel> _discoverCommunities = [];
  List<MessageModel> _messages = [];
  List<JoinRequestModel> _joinRequests = [];
  bool _isLoadingCommunities = false;
  bool _isLoadingMessages = false;
  bool _isLoadingRequests = false;
  String _currentCommunityId = '';

  // Getters
  List<CommunityModel> get myCommunities => _myCommunities;
  List<CommunityModel> get discoverCommunities => _discoverCommunities;
  List<MessageModel> get messages => _messages;
  List<JoinRequestModel> get joinRequests => _joinRequests;
  bool get isLoadingCommunities => _isLoadingCommunities;
  bool get isLoadingMessages => _isLoadingMessages;
  bool get isLoadingRequests => _isLoadingRequests;

  /// BACKEND: GET /api/communities/mine?user_id={userId}
  Future<void> loadMyCommunities() async {
    _isLoadingCommunities = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = UserSession.instance.userId.isNotEmpty
          ? UserSession.instance.userId
          : (prefs.getString('user_id') ?? '');

      final data = await _chatService.getMyCommunities(userId);
      _myCommunities =
          data.map((json) => CommunityModel.fromJson(json, userId)).toList();
    } catch (e) {
      debugPrint('[CommunityProvider] loadMyCommunities error: $e');
    }

    _isLoadingCommunities = false;
    notifyListeners();
  }

  /// BACKEND: GET /api/communities/discover?q={query}
  Future<void> loadDiscoverCommunities({String query = ''}) async {
    _isLoadingCommunities = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = UserSession.instance.userId.isNotEmpty
          ? UserSession.instance.userId
          : (prefs.getString('user_id') ?? '');

      final data = await _chatService.discoverCommunities(query, userId);
      _discoverCommunities =
          data.map((json) => CommunityModel.fromJson(json, userId)).toList();
    } catch (e) {
      debugPrint('[CommunityProvider] loadDiscoverCommunities error: $e');
    }

    _isLoadingCommunities = false;
    notifyListeners();
  }

  /// BACKEND: GET /api/communities/{communityId}/messages?skip={skip}
  Future<void> loadCommunityMessages(String communityId,
      {int skip = 0}) async {
    _currentCommunityId = communityId;
    if (skip == 0) {
      _isLoadingMessages = true;
      _messages = [];
      notifyListeners();
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = UserSession.instance.userId.isNotEmpty
        ? UserSession.instance.userId
        : (prefs.getString('user_id') ?? '');

      final data = await _chatService.getCommunityMessages(communityId, userId,
        skip: skip);
      final fetched =
          data.map((json) => MessageModel.fromJson(json, userId)).toList();

      if (skip == 0) {
        _messages = fetched;
      } else {
        _messages.insertAll(0, fetched);
      }
    } catch (e) {
      debugPrint('[CommunityProvider] loadCommunityMessages error: $e');
    }

    _isLoadingMessages = false;
    notifyListeners();
  }

  /// BACKEND: GET /api/communities/{communityId}/join-requests
  Future<void> loadJoinRequests(String communityId) async {
    _isLoadingRequests = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = UserSession.instance.userId.isNotEmpty
          ? UserSession.instance.userId
          : (prefs.getString('user_id') ?? '');

      final data = await _chatService.getJoinRequests(communityId, userId);
      _joinRequests =
          data.map((json) => JoinRequestModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('[CommunityProvider] loadJoinRequests error: $e');
    }

    _isLoadingRequests = false;
    notifyListeners();
  }

  /// BACKEND: PATCH /api/join-requests/{requestId}
  Future<void> handleJoinRequest(String requestId, String action) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = UserSession.instance.userId.isNotEmpty
          ? UserSession.instance.userId
          : (prefs.getString('user_id') ?? '');

      await _chatService.handleJoinRequest(requestId, action, userId);
      _joinRequests.removeWhere((r) => r.id == requestId);
      notifyListeners();
    } catch (e) {
      debugPrint('[CommunityProvider] handleJoinRequest error: $e');
    }
  }

  /// Add a community message locally.
  void addMessage(MessageModel message) {
    _messages.add(message);
    notifyListeners();
  }

  /// Register socket listeners for a community chat.
  void registerSocketListeners(String communityId) {
    _socketService.joinCommunityRoom(communityId);

    _newCommunityMessageHandler = _socketService.onNewCommunityMessage((data) {
      final prefs = SharedPreferences.getInstance();
      prefs.then((p) {
        final userId = UserSession.instance.userId.isNotEmpty
            ? UserSession.instance.userId
            : (p.getString('user_id') ?? '');
        final msg = MessageModel.fromJson(data, userId);
        if (msg.communityId == _currentCommunityId) {
          addMessage(msg);
        }
      });
    });
  }

  /// Unregister socket listeners.
  void unregisterSocketListeners() {
    if (_newCommunityMessageHandler != null) {
      _socketService.off('new_community_message', _newCommunityMessageHandler);
      _newCommunityMessageHandler = null;
    }
  }

  /// Clear community messages.
  void clearMessages() {
    _messages = [];
    _currentCommunityId = '';
    notifyListeners();
  }
}
