"""MongoDB helpers for DM + community chat.

No ORM, pure pymongo. All functions return JSON-serializable dicts.

IMPORTANT: This project uses `users.user_id` (a string) as the user identifier
throughout the app, not MongoDB's ObjectId.
"""

from __future__ import annotations

from datetime import datetime
from typing import Any, Optional

from bson import ObjectId

from extensions import db


def serialize(value: Any) -> Any:
    """Recursively serialize Mongo types (ObjectId, datetime) to JSON types."""
    if isinstance(value, ObjectId):
        return str(value)
    if isinstance(value, datetime):
        return value.isoformat()
    if isinstance(value, list):
        return [serialize(v) for v in value]
    if isinstance(value, dict):
        return {k: serialize(v) for k, v in value.items()}
    return value


# ─────────────────────────────────────────────────────────────────────────────
# Users
# ─────────────────────────────────────────────────────────────────────────────


def get_user_by_user_id(user_id: str) -> Optional[dict]:
    users = db.get_collection("users")
    user = users.find_one({"user_id": user_id}, {"password_hash": 0})
    return serialize(user) if user else None


def search_users(query: str, exclude_user_id: str, limit: int = 20) -> list[dict]:
    users = db.get_collection("users")

    safe_q = (query or "").strip()
    if not safe_q:
        return []

    # Only show verified users (or those without the flag, for legacy docs).
    verified_filter = {"$or": [{"is_verified": True}, {"is_verified": {"$exists": False}}]}

    cursor = users.find(
        {
            "user_id": {"$ne": exclude_user_id},
            **verified_filter,
            "$or": [
                {"user_id": {"$regex": safe_q, "$options": "i"}},
                {"name": {"$regex": safe_q, "$options": "i"}},
                {"email": {"$regex": safe_q, "$options": "i"}},
            ],
        },
        {"password_hash": 0},
    ).limit(int(limit))

    return [serialize(u) for u in cursor]


# ─────────────────────────────────────────────────────────────────────────────
# Conversations (DM)
# ─────────────────────────────────────────────────────────────────────────────


def _participants(a: str, b: str) -> list[str]:
    return sorted([a, b])


def get_or_create_conversation(user1_id: str, user2_id: str) -> dict:
    conversations = db.get_collection("conversations")

    participants = _participants(user1_id, user2_id)
    conv = conversations.find_one({"participants": participants})
    if not conv:
        doc = {
            "participants": participants,
            "last_message": None,
            "updated_at": datetime.utcnow(),
            "created_at": datetime.utcnow(),
        }
        res = conversations.insert_one(doc)
        doc["_id"] = res.inserted_id
        conv = doc
    return serialize(conv)


def get_user_conversations(user_id: str, limit: int = 50) -> list[dict]:
    conversations = db.get_collection("conversations")
    users = db.get_collection("users")
    messages = db.get_collection("messages")

    convs = list(
        conversations.find({"participants": {"$in": [user_id]}}).sort("updated_at", -1).limit(int(limit))
    )

    result: list[dict] = []
    for conv in convs:
        participants = conv.get("participants") or []
        other_id = next((p for p in participants if p != user_id), None)
        if not other_id:
            continue

        other_user = users.find_one({"user_id": other_id}, {"password_hash": 0})
        if not other_user:
            continue

        unread = messages.count_documents(
            {
                "conversation_id": str(conv["_id"]),
                "sender_id": {"$ne": user_id},
                "read_by": {"$nin": [user_id]},
            }
        )

        last_msg = None
        if conv.get("last_message"):
            last_msg = messages.find_one({"_id": conv["last_message"]})

        # Include online status and last_seen timestamp
        other_user_data = serialize(other_user)
        other_user_data["is_online"] = other_user.get("is_online", False)
        other_user_data["last_seen"] = serialize(other_user.get("last_seen"))

        result.append(
            {
                **serialize(conv),
                "other_user": other_user_data,
                "last_message": serialize(last_msg) if last_msg else None,
                "unread_count": unread,
            }
        )

    return result


# ─────────────────────────────────────────────────────────────────────────────
# Messages
# ─────────────────────────────────────────────────────────────────────────────


def save_message(
    *,
    conversation_id: Optional[str],
    community_id: Optional[str],
    sender_id: str,
    content: str,
    msg_type: str = "text",
    media_url: Optional[str] = None,
) -> dict:
    users = db.get_collection("users")
    messages = db.get_collection("messages")
    conversations = db.get_collection("conversations")

    sender = users.find_one({"user_id": sender_id}, {"user_id": 1, "name": 1})

    doc = {
        "conversation_id": conversation_id,
        "community_id": community_id,
        "sender_id": sender_id,
        "sender_name": (sender or {}).get("name") or sender_id,
        "content": content or "",
        "msg_type": msg_type,
        "media_url": media_url,
        "timestamp": datetime.utcnow(),
        "read_by": [sender_id],
    }

    res = messages.insert_one(doc)
    doc["_id"] = res.inserted_id

    if conversation_id:
        try:
            conversations.update_one(
                {"_id": ObjectId(conversation_id)},
                {"$set": {"last_message": res.inserted_id, "updated_at": datetime.utcnow()}},
            )
        except Exception:
            # If conversation_id isn't a valid ObjectId, don't crash.
            pass

    return serialize(doc)


def get_messages(
    *,
    conversation_id: Optional[str] = None,
    community_id: Optional[str] = None,
    skip: int = 0,
    limit: int = 30,
) -> list[dict]:
    messages = db.get_collection("messages")

    q: dict[str, Any] = {}
    if conversation_id:
        q["conversation_id"] = conversation_id
    if community_id:
        q["community_id"] = community_id

    msgs = list(
        messages.find(q).sort("timestamp", -1).skip(int(skip)).limit(int(limit))
    )
    msgs.reverse()
    return [serialize(m) for m in msgs]


def mark_messages_read(conversation_id: str, user_id: str) -> None:
    messages = db.get_collection("messages")

    messages.update_many(
        {
            "conversation_id": conversation_id,
            "sender_id": {"$ne": user_id},
            "read_by": {"$nin": [user_id]},
        },
        {"$addToSet": {"read_by": user_id}},
    )


# ─────────────────────────────────────────────────────────────────────────────
# Communities
# ─────────────────────────────────────────────────────────────────────────────


def create_community(
    *,
    name: str,
    description: str,
    creator_id: str,
    banner_url: Optional[str] = None,
) -> dict:
    communities = db.get_collection("communities")
    members = db.get_collection("community_members")

    doc = {
        "name": name,
        "description": description,
        "admins": [creator_id],
        "banner_url": banner_url,
        "members_count": 1,
        "created_at": datetime.utcnow(),
    }
    res = communities.insert_one(doc)
    doc["_id"] = res.inserted_id

    members.insert_one(
        {
            "community_id": str(res.inserted_id),
            "user_id": creator_id,
            "role": "admin",
            "joined_at": datetime.utcnow(),
        }
    )

    return serialize(doc)


def get_user_communities(user_id: str, limit: int = 100) -> list[dict]:
    communities = db.get_collection("communities")
    members = db.get_collection("community_members")
    messages = db.get_collection("messages")

    memberships = list(members.find({"user_id": user_id}).limit(int(limit)))
    community_ids = [ObjectId(m["community_id"]) for m in memberships if m.get("community_id")]

    comms = list(communities.find({"_id": {"$in": community_ids}}))

    result: list[dict] = []
    for c in comms:
        c_id = str(c["_id"])
        membership = next((m for m in memberships if m.get("community_id") == c_id), None)

        unread = messages.count_documents(
            {
                "community_id": c_id,
                "sender_id": {"$ne": user_id},
                "read_by": {"$nin": [user_id]},
            }
        )
        last_msg = messages.find_one({"community_id": c_id}, sort=[("timestamp", -1)])

        result.append(
            {
                **serialize(c),
                "is_member": True,
                "role": (membership or {}).get("role") or "member",
                "is_admin": user_id in (c.get("admins") or []),
                "unread_count": unread,
                "last_message": serialize(last_msg) if last_msg else None,
            }
        )

    return result


def discover_communities(query: str, user_id: str, limit: int = 20) -> list[dict]:
    communities = db.get_collection("communities")
    members = db.get_collection("community_members")
    join_requests = db.get_collection("join_requests")

    joined = list(members.find({"user_id": user_id}, {"community_id": 1}))
    joined_ids = [ObjectId(m["community_id"]) for m in joined if m.get("community_id")]

    q: dict[str, Any] = {"_id": {"$nin": joined_ids}}
    safe_q = (query or "").strip()
    if safe_q:
        q["$or"] = [
            {"name": {"$regex": safe_q, "$options": "i"}},
            {"description": {"$regex": safe_q, "$options": "i"}},
        ]

    comms = list(communities.find(q).limit(int(limit)))

    result: list[dict] = []
    for c in comms:
        c_id = str(c["_id"])
        pending = join_requests.find_one(
            {"community_id": c_id, "user_id": user_id, "status": "pending"},
            {"_id": 1},
        )
        result.append(
            {
                **serialize(c),
                "is_member": False,
                "is_admin": False,
                "has_pending_request": pending is not None,
            }
        )

    return result


# ─────────────────────────────────────────────────────────────────────────────
# Join requests
# ─────────────────────────────────────────────────────────────────────────────


def create_join_request(community_id: str, user_id: str) -> tuple[dict, list[str]]:
    communities = db.get_collection("communities")
    join_requests = db.get_collection("join_requests")
    users = db.get_collection("users")

    existing = join_requests.find_one(
        {"community_id": community_id, "user_id": user_id, "status": "pending"}
    )
    if existing:
        raise ValueError("Join request already pending")

    community = communities.find_one({"_id": ObjectId(community_id)})
    if not community:
        raise ValueError("Community not found")

    user = users.find_one({"user_id": user_id}, {"user_id": 1, "name": 1})

    doc = {
        "community_id": community_id,
        "community_name": community.get("name", ""),
        "user_id": user_id,
        "username": (user or {}).get("name") or user_id,
        "status": "pending",
        "created_at": datetime.utcnow(),
    }

    res = join_requests.insert_one(doc)
    doc["_id"] = res.inserted_id

    return serialize(doc), list(community.get("admins") or [])


def handle_join_request(request_id: str, action: str, acting_admin_id: str) -> dict:
    communities = db.get_collection("communities")
    join_requests = db.get_collection("join_requests")
    members = db.get_collection("community_members")

    req = join_requests.find_one({"_id": ObjectId(request_id)})
    if not req:
        raise ValueError("Request not found")
    if req.get("status") != "pending":
        raise ValueError("Request already handled")

    community = communities.find_one({"_id": ObjectId(req["community_id"])})
    if not community:
        raise ValueError("Community not found")

    if acting_admin_id not in (community.get("admins") or []):
        raise PermissionError("Not an admin of this community")

    if action not in ("accept", "reject"):
        raise ValueError("Invalid action")

    new_status = "accepted" if action == "accept" else "rejected"

    join_requests.update_one(
        {"_id": ObjectId(request_id)},
        {"$set": {"status": new_status, "handled_at": datetime.utcnow()}},
    )

    if action == "accept":
        existing = members.find_one(
            {"community_id": req["community_id"], "user_id": req["user_id"]}
        )
        if not existing:
            members.insert_one(
                {
                    "community_id": req["community_id"],
                    "user_id": req["user_id"],
                    "role": "member",
                    "joined_at": datetime.utcnow(),
                }
            )
            communities.update_one(
                {"_id": ObjectId(req["community_id"])},
                {"$inc": {"members_count": 1}},
            )

    return {
        "request_id": request_id,
        "user_id": req["user_id"],
        "community_id": req["community_id"],
        "community_name": req.get("community_name", ""),
        "status": new_status,
    }


def get_pending_requests(community_id: str, limit: int = 200) -> list[dict]:
    join_requests = db.get_collection("join_requests")

    reqs = list(
        join_requests.find({"community_id": community_id, "status": "pending"})
        .sort("created_at", -1)
        .limit(int(limit))
    )
    return [serialize(r) for r in reqs]
