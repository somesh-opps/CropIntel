"""Shared Flask extensions.

This module is designed to be imported by feature modules (e.g. chat) without
creating import cycles with `app.py`.

It intentionally does NOT create a new MongoClient. Instead, `backend/app.py`
passes its already-initialized `db` into `init_extensions()`.
"""

from __future__ import annotations

from typing import Optional

import gridfs
from flask_cors import CORS
from flask_socketio import SocketIO

# Socket.IO: prefer eventlet, but fall back gracefully if not installed.
try:
    import eventlet  # noqa: F401

    _async_mode = "eventlet"
except Exception:
    _async_mode = "threading"


socketio = SocketIO(
    async_mode=_async_mode,
    cors_allowed_origins="*",
    logger=False,
    engineio_logger=False,
)

# Will be set by init_extensions()
db = None  # type: ignore[assignment]
fs: Optional[gridfs.GridFS] = None


def init_extensions(app, mongo_db):
    """Initialize CORS, Socket.IO and GridFS using an existing MongoDB db."""
    global db, fs

    db = mongo_db
    fs = gridfs.GridFS(mongo_db)

    # CORS for REST routes. Keep permissive for hackathon/dev.
    # Note: app.py already calls CORS(app); calling again is harmless.
    CORS(app, supports_credentials=True)

    # Bind socketio to this Flask app.
    socketio.init_app(app)
