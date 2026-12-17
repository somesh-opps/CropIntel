"""Socket.IO event handlers for real-time messaging."""

from __future__ import annotations

from datetime import datetime

from flask import request
from flask_socketio import emit, join_room, leave_room

from chat.models import save_message
from extensions import db, socketio


@socketio.on("connect")
def on_connect():
    user_id = (request.args.get("user_id") or "").strip()
    if not user_id:
        return False

    # Verify user exists
    user = db.get_collection("users").find_one({"user_id": user_id}, {"_id": 1})
    if not user:
        return False

    join_room(f"user_{user_id}")
    join_room(f"admin_{user_id}")

    db.get_collection("users").update_one(
        {"user_id": user_id},
        {"$set": {"is_online": True}},
    )
    
    # Broadcast status change to conversation partners
    conversations = db.get_collection("conversations")
    convs = list(conversations.find({"participants": user_id}))
    
    for conv in convs:
        participants = conv.get("participants") or []
        for other_id in participants:
            if other_id != user_id:
                emit(
                    "user_status_change",
                    {"user_id": user_id, "is_online": True},
                    to=f"user_{other_id}",
                )
    
    print(f"[Socket] User {user_id} connected")


@socketio.on("disconnect")
def on_disconnect():
    user_id = (request.args.get("user_id") or "").strip()
    if not user_id:
        return

    db.get_collection("users").update_one(
        {"user_id": user_id},
        {"$set": {"is_online": False, "last_seen": datetime.utcnow()}},
    )
    
    # Broadcast status change to conversation partners
    conversations = db.get_collection("conversations")
    convs = list(conversations.find({"participants": user_id}))
    
    for conv in convs:
        participants = conv.get("participants") or []
        for other_id in participants:
            if other_id != user_id:
                emit(
                    "user_status_change",
                    {"user_id": user_id, "is_online": False},
                    to=f"user_{other_id}",
                )
    
    print(f"[Socket] User {user_id} disconnected")


@socketio.on("join_room")
def on_join_room(data):
    room_id = (data or {}).get("room_id")
    if room_id:
        join_room(room_id)


@socketio.on("leave_room")
def on_leave_room(data):
    room_id = (data or {}).get("room_id")
    if room_id:
        leave_room(room_id)


@socketio.on("join_community_room")
def on_join_community_room(data):
    community_id = (data or {}).get("community_id")
    if community_id:
        join_room(community_id)


@socketio.on("leave_community_room")
def on_leave_community_room(data):
    community_id = (data or {}).get("community_id")
    if community_id:
        leave_room(community_id)


@socketio.on("send_message")
def on_send_message(data):
    data = data or {}
    room_id = data.get("room_id")
    sender_id = data.get("sender_id")

    if not room_id or not sender_id:
        return

    saved = save_message(
        conversation_id=room_id,
        community_id=None,
        sender_id=sender_id,
        content=data.get("content", ""),
        msg_type=data.get("msg_type", "text"),
        media_url=data.get("media_url"),
    )

    # Primary event: users who have the conversation room open.
    emit("new_message", saved, to=room_id)

    # Inbox event: update conversation list / badges for all participants.
    # Connected users always join their own room: f"user_{user_id}".
    try:
        from bson import ObjectId

        conv = db.get_collection("conversations").find_one(
            {"_id": ObjectId(room_id)},
            {"participants": 1},
        )
        participants = list((conv or {}).get("participants") or [])
    except Exception:
        participants = []

    payload = {"conversation_id": room_id, "message": saved}
    for participant_id in participants:
        emit("inbox_message", payload, room=f"user_{participant_id}")


@socketio.on("typing")
def on_typing(data):
    data = data or {}
    room_id = data.get("room_id")
    username = data.get("username", "")
    if room_id:
        emit("user_typing", {"username": username}, to=room_id, include_self=False)


@socketio.on("stop_typing")
def on_stop_typing(data):
    data = data or {}
    room_id = data.get("room_id")
    if room_id:
        emit("user_stopped_typing", {}, to=room_id, include_self=False)


@socketio.on("send_community_message")
def on_send_community_message(data):
    data = data or {}
    community_id = data.get("community_id")
    sender_id = data.get("sender_id")

    if not community_id or not sender_id:
        return

    membership = db.get_collection("community_members").find_one(
        {"community_id": community_id, "user_id": sender_id},
        {"_id": 1},
    )
    if not membership:
        return

    saved = save_message(
        conversation_id=None,
        community_id=community_id,
        sender_id=sender_id,
        content=data.get("content", ""),
        msg_type=data.get("msg_type", "text"),
        media_url=data.get("media_url"),
    )

    emit("new_community_message", saved, to=community_id)
