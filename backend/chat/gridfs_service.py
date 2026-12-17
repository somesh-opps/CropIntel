"""GridFS upload/download utilities.

Files are stored in MongoDB Atlas via GridFS.
REST routes will expose these via `/api/media/<file_id>`.
"""

from __future__ import annotations

import mimetypes
from typing import Optional, Tuple

from bson import ObjectId
from flask import Response, request

from extensions import fs


def upload_file(file_storage, filename: str, content_type: Optional[str] = None) -> str:
    if fs is None:
        raise RuntimeError("GridFS is not initialized")

    if not content_type:
        guessed, _ = mimetypes.guess_type(filename)
        content_type = guessed or "application/octet-stream"

    # Werkzeug FileStorage provides a .stream
    file_id = fs.put(file_storage.stream, filename=filename, content_type=content_type)
    return str(file_id)


def _parse_range(range_header: str, file_size: int) -> Optional[Tuple[int, int]]:
    # Expected: "bytes=start-end" (end optional)
    if not range_header:
        return None
    if not range_header.startswith("bytes="):
        return None

    value = range_header[len("bytes=") :]
    if "-" not in value:
        return None

    start_s, end_s = value.split("-", 1)
    try:
        start = int(start_s) if start_s else 0
        end = int(end_s) if end_s else file_size - 1
    except ValueError:
        return None

    if start < 0 or end < start:
        return None

    end = min(end, file_size - 1)
    return start, end


def get_file_response(file_id: str) -> Response:
    if fs is None:
        return Response("GridFS not initialized", status=500)

    try:
        grid_file = fs.get(ObjectId(file_id))
    except Exception:
        return Response("File not found", status=404)

    content_type = grid_file.content_type or "application/octet-stream"
    file_size = int(getattr(grid_file, "length", 0) or 0)

    range_header = request.headers.get("Range", "")
    byte_range = _parse_range(range_header, file_size) if file_size else None

    if byte_range:
        start, end = byte_range
        length = end - start + 1
        grid_file.seek(start)

        def generate_partial():
            remaining = length
            while remaining > 0:
                chunk = grid_file.read(min(65536, remaining))
                if not chunk:
                    break
                remaining -= len(chunk)
                yield chunk

        return Response(
            generate_partial(),
            status=206,
            mimetype=content_type,
            headers={
                "Content-Disposition": f"inline; filename={grid_file.filename}",
                "Content-Range": f"bytes {start}-{end}/{file_size}",
                "Accept-Ranges": "bytes",
                "Content-Length": str(length),
                "Cache-Control": "public, max-age=86400",
            },
        )

    def generate_full():
        while True:
            chunk = grid_file.read(65536)
            if not chunk:
                break
            yield chunk

    return Response(
        generate_full(),
        status=200,
        mimetype=content_type,
        headers={
            "Content-Disposition": f"inline; filename={grid_file.filename}",
            "Content-Length": str(file_size),
            "Accept-Ranges": "bytes",
            "Cache-Control": "public, max-age=86400",
        },
    )


def delete_file(file_id: str) -> None:
    if fs is None:
        return
    try:
        fs.delete(ObjectId(file_id))
    except Exception:
        pass
