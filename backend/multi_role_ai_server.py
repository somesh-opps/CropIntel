""" 
multi_role_ai_server.py
=======================
A single FastAPI server that combines THREE specialised AI roles:

  Role 1  →  /chat
             CropIntel AI text advisor.
             Pulls live sensor data from Firebase and answers farmer
             questions using the Ollama LLM.

  Role 2  →  /analyze-plant   (HYBRID – recommended for mobile apps)
             Plant-disease image diagnosis.
             • First runs the fast local EfficientNet-B0 model
               (best_plant_model.pth, trained on 38 PlantVillage classes).
             • If the top-1 confidence is HIGH (≥ threshold) → returns the
               local result instantly (no network call needed).
             • If confidence is LOW → falls back to Ollama vision LLM for a
               broader, free-form diagnosis.

  Role 3  →  /predict-local   (FAST / OFFLINE)
             Pure local .pth inference only – no Ollama, no internet.
             Returns the top-K ranked PlantVillage predictions with
             confidence scores.  Best for quick checks or when Ollama
             is unavailable.

  Role 4  →  /health
             Returns the live status of the local model and Ollama.

Requirements (add to requirements.txt if missing):
  torch torchvision pillow
"""

from __future__ import annotations

import base64
import io
import os
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple, cast

import httpx
from fastapi import FastAPI, File, HTTPException, Query, UploadFile
from fastapi.middleware.cors import CORSMiddleware

# Optional local-inference dependencies (torch/torchvision/Pillow).
# The server should still start for pure chat + Ollama-vision use cases.
TORCH_AVAILABLE = False
TORCH_IMPORT_ERROR: Optional[str] = None
try:
    import torch  # type: ignore
    import torch.nn as nn  # type: ignore
    from torchvision import models, transforms  # type: ignore
    from PIL import Image  # type: ignore

    TORCH_AVAILABLE = True
except Exception as exc:  # pragma: no cover
    torch = None  # type: ignore
    nn = None  # type: ignore
    models = None  # type: ignore
    transforms = None  # type: ignore
    Image = None  # type: ignore
    TORCH_AVAILABLE = False
    TORCH_IMPORT_ERROR = str(exc)

# ─────────────────────────────────────────────
#  Constants & configuration
# ─────────────────────────────────────────────

IMAGE_EXTENSIONS = {"jpg", "jpeg", "png", "webp", "bmp", "gif", "jfif"}

# Path to the custom-trained EfficientNet-B0 weights
DEFAULT_MODEL_PATH = Path(__file__).parent / "best_plant_model.pth"

# Confidence threshold: if local model top-1 prob >= this → skip Ollama.
# Default is 1.0 to behave like the legacy `local_ai_server.py` (Ollama-first).
DEFAULT_FALLBACK_THRESHOLD: float = float(
    os.getenv("FALLBACK_THRESHOLD", "1.0")
)

# Ollama server connection
OLLAMA_SERVER_URL: str = os.getenv(
    "OLLAMA_URL", "http://localhost:11434/api/generate"
)
VISION_MODEL_NAME: str = os.getenv("OLLAMA_VISION_MODEL", "llama3.2-vision:11b")
TEXT_MODEL_NAME: str = os.getenv("OLLAMA_TEXT_MODEL", "llama3.2-vision:11b")

# Firebase Realtime Database URL for live sensor readings
FIREBASE_SENSORS_URL: str = os.getenv(
    "FIREBASE_URL",
    "https://soil-bd7a5-default-rtdb.firebaseio.com/sensors.json",
)

# How many top predictions to return from the local model
LOCAL_TOP_K: int = 5

# ─────────────────────────────────────────────
#  PlantVillage 38-class label list
# ─────────────────────────────────────────────

PLANTVILLAGE_CLASSES: List[str] = [
    "Apple___Apple_scab",
    "Apple___Black_rot",
    "Apple___Cedar_apple_rust",
    "Apple___healthy",
    "Blueberry___healthy",
    "Cherry_(including_sour)___Powdery_mildew",
    "Cherry_(including_sour)___healthy",
    "Corn_(maize)___Cercospora_leaf_spot Gray_leaf_spot",
    "Corn_(maize)___Common_rust_",
    "Corn_(maize)___Northern_Leaf_Blight",
    "Corn_(maize)___healthy",
    "Grape___Black_rot",
    "Grape___Esca_(Black_Measles)",
    "Grape___Leaf_blight_(Isariopsis_Leaf_Spot)",
    "Grape___healthy",
    "Orange___Haunglongbing_(Citrus_greening)",
    "Peach___Bacterial_spot",
    "Peach___healthy",
    "Pepper,_bell___Bacterial_spot",
    "Pepper,_bell___healthy",
    "Potato___Early_blight",
    "Potato___Late_blight",
    "Potato___healthy",
    "Raspberry___healthy",
    "Soybean___healthy",
    "Squash___Powdery_mildew",
    "Strawberry___Leaf_scorch",
    "Strawberry___healthy",
    "Tomato___Bacterial_spot",
    "Tomato___Early_blight",
    "Tomato___Late_blight",
    "Tomato___Leaf_Mold",
    "Tomato___Septoria_leaf_spot",
    "Tomato___Spider_mites Two-spotted_spider_mite",
    "Tomato___Target_Spot",
    "Tomato___Tomato_Yellow_Leaf_Curl_Virus",
    "Tomato___Tomato_mosaic_virus",
    "Tomato___healthy",
]

# ─────────────────────────────────────────────
#  Local model definition (EfficientNet-B0 backbone)
# ─────────────────────────────────────────────

if TORCH_AVAILABLE:
    class PlantDiseaseNet(nn.Module):
        """Custom EfficientNet-B0 head trained on PlantVillage (38 classes)."""

        def __init__(self, num_classes: int = 38) -> None:
            super().__init__()
            self.model = models.efficientnet_b0(weights=None)
            self.fc1 = nn.Linear(1280, 512)
            self.fc2 = nn.Linear(512, 128)
            self.fc3 = nn.Linear(128, num_classes)
            self.relu = nn.ReLU()
            self.dropout = nn.Dropout(0.5)

        def forward(self, x: Any) -> Any:
            x = self.model.features(x)
            x = self.model.avgpool(x)
            x = torch.flatten(x, 1)
            x = self.dropout(self.relu(self.fc1(x)))
            x = self.dropout(self.relu(self.fc2(x)))
            return self.fc3(x)


# ─────────────────────────────────────────────
#  Helper utilities
# ─────────────────────────────────────────────

_IMG_TRANSFORM = None
if TORCH_AVAILABLE:
    _IMG_TRANSFORM = transforms.Compose(
        [
            transforms.Resize((224, 224)),
            transforms.ToTensor(),
            transforms.Normalize(
                mean=[0.485, 0.456, 0.406], std=[0.229, 0.224, 0.225]
            ),
        ]
    )


def load_local_model(model_path: Path, num_classes: int = 38) -> Any:
    if not TORCH_AVAILABLE:
        raise RuntimeError(
            "Local model dependencies are missing (torch/torchvision/Pillow). "
            f"Import error: {TORCH_IMPORT_ERROR}"
        )

    net = PlantDiseaseNet(num_classes=num_classes)  # type: ignore[name-defined]
    state_dict = torch.load(model_path, map_location="cpu")
    net.load_state_dict(state_dict, strict=False)
    net.eval()
    return net


def predict_from_bytes(
    model: Any, image_bytes: bytes, top_k: int = LOCAL_TOP_K
) -> Tuple[List[int], List[float]]:
    """Run Local EfficientNet-B0 inference on raw image bytes."""
    if not TORCH_AVAILABLE or _IMG_TRANSFORM is None:
        raise RuntimeError(
            "Local inference unavailable (torch/torchvision/Pillow not installed)."
        )
    img = Image.open(io.BytesIO(image_bytes)).convert("RGB")
    tensor = cast(Any, _IMG_TRANSFORM(img)).unsqueeze(0)
    with torch.no_grad():
        logits = model(tensor)
        probs = torch.softmax(logits, dim=1)
        top_probs, top_idx = torch.topk(probs, k=top_k, dim=1)
    return top_idx.squeeze(0).tolist(), top_probs.squeeze(0).tolist()


def format_predictions(
    indices: List[int], probabilities: List[float]
) -> List[Dict[str, Any]]:
    rows: List[Dict[str, Any]] = []
    for rank, (idx, prob) in enumerate(zip(indices, probabilities), start=1):
        label = (
            PLANTVILLAGE_CLASSES[idx]
            if idx < len(PLANTVILLAGE_CLASSES)
            else f"class_{idx}"
        )
        rows.append(
            {
                "rank": rank,
                "class_index": idx,
                "label": label,
                "confidence": round(float(prob), 6),
            }
        )
    return rows


def validate_image_upload(image: UploadFile) -> None:
    """Raise HTTPException if the uploaded file is not a recognised image."""
    ct = (image.content_type or "").lower()
    filename = (image.filename or "").lower()
    ext = filename.rsplit(".", 1)[-1] if "." in filename else ""
    is_image = ct.startswith("image/") or ext in IMAGE_EXTENSIONS
    if not is_image:
        raise HTTPException(
            status_code=400,
            detail=(
                f"Uploaded file is not a recognised image. "
                f"content_type='{ct}', extension='{ext}'"
            ),
        )


async def fetch_sensor_data() -> str:
    """Fetch live sensor readings from Firebase; return a formatted string."""
    try:
        timeout_seconds = float(os.getenv("SENSOR_TIMEOUT_SECONDS", "3.0"))
        async with httpx.AsyncClient(timeout=timeout_seconds) as client:
            resp = await client.get(FIREBASE_SENSORS_URL)
            if resp.status_code == 200:
                sensors = resp.json()
                if sensors:
                    return (
                        f"Temperature: {sensors.get('temperature', 'N/A')}°C, "
                        f"Humidity: {sensors.get('humidity', 'N/A')}%, "
                        f"Soil Moisture: {sensors.get('soil', 'N/A')}, "
                        f"Light Level: {sensors.get('light', 'N/A')}, "
                        f"Gas/Air Quality: {sensors.get('gas', 'N/A')}"
                    )
    except Exception as exc:
        print(f"[sensor] Warning: could not fetch sensor data: {exc}")
    return "No live sensor data available."


async def call_ollama_text(prompt_text: str) -> str:
    """Send a plain-text prompt to Ollama and return the reply string."""
    payload = {
        "model": TEXT_MODEL_NAME,
        "prompt": prompt_text,
        "stream": False,
    }
    async with httpx.AsyncClient(timeout=120.0) as client:
        resp = await client.post(OLLAMA_SERVER_URL, json=payload)
        resp.raise_for_status()
        return resp.json().get("response", "No response generated by model.")


async def call_ollama_vision(
    image_bytes: bytes, prompt: str
) -> str:
    """Send an image + prompt to the Ollama vision model; return reply."""
    b64 = base64.b64encode(image_bytes).decode("utf-8")
    payload = {
        "model": VISION_MODEL_NAME,
        "prompt": prompt,
        "images": [b64],
        "stream": False,
    }
    async with httpx.AsyncClient(timeout=180.0) as client:
        resp = await client.post(OLLAMA_SERVER_URL, json=payload)
        resp.raise_for_status()
        return resp.json().get("response", "No response generated by model.")


# ─────────────────────────────────────────────
#  App bootstrap
# ─────────────────────────────────────────────

app = FastAPI(
    title="CropIntel Multi-Role AI Server",
    description=(
        "Three specialised AI roles in one server:\n\n"
        "• **Role 1** `/chat` — CropIntel text advisor with live sensor context\n"
        "• **Role 2** `/analyze-plant` — Hybrid image diagnosis "
        "(local .pth model → Ollama vision fallback)\n"
        "• **Role 3** `/predict-local` — Fast offline local .pth inference only\n"
        "• **Role 4** `/health` — Model/service health status"
    ),
    version="2.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Global reference to the loaded local model (populated at startup)
LOCAL_MODEL: Optional[Any] = None


@app.on_event("startup")
def _startup_load_model() -> None:
    global LOCAL_MODEL
    if not TORCH_AVAILABLE:
        LOCAL_MODEL = None
        print(
            "[startup] ℹ️  torch/torchvision/Pillow not available; "
            "local .pth inference disabled. "
            f"({TORCH_IMPORT_ERROR})"
        )
        return

    if DEFAULT_MODEL_PATH.exists():
        try:
            LOCAL_MODEL = load_local_model(
                DEFAULT_MODEL_PATH, num_classes=len(PLANTVILLAGE_CLASSES)
            )
            print(f"[startup] ✅ Loaded local model: {DEFAULT_MODEL_PATH}")
        except Exception as exc:
            LOCAL_MODEL = None
            print(f"[startup] ⚠️  Failed to load local model: {exc}")
    else:
        print(f"[startup] ⚠️  Model file not found: {DEFAULT_MODEL_PATH}")


# ─────────────────────────────────────────────
#  ROLE 1 — /chat  (CropIntel Text Advisor)
# ─────────────────────────────────────────────

@app.post(
    "/chat",
    summary="Role 1: CropIntel text advisor",
    tags=["Text Advisor"],
)
async def chat(request: dict):
    """
    Accepts a plain-text question from the mobile app, injects live
    sensor readings from Firebase as context, and returns a
    farmer-friendly answer from the Ollama LLM.

    **Request body:** `{ "message": "<farmer's question>" }`
    """
    message = request.get("message", "").strip()
    if not message:
        raise HTTPException(status_code=400, detail="`message` field is required.")

    sensor_text = await fetch_sensor_data()

    system_ctx = (
        "You are CropIntel AI, an expert agricultural assistant specialising in "
        "crop diseases, nutrient deficiencies, pest management, soil health, and "
        "farming best practices. Give concise, practical, farmer-friendly advice."
    )
    live_ctx = f"\n[LIVE SENSOR READINGS FROM FARM: {sensor_text}]\n"
    full_prompt = f"{system_ctx}{live_ctx}\nFarmer: {message}\nCropIntel AI:"

    try:
        reply = await call_ollama_text(full_prompt)
        return {
            "success": True,
            "role": "text_advisor",
            "sensor_data": sensor_text,
            "reply": reply,
        }
    except httpx.RequestError as exc:
        raise HTTPException(
            status_code=502,
            detail=f"Cannot reach Ollama. Is it running? → {exc}",
        )
    except httpx.HTTPStatusError as exc:
        raise HTTPException(
            status_code=502,
            detail=f"Ollama error: {exc.response.text}",
        )
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc))


# ─────────────────────────────────────────────
#  ROLE 2 — /analyze-plant  (Hybrid Vision)
# ─────────────────────────────────────────────

@app.post(
    "/analyze-plant",
    summary="Role 2: Hybrid plant-disease image diagnosis",
    tags=["Image Diagnosis"],
)
async def analyze_plant(
    image: UploadFile = File(...),
    threshold: float = Query(
        DEFAULT_FALLBACK_THRESHOLD,
        ge=0.0,
        le=1.0,
        description="Confidence threshold; if local model top-1 >= this, skip Ollama.",
    ),
):
    """
    **Hybrid two-stage pipeline:**

    1. Runs the fast local EfficientNet-B0 model first (38 PlantVillage classes).
    2. If top-1 confidence ≥ `threshold` → returns local result immediately
       (offline, sub-second response).
    3. If top-1 confidence < `threshold` → calls Ollama vision LLM for a
       broader free-form diagnosis.

    The response always includes a `source` field:
    - `"local_pth"` — answered entirely by the local model
    - `"ollama_vision"` — answered by Ollama (with local predictions included)
    - `"ollama_only"` — local model was unavailable; Ollama used exclusively
    """
    validate_image_upload(image)
    image_bytes = await image.read()

    local_predictions: List[Dict[str, Any]] = []
    top1_prob: float = 0.0

    # ── Stage 1: local .pth inference ──────────────────────────────────────
    if LOCAL_MODEL is not None:
        try:
            indices, probabilities = predict_from_bytes(
                LOCAL_MODEL, image_bytes, top_k=LOCAL_TOP_K
            )
            local_predictions = format_predictions(indices, probabilities)
            top1_prob = probabilities[0] if probabilities else 0.0

            if top1_prob >= threshold:
                top1 = local_predictions[0]
                return {
                    "success": True,
                    "role": "image_diagnosis",
                    "source": "local_pth",
                    "threshold_used": threshold,
                    "top1": top1,
                    "predictions": local_predictions,
                    "diagnosis": (
                        f"{top1.get('label', 'unknown')} "
                        f"(confidence={top1.get('confidence', 0.0):.4f})"
                    ),
                }
        except Exception as exc:
            local_predictions = [{"error": f"Local model inference failed: {exc}"}]
    elif not TORCH_AVAILABLE and TORCH_IMPORT_ERROR:
        local_predictions = [
            {"error": "Local inference disabled", "detail": TORCH_IMPORT_ERROR}
        ]

    # ── Stage 2: Ollama vision fallback ────────────────────────────────────
    ollama_prompt = (
        "You are an expert agricultural botanist and plant pathologist. "
        "Analyze this plant image and identify any visible diseases, nutrient "
        "deficiencies, or pests. Provide: Crop name, Diagnosis, Confidence "
        "(low/medium/high), and one actionable treatment or next step. "
        "Be concise and farmer-friendly."
    )

    source_label = "ollama_vision" if LOCAL_MODEL is not None else "ollama_only"

    try:
        diagnosis = await call_ollama_vision(image_bytes, ollama_prompt)
        return {
            "success": True,
            "role": "image_diagnosis",
            "source": source_label,
            "threshold_used": threshold,
            "local_top1_confidence": round(top1_prob, 6),
            "local_predictions": local_predictions,
            "diagnosis": diagnosis,
        }
    except httpx.RequestError as exc:
        raise HTTPException(
            status_code=502,
            detail=f"Cannot reach Ollama for vision fallback. Is it running? → {exc}",
        )
    except httpx.HTTPStatusError as exc:
        raise HTTPException(
            status_code=502,
            detail=f"Ollama vision error: {exc.response.text}",
        )
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc))


# ─────────────────────────────────────────────
#  ROLE 3 — /predict-local  (Fast Offline Inference)
# ─────────────────────────────────────────────

@app.post(
    "/predict-local",
    summary="Role 3: Fast offline local .pth inference (no Ollama)",
    tags=["Local Model"],
)
async def predict_local(
    image: UploadFile = File(...),
    top_k: int = Query(LOCAL_TOP_K, ge=1, le=38, description="Number of top predictions to return."),
):
    """
    Pure local **EfficientNet-B0** inference — no Ollama, no internet required.

    Returns the top-K ranked predictions from the 38-class PlantVillage
    model with confidence scores.  Fastest endpoint; suitable for
    real-time or batch processing when Ollama is not available.
    """
    if LOCAL_MODEL is None:
        raise HTTPException(
            status_code=503,
            detail=(
                "Local model is not loaded. "
                f"Ensure '{DEFAULT_MODEL_PATH}' exists, local deps are installed "
                "(torch/torchvision/Pillow), and the server restarted."
            ),
        )

    validate_image_upload(image)
    image_bytes = await image.read()

    try:
        indices, probabilities = predict_from_bytes(LOCAL_MODEL, image_bytes, top_k=top_k)
        predictions = format_predictions(indices, probabilities)
        top1 = predictions[0] if predictions else {}
        return {
            "success": True,
            "role": "local_inference",
            "source": "local_pth",
            "top1": top1,
            "predictions": predictions,
            "num_classes": len(PLANTVILLAGE_CLASSES),
        }
    except Exception as exc:
        raise HTTPException(status_code=500, detail=f"Local inference error: {exc}")


# ─────────────────────────────────────────────
#  ROLE 4 — /health  (Status Check)
# ─────────────────────────────────────────────

@app.get(
    "/health",
    summary="Role 4: Health / status check",
    tags=["Health"],
)
async def health():
    """
    Returns the current status of:
    - Local `.pth` model (loaded / not loaded)
    - Ollama reachability
    - Active model names and configuration
    """
    local_model_ok = LOCAL_MODEL is not None

    ollama_ok = False
    ollama_detail = "unreachable"
    try:
        async with httpx.AsyncClient(timeout=5.0) as client:
            r = await client.get(OLLAMA_SERVER_URL.replace("/api/generate", "/"))
            ollama_ok = r.status_code < 500
            ollama_detail = f"HTTP {r.status_code}"
    except Exception as exc:
        ollama_detail = str(exc)

    return {
        "status": "ok" if (local_model_ok or ollama_ok) else "degraded",
        "local_pth_model": {
            "torch_available": TORCH_AVAILABLE,
            "torch_import_error": TORCH_IMPORT_ERROR,
            "loaded": local_model_ok,
            "path": str(DEFAULT_MODEL_PATH),
            "num_classes": len(PLANTVILLAGE_CLASSES),
            "architecture": "EfficientNet-B0 (PlantDiseaseNet)",
        },
        "ollama": {
            "reachable": ollama_ok,
            "detail": ollama_detail,
            "url": OLLAMA_SERVER_URL,
            "vision_model": VISION_MODEL_NAME,
            "text_model": TEXT_MODEL_NAME,
        },
        "config": {
            "fallback_threshold": DEFAULT_FALLBACK_THRESHOLD,
            "local_top_k": LOCAL_TOP_K,
            "firebase_url": FIREBASE_SENSORS_URL,
        },
    }


# ─────────────────────────────────────────────
#  Entry point
# ─────────────────────────────────────────────

if __name__ == "__main__":
    import uvicorn

    host = os.getenv("SERVER_HOST", "0.0.0.0")
    port = int(os.getenv("SERVER_PORT", "8000"))
    print(f"Starting CropIntel Multi-Role AI Server on http://{host}:{port}")
    uvicorn.run(app, host=host, port=port)
