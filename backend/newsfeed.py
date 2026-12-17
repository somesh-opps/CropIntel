"""
newsfeed.py – Cropintel Government Schemes News Service
======================================================
Run independently:  python newsfeed.py   (default port 5001)

Architecture:
  • All articles are fetched from GNews API and stored in MongoDB.
  • APScheduler triggers a full refresh once per day (06:00 IST = 00:30 UTC).
  • The Flutter app reads ONLY from MongoDB — no live GNews calls on user request.
  • Articles are auto-expired after 7 days via a MongoDB TTL index.

Endpoints:
  GET  /news/feed?user_id=<id>&page=1&per_page=10&category=<cat>
  GET  /news/search?q=<keyword>&page=1&per_page=10   — keyword search across all stored articles
  GET  /news/categories
  POST /news/refresh          — manual refresh trigger
  GET  /news/health

Set your GNews key:
  export NEWS_API_KEY=your_key_here
  OR edit NEWS_API_KEY below.

Install extra dependencies (one-time):
  pip install apscheduler
"""

import io
import sys
import os

# Fix Unicode encoding on Windows
if sys.stdout.encoding != 'utf-8':
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
import hashlib
import re
import threading
import time
import requests
from datetime import datetime, timedelta, timezone
from flask import Flask, request, jsonify
from flask_cors import CORS
from pymongo import MongoClient, ASCENDING, DESCENDING
from apscheduler.schedulers.background import BackgroundScheduler
from dotenv import load_dotenv

load_dotenv()

# ─────────────────────────────────────────────────────────────────────────────
# CONFIG
# ─────────────────────────────────────────────────────────────────────────────

NEWS_API_KEY  = os.getenv("NEWS_API_KEY")
SERPAPI_KEY   = os.getenv("SERPAPI_KEY")
NEWS_BASE_URL = "https://gnews.io/api/v4/search"
SERPAPI_URL   = "https://serpapi.com/search"

# Main CropIntel backend (auth/personalization) for profile-based news
MAIN_BACKEND_BASE = os.getenv("MAIN_BACKEND_BASE", "http://127.0.0.1:5000")

DB_CONNECTION = os.getenv("NEWS_MONGODB_URI")
DB_NAME       = "cropintel_db"

ARTICLES_TTL_DAYS = 7       # articles older than this are auto-deleted from DB
DEFAULT_PER_PAGE  = 10
MAX_PER_PAGE      = 30

GNEWS_DAILY_QUOTA    = 10   # GNews free-plan hard limit (requests/day)
GNEWS_REQUEST_DELAY  = 1.2  # seconds between consecutive GNews calls

# ─────────────────────────────────────────────────────────────────────────────
# CATEGORY DEFINITIONS
# Each category has:
#   label  – display name for the app
#   color  – hex colour for the UI badge (returned to Flutter)
#   query  – GNews search query string
#   max    – max articles to fetch per refresh (GNews free plan cap = 10 per req)
# ─────────────────────────────────────────────────────────────────────────────

CATEGORIES: dict[str, dict] = {
    # These keys match the Flutter app's category UI.
    "disease_alert": {
        "label": "Disease Alerts",
        "color": "#E57373",
        "query": "India crop disease alert pest outbreak advisory farmers",
        "fallback": "India plant disease pest outbreak advisory agriculture",
        "max": 10,
    },
    "weather": {
        "label": "Weather",
        "color": "#FFB74D",
        "query": "IMD weather forecast India rainfall alert thunderstorm farmers",
        "fallback": "India monsoon rainfall forecast weather alert agriculture",
        "max": 10,
    },
    "market": {
        "label": "Market",
        "color": "#81C784",
        "query": "India mandi prices MSP procurement crop price farmers",
        "fallback": "India agriculture commodity prices mandi rates farmers",
        "max": 10,
    },
    "fertilizer": {
        "label": "Fertilizer",
        "color": "#64B5F6",
        "query": "India fertilizer subsidy urea DAP potash price availability",
        "fallback": "India fertilizer shortage urea DAP subsidy farmers",
        "max": 10,
    },
    "seasonal_tips": {
        "label": "Seasonal Tips",
        "color": "#AED581",
        "query": "India crop advisory sowing irrigation seasonal farming tips",
        "fallback": "India agriculture advisory sowing irrigation tips farmers",
        "max": 10,
    },
    "pest_control": {
        "label": "Pest Control",
        "color": "#FF8A65",
        "query": "India pest control advisory insect management farmers",
        "fallback": "India crop pest management advisory pesticide farmers",
        "max": 10,
    },
    "technology": {
        "label": "Technology",
        "color": "#9575CD",
        "query": "India agri technology drone farming smart irrigation app",
        "fallback": "India agritech farming technology innovation farmers",
        "max": 10,
    },
    "soil_health": {
        "label": "Soil Health",
        "color": "#A1887F",
        "query": "India soil health card soil testing organic matter advisory",
        "fallback": "India soil testing advisory soil fertility farmers",
        "max": 10,
    },
}

# ─────────────────────────────────────────────────────────────────────────────
# PROFILE → CATEGORIES  (personalization mapping)
# ─────────────────────────────────────────────────────────────────────────────

def _profile_categories(personalization: dict | None) -> list[str]:
    """
    Map a user's personalization profile to a prioritized list of category keys.
    Order matters – first = highest priority in the feed's relevance score.
    'general' is always first.
    """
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
    region    = (personalization.get("region") or "").strip()
    soil_type = (personalization.get("soil_type") or "").strip()

    # Priority order: weather/seasonal/market are generally most useful.
    cats: list[str] = ["seasonal_tips", "weather", "market"]

    # Crop-driven needs: more likely to want pest/disease/fertilizer.
    if crop_type:
        cats += ["disease_alert", "pest_control", "fertilizer"]
    else:
        cats += ["pest_control", "fertilizer", "disease_alert"]

    # Soil information makes soil-health content relevant.
    if soil_type:
        cats.append("soil_health")

    # Location tends to make weather + market more relevant.
    if region:
        cats.insert(0, "weather")
        cats.insert(1, "market")

    # Technology is always useful but lower priority.
    cats.append("technology")

    # Deduplicate while preserving priority order
    seen: set[str] = set()
    result = []
    for c in cats:
        if c not in seen and c in CATEGORIES:
            seen.add(c)
            result.append(c)
    return result


def _profile_terms(personalization: dict | None) -> list[tuple[str, int]]:
    """Return (term, weight) pairs used to boost local relevance."""
    if not personalization:
        return []

    crop_type = str(personalization.get("crop_type") or "").strip()
    region    = str(personalization.get("region") or "").strip()
    soil_type = str(personalization.get("soil_type") or "").strip()

    terms: list[tuple[str, int]] = []

    # Keep terms short / high-signal to avoid false positives.
    if crop_type:
        # e.g. "Rice / Paddy" → "Rice", "Paddy"
        for part in re.split(r"[/,]", crop_type):
            t = part.strip()
            if len(t) >= 3:
                terms.append((t, 4))

    if region and len(region) >= 3:
        terms.append((region, 3))

    if soil_type and len(soil_type) >= 5:
        # "Alluvial Soil" → "Alluvial"
        t = soil_type.replace("Soil", "").strip()
        if len(t) >= 4:
            terms.append((t, 2))

    # Dedup (case-insensitive), keep max weight per term
    merged: dict[str, int] = {}
    for t, w in terms:
        key = t.casefold()
        merged[key] = max(merged.get(key, 0), w)
    return [(t, w) for t, w in ((k, v) for k, v in merged.items())]


def _fetch_personalization(user_id: str) -> dict | None:
    """Fetch personalization for a user from the main backend.

    Falls back to MongoDB `users_col` if available.
    """
    if not user_id:
        return None

    # Primary: call main backend so this service doesn't need user DB access.
    try:
        resp = requests.get(
            f"{MAIN_BACKEND_BASE.rstrip('/')}/personalization",
            params={"user_id": user_id},
            timeout=6,
        )
        if resp.ok:
            data = resp.json() or {}
            if data.get("status") == "success":
                payload = data.get("data")
                if isinstance(payload, dict):
                    return payload
    except Exception:
        pass

    # Fallback: look up in the same DB as news articles.
    if users_col is not None:
        try:
            user = users_col.find_one({"user_id": user_id}, {"personalization": 1})
            if user and isinstance(user.get("personalization"), dict):
                return user.get("personalization")
        except Exception:
            pass

    return None


# ─────────────────────────────────────────────────────────────────────────────
# FLASK + DB INIT
# ─────────────────────────────────────────────────────────────────────────────

app = Flask(__name__)
CORS(app)

try:
    _mongo_client = MongoClient(DB_CONNECTION, serverSelectionTimeoutMS=8000)
    _db           = _mongo_client.get_database(DB_NAME)
    users_col     = _db.get_collection("users")
    articles_col  = _db.get_collection("news_articles")
    meta_col      = _db.get_collection("news_meta")

    # Unique dedup index on article_id
    articles_col.create_index("article_id", unique=True)
    # Fast category + date queries
    articles_col.create_index([("categories", ASCENDING), ("published_ts", DESCENDING)])
    # TTL – auto-delete articles when expires_at is reached
    try:
        articles_col.create_index("expires_at", expireAfterSeconds=0, name="ttl_expires")
    except Exception:
        pass  # index already exists with same config
    # Full-text search index on title + description
    try:
        articles_col.create_index(
            [("title", "text"), ("description", "text")],
            name="text_search_index",
            weights={"title": 3, "description": 1},
        )
    except Exception:
        pass  # already exists

    print("✅ newsfeed.py – Connected to MongoDB Atlas")
except Exception as _e:
    print(f"❌ newsfeed.py – MongoDB connection failed: {_e}")
    users_col = articles_col = meta_col = None  # type: ignore[assignment]


# ─────────────────────────────────────────────────────────────────────────────
# GNEWS HELPERS  (with daily quota guard)
# ─────────────────────────────────────────────────────────────────────────────

_gnews_quota_lock  = threading.Lock()
_gnews_calls_today = 0
_gnews_quota_date: datetime | None = None


def _gnews_quota_ok() -> bool:
    """Return True and increment counter if the daily quota has not been reached."""
    global _gnews_calls_today, _gnews_quota_date
    today = datetime.now(timezone.utc).date()
    with _gnews_quota_lock:
        if _gnews_quota_date != today:
            _gnews_quota_date  = today
            _gnews_calls_today = 0
        if _gnews_calls_today >= GNEWS_DAILY_QUOTA:
            return False
        _gnews_calls_today += 1
        return True


def _gnews_fetch(query: str, max_results: int = 10) -> list[dict]:
    """Fetch raw articles from GNews for a single query string.

    Skips the HTTP call and returns [] when the daily quota is exhausted,
    preventing 403 errors for subsequent categories.
    """
    if not _gnews_quota_ok():
        print(f"  ⚠️  GNews daily quota ({GNEWS_DAILY_QUOTA}) reached — skipping: {query[:60]}")
        return []

    time.sleep(GNEWS_REQUEST_DELAY)   # throttle to avoid per-minute limits

    params = {
        "q":       query,
        "lang":    "en",
        "country": "in",
        "in":      "title,description,content",
        "sortby":  "publishedAt",
        "max":     min(max_results, 10),
        "apikey":  NEWS_API_KEY,
    }
    resp = requests.get(NEWS_BASE_URL, params=params, timeout=15)
    resp.raise_for_status()
    return resp.json().get("articles", [])


def _serpapi_fetch(query: str, max_results: int = 10) -> list[dict]:
    """Fetch raw articles from SerpAPI Google News for a single query string.
    
    Returns empty list if SERPAPI_KEY is not set or on error.
    Normalizes the response to match GNews article structure.
    """
    if not SERPAPI_KEY:
        return []
    
    try:
        time.sleep(1)  # throttle to avoid rate limits
        
        params = {
            "q": query,
            "tbm": "nws",  # News search
            "api_key": SERPAPI_KEY,
            "num": min(max_results, 10),
            "gl": "in",  # India region
        }
        resp = requests.get(SERPAPI_URL, params=params, timeout=15)
        resp.raise_for_status()
        
        data = resp.json()
        articles = []
        
        # Convert SerpAPI news_results to GNews-like structure
        for result in data.get("news_results", []):
            snippet = result.get("snippet", "")
            articles.append({
                "title": result.get("title", ""),
                "description": snippet,
                "content": snippet,
                "url": result.get("link", ""),
                "image": result.get("image", ""),
                "source": {"name": result.get("source", "SerpAPI")},
                "publishedAt": result.get("date", datetime.now(timezone.utc).isoformat()),
            })
        
        return articles
    except Exception as e:
        print(f"  ⚠️  SerpAPI fetch error: {e}")
        return []


def _article_id(url: str) -> str:
    """Stable 24-char unique ID derived from the article URL."""
    return hashlib.sha256(url.encode()).hexdigest()[:24]


def _normalise(raw: dict, category_key: str) -> dict | None:
    """Convert a GNews article dict into our MongoDB storage schema."""
    url   = raw.get("url", "")
    title = raw.get("title", "").strip()
    if not url or not title:
        return None

    try:
        pub_dt = datetime.fromisoformat(
            raw.get("publishedAt", "").replace("Z", "+00:00")
        )
    except Exception:
        pub_dt = datetime.now(timezone.utc)

    return {
        "article_id":   _article_id(url),
        "title":        title,
        "description":  (raw.get("description") or "").strip(),
        # Provider-supplied content/snippet (if available). We do not scrape sites.
        "content":      (raw.get("content") or "").strip(),
        "url":          url,
        "image_url":    raw.get("image", "") or "",
        "source":       (raw.get("source") or {}).get("name", ""),
        "published_at": pub_dt.isoformat(),
        "published_ts": pub_dt,
        "fetched_at":   datetime.now(timezone.utc),
        "expires_at":   datetime.now(timezone.utc) + timedelta(days=ARTICLES_TTL_DAYS),
        "categories":   [category_key],
    }


# ─────────────────────────────────────────────────────────────────────────────
# CORE REFRESH LOGIC
# ─────────────────────────────────────────────────────────────────────────────

def _refresh_category(cat_key: str) -> int:
    """
    Fetch latest articles for one category from BOTH GNews and SerpAPI in parallel.
    Returns number of NEW articles inserted (upserted_id is set).
    If the primary query returns 0 articles, the fallback query is tried.
    """
    if articles_col is None:
        return 0

    cat_cfg = CATEGORIES.get(cat_key)
    if not cat_cfg:
        return 0

    inserted = 0
    try:
        # Fetch from both GNews and SerpAPI in parallel
        raw_list_gnews = []
        raw_list_serpapi = []
        
        def fetch_gnews():
            nonlocal raw_list_gnews
            raw_list_gnews = _gnews_fetch(cat_cfg["query"], max_results=cat_cfg["max"])
            if len(raw_list_gnews) == 0 and cat_cfg.get("fallback"):
                raw_list_gnews = _gnews_fetch(cat_cfg["fallback"], max_results=cat_cfg["max"])
        
        def fetch_serpapi():
            nonlocal raw_list_serpapi
            raw_list_serpapi = _serpapi_fetch(cat_cfg["query"], max_results=cat_cfg["max"])
        
        # Run both fetches in parallel using threads
        thread_gnews = threading.Thread(target=fetch_gnews)
        thread_serpapi = threading.Thread(target=fetch_serpapi)
        
        thread_gnews.start()
        thread_serpapi.start()
        
        thread_gnews.join(timeout=20)
        thread_serpapi.join(timeout=20)
        
        print(f"  📥 {cat_key}: fetched {len(raw_list_gnews)} from GNews + {len(raw_list_serpapi)} from SerpAPI")
        
        # Combine results, avoiding duplicates
        seen_urls = set()
        raw_list = []
        
        for raw in raw_list_gnews + raw_list_serpapi:
            url = raw.get("url", "")
            print(f"    🔍 Raw article keys: {list(raw.keys())}, URL value: {url[:50] if url else 'EMPTY'}")
            if url and url not in seen_urls:
                print(f"    ✓ Adding article with URL: {url[:60]}...")
                seen_urls.add(url)
                raw_list.append(raw)
            elif not url:
                print(f"    ⚠️  Skipping article without URL: {raw.get('title', 'NO TITLE')[:40]}")

        # Store articles in MongoDB
        for raw in raw_list:
            doc = _normalise(raw, cat_key)
            if not doc:
                continue
            try:
                set_fields = {
                    "title":        doc["title"],
                    "description":  doc["description"],
                    "url":          doc["url"],
                    "image_url":    doc["image_url"],
                    "source":       doc["source"],
                    "published_at": doc["published_at"],
                    "published_ts": doc["published_ts"],
                    "fetched_at":   doc["fetched_at"],
                    "expires_at":   doc["expires_at"],
                }
                if doc.get("content"):
                    set_fields["content"] = doc["content"]
                result = articles_col.update_one(
                    {"article_id": doc["article_id"]},
                    {
                        "$set": set_fields,
                        "$addToSet": {"categories": cat_key},
                    },
                    upsert=True,
                )
                if result.upserted_id:
                    inserted += 1
            except Exception as exc:
                print(f"  ⚠️ upsert error: {exc}")

        total_in_cat = articles_col.count_documents({"categories": cat_key})

        if meta_col is not None:
            meta_col.update_one(
                {"category": cat_key},
                {
                    "$set": {
                        "last_refresh":  datetime.now(timezone.utc),
                        "article_count": total_in_cat,
                    }
                },
                upsert=True,
            )
        print(f"  ✅ {cat_key}: {inserted} new | {total_in_cat} total in DB")
    except Exception as exc:
        print(f"  ❌ {cat_key}: refresh failed – {exc}")

    return inserted


# Priority order: most-requested categories get their GNews calls first so that
# lower-priority ones are gracefully skipped when the daily quota is exhausted.
_REFRESH_ORDER = [
    "weather",
    "seasonal_tips",
    "market",
    "pest_control",
    "disease_alert",
    "fertilizer",
    "soil_health",
    "technology",
]


def _refresh_all_categories():
    """Refresh every category. Called by the daily scheduler and /news/refresh."""
    print(f"\n🔄 News refresh started at {datetime.now(timezone.utc).isoformat()}")
    print(f"   GNews quota remaining: {GNEWS_DAILY_QUOTA - _gnews_calls_today}/{GNEWS_DAILY_QUOTA}")
    total_new = 0
    ordered = _REFRESH_ORDER + [k for k in CATEGORIES if k not in _REFRESH_ORDER]
    for cat_key in ordered:
        if cat_key not in CATEGORIES:
            continue
        total_new += _refresh_category(cat_key)
    total_db = articles_col.count_documents({}) if articles_col is not None else 0
    print(f"🔄 Refresh complete — {total_new} new articles added | {total_db} total in DB\n")


# ─────────────────────────────────────────────────────────────────────────────
# DAILY SCHEDULER  (06:00 IST = 00:30 UTC)
# ─────────────────────────────────────────────────────────────────────────────

_scheduler = BackgroundScheduler(daemon=True)
_scheduler.add_job(
    _refresh_all_categories,
    trigger="cron",
    hour=0,
    minute=30,
    id="daily_news_refresh",
)
_scheduler.start()


def _seed_if_empty():
    """On startup: always refresh all categories to ensure fresh articles."""
    if articles_col is None:
        return
    count = articles_col.count_documents({})
    print(f"📰 news_articles has {count} articles — running startup refresh …")
    _refresh_all_categories()


threading.Thread(target=_seed_if_empty, daemon=True).start()


# ─────────────────────────────────────────────────────────────────────────────
# ENDPOINTS
# ─────────────────────────────────────────────────────────────────────────────

@app.route('/news/feed', methods=['GET'])
def get_news_feed():
    """
    GET /news/feed?user_id=<id>&page=1&per_page=10&category=all

    category=all  → personalized selection based on user profile (default)
    category=<key>→ filter to one specific category (e.g. category=health)

    Returns paginated articles from MongoDB (no live GNews call).
    """
    user_id  = request.args.get('user_id', '').strip()
    category = request.args.get('category', 'all').strip()
    try:
        page     = max(1, int(request.args.get('page', 1)))
        per_page = min(int(request.args.get('per_page', DEFAULT_PER_PAGE)), MAX_PER_PAGE)
    except ValueError:
        page, per_page = 1, DEFAULT_PER_PAGE

    personalization = None
    profile_summary = None
    relevant_cats   = list(CATEGORIES.keys())  # fallback = all categories
    is_personalized = False

    # ── Personalization lookup ─────────────────────────────────────────────
    if user_id:
        personalization = _fetch_personalization(user_id)

    if personalization:
        is_personalized = True
        relevant_cats   = _profile_categories(personalization)
        parts = []
        for k in ("crop_type", "region", "soil_type"):
            v = personalization.get(k)
            if v:
                parts.append(str(v))
        profile_summary = " · ".join(parts) or None

    if articles_col is None:
        return jsonify({"status": "error", "message": "DB not connected"}), 503

    # ── Build query & sort ────────────────────────────────────────────────
    if category != "all":
        # Single-category filter: user explicitly chose a tab — sort by date
        if category not in CATEGORIES:
            return jsonify({"status": "error", "message": f"Unknown category: {category}"}), 400

        mongo_filter = {"categories": category}
        skip  = (page - 1) * per_page
        total = articles_col.count_documents(mongo_filter)
        docs  = list(
            articles_col.find(
                mongo_filter,
                {"_id": 0, "published_ts": 0, "fetched_at": 0, "expires_at": 0},
            )
            .sort("published_ts", DESCENDING)
            .skip(skip)
            .limit(per_page)
        )
    else:
        # Personalized feed: score each article by how many of the user's
        # priority categories it covers, weighted so primary cats rank higher.
        # Weight = (num_cats - position_index), e.g. first cat gets highest weight.
        mongo_filter = {"categories": {"$in": relevant_cats}}
        skip  = (page - 1) * per_page
        total = articles_col.count_documents(mongo_filter)

        if is_personalized and len(relevant_cats) > 1:
            # Build a $sum expression: for each user category, add weight if article has it
            n = len(relevant_cats)
            score_expr = {
                "$sum": [
                    {"$cond": [{"$in": [cat, "$categories"]}, n - i, 0]}
                    for i, cat in enumerate(relevant_cats)
                ]
            }

            # Boost score when title/description matches farmer preferences
            pref_terms = _profile_terms(personalization)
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
                {"$add": ["$__cat_score", "$__pref_score"]}
                if pref_terms
                else "$__cat_score"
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
                {"$project": {
                    "_id": 0, "published_ts": 0, "fetched_at": 0,
                    "expires_at": 0, "_relevance": 0, "__cat_score": 0, "__pref_score": 0,
                }},
            ]
            docs = list(articles_col.aggregate(pipeline))
        else:
            # No profile → plain date sort
            docs = list(
                articles_col.find(
                    mongo_filter,
                    {"_id": 0, "published_ts": 0, "fetched_at": 0, "expires_at": 0},
                )
                .sort("published_ts", DESCENDING)
                .skip(skip)
                .limit(per_page)
            )

    # ── Last refresh time ──────────────────────────────────────────────────
    last_refresh = None
    if meta_col is not None:
        query_cats = relevant_cats if category == "all" else [category]
        meta = meta_col.find_one(
            {"category": {"$in": query_cats}},
            sort=[("last_refresh", DESCENDING)],
        )
        if meta and meta.get("last_refresh"):
            last_refresh = meta["last_refresh"].isoformat()

    return jsonify({
        "status":           "success",
        "personalized":     is_personalized,
        "profile_summary":  profile_summary,
        "category":         category,
        "categories_used":  relevant_cats if category == "all" else [category],
        "page":             page,
        "per_page":         per_page,
        "total":            total,
        "has_more":         (page * per_page) < total,
        "last_refresh":     last_refresh,
        "count":            len(docs),
        "articles":         docs,
    }), 200


@app.route('/news/search', methods=['GET'])
def search_news():
    """
    GET /news/search?q=<keyword>&page=1&per_page=10

    Full-text search across all stored articles (title + description).
    If fewer than 3 results are found in MongoDB, a live GNews fetch is
    triggered for the keyword and results are stored before responding.

    q         – required search keyword / scheme name
    page      – page number (default 1)
    per_page  – results per page (default 10, max 30)
    """
    keyword = request.args.get('q', '').strip()
    if not keyword:
        return jsonify({"status": "error", "message": "q parameter is required"}), 400

    try:
        page     = max(1, int(request.args.get('page', 1)))
        per_page = min(int(request.args.get('per_page', DEFAULT_PER_PAGE)), MAX_PER_PAGE)
    except ValueError:
        page, per_page = 1, DEFAULT_PER_PAGE

    if articles_col is None:
        return jsonify({"status": "error", "message": "DB not connected"}), 503

    # ── MongoDB full-text search ───────────────────────────────────────────
    text_filter = {"$text": {"$search": keyword}}
    total = articles_col.count_documents(text_filter)

    # ── Live GNews fallback if too few cached results ──────────────────────
    if total < 3:
        try:
            live_query = f"{keyword} agriculture farmers India scheme weather"
            raw_list   = _gnews_fetch(live_query, max_results=10)
            for raw in raw_list:
                doc = _normalise(raw, "seasonal_tips")
                if not doc:
                    continue
                try:
                    set_fields = {
                        "title":        doc["title"],
                        "description":  doc["description"],
                        "url":          doc["url"],
                        "image_url":    doc["image_url"],
                        "source":       doc["source"],
                        "published_at": doc["published_at"],
                        "published_ts": doc["published_ts"],
                        "fetched_at":   doc["fetched_at"],
                        "expires_at":   doc["expires_at"],
                    }
                    if doc.get("content"):
                        set_fields["content"] = doc["content"]
                    articles_col.update_one(
                        {"article_id": doc["article_id"]},
                        {
                            "$set": set_fields,
                            "$addToSet": {"categories": "seasonal_tips"},
                        },
                        upsert=True,
                    )
                except Exception:
                    pass
            total = articles_col.count_documents(text_filter)
        except Exception as exc:
            print(f"⚠️ search live-fetch failed for '{keyword}': {exc}")

    skip = (page - 1) * per_page
    docs = list(
        articles_col.find(
            text_filter,
            {"_id": 0, "published_ts": 0, "fetched_at": 0, "expires_at": 0,
             "score": {"$meta": "textScore"}},
        )
        .sort([("score", {"$meta": "textScore"}), ("published_ts", DESCENDING)])
        .skip(skip)
        .limit(per_page)
    )

    # Remove internal score field before returning
    for d in docs:
        d.pop("score", None)

    return jsonify({
        "status":   "success",
        "query":    keyword,
        "page":     page,
        "per_page": per_page,
        "total":    total,
        "has_more": (page * per_page) < total,
        "count":    len(docs),
        "articles": docs,
    }), 200


@app.route('/news/categories', methods=['GET'])
def get_categories():
    """
    GET /news/categories
    Returns all available categories with label, color, and current article count.
    """
    result = []
    for key, cfg in CATEGORIES.items():
        count = 0
        if articles_col is not None:
            count = articles_col.count_documents({"categories": key})
        result.append({
            "key":   key,
            "label": cfg["label"],
            "color": cfg["color"],
            "count": count,
        })
    return jsonify({"status": "success", "categories": result}), 200


@app.route('/news/refresh', methods=['POST'])
def manual_refresh():
    """
    POST /news/refresh
    Trigger an immediate full news refresh in a background thread.
    """
    t = threading.Thread(target=_refresh_all_categories, daemon=True)
    t.start()
    return jsonify({
        "status":  "success",
        "message": "Refresh started in background. Check /news/health for progress.",
    }), 202


@app.route('/news/health', methods=['GET'])
def health():
    db_ok = articles_col is not None
    count = articles_col.count_documents({}) if db_ok else 0
    cat_counts = {}
    if db_ok:
        for key in CATEGORIES:
            cat_counts[key] = articles_col.count_documents({"categories": key})
    return jsonify({
        "status":          "ok",
        "service":         "cropintel-newsfeed",
        "port":            5001,
        "db":              "connected" if db_ok else "disconnected",
        "total_articles":  count,
        "by_category":     cat_counts,
        "next_refresh":    "daily at 06:00 IST",
    }), 200


# ─────────────────────────────────────────────────────────────────────────────
# ENTRY POINT
# ─────────────────────────────────────────────────────────────────────────────

if __name__ == '__main__':
    print("📰 CropIntel Newsfeed Service")
    print("📡 http://0.0.0.0:5001")
    print("   Daily refresh: 06:00 IST  |  Article TTL: 7 days")
    app.run(host='0.0.0.0', port=5001, debug=False, use_reloader=False)
