// lib/features/chat/services/socket_service.dart
// BACKEND: Connects to Flask-SocketIO server at BASE_URL
// All socket events correspond directly to Flask @socketio.on() handlers

import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:cropintel/api_service.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  IO.Socket? _socket;
  bool _connected = false;

  String _activeConversationId = '';
  String _activeCommunityId = '';

  String get activeConversationId => _activeConversationId;
  String get activeCommunityId => _activeCommunityId;

  void setActiveConversation(String conversationId) {
    _activeConversationId = conversationId;
  }

  void clearActiveConversation([String? conversationId]) {
    if (conversationId == null || conversationId == _activeConversationId) {
      _activeConversationId = '';
    }
  }

  void setActiveCommunity(String communityId) {
    _activeCommunityId = communityId;
  }

  void clearActiveCommunity([String? communityId]) {
    if (communityId == null || communityId == _activeCommunityId) {
      _activeCommunityId = '';
    }
  }

  bool get isConnected => _connected;

  // Uses the same base URL as the rest of the app.
  static String get _baseUrl => ApiService.baseUrl;

  /// Call once after user logs in. Pass the app's `user_id` of the logged-in user.
  /// BACKEND: Flask on_connect() reads user_id from query param and calls
  ///   join_room(f"user_{user_id}") and join_room(f"admin_{user_id}")
  void connect(String userId) {
    if (userId.trim().isEmpty) return;

    // Prevent creating multiple sockets if multiple screens call connect()
    // before the first connection finishes.
    if (_socket != null) {
      if (!_connected) {
        _socket!.connect();
      }
      return;
    }

    _socket = IO.io(
      _baseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'user_id': userId})
          .enableReconnection()
          .setReconnectionAttempts(5)
          .build(),
    );
    _socket!.connect();
    _socket!.onConnect((_) => _connected = true);
    _socket!.onDisconnect((_) => _connected = false);
    _socket!.onConnectError((e) => print('[Socket] Connect error: $e'));
  }

  // ── ROOM MANAGEMENT ──────────────────────────────────────────────

  /// BACKEND: Flask @socketio.on('join_room') → socketio.join_room(data['room_id'])
  void joinRoom(String conversationId) {
    _socket?.emit('join_room', {'room_id': conversationId});
  }

  /// BACKEND: Flask @socketio.on('join_community_room')
  void joinCommunityRoom(String communityId) {
    _socket?.emit('join_community_room', {'community_id': communityId});
  }

  // ── SEND MESSAGES ────────────────────────────────────────────────

  /// BACKEND: Flask @socketio.on('send_message') → saves to messages collection,
  ///   updates conversation.last_message, emits 'new_message' to room
  void sendTextMessage({
    required String conversationId,
    required String senderId,
    required String text,
  }) {
    _socket?.emit('send_message', {
      'room_id': conversationId,
      'sender_id': senderId,
      'content': text,
      'msg_type': 'text',
      'media_url': null,
    });
  }

  /// BACKEND: Same Flask handler as sendTextMessage.
  /// msg_type: 'image' | 'voice' | 'video' | 'file'
  /// mediaUrl is the Cloudinary URL returned by /api/upload
  void sendMediaMessage({
    required String conversationId,
    required String senderId,
    required String mediaUrl,
    required String msgType,
    String content = '',
  }) {
    _socket?.emit('send_message', {
      'room_id': conversationId,
      'sender_id': senderId,
      'content': content,
      'msg_type': msgType,
      'media_url': mediaUrl,
    });
  }

  /// BACKEND: Flask @socketio.on('send_community_message')
  void sendCommunityMessage({
    required String communityId,
    required String senderId,
    required String text,
  }) {
    _socket?.emit('send_community_message', {
      'community_id': communityId,
      'sender_id': senderId,
      'content': text,
      'msg_type': 'text',
      'media_url': null,
    });
  }

  void sendCommunityMediaMessage({
    required String communityId,
    required String senderId,
    required String mediaUrl,
    required String msgType,
  }) {
    _socket?.emit('send_community_message', {
      'community_id': communityId,
      'sender_id': senderId,
      'content': '',
      'msg_type': msgType,
      'media_url': mediaUrl,
    });
  }

  // ── TYPING INDICATORS ────────────────────────────────────────────

  /// BACKEND: Flask emits 'user_typing' to room excluding sender
  void emitTyping(String conversationId, String username) {
    _socket?.emit('typing', {
      'room_id': conversationId,
      'username': username,
    });
  }

  void emitStopTyping(String conversationId, String username) {
    _socket?.emit('stop_typing', {
      'room_id': conversationId,
      'username': username,
    });
  }

  // ── LISTENERS ────────────────────────────────────────────────────

  /// BACKEND: Flask emits 'new_message' to all users in the conversation room
  dynamic Function(dynamic)? onNewMessage(Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('new_message', handler);
    return handler;
  }

  /// BACKEND: Flask emits 'new_community_message' to community room
  dynamic Function(dynamic)? onNewCommunityMessage(
      Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('new_community_message', handler);
    return handler;
  }

  dynamic Function(dynamic)? onUserTyping(Function(String username) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback((data['username'] ?? '').toString());
      }
    }

    _socket?.on('user_typing', handler);
    return handler;
  }

  dynamic Function(dynamic)? onUserStoppedTyping(Function() callback) {
    dynamic handler(dynamic _) => callback();
    _socket?.on('user_stopped_typing', handler);
    return handler;
  }

  /// BACKEND: Flask emits to admin's personal room f"admin_{admin_id}"
  dynamic Function(dynamic)? onJoinRequestNotification(
      Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('join_request_notification', handler);
    return handler;
  }

  /// BACKEND: Flask emits to user's personal room f"user_{user_id}"
  dynamic Function(dynamic)? onJoinRequestResult(
      Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('join_request_result', handler);
    return handler;
  }

  /// Remove a socket listener.
  /// If [handler] is provided, removes only that handler.
  /// Otherwise removes all handlers for the event.
  void off(String event, [dynamic Function(dynamic)? handler]) =>
      _socket?.off(event, handler);

  /// BACKEND: Flask emits 'inbox_message' to room f"user_{user_id}".
  /// Payload: { conversation_id: string, message: <Message> }
  dynamic Function(dynamic)? onInboxMessage(Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('inbox_message', handler);
    return handler;
  }

  dynamic Function(dynamic)? onConversationRead(
      Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('conversation_read', handler);
    return handler;
  }

  dynamic Function(dynamic)? onCommunityRead(
      Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('community_read', handler);
    return handler;
  }

  /// BACKEND: Flask emits 'user_status_change' when a user comes online/goes offline
  /// Payload: { user_id: string, is_online: bool }
  dynamic Function(dynamic)? onUserStatusChange(
      Function(Map<String, dynamic>) callback) {
    dynamic handler(dynamic data) {
      if (data is Map) {
        callback(Map<String, dynamic>.from(data));
      }
    }

    _socket?.on('user_status_change', handler);
    return handler;
  }

  void disconnect() {
    _socket?.disconnect();
    _socket = null;
    _connected = false;
  }
}
