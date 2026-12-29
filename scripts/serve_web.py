#!/usr/bin/env python3
"""Serve the tracked Godot Web export with production-like gzip delivery.

The live-web QA suite requests the PCK with Accept-Encoding: gzip, br and
checks the wire payload. Python's plain http.server sends the raw 100+ MB PCK,
which does not reflect a normal production cache/CDN path. This small local
server gzips compressible files and binds only to 127.0.0.1 for QA.

Usage:
    python3 scripts/serve_web.py --port 8787
    PATH="/path/to/chromium:$PATH" python3 scripts/qa_live_web.py \
        --url http://127.0.0.1:8787 --json-out /tmp/art-web.json
"""

from __future__ import annotations

import argparse
import gzip
import mimetypes
import os
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

COMPRESSIBLE_SUFFIXES = {
    ".pck",
    ".wasm",
    ".js",
    ".html",
    ".json",
    ".css",
    ".svg",
    ".txt",
    ".xml",
    ".manifest",
}


class GzipStaticHandler(SimpleHTTPRequestHandler):
    def do_GET(self) -> None:  # noqa: N802 - stdlib handler name
        self._serve(include_body=True)

    def do_HEAD(self) -> None:  # noqa: N802 - stdlib handler name
        self._serve(include_body=False)

    def _serve(self, include_body: bool) -> None:
        path = Path(self.translate_path(self.path))
        if path.is_dir():
            path = path / "index.html"
        if not path.is_file():
            self.send_error(404, "File not found")
            return

        data = path.read_bytes()
        use_gzip = (
            path.suffix.lower() in COMPRESSIBLE_SUFFIXES
            and len(data) > 1024
            and "gzip" in self.headers.get("Accept-Encoding", "").lower()
        )
        payload = gzip.compress(data, compresslevel=6) if use_gzip else data
        content_type = mimetypes.guess_type(path.name)[0] or "application/octet-stream"
        if path.suffix == ".wasm":
            content_type = "application/wasm"
        elif path.suffix == ".pck":
            content_type = "application/octet-stream"
        elif path.suffix == ".js":
            content_type = "text/javascript; charset=utf-8"
        elif path.suffix == ".html":
            content_type = "text/html; charset=utf-8"

        self.send_response(200)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(payload)))
        self.send_header("Cache-Control", "no-cache")
        self.send_header("Vary", "Accept-Encoding")
        if use_gzip:
            self.send_header("Content-Encoding", "gzip")
        self.end_headers()
        if include_body:
            self.wfile.write(payload)

    def log_message(self, format: str, *args: object) -> None:  # noqa: A002
        if os.environ.get("ART_WEB_ACCESS_LOG"):
            super().log_message(format, *args)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--port", type=int, default=8787)
    parser.add_argument("--bind", default="127.0.0.1")
    parser.add_argument("--root", default="web-dist")
    args = parser.parse_args()
    root = Path(args.root).resolve()
    if not (root / "index.html").is_file():
        raise SystemExit(f"No Web export found at {root}; run scripts/export_web.sh first")
    handler = partial(GzipStaticHandler, directory=str(root))
    server = ThreadingHTTPServer((args.bind, args.port), handler)
    print(f"Serving {root} at http://{args.bind}:{args.port} with gzip for text/wasm/pck", flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
