"""REST API routes for DM + community chat.

Blueprint is registered under `/api` from `backend/app.py`.
"""

from __future__ import annotations

from bson import ObjectId
from flask import jsonify, request

from chat import chat_bp
from chat.gridfs_service import get_file_response, upload_file
from chat.models import (
    create_community,
    create_join_request,
    discover_communities,
    get_messages,
    get_pending_requests,
    get_or_create_conversation,
    get_user_communities,
    get_user_conversations,
    get_user_by_user_id,
    handle_join_request,
    mark_messages_read,
    search_users,
)
from extensions import socketio, db


def get_current_user_id() -> str | None:
    """Hackathon auth: user_id is sent in `X-User-Id` header."""
    return (request.headers.get("X-User-Id") or "").strip() or None


def require_auth():
    user_id = get_current_user_id()
    if not user_id:
        return None, (jsonify({"error": "Unauthorized"}), 401)

    user = get_user_by_user_id(user_id)
    if not user:
        return None, (jsonify({"error": "Unauthorized"}), 401)

    return user_id, None


# ─────────────────────────────────────────────────────────────────────────────
# Media
# ─────────────────────────────────────────────────────────────────────────────


@chat_bp.route("/upload", methods=["POST"])
def upload_media():
    user_id, err = require_auth()
    if err:
        return err

    if "file" not in request.files:
        return jsonify({"error": "No file provided"}), 400

    file = request.files["file"]
    if not file.filename:
        return jsonify({"error": "Empty filename"}), 400

    # Limit: 25MB (hackathon)
    file.stream.seek(0, 2)
    size = file.stream.tell()
    file.stream.seek(0)

    if size > 25 * 1024 * 1024:
        return jsonify({"error": "File too large. Max 25MB"}), 413

    file_id = upload_file(file, file.filename, file.mimetype)

    base_url = request.host_url.rstrip("/")
    media_url = f"{base_url}/api/media/{file_id}"

    return jsonify({"url": media_url, "file_id": file_id}), 201


@chat_bp.route("/media/<file_id>", methods=["GET"])
def serve_media(file_id: str):
    # No auth for media (unguessable id). For production, you may want signed URLs.
    return get_file_response(file_id)


# ─────────────────────────────────────────────────────────────────────────────
# Users
# ─────────────────────────────────────────────────────────────────────────────


@chat_bp.route("/users/search", methods=["GET"])
def search_users_route():
    user_id, err = require_auth()
    if err:
        return err

    q = (request.args.get("q") or "").strip()
    if len(q) < 1:
        return jsonify([])

    return jsonify(search_users(q, exclude_user_id=user_id))


# ─────────────────────────────────────────────────────────────────────────────
# Conversations (DM)
# ─────────────────────────────────────────────────────────────────────────────


@chat_bp.route("/conversations", methods=["GET"])
def list_conversations():
    user_id, err = require_auth()
    if err:
        return err

    return jsonify(get_user_conversations(user_id))


@chat_bp.route("/conversations", methods=["POST"])
def create_conversation_route():
    user_id, err = require_auth()
    if err:
        return err

    data = request.get_json(silent=True) or {}
    other_user_id = (data.get("other_user_id") or "").strip()

    if not other_user_id:
        return jsonify({"error": "other_user_id required"}), 400
    if other_user_id == user_id:
        return jsonify({"error": "Cannot chat with yourself"}), 400

    other = get_user_by_user_id(other_user_id)
    if not other:
        return jsonify({"error": "User not found"}), 404

    conv = get_or_create_conversation(user_id, other_user_id)
    return jsonify(conv), 201


@chat_bp.route("/conversations/<conv_id>/messages", methods=["GET"])
def list_messages(conv_id: str):
    user_id, err = require_auth()
    if err:
        return err

    skip = int(request.args.get("skip", 0))

    # Basic membership check: ensure requesting user is in conversation participants.
    try:
        conv = db.get_collection("conversations").find_one({"_id": ObjectId(conv_id)})
    except Exception:
        return jsonify({"error": "Conversation not found"}), 404

    if not conv or user_id not in (conv.get("participants") or []):
        return jsonify({"error": "Conversation not found"}), 404

    msgs = get_messages(conversation_id=conv_id, skip=skip)
    mark_messages_read(conv_id, user_id)

    # Notify all sockets of this user (multi-device) to clear unread badge.
    try:
        socketio.emit(
            "conversation_read",
            {"conversation_id": conv_id},
            room=f"user_{user_id}",
        )
    except Exception:
        pass

    return jsonify(msgs)


# ─────────────────────────────────────────────────────────────────────────────
# Communities
# ─────────────────────────────────────────────────────────────────────────────


@chat_bp.route("/communities", methods=["POST"])
def create_community_route():
    user_id, err = require_auth()
    if err:
        return err

    data = request.get_json(silent=True) or {}
    name = (data.get("name") or "").strip()

    if not name:
        return jsonify({"error": "Community name is required"}), 400
    if len(name) > 50:
        return jsonify({"error": "Name must be 50 characters or less"}), 400

    community = create_community(
        name=name,
        description=(data.get("description") or "").strip(),
        creator_id=user_id,
        banner_url=data.get("banner_url"),
    )
    return jsonify(community), 201


@chat_bp.route("/communities/mine", methods=["GET"])
def my_communities():
    user_id, err = require_auth()
    if err:
        return err

    return jsonify(get_user_communities(user_id))


@chat_bp.route("/communities/discover", methods=["GET"])
def discover_communities_route():
    user_id, err = require_auth()
    if err:
        return err

    q = (request.args.get("q") or "").strip()
    return jsonify(discover_communities(q, user_id))


@chat_bp.route("/communities/<community_id>/messages", methods=["GET"])
def community_messages(community_id: str):
    user_id, err = require_auth()
    if err:
        return err

    membership = db.get_collection("community_members").find_one(
        {"community_id": community_id, "user_id": user_id}
    )
    if not membership:
        return jsonify({"error": "You are not a member of this community"}), 403

    skip = int(request.args.get("skip", 0))
    msgs = get_messages(community_id=community_id, skip=skip)

    db.get_collection("messages").update_many(
        {"community_id": community_id, "sender_id": {"$ne": user_id}, "read_by": {"$nin": [user_id]}},
        {"$addToSet": {"read_by": user_id}},
    )

    # Notify all sockets of this user (multi-device) to clear unread badge.
    try:
        socketio.emit(
            "community_read",
            {"community_id": community_id},
            room=f"user_{user_id}",
        )
    except Exception:
        pass

    return jsonify(msgs)


@chat_bp.route("/communities/<community_id>/join", methods=["POST"])
def request_join(community_id: str):
    user_id, err = require_auth()
    if err:
        return err

    try:
        join_req, admin_ids = create_join_request(community_id, user_id)
    except ValueError as e:
        return jsonify({"error": str(e)}), 400
    except Exception:
        return jsonify({"error": "Community not found"}), 404

    for admin_id in admin_ids:
        socketio.emit(
            "join_request_notification",
            {
                "request_id": join_req.get("_id"),
                "community_id": community_id,
                "community_name": join_req.get("community_name", ""),
                "user_id": user_id,
                "username": join_req.get("username", ""),
            },
            room=f"admin_{admin_id}",
        )

    return jsonify({"message": "Join request sent", "request": join_req}), 201


@chat_bp.route("/communities/<community_id>/join-requests", methods=["GET"])
def list_join_requests(community_id: str):
    user_id, err = require_auth()
    if err:
        return err

    try:
        community = db.get_collection("communities").find_one({"_id": ObjectId(community_id)})
    except Exception:
        return jsonify({"error": "Community not found"}), 404

    if not community:
        return jsonify({"error": "Community not found"}), 404

    if user_id not in (community.get("admins") or []):
        return jsonify({"error": "Admin access required"}), 403

    return jsonify(get_pending_requests(community_id))


@chat_bp.route("/join-requests/<request_id>", methods=["PATCH"])
def handle_request(request_id: str):
    user_id, err = require_auth()
    if err:
        return err

    data = request.get_json(silent=True) or {}
    action = data.get("action")
    if action not in ("accept", "reject"):
        return jsonify({"error": "action must be 'accept' or 'reject'"}), 400

    try:
        result = handle_join_request(request_id, action, acting_admin_id=user_id)
    except ValueError as e:
        return jsonify({"error": str(e)}), 400
    except PermissionError as e:
        return jsonify({"error": str(e)}), 403

    socketio.emit(
        "join_request_result",
        {
            "status": result["status"],
            "community_id": result["community_id"],
            "community_name": result.get("community_name", ""),
        },
        room=f"user_{result['user_id']}",
    )

    return jsonify({"message": f"Request {result['status']}", "result": result})
