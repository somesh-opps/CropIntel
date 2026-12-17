// lib/features/chat/providers/chat_provider.dart

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cropintel/user_session.dart';
import '../models/message_model.dart';
import '../models/conversation_model.dart';
import '../services/chat_service.dart';
import '../services/socket_service.dart';

class ChatProvider extends ChangeNotifier {
  final ChatService _chatService = ChatService();
  final SocketService _socketService = SocketService();

  dynamic Function(dynamic)? _newMessageHandler;
  dynamic Function(dynamic)? _typingHandler;
  dynamic Function(dynamic)? _stoppedTypingHandler;

  List<ConversationModel> _conversations = [];
  List<MessageModel> _messages = [];
  bool _isLoadingConversations = false;
  bool _isLoadingMessages = false;
  bool _otherUserTyping = false;
  String _currentConversationId = '';

  // Getters
  List<ConversationModel> get conversations => _conversations;
  List<MessageModel> get messages => _messages;
  bool get isLoadingConversations => _isLoadingConversations;
  bool get isLoadingMessages => _isLoadingMessages;
  bool get otherUserTyping => _otherUserTyping;
  String get currentConversationId => _currentConversationId;

  /// Load all conversations for the current user.
  /// BACKEND: GET /api/conversations
  Future<void> loadConversations() async {
    _isLoadingConversations = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = UserSession.instance.userId.isNotEmpty
          ? UserSession.instance.userId
          : (prefs.getString('user_id') ?? '');

      final data = await _chatService.getConversations(userId);
      _conversations =
          data.map((json) => ConversationModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('[ChatProvider] loadConversations error: $e');
    }

    _isLoadingConversations = false;
    notifyListeners();
  }

  /// Load messages for a specific conversation.
  /// BACKEND: GET /api/conversations/{convId}/messages?skip={skip}
  Future<void> loadMessages(String conversationId, {int skip = 0}) async {
    _currentConversationId = conversationId;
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

      final data =
        await _chatService.getMessages(conversationId, userId, skip: skip);
      final fetched =
          data.map((json) => MessageModel.fromJson(json, userId)).toList();

      if (skip == 0) {
        _messages = fetched;
      } else {
        _messages.insertAll(0, fetched);
      }
    } catch (e) {
      debugPrint('[ChatProvider] loadMessages error: $e');
    }

    _isLoadingMessages = false;
    notifyListeners();
  }

  /// Add a new message locally (from socket or sending).
  void addMessage(MessageModel message) {
    _messages.add(message);
    notifyListeners();
  }

  /// Register socket listeners for a conversation.
  void registerSocketListeners(String conversationId) {
    _socketService.joinRoom(conversationId);

    _newMessageHandler = _socketService.onNewMessage((data) {
      final prefs = SharedPreferences.getInstance();
      prefs.then((p) {
        final userId = UserSession.instance.userId.isNotEmpty
            ? UserSession.instance.userId
            : (p.getString('user_id') ?? '');
        final msg = MessageModel.fromJson(data, userId);
        if (msg.conversationId == _currentConversationId) {
          addMessage(msg);
        }
        // Refresh conversation list for updated last_message
        loadConversations();
      });
    });

    _typingHandler = _socketService.onUserTyping((username) {
      _otherUserTyping = true;
      notifyListeners();
    });

    _stoppedTypingHandler = _socketService.onUserStoppedTyping(() {
      _otherUserTyping = false;
      notifyListeners();
    });
  }

  /// Unregister socket listeners.
  void unregisterSocketListeners() {
    if (_newMessageHandler != null) {
      _socketService.off('new_message', _newMessageHandler);
      _newMessageHandler = null;
    }
    if (_typingHandler != null) {
      _socketService.off('user_typing', _typingHandler);
      _typingHandler = null;
    }
    if (_stoppedTypingHandler != null) {
      _socketService.off('user_stopped_typing', _stoppedTypingHandler);
      _stoppedTypingHandler = null;
    }
    _otherUserTyping = false;
  }

  /// Clear current conversation state.
  void clearMessages() {
    _messages = [];
    _currentConversationId = '';
    notifyListeners();
  }
}
