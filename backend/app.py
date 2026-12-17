"""CropIntel Flask backend.

NOTE: This file keeps all existing routes (auth/OTP/news/etc) intact.
We only wire in Socket.IO + GridFS + the `/api` chat blueprint.
"""

# Prefer eventlet for Flask-SocketIO; fall back safely if not installed.
try:
    import eventlet  # type: ignore

    eventlet.monkey_patch()
except Exception:
    pass

import smtplib
import random
import string
import time
import os
import json
import re
from datetime import datetime, timedelta, timezone
from dotenv import load_dotenv

load_dotenv()

from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart
from flask import Flask, request, jsonify, send_from_directory
from flask_cors import CORS
from pymongo import MongoClient, ASCENDING, DESCENDING
from werkzeug.security import generate_password_hash, check_password_hash
from werkzeug.utils import secure_filename
from bson.objectid import ObjectId
from urllib.parse import urlencode
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError

try:
    from extensions import init_extensions, socketio
except Exception:
    init_extensions = None  # type: ignore[assignment]
    socketio = None  # type: ignore[assignment]

# +++++++++++++++++++++++
# EMAIL CONFIGURATION
# +++++++++++++++++++++++

SMTP_SERVER = "smtp.gmail.com"
SMTP_PORT = 587
SENDER_EMAIL = os.getenv("SENDER_EMAIL")
SENDER_PASSWORD = os.getenv("SENDER_PASSWORD")

# ++++++++++++++++++++++++++
# OTP STORAGE (In-Memory)
# +++++++++++++++++++++++++++
# Format: { "email@domain.com": { "otp": "123456", "timestamp": 17000000.0 } }
otp_storage = {}
OTP_EXPIRY_SECONDS = 300  # 5 minutes


# ++++++++++++++++++++++++++
# FLASK APP INITIALIZATION
# ++++++++++++++++++++++++++
app = Flask(__name__)
CORS(app)

# ++++++++++++++++++++++++++
# UPLOADS CONFIG
# ++++++++++++++++++++++++++
UPLOAD_ROOT = os.path.join(os.path.dirname(__file__), 'uploads')
PROFILE_IMAGE_DIR = os.path.join(UPLOAD_ROOT, 'profile_images')
os.makedirs(PROFILE_IMAGE_DIR, exist_ok=True)

CHAT_IMAGE_DIR = os.path.join(UPLOAD_ROOT, 'chat_images')
os.makedirs(CHAT_IMAGE_DIR, exist_ok=True)

ALLOWED_IMAGE_EXTENSIONS = {"png", "jpg", "jpeg", "webp"}

def _allowed_image(filename: str) -> bool:
    if not filename or '.' not in filename:
        return False
    ext = filename.rsplit('.', 1)[1].lower()
    return ext in ALLOWED_IMAGE_EXTENSIONS

# ++++++++++++++++++++
# DATABASE SETUP
# ++++++++++++++++++++
CONNECTION_STRING = os.getenv("MONGODB_URI")
try:
    client = MongoClient(CONNECTION_STRING)
    db = client.get_database('cropintel_db')

    # Collections
    users_collection = db.get_collection('users')
    chat_sessions_collection = db.get_collection('chat_sessions')
    news_articles_collection = db.get_collection('news_articles')
    news_meta_collection = db.get_collection('news_meta')

    # Create indexes for performance
    users_collection.create_index("user_id", unique=True)
    users_collection.create_index("email", unique=True)
    chat_sessions_collection.create_index([("user_id", 1), ("session_id", 1)], unique=True)

    # News indexes (newsfeed.py also creates these; safe to call here)
    news_articles_collection.create_index("article_id", unique=True)
    news_articles_collection.create_index([("categories", ASCENDING), ("published_ts", DESCENDING)])
    try:
        news_articles_collection.create_index("expires_at", expireAfterSeconds=0, name="ttl_expires")
    except Exception:
        pass
    try:
        news_articles_collection.create_index(
            [("title", "text"), ("description", "text")],
            name="text_search_index",
            weights={"title": 3, "description": 1},
        )
    except Exception:
        pass

    print("Connected to MongoDB Atlas successfully!")
except Exception as e:
    print(f"ERROR: Could not connect to MongoDB. {e}")
    client = None
    news_articles_collection = None
    news_meta_collection = None

# Initialize Socket.IO + GridFS using the existing DB connection.
# This does not change any existing auth/OTP logic.
if init_extensions is not None and 'db' in globals() and db is not None:
    init_extensions(app, db)

# Register chat/community feature under /api without touching existing routes.
try:
    from chat import chat_bp

    app.register_blueprint(chat_bp, url_prefix='/api')
except Exception as _e:
    # If dependencies aren't installed yet (e.g., flask-socketio/gridfs),
    # keep the existing backend usable.
    pass


# ++++++++++++++++++++++
# HELPER FUNCTIONS
# ++++++++++++++++++++++

def find_user_by_identifier(identifier):
    """
    Finds a user by username (user_id) or email.
    Returns: (user_document, user_type) or (None, None)
    """
    # If the identifier looks like an email, search by email first
    if '@' in identifier:
        user = users_collection.find_one({"email": identifier})
    else:
        user = users_collection.find_one({"user_id": identifier})
    if user:
        return user, "user"
    return None, None

def send_email_otp(recipient_email, otp):
    """Sends OTP via email."""
    try:
        subject = "CropIntel Verification Code"
        body = f"""Hello,

Your OTP for CropIntel login is: {otp}

This code expires in 5 minutes.

If you didn't request this code, please ignore this email.

Thank you,
BitVerse Team
"""

        msg = MIMEMultipart()
        msg['From'] = SENDER_EMAIL
        msg['To'] = recipient_email
        msg['Subject'] = subject
        msg.attach(MIMEText(body, 'plain'))

        server = smtplib.SMTP(SMTP_SERVER, SMTP_PORT)
        server.starttls()
        server.login(SENDER_EMAIL, SENDER_PASSWORD)
        text = msg.as_string()
        server.sendmail(SENDER_EMAIL, recipient_email, text)
        server.quit()
        
        print(f"OTP sent to {recipient_email}")
        return True
    except Exception as e:
        print(f"âŒ Email Error: {e}")
        return False
    

def validate_otp(email, user_provided_otp):
    """
    Validates OTP for a given email.
    Returns: (success: bool, error_message: str or None)
    """
    record = otp_storage.get(email)
    
    if not record:
        return False, "OTP not found.Try again."
    
    if time.time() - record['timestamp'] > OTP_EXPIRY_SECONDS:
        return False, "OTP expired.Try again."
    
    if record['otp'] != user_provided_otp:
        return False, "Invalid OTP."
    
    return True, None


# ++++++++++++++++++++++++++++++
# WEATHER (OpenWeather Proxy)
# ++++++++++++++++++++++++++++++

OPENWEATHER_BASE_URL = "https://api.openweathermap.org"
OPENWEATHER_API_KEY = os.getenv("OPENWEATHER_API_KEY")


def _get_openweather_api_key() -> str:
    return (OPENWEATHER_API_KEY or '').strip()


def _http_get_json(url: str, timeout: int = 20):
    req = Request(
        url,
        headers={
            'Accept': 'application/json',
            'User-Agent': 'CropIntel/1.0',
        },
        method='GET',
    )
    try:
        with urlopen(req, timeout=timeout) as resp:
            body = resp.read().decode('utf-8', errors='replace')
            return resp.status, json.loads(body)
    except HTTPError as e:
        try:
            body = e.read().decode('utf-8', errors='replace')
            return e.code, json.loads(body)
        except Exception:
            return e.code, {'error': 'http_error', 'message': str(e)}
    except URLError as e:
        return 0, {'error': 'network_error', 'message': str(e)}
    except Exception as e:
        return 0, {'error': 'unexpected_error', 'message': str(e)}


def _as_num(value):
    return value if isinstance(value, (int, float)) else None


def _build_onecall_like_from_free_endpoints(current_data: dict, forecast_data: dict):
    # Current weather -> One Call-like `current`
    current_main = current_data.get('main') if isinstance(current_data.get('main'), dict) else {}
    current_wind = current_data.get('wind') if isinstance(current_data.get('wind'), dict) else {}
    current_weather = current_data.get('weather') if isinstance(current_data.get('weather'), list) else []

    current = {
        'dt': current_data.get('dt'),
        'temp': current_main.get('temp'),
        'feels_like': current_main.get('feels_like'),
        'humidity': current_main.get('humidity'),
        'wind_speed': current_wind.get('speed'),
        'weather': current_weather,
    }

    # 5-day / 3-hour forecast -> One Call-like `daily`
    tz_offset = 0
    city = forecast_data.get('city') if isinstance(forecast_data.get('city'), dict) else {}
    tz_offset = int(_as_num(city.get('timezone')) or 0)

    items = forecast_data.get('list') if isinstance(forecast_data.get('list'), list) else []
    groups = {}
    for it in items:
        if not isinstance(it, dict):
            continue
        dt = _as_num(it.get('dt'))
        if dt is None:
            continue
        local_dt = datetime.utcfromtimestamp(int(dt) + tz_offset)
        day_key = local_dt.date().isoformat()
        groups.setdefault(day_key, []).append(it)

    daily = []
    for day_key in sorted(groups.keys()):
        grp = groups[day_key]
        if not grp:
            continue

        min_temp = None
        max_temp = None
        max_pop = None
        rep_item = None
        rep_score = None

        for it in grp:
            main = it.get('main') if isinstance(it.get('main'), dict) else {}
            tmin = _as_num(main.get('temp_min'))
            tmax = _as_num(main.get('temp_max'))
            tcur = _as_num(main.get('temp'))
            if tmin is None:
                tmin = tcur
            if tmax is None:
                tmax = tcur
            if tmin is not None:
                min_temp = tmin if min_temp is None else min(min_temp, tmin)
            if tmax is not None:
                max_temp = tmax if max_temp is None else max(max_temp, tmax)

            pop = _as_num(it.get('pop'))
            if pop is not None:
                max_pop = pop if max_pop is None else max(max_pop, pop)

            dt = _as_num(it.get('dt'))
            if dt is None:
                continue
            local_hour = datetime.utcfromtimestamp(int(dt) + tz_offset).hour
            dist_to_noon = abs(local_hour - 12)
            pop_for_sort = pop if pop is not None else -1
            score = (dist_to_noon, -pop_for_sort)
            if rep_score is None or score < rep_score:
                rep_score = score
                rep_item = it

        rep_item = rep_item or grp[0]
        rep_weather = rep_item.get('weather') if isinstance(rep_item.get('weather'), list) else []

        daily.append({
            'dt': rep_item.get('dt'),
            'temp': {'min': min_temp, 'max': max_temp},
            'pop': max_pop,
            'weather': rep_weather,
        })

    return {
        'current': current,
        'daily': daily,
        'alerts': [],
    }


@app.route('/weather/dashboard', methods=['GET'])
def weather_dashboard():
    region = (request.args.get('region') or '').strip()
    country = (request.args.get('country') or 'IN').strip() or 'IN'

    if not region:
        return jsonify({'status': 'error', 'message': 'Region is required.'}), 400

    api_key = _get_openweather_api_key()
    if not api_key:
        return jsonify({
            'status': 'error',
            'message': 'Missing OpenWeather key on backend. Set OPENWEATHER_API_KEY in backend/app.py.',
        }), 500

    # 1) Try Geocoding (best for lat/lon)
    first = None
    lat = None
    lon = None

    geo_url = (
        f"{OPENWEATHER_BASE_URL}/geo/1.0/direct?" +
        urlencode({'q': f'{region},{country}', 'limit': '1', 'appid': api_key})
    )
    geo_status, geo_data = _http_get_json(geo_url)
    if geo_status == 200 and isinstance(geo_data, list) and geo_data:
        first = geo_data[0] if isinstance(geo_data[0], dict) else None
        if first:
            lat = first.get('lat')
            lon = first.get('lon')

    # Fallback: query current weather by name to obtain coordinates
    current_data = None
    if lat is None or lon is None:
        by_q_url = (
            f"{OPENWEATHER_BASE_URL}/data/2.5/weather?" +
            urlencode({'q': f'{region},{country}', 'units': 'metric', 'appid': api_key})
        )
        by_q_status, by_q_data = _http_get_json(by_q_url)
        if by_q_status != 200 or not isinstance(by_q_data, dict):
            # Prefer geocoding error details if present
            if geo_status != 200:
                return jsonify({
                    'status': 'error',
                    'message': f'OpenWeather geocoding failed (HTTP {geo_status}).',
                    'details': geo_data,
                }), 502
            return jsonify({
                'status': 'error',
                'message': f'Could not find a location for "{region}". Use a nearby city/district name.',
                'details': by_q_data,
            }), 404

        coord = by_q_data.get('coord') if isinstance(by_q_data.get('coord'), dict) else {}
        lat = coord.get('lat')
        lon = coord.get('lon')
        current_data = by_q_data

    if lat is None or lon is None:
        return jsonify({'status': 'error', 'message': 'Geocoding response missing coordinates.'}), 502

    # 2) Current weather (if not already fetched)
    if current_data is None:
        current_url = (
            f"{OPENWEATHER_BASE_URL}/data/2.5/weather?" +
            urlencode({'lat': str(lat), 'lon': str(lon), 'units': 'metric', 'appid': api_key})
        )
        current_status, current_data = _http_get_json(current_url)
        if current_status != 200:
            return jsonify({
                'status': 'error',
                'message': f'OpenWeather current weather failed (HTTP {current_status}).',
                'details': current_data,
            }), 502
        if not isinstance(current_data, dict):
            return jsonify({'status': 'error', 'message': 'Unexpected current weather response format.'}), 502

    # 3) 5-day / 3-hour forecast (free)
    forecast_url = (
        f"{OPENWEATHER_BASE_URL}/data/2.5/forecast?" +
        urlencode({'lat': str(lat), 'lon': str(lon), 'units': 'metric', 'appid': api_key})
    )
    forecast_status, forecast_data = _http_get_json(forecast_url)
    if forecast_status != 200:
        return jsonify({
            'status': 'error',
            'message': f'OpenWeather forecast failed (HTTP {forecast_status}).',
            'details': forecast_data,
        }), 502
    if not isinstance(forecast_data, dict):
        return jsonify({'status': 'error', 'message': 'Unexpected forecast response format.'}), 502

    data = _build_onecall_like_from_free_endpoints(current_data, forecast_data)

    # Best-effort location fields
    loc_name = None
    loc_state = ''
    loc_country = country
    if first and isinstance(first, dict):
        loc_name = str(first.get('name') or region)
        loc_state = str(first.get('state') or '')
        loc_country = str(first.get('country') or country)
    else:
        loc_name = str(current_data.get('name') or region)
        sys = current_data.get('sys') if isinstance(current_data.get('sys'), dict) else {}
        loc_country = str(sys.get('country') or country)

    return jsonify({
        'status': 'success',
        'location': {
            'name': loc_name,
            'state': loc_state,
            'country': loc_country,
            'lat': lat,
            'lon': lon,
        },
        'data': data,
    }), 200

# ++++++++++++++++++++++++++++
# AUTHENTICATION ENDPOINTS
# ++++++++++++++++++++++++++++

@app.route('/send-otp', methods=['POST'])
def send_otp():
    """Sends OTP to email for verification."""
    data = request.json
    email = data.get('email')

    if not email:
        return jsonify({"status": "error", "message": "Email is required"}), 400

    # Check if email already exists in either collection
    if users_collection.find_one({"email": email}):
        return jsonify({"status": "error", "message": "Email already registered"}), 409

    # Generate 6-digit OTP
    otp = ''.join(random.choices(string.digits, k=6))
    
    # Store OTP with timestamp
    otp_storage[email] = {
        "otp": otp,
        "timestamp": time.time()
    }

    print(f"Generated OTP for {email}: {otp}")  # Remove in production

    if send_email_otp(email, otp):
        return jsonify({"status": "success", "message": "OTP sent to email"}), 200
    else:
        return jsonify({"status": "error", "message": "Failed to send email"}), 500
    

@app.route('/register', methods=['POST'])
def register_user():
    """Registers a new user."""
    data = request.json
    
    # Extract fields
    name = data.get('name')
    user_id = data.get('user_id')
    email = data.get('email')
    password = data.get('password')
    user_provided_otp = data.get('otp')

    # 1. Validate required fields
    required_fields = [name, user_id, email, password, user_provided_otp]
    if not all(required_fields):
        return jsonify({"status": "error", "message": "Missing required fields"}), 400


    # 2. Validate OTP
    otp_valid, otp_error = validate_otp(email, user_provided_otp)
    if not otp_valid:
        return jsonify({"status": "error", "message": otp_error}), 400

    # 3. Check for existing users
    if users_collection.find_one({"user_id": user_id}):
        return jsonify({"status": "error", "message": "User ID already exists"}), 409
    
    
    if users_collection.find_one({"email": email}):
        return jsonify({"status": "error", "message": "Email already exists"}), 409

    # 4. Hash password
    hashed_password = generate_password_hash(password)

    try:
        new_user = {
                "name": name,
                "user_id": user_id,
                "email": email,
                "password_hash": hashed_password,
                "created_at": datetime.now(timezone.utc)
            }
        users_collection.insert_one(new_user)
        print(f"âœ… Registered new user: {user_id}")

        # Cleanup OTP after successful registration
        del otp_storage[email]
        
        return jsonify({
            "status": "success",
            "message": f"User registered successfully!"
        }), 201
    
    except Exception as e:
        print(f"âŒ Registration Error: {e}")
        return jsonify({"status": "error", "message": "Registration failed"}), 500


@app.route('/personalization', methods=['POST'])
def save_personalization():
    """Saves personalization details for a user (identified by email or user_id)."""
    data = request.json or {}

    email = data.get('email')
    user_id = data.get('user_id')

    gender = data.get('gender')
    age_raw = data.get('age')
    crop_type = data.get('crop_type')
    region = data.get('region')
    soil_type = data.get('soil_type')

    if not email and not user_id:
        return jsonify({"status": "error", "message": "Email or user_id is required"}), 400

    if not gender:
        return jsonify({"status": "error", "message": "Gender is required"}), 400

    if age_raw is None or age_raw == "":
        return jsonify({"status": "error", "message": "Age is required"}), 400

    try:
        age_value = int(age_raw)
        if age_value <= 0 or age_value > 120:
            return jsonify({"status": "error", "message": "Invalid age"}), 400
    except Exception:
        return jsonify({"status": "error", "message": "Invalid age"}), 400

    query = {"email": email} if email else {"user_id": user_id}
    user = users_collection.find_one(query)
    if not user:
        return jsonify({"status": "error", "message": "User not found"}), 404

    personalization = {
        "age": age_value,
        "gender": gender,
        "crop_type": crop_type,
        "region": region,
        "soil_type": soil_type,
        "updated_at": datetime.now(timezone.utc),
    }

    users_collection.update_one(
        query,
        {"$set": {"personalization": personalization, "updated_at": datetime.now(timezone.utc)}},
    )

    return jsonify({
        "status": "success",
        "message": "Personalization saved",
    }), 200


@app.route('/personalization', methods=['GET'])
def get_personalization():
    """Fetch personalization details for a user (identified by email or user_id)."""
    email = request.args.get('email')
    user_id = request.args.get('user_id')

    if not email and not user_id:
        return jsonify({"status": "error", "message": "Email or user_id is required"}), 400

    query = {"email": email} if email else {"user_id": user_id}
    user = users_collection.find_one(query)
    if not user:
        return jsonify({"status": "error", "message": "User not found"}), 404

    personalization = user.get('personalization')
    if not personalization:
        return jsonify({"status": "error", "message": "Personalization not found"}), 404

    # Ensure JSON serializable response
    safe = {
        "age": personalization.get("age"),
        "gender": personalization.get("gender"),
        "crop_type": personalization.get("crop_type"),
        "region": personalization.get("region"),
        "soil_type": personalization.get("soil_type"),
    }

    return jsonify({
        "status": "success",
        "message": "Personalization fetched",
        "data": safe,
    }), 200


@app.route('/profile/update', methods=['POST'])
def update_profile():
    """Update basic profile fields (currently: name) for a user."""
    data = request.json or {}
    email = data.get('email')
    user_id = data.get('user_id')
    name = data.get('name')

    if not email and not user_id:
        return jsonify({"status": "error", "message": "Email or user_id is required"}), 400
    if not name or not str(name).strip():
        return jsonify({"status": "error", "message": "Name is required"}), 400

    query = {"email": email} if email else {"user_id": user_id}
    user = users_collection.find_one(query)
    if not user:
        return jsonify({"status": "error", "message": "User not found"}), 404

    users_collection.update_one(
        query,
        {"$set": {"name": str(name).strip(), "updated_at": datetime.now(timezone.utc)}},
    )

    return jsonify({
        "status": "success",
        "message": "Profile updated",
        "data": {"name": str(name).strip()},
    }), 200


@app.route('/profile/upload-image', methods=['POST'])
def upload_profile_image():
    """Upload and store a user's profile image."""
    email = request.form.get('email')
    user_id = request.form.get('user_id')

    if not email and not user_id:
        return jsonify({"status": "error", "message": "Email or user_id is required"}), 400

    file = request.files.get('image')
    if not file:
        return jsonify({"status": "error", "message": "Image file is required"}), 400

    filename = secure_filename(file.filename or '')
    if not _allowed_image(filename):
        return jsonify({"status": "error", "message": "Unsupported image type"}), 400

    query = {"email": email} if email else {"user_id": user_id}
    user = users_collection.find_one(query)
    if not user:
        return jsonify({"status": "error", "message": "User not found"}), 404

    ext = filename.rsplit('.', 1)[1].lower()
    safe_user_id = (user.get('user_id') or 'user').replace(' ', '_')
    ts = int(time.time())
    stored_name = f"{safe_user_id}_{ts}.{ext}"
    stored_path = os.path.join(PROFILE_IMAGE_DIR, stored_name)

    try:
        file.save(stored_path)
    except Exception as e:
        print(f"âŒ Upload Error: {e}")
        return jsonify({"status": "error", "message": "Failed to save image"}), 500

    image_url = f"/uploads/profile_images/{stored_name}"

    users_collection.update_one(
        query,
        {"$set": {
            "profile_image": {
                "filename": stored_name,
                "url": image_url,
                "updated_at": datetime.now(timezone.utc),
            },
            "updated_at": datetime.now(timezone.utc)
        }},
    )

    return jsonify({
        "status": "success",
        "message": "Profile image uploaded",
        "data": {"url": image_url, "filename": stored_name},
    }), 200


@app.route('/uploads/profile_images/<path:filename>', methods=['GET'])
def serve_profile_image(filename):
    return send_from_directory(PROFILE_IMAGE_DIR, filename)


@app.route('/chat/upload-image', methods=['POST'])
def upload_chat_image():
    """Upload an image used inside a chat session and return a stable URL."""
    user_id = (request.form.get('user_id') or '').strip()
    if not user_id:
        return jsonify({"status": "error", "message": "user_id is required"}), 400

    file = request.files.get('image')
    if not file:
        return jsonify({"status": "error", "message": "Image file is required"}), 400

    filename = secure_filename(file.filename or '')
    if not _allowed_image(filename):
        return jsonify({"status": "error", "message": "Unsupported image type"}), 400

    ext = filename.rsplit('.', 1)[1].lower()
    safe_user_id = user_id.replace(' ', '_')
    ts = int(time.time())
    suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    stored_name = f"{safe_user_id}_{ts}_{suffix}.{ext}"
    stored_path = os.path.join(CHAT_IMAGE_DIR, stored_name)

    try:
        file.save(stored_path)
    except Exception as e:
        print(f"âŒ Chat Image Upload Error: {e}")
        return jsonify({"status": "error", "message": "Failed to save image"}), 500

    image_url = f"/uploads/chat_images/{stored_name}"
    return jsonify({
        "status": "success",
        "message": "Chat image uploaded",
        "data": {"url": image_url, "filename": stored_name},
    }), 200


@app.route('/uploads/chat_images/<path:filename>', methods=['GET'])
def serve_chat_image(filename):
    return send_from_directory(CHAT_IMAGE_DIR, filename)


@app.route('/login', methods=['POST'])
def login_user():
    """Login endpoint â€“ accepts username or email."""
    data = request.json
    identifier = data.get('identifier')  # can be username or email
    password = data.get('password')

    if not identifier or not password:
        return jsonify({"status": "error", "message": "Missing credentials"}), 400

    # Find user by username or email
    user, user_type = find_user_by_identifier(identifier)

    if not user:
        return jsonify({"status": "error", "message": "Invalid credentials"}), 401

    # Verify password
    if not check_password_hash(user['password_hash'], password):
        return jsonify({"status": "error", "message": "Invalid credentials"}), 401

    # Successful login
    return jsonify({
        "status": "success",
        "user": {
            "name": user['name'],
            "user_id": user.get('user_id'),
            "email": user['email']
        }
    }), 200


# ++++++++++++++++++++++++++++++++++
# PASSWORD RESET ENDPOINTS
# ++++++++++++++++++++++++++++++++++

@app.route('/reset-password/send-otp', methods=['POST'])
def reset_send_otp():
    """Sends OTP to email for password reset (email must be registered)."""
    data = request.json
    email = data.get('email')

    if not email:
        return jsonify({"status": "error", "message": "Email is required"}), 400

    # Email must exist
    if not users_collection.find_one({"email": email}):
        return jsonify({"status": "error", "message": "No account found with this email"}), 404

    otp = ''.join(random.choices(string.digits, k=6))
    otp_storage[email] = {"otp": otp, "timestamp": time.time()}
    print(f"Generated reset OTP for {email}: {otp}")

    if send_email_otp(email, otp):
        return jsonify({"status": "success", "message": "OTP sent to email"}), 200
    else:
        return jsonify({"status": "error", "message": "Failed to send email"}), 500


@app.route('/reset-password/verify-otp', methods=['POST'])
def reset_verify_otp():
    """Verifies OTP for password reset without changing the password."""
    data = request.json
    email = data.get('email')
    user_provided_otp = data.get('otp')

    if not email or not user_provided_otp:
        return jsonify({"status": "error", "message": "Email and OTP are required"}), 400

    otp_valid, otp_error = validate_otp(email, user_provided_otp)
    if not otp_valid:
        return jsonify({"status": "error", "message": otp_error}), 400

    return jsonify({"status": "success", "message": "OTP verified"}), 200


@app.route('/reset-password/reset', methods=['POST'])
def reset_password():
    """Resets password after OTP has been verified."""
    data = request.json
    email = data.get('email')
    new_password = data.get('new_password')

    if not email or not new_password:
        return jsonify({"status": "error", "message": "Email and new password are required"}), 400

    user = users_collection.find_one({"email": email})
    if not user:
        return jsonify({"status": "error", "message": "User not found"}), 404

    hashed = generate_password_hash(new_password)
    users_collection.update_one({"email": email}, {"$set": {"password_hash": hashed}})

    # Clear OTP after successful reset
    otp_storage.pop(email, None)

    print(f"âœ… Password reset for: {email}")
    return jsonify({"status": "success", "message": "Password updated successfully"}), 200


# ++++++++++++++++++++++++++++++
# CHAT HISTORY ENDPOINTS
# ++++++++++++++++++++++++++++++

@app.route('/chat/sessions/save', methods=['POST'])
def save_chat_session():
    """Upserts a single chat session (creates or fully replaces)."""
    data = request.json or {}
    user_id = data.get('user_id')
    session = data.get('session')

    if not user_id:
        return jsonify({"status": "error", "message": "user_id is required"}), 400
    if not session or not session.get('session_id'):
        return jsonify({"status": "error", "message": "session with session_id is required"}), 400

    chat_sessions_collection.update_one(
        {"user_id": user_id, "session_id": session['session_id']},
        {"$set": {
            "user_id": user_id,
            "session_id": session['session_id'],
            "title": session.get('title', 'Chat'),
            "messages": session.get('messages', []),
            "updated_at": datetime.now(timezone.utc),
        }, "$setOnInsert": {
            "created_at": datetime.now(timezone.utc),
        }},
        upsert=True,
    )

    return jsonify({"status": "success", "message": "Session saved"}), 200


@app.route('/chat/sessions', methods=['GET'])
def get_chat_sessions():
    """Returns all chat sessions for a user, ordered newest first."""
    user_id = request.args.get('user_id')
    if not user_id:
        return jsonify({"status": "error", "message": "user_id is required"}), 400

    sessions = list(
        chat_sessions_collection
        .find({"user_id": user_id}, {"_id": 0})
        .sort("updated_at", -1)
    )

    # Convert datetime objects to ISO strings for JSON
    for s in sessions:
        for key in ('created_at', 'updated_at'):
            if key in s and hasattr(s[key], 'isoformat'):
                s[key] = s[key].isoformat()

    return jsonify({"status": "success", "sessions": sessions}), 200


@app.route('/chat/sessions/<session_id>', methods=['DELETE'])
def delete_chat_session(session_id):
    """Deletes a single chat session."""
    user_id = request.args.get('user_id')
    if not user_id:
        return jsonify({"status": "error", "message": "user_id is required"}), 400

    result = chat_sessions_collection.delete_one(
        {"user_id": user_id, "session_id": session_id}
    )
    if result.deleted_count == 0:
        return jsonify({"status": "error", "message": "Session not found"}), 404

    return jsonify({"status": "success", "message": "Session deleted"}), 200


# ++++++++++++++++++++++++++++++
# NEWS (MongoDB read APIs)
# ++++++++++++++++++++++++++++++

NEWS_DEFAULT_PER_PAGE = 10
NEWS_MAX_PER_PAGE = 30


NEWS_CATEGORIES: dict[str, dict] = {
    "disease_alert": {
        "label": "Disease Alerts",
        "color": "#E57373",
    },
    "weather": {
        "label": "Weather",
        "color": "#FFB74D",
    },
    "market": {
        "label": "Market",
        "color": "#81C784",
    },
    "fertilizer": {
        "label": "Fertilizer",
        "color": "#64B5F6",
    },
    "seasonal_tips": {
        "label": "Seasonal Tips",
        "color": "#AED581",
    },
    "pest_control": {
        "label": "Pest Control",
        "color": "#FF8A65",
    },
    "technology": {
        "label": "Technology",
        "color": "#9575CD",
    },
    "soil_health": {
        "label": "Soil Health",
        "color": "#A1887F",
    },
}


def _news_profile_categories(personalization: dict | None) -> list[str]:
    if not personalization:
        return [
            "seasonal_tips",
            "weather",
            "market",
            "pest_control",
            "fertilizer",
            "soil_health",
            "disease_alert",
            "technology",
        ]

    crop_type = (personalization.get("crop_type") or "").strip()
    region = (personalization.get("region") or "").strip()
    soil_type = (personalization.get("soil_type") or "").strip()

    cats: list[str] = ["seasonal_tips", "weather", "market"]

    if crop_type:
        cats += ["disease_alert", "pest_control", "fertilizer"]
    else:
        cats += ["pest_control", "fertilizer", "disease_alert"]

    if soil_type:
        cats.append("soil_health")

    if region:
        cats.insert(0, "weather")
        cats.insert(1, "market")

    cats.append("technology")

    seen: set[str] = set()
    result: list[str] = []
    for c in cats:
        if c not in seen and c in NEWS_CATEGORIES:
            seen.add(c)
            result.append(c)
    return result


def _news_profile_terms(personalization: dict | None) -> list[tuple[str, int]]:
    if not personalization:
        return []

    crop_type = str(personalization.get("crop_type") or "").strip()
    region = str(personalization.get("region") or "").strip()
    soil_type = str(personalization.get("soil_type") or "").strip()

    terms: list[tuple[str, int]] = []

    if crop_type:
        for part in re.split(r"[/,]", crop_type):
            t = part.strip()
            if len(t) >= 3:
                terms.append((t, 4))

    if region and len(region) >= 3:
        terms.append((region, 3))

    if soil_type and len(soil_type) >= 5:
        t = soil_type.replace("Soil", "").strip()
        if len(t) >= 4:
            terms.append((t, 2))

    merged: dict[str, int] = {}
    for t, w in terms:
        key = t.casefold()
        merged[key] = max(merged.get(key, 0), w)
    return [(k, v) for k, v in merged.items()]


def _news_get_personalization_by_user_id(user_id: str) -> dict | None:
    if not user_id:
        return None
    try:
        user = users_collection.find_one({"user_id": user_id}, {"personalization": 1})
        if user and isinstance(user.get("personalization"), dict):
            return user.get("personalization")
    except Exception:
        return None
    return None


@app.route('/news/feed', methods=['GET'])
def news_feed_from_mongo():
    """Reads news from MongoDB (written by newsfeed.py), so the Flutter app can use app.py only."""
    user_id = request.args.get('user_id', '').strip()
    category = request.args.get('category', 'all').strip()

    try:
        page = max(1, int(request.args.get('page', 1)))
        per_page = min(int(request.args.get('per_page', NEWS_DEFAULT_PER_PAGE)), NEWS_MAX_PER_PAGE)
    except ValueError:
        page, per_page = 1, NEWS_DEFAULT_PER_PAGE

    if news_articles_collection is None:
        return jsonify({"status": "error", "message": "DB not connected"}), 503

    personalization = _news_get_personalization_by_user_id(user_id) if user_id else None
    is_personalized = bool(personalization)
    relevant_cats = _news_profile_categories(personalization) if personalization else list(NEWS_CATEGORIES.keys())

    profile_summary = None
    if personalization:
        parts = []
        for k in ("crop_type", "region", "soil_type"):
            v = personalization.get(k)
            if v:
                parts.append(str(v))
        profile_summary = " · ".join(parts) or None

    skip = (page - 1) * per_page

    projection = {"_id": 0, "published_ts": 0, "fetched_at": 0, "expires_at": 0, "content": 0}

    # Single-category filter
    if category != 'all':
        if category not in NEWS_CATEGORIES:
            return jsonify({"status": "error", "message": f"Unknown category: {category}"}), 400

        mongo_filter = {"categories": category}
        total = news_articles_collection.count_documents(mongo_filter)
        docs = list(
            news_articles_collection.find(mongo_filter, projection)
            .sort("published_ts", DESCENDING)
            .skip(skip)
            .limit(per_page)
        )
    else:
        mongo_filter = {"categories": {"$in": relevant_cats}}
        total = news_articles_collection.count_documents(mongo_filter)

        if is_personalized and len(relevant_cats) > 1:
            n = len(relevant_cats)
            score_expr = {
                "$sum": [
                    {"$cond": [{"$in": [cat, "$categories"]}, n - i, 0]}
                    for i, cat in enumerate(relevant_cats)
                ]
            }

            pref_terms = _news_profile_terms(personalization)
            pref_score_expr = 0
            if pref_terms:
                pref_score_expr = {
                    "$sum": [
                        {
                            "$cond": [
                                {
                                    "$regexMatch": {
                                        "input": {
                                            "$toLower": {
                                                "$concat": [
                                                    {"$ifNull": ["$title", ""]},
                                                    " ",
                                                    {"$ifNull": ["$description", ""]},
                                                ]
                                            }
                                        },
                                        "regex": re.escape(term.casefold()),
                                    }
                                },
                                weight,
                                0,
                            ]
                        }
                        for term, weight in pref_terms
                    ]
                }

            total_score_expr = (
                {"$add": ["$__cat_score", "$__pref_score"]} if pref_terms else "$__cat_score"
            )

            pipeline = [
                {"$match": mongo_filter},
                {"$addFields": {"__cat_score": score_expr}},
                (
                    {"$addFields": {"__pref_score": pref_score_expr}}
                    if pref_terms
                    else {"$addFields": {"__pref_score": 0}}
                ),
                {"$addFields": {"_relevance": total_score_expr}},
                {"$sort": {"_relevance": -1, "published_ts": -1}},
                {"$skip": skip},
                {"$limit": per_page},
                {
                    "$project": {
                        "_id": 0,
                        "published_ts": 0,
                        "fetched_at": 0,
                        "expires_at": 0,
                        "content": 0,
                        "_relevance": 0,
                        "__cat_score": 0,
                        "__pref_score": 0,
                    }
                },
            ]
            docs = list(news_articles_collection.aggregate(pipeline))
        else:
            docs = list(
                news_articles_collection.find(mongo_filter, projection)
                .sort("published_ts", DESCENDING)
                .skip(skip)
                .limit(per_page)
            )

    last_refresh = None
    if news_meta_collection is not None:
        query_cats = relevant_cats if category == "all" else [category]
        try:
            meta = news_meta_collection.find_one(
                {"category": {"$in": query_cats}},
                sort=[("last_refresh", DESCENDING)],
            )
            if meta and meta.get("last_refresh") and hasattr(meta["last_refresh"], "isoformat"):
                last_refresh = meta["last_refresh"].isoformat()
        except Exception:
            last_refresh = None

    return jsonify({
        "status": "success",
        "personalized": is_personalized,
        "profile_summary": profile_summary,
        "category": category,
        "categories_used": relevant_cats if category == "all" else [category],
        "page": page,
        "per_page": per_page,
        "total": total,
        "has_more": (page * per_page) < total,
        "last_refresh": last_refresh,
        "count": len(docs),
        "articles": docs,
    }), 200


@app.route('/news/search', methods=['GET'])
def news_search_from_mongo():
    keyword = request.args.get('q', '').strip()
    if not keyword:
        return jsonify({"status": "error", "message": "q parameter is required"}), 400

    try:
        page = max(1, int(request.args.get('page', 1)))
        per_page = min(int(request.args.get('per_page', NEWS_DEFAULT_PER_PAGE)), NEWS_MAX_PER_PAGE)
    except ValueError:
        page, per_page = 1, NEWS_DEFAULT_PER_PAGE

    if news_articles_collection is None:
        return jsonify({"status": "error", "message": "DB not connected"}), 503

    skip = (page - 1) * per_page

    # Prefer MongoDB text search if index exists; else fallback to regex.
    use_regex_fallback = False
    text_filter = {"$text": {"$search": keyword}}
    try:
        total = news_articles_collection.count_documents(text_filter)
    except Exception:
        use_regex_fallback = True
        total = 0

    docs = []
    if not use_regex_fallback:
        docs = list(
            news_articles_collection.find(
                text_filter,
                {
                    "_id": 0,
                    "published_ts": 0,
                    "fetched_at": 0,
                    "expires_at": 0,
                    "content": 0,
                    "score": {"$meta": "textScore"},
                },
            )
            .sort([("score", {"$meta": "textScore"}), ("published_ts", DESCENDING)])
            .skip(skip)
            .limit(per_page)
        )
        for d in docs:
            d.pop("score", None)
    else:
        rx = re.escape(keyword)
        regex_filter = {
            "$or": [
                {"title": {"$regex": rx, "$options": "i"}},
                {"description": {"$regex": rx, "$options": "i"}},
            ]
        }
        total = news_articles_collection.count_documents(regex_filter)
        docs = list(
            news_articles_collection.find(
                regex_filter,
                {"_id": 0, "published_ts": 0, "fetched_at": 0, "expires_at": 0, "content": 0},
            )
            .sort("published_ts", DESCENDING)
            .skip(skip)
            .limit(per_page)
        )

    return jsonify({
        "status": "success",
        "query": keyword,
        "page": page,
        "per_page": per_page,
        "total": total,
        "has_more": (page * per_page) < total,
        "count": len(docs),
        "articles": docs,
    }), 200


@app.route('/news/article/<article_id>', methods=['GET'])
def news_article_by_id(article_id: str):
    """Returns a single news article from MongoDB by article_id.

    Note: This API does not scrape external sites. It returns only what is stored
    in MongoDB (written by newsfeed.py), including any provider-supplied `content`.
    """
    article_id = (article_id or '').strip()
    if not article_id:
        return jsonify({"status": "error", "message": "article_id is required"}), 400

    if news_articles_collection is None:
        return jsonify({"status": "error", "message": "DB not connected"}), 503

    doc = news_articles_collection.find_one(
        {"article_id": article_id},
        {"_id": 0, "published_ts": 0, "fetched_at": 0, "expires_at": 0},
    )
    if not doc:
        return jsonify({"status": "error", "message": "Article not found"}), 404

    # Ensure JSON-safe output even if older docs contain datetime fields.
    for k in ("content_fetched_at",):
        if k in doc and hasattr(doc[k], 'isoformat'):
            doc[k] = doc[k].isoformat()

    return jsonify({"status": "success", "article": doc}), 200


@app.route('/news/categories', methods=['GET'])
def news_categories_from_mongo():
    result = []
    for key, cfg in NEWS_CATEGORIES.items():
        count = 0
        if news_articles_collection is not None:
            try:
                count = news_articles_collection.count_documents({"categories": key})
            except Exception:
                count = 0
        result.append({
            "key": key,
            "label": cfg["label"],
            "color": cfg["color"],
            "count": count,
        })
    return jsonify({"status": "success", "categories": result}), 200


@app.route('/news/health', methods=['GET'])
def news_health_main_backend():
    db_ok = news_articles_collection is not None
    count = news_articles_collection.count_documents({}) if db_ok else 0
    cat_counts = {}
    if db_ok:
        for key in NEWS_CATEGORIES:
            cat_counts[key] = news_articles_collection.count_documents({"categories": key})
    return jsonify({
        "status": "ok",
        "service": "cropintel-backend",
        "port": 5000,
        "news_db": "connected" if db_ok else "disconnected",
        "total_articles": count,
        "by_category": cat_counts,
    }), 200


# +++++++++++++++
# MAIN
# +++++++++++++++

if __name__ == '__main__':
    print("CropIntel Backend")
    print("Server running on http://0.0.0.0:5000")
    if socketio is not None:
        # On Windows, the debug reloader can spawn a second process/thread that
        # attempts to bind to the same port, causing WinError 10048.
        socketio.run(
            app,
            host='0.0.0.0',
            port=5000,
            debug=True,
            use_reloader=False,
            allow_unsafe_werkzeug=True,
        )
    else:
        app.run(host='0.0.0.0', port=5000, debug=True)
