from flask import Blueprint

chat_bp = Blueprint("chat", __name__)

# Import side-effects: register routes and socket events.
from chat import routes  # noqa: F401
from chat import socket_events  # noqa: F401
