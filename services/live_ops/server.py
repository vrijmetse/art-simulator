#!/usr/bin/env python3
"""ART Simulator live-operations reference server.

Standard-library only: HTTPServer + SQLite. It implements the game-facing
account, cloud-save, leaderboard, analytics, consent and entitlement APIs that
the Godot client talks to. Production deployments should put this behind TLS,
rate limiting and real store receipt verifiers.
"""
from __future__ import annotations

import argparse
import hashlib
import hmac
import html
import json
import os
import re
import secrets
import sqlite3
import threading
import time
import uuid
from collections import deque
from datetime import datetime, timezone
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from typing import Any
from urllib.parse import parse_qs, urlparse

SERVICE_NAME = "art-live-ops"
SERVICE_VERSION = "1.1.0"
SESSION_TTL_S = 30 * 24 * 60 * 60
PUBLIC_DIR = Path(__file__).resolve().parent / "public"
MAX_BODY_BYTES = 2 * 1024 * 1024
MAX_ANALYTICS_BATCH = 60
EMAIL_RE = re.compile(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
DEFAULT_RATE_LIMITS: dict[str, int] = {
    "requests_per_minute": 300,
    "auth_per_minute": 30,
    "account_per_minute": 120,
}

PRODUCT_CATALOG: dict[str, dict[str, Any]] = {
    "art_ad_free": {
        "label": "Permanent ad-free ART",
        "entitlements": ["ad_free"],
        "kind": "non_consumable",
    },
    "art_support_snack": {
        "label": "Tip jar: snack for Sari",
        "entitlements": [],
        "kind": "support",
    },
    "art_support_meal": {
        "label": "Tip jar: meal for Sari",
        "entitlements": [],
        "kind": "support",
    },
    "art_support_month": {
        "label": "Tip jar: monthly supporter (ad-free)",
        "entitlements": ["ad_free"],
        "kind": "support",
    },
    "art_support_patron": {
        "label": "Tip jar: patron (ad-free)",
        "entitlements": ["ad_free"],
        "kind": "support",
    },
}

DEFAULT_REMOTE_CONFIG: dict[str, Any] = {
    "schema": 1,
    "min_supported_version": "0.1.0",
    "maintenance": False,
    "ads": {
        "rewarded_energy_daily": 1,
        "rewarded_shift_bonus_daily": 1,
        "interstitial_cooldown_s": 180,
        "ad_free_daily_bonus_rp": 5000,
    },
    "leaderboard": {"max_entries": 50},
    "promo_banner": "",
}


class RateLimiter:
    """Small in-memory sliding-window limiter for the reference service."""

    def __init__(self) -> None:
        self._lock = threading.Lock()
        self._hits: dict[str, deque[float]] = {}

    def check(self, key: str, limit: int, window_s: int) -> tuple[bool, int]:
        if limit <= 0:
            return True, 0
        now = time.monotonic()
        cutoff = now - float(window_s)
        with self._lock:
            hits = self._hits.setdefault(key, deque())
            while hits and hits[0] <= cutoff:
                hits.popleft()
            if len(hits) >= limit:
                retry = max(1, int(hits[0] + float(window_s) - now) + 1)
                return False, retry
            hits.append(now)
            # Bound tracking growth under a distributed key-flood.
            if len(self._hits) > 50_000:
                for old_key in list(self._hits):
                    old_hits = self._hits[old_key]
                    while old_hits and old_hits[0] <= cutoff:
                        old_hits.popleft()
                    if not old_hits:
                        del self._hits[old_key]
        return True, 0


def utc_now() -> str:
    return datetime.now(timezone.utc).replace(microsecond=0).isoformat().replace("+00:00", "Z")


def token_hash(token: str) -> str:
    return hashlib.sha256(token.encode("utf-8")).hexdigest()


class Store:
    """SQLite persistence for the reference service."""

    def __init__(self, db_path: str | Path) -> None:
        self.db_path = Path(db_path)
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        self._lock = threading.RLock()
        self._conn = sqlite3.connect(str(self.db_path), check_same_thread=False)
        self._conn.row_factory = sqlite3.Row
        with self._lock:
            self._conn.execute("PRAGMA foreign_keys = ON")
            self._conn.execute("PRAGMA journal_mode = WAL")
            self._conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS users (
                    id TEXT PRIMARY KEY,
                    email TEXT NOT NULL UNIQUE,
                    display_name TEXT NOT NULL,
                    password_hash BLOB NOT NULL,
                    password_salt BLOB NOT NULL,
                    created_at TEXT NOT NULL,
                    analytics_consent INTEGER NOT NULL DEFAULT 0
                );
                CREATE TABLE IF NOT EXISTS sessions (
                    token_hash TEXT PRIMARY KEY,
                    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                    created_at TEXT NOT NULL,
                    expires_at INTEGER NOT NULL
                );
                CREATE TABLE IF NOT EXISTS cloud_saves (
                    user_id TEXT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
                    revision INTEGER NOT NULL,
                    payload TEXT NOT NULL,
                    client_updated_at TEXT,
                    updated_at TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS leaderboard (
                    user_id TEXT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
                    player_name TEXT NOT NULL,
                    xp INTEGER NOT NULL,
                    completed_shifts INTEGER NOT NULL,
                    tier_id TEXT NOT NULL,
                    balance_rp INTEGER NOT NULL,
                    updated_at TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS analytics_events (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    user_id TEXT,
                    installation_id TEXT,
                    name TEXT NOT NULL,
                    properties TEXT NOT NULL,
                    client_ts TEXT NOT NULL,
                    received_at TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS purchases (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                    platform TEXT NOT NULL,
                    product_id TEXT NOT NULL,
                    token_hash TEXT NOT NULL,
                    verified_at TEXT NOT NULL,
                    UNIQUE(user_id, platform, product_id)
                );
                CREATE INDEX IF NOT EXISTS idx_analytics_user ON analytics_events(user_id);
                CREATE INDEX IF NOT EXISTS idx_analytics_install ON analytics_events(installation_id);
                """
            )
            self._conn.commit()

    def close(self) -> None:
        with self._lock:
            self._conn.close()

    def ping(self) -> bool:
        with self._lock:
            row = self._conn.execute("SELECT 1 AS ok").fetchone()
            return bool(row and row["ok"] == 1)

    def _user_row(self, row: sqlite3.Row | None) -> dict[str, Any] | None:
        if row is None:
            return None
        return {
            "id": str(row["id"]),
            "email": str(row["email"]),
            "display_name": str(row["display_name"]),
            "created_at": str(row["created_at"]),
            "analytics_consent": bool(row["analytics_consent"]),
        }

    def _create_session(self, user_id: str) -> str:
        raw = secrets.token_urlsafe(32)
        with self._lock:
            self._conn.execute(
                "INSERT INTO sessions(token_hash, user_id, created_at, expires_at) VALUES (?, ?, ?, ?)",
                (token_hash(raw), user_id, utc_now(), int(time.time()) + SESSION_TTL_S),
            )
            self._conn.commit()
        return raw

    def register(self, email: str, display_name: str, password: str) -> tuple[int, dict[str, Any]]:
        email_n = email.strip().lower()
        name_n = display_name.strip()
        if not EMAIL_RE.fullmatch(email_n) or len(email_n) > 254:
            return 422, error_body("invalid_email", "Enter a valid email address.")
        if not name_n or len(name_n) > 32:
            return 422, error_body("invalid_display_name", "Display name must be 1-32 characters.")
        if len(password) < 8 or len(password) > 128:
            return 422, error_body("invalid_password", "Password must be 8-128 characters.")
        salt = secrets.token_bytes(16)
        digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, 210_000)
        user_id = uuid.uuid4().hex
        with self._lock:
            try:
                self._conn.execute(
                    "INSERT INTO users(id, email, display_name, password_hash, password_salt, created_at) VALUES (?, ?, ?, ?, ?, ?)",
                    (user_id, email_n, name_n, digest, salt, utc_now()),
                )
                self._conn.commit()
            except sqlite3.IntegrityError:
                self._conn.rollback()
                return 409, error_body("email_in_use", "An account already exists for that email.")
        token = self._create_session(user_id)
        return 201, {
            "ok": True,
            "user": {"id": user_id, "email": email_n, "display_name": name_n, "analytics_consent": False},
            "token": token,
        }

    def login(self, email: str, password: str) -> tuple[int, dict[str, Any]]:
        email_n = email.strip().lower()
        with self._lock:
            row = self._conn.execute("SELECT * FROM users WHERE email = ?", (email_n,)).fetchone()
        if row is None:
            return 401, error_body("invalid_credentials", "Email or password is incorrect.")
        digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), bytes(row["password_salt"]), 210_000)
        if not hmac.compare_digest(digest, bytes(row["password_hash"])):
            return 401, error_body("invalid_credentials", "Email or password is incorrect.")
        token = self._create_session(str(row["id"]))
        return 200, {
            "ok": True,
            "user": self._user_row(row),
            "token": token,
        }

    def authenticate(self, token: str) -> dict[str, Any] | None:
        if not token:
            return None
        with self._lock:
            row = self._conn.execute(
                """
                SELECT u.*, s.expires_at AS session_expires_at
                FROM sessions s JOIN users u ON u.id = s.user_id
                WHERE s.token_hash = ?
                """,
                (token_hash(token),),
            ).fetchone()
            if row is None:
                return None
            if int(row["session_expires_at"]) < int(time.time()):
                self._conn.execute("DELETE FROM sessions WHERE token_hash = ?", (token_hash(token),))
                self._conn.commit()
                return None
            return self._user_row(row)

    def logout(self, token: str) -> None:
        with self._lock:
            self._conn.execute("DELETE FROM sessions WHERE token_hash = ?", (token_hash(token),))
            self._conn.commit()

    def update_consent(self, user_id: str, consent: bool) -> tuple[int, dict[str, Any]]:
        with self._lock:
            self._conn.execute("UPDATE users SET analytics_consent = ? WHERE id = ?", (1 if consent else 0, user_id))
            self._conn.commit()
        return 200, {"ok": True, "analytics_consent": bool(consent)}

    def get_save(self, user_id: str) -> dict[str, Any]:
        with self._lock:
            row = self._conn.execute("SELECT * FROM cloud_saves WHERE user_id = ?", (user_id,)).fetchone()
        if row is None:
            return {"ok": True, "exists": False}
        return {
            "ok": True,
            "exists": True,
            "revision": int(row["revision"]),
            "payload": str(row["payload"]),
            "client_updated_at": str(row["client_updated_at"] or ""),
            "updated_at": str(row["updated_at"]),
        }

    def put_save(self, user_id: str, payload: str, base_revision: int, client_updated_at: str) -> tuple[int, dict[str, Any]]:
        if not isinstance(payload, str) or not payload.strip():
            return 422, error_body("invalid_payload", "Save payload must be a non-empty JSON string.")
        if len(payload.encode("utf-8")) > MAX_BODY_BYTES - 1024:
            return 413, error_body("payload_too_large", "Save payload is too large.")
        try:
            parsed = json.loads(payload)
        except (ValueError, TypeError):
            return 422, error_body("invalid_payload", "Save payload must be valid JSON.")
        if not isinstance(parsed, dict):
            return 422, error_body("invalid_payload", "Save payload must be a JSON object.")
        xp = as_non_negative_int(parsed.get("xp", 0))
        shifts = as_non_negative_int(parsed.get("completed_shifts", 0))
        balance = as_non_negative_int(parsed.get("balance_rp", 0))
        tier_id = str(parsed.get("active_tier_id", "kamar_kos"))[:32]
        player_name = str(parsed.get("player_name", "")).strip()[:32] or "ART"
        with self._lock:
            row = self._conn.execute("SELECT revision FROM cloud_saves WHERE user_id = ?", (user_id,)).fetchone()
            current_rev = int(row["revision"]) if row else 0
            if base_revision != current_rev:
                if row is None:
                    current = {"exists": False, "revision": 0}
                else:
                    full = self._conn.execute("SELECT * FROM cloud_saves WHERE user_id = ?", (user_id,)).fetchone()
                    current = {
                        "exists": True,
                        "revision": int(full["revision"]),
                        "payload": str(full["payload"]),
                        "client_updated_at": str(full["client_updated_at"] or ""),
                        "updated_at": str(full["updated_at"]),
                    }
                return 409, {"ok": False, "error": "conflict", "message": "Cloud save changed on the server.", "server": current}
            next_rev = current_rev + 1
            now = utc_now()
            self._conn.execute(
                """
                INSERT INTO cloud_saves(user_id, revision, payload, client_updated_at, updated_at)
                VALUES (?, ?, ?, ?, ?)
                ON CONFLICT(user_id) DO UPDATE SET
                    revision = excluded.revision,
                    payload = excluded.payload,
                    client_updated_at = excluded.client_updated_at,
                    updated_at = excluded.updated_at
                """,
                (user_id, next_rev, payload, client_updated_at[:64], now),
            )
            self._conn.execute(
                """
                INSERT INTO leaderboard(user_id, player_name, xp, completed_shifts, tier_id, balance_rp, updated_at)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                ON CONFLICT(user_id) DO UPDATE SET
                    player_name = excluded.player_name,
                    xp = excluded.xp,
                    completed_shifts = excluded.completed_shifts,
                    tier_id = excluded.tier_id,
                    balance_rp = excluded.balance_rp,
                    updated_at = excluded.updated_at
                """,
                (user_id, player_name, xp, shifts, tier_id, balance, now),
            )
            self._conn.commit()
        return 200, {"ok": True, "revision": next_rev, "updated_at": now}

    def leaderboard(self, limit: int) -> list[dict[str, Any]]:
        limit = max(1, min(limit, int(DEFAULT_REMOTE_CONFIG["leaderboard"]["max_entries"])))
        with self._lock:
            rows = self._conn.execute(
                """
                SELECT player_name, xp, completed_shifts, tier_id, balance_rp, updated_at
                FROM leaderboard
                ORDER BY xp DESC, completed_shifts DESC, updated_at ASC
                LIMIT ?
                """,
                (limit,),
            ).fetchall()
        return [
            {
                "rank": idx + 1,
                "display_name": str(row["player_name"]),
                "xp": int(row["xp"]),
                "completed_shifts": int(row["completed_shifts"]),
                "tier_id": str(row["tier_id"]),
                "updated_at": str(row["updated_at"]),
            }
            for idx, row in enumerate(rows)
        ]

    def record_analytics(
        self,
        user: dict[str, Any] | None,
        installation_id: str,
        events: list[dict[str, Any]],
    ) -> tuple[int, dict[str, Any]]:
        if user is not None and not bool(user.get("analytics_consent", False)):
            return 403, error_body("consent_required", "Analytics consent is disabled for this account.")
        installation_n = installation_id.strip()
        if user is None and not (8 <= len(installation_n) <= 64):
            return 422, error_body("invalid_installation_id", "Anonymous analytics requires an installation id.")
        if len(events) > MAX_ANALYTICS_BATCH:
            return 422, error_body("too_many_events", f"Send at most {MAX_ANALYTICS_BATCH} events per batch.")
        clean: list[tuple[Any, ...]] = []
        now = utc_now()
        for event in events:
            if not isinstance(event, dict):
                return 422, error_body("invalid_event", "Every analytics event must be an object.")
            name = str(event.get("name", "")).strip()
            if not name or len(name) > 64:
                return 422, error_body("invalid_event", "Every analytics event needs a 1-64 character name.")
            properties = event.get("properties", {})
            if not isinstance(properties, dict):
                return 422, error_body("invalid_event", "Event properties must be an object.")
            client_ts = str(event.get("client_ts", ""))[:64]
            clean.append(
                (
                    str(user["id"]) if user else None,
                    installation_n or None,
                    name,
                    json.dumps(properties, separators=(",", ":"), ensure_ascii=False),
                    client_ts,
                    now,
                )
            )
        with self._lock:
            self._conn.executemany(
                "INSERT INTO analytics_events(user_id, installation_id, name, properties, client_ts, received_at) VALUES (?, ?, ?, ?, ?, ?)",
                clean,
            )
            self._conn.commit()
        return 200, {"ok": True, "accepted": len(clean)}

    def grant_purchase(self, user_id: str, platform: str, product_id: str, purchase_token: str) -> tuple[int, dict[str, Any]]:
        if product_id not in PRODUCT_CATALOG:
            return 422, error_body("unknown_product", "Unknown in-app product.")
        platform_n = platform.strip().lower()
        if platform_n == "sandbox":
            if not purchase_token.startswith("sandbox-purchase-") or len(purchase_token) < 24:
                return 422, error_body("invalid_test_token", "Sandbox purchases need a sandbox-purchase-* token.")
        elif platform_n in {"google", "apple"}:
            return 501, error_body(
                "verifier_not_configured",
                "Configure a store receipt verifier before enabling production purchases.",
            )
        else:
            return 422, error_body("invalid_platform", "Platform must be sandbox, google or apple.")
        digest = token_hash(purchase_token)
        now = utc_now()
        with self._lock:
            self._conn.execute(
                """
                INSERT INTO purchases(user_id, platform, product_id, token_hash, verified_at)
                VALUES (?, ?, ?, ?, ?)
                ON CONFLICT(user_id, platform, product_id) DO UPDATE SET
                    token_hash = excluded.token_hash,
                    verified_at = excluded.verified_at
                """,
                (user_id, platform_n, product_id, digest, now),
            )
            self._conn.commit()
        return 200, {
            "ok": True,
            "product_id": product_id,
            "entitlements": self.entitlements(user_id),
        }

    def entitlements(self, user_id: str) -> list[str]:
        with self._lock:
            rows = self._conn.execute("SELECT product_id FROM purchases WHERE user_id = ?", (user_id,)).fetchall()
        out: set[str] = set()
        for row in rows:
            out.update(PRODUCT_CATALOG[str(row["product_id"])]["entitlements"])
        return sorted(out)

    def purchase_list(self, user_id: str) -> list[dict[str, Any]]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT platform, product_id, verified_at FROM purchases WHERE user_id = ? ORDER BY verified_at",
                (user_id,),
            ).fetchall()
        return [
            {"platform": str(row["platform"]), "product_id": str(row["product_id"]), "verified_at": str(row["verified_at"])}
            for row in rows
        ]

    def export_account(self, user: dict[str, Any]) -> dict[str, Any]:
        with self._lock:
            event_count = int(
                self._conn.execute(
                    "SELECT COUNT(*) AS c FROM analytics_events WHERE user_id = ?",
                    (user["id"],),
                ).fetchone()["c"]
            )
        return {
            "ok": True,
            "service": SERVICE_NAME,
            "exported_at": utc_now(),
            "user": user,
            "cloud_save": self.get_save(user["id"]),
            "purchases": self.purchase_list(user["id"]),
            "entitlements": self.entitlements(user["id"]),
            "analytics_event_count": event_count,
        }

    def delete_account(self, user_id: str, password: str, installation_id: str = "") -> tuple[int, dict[str, Any]]:
        with self._lock:
            row = self._conn.execute("SELECT password_hash, password_salt FROM users WHERE id = ?", (user_id,)).fetchone()
            if row is None:
                return 404, error_body("not_found", "Account not found.")
            digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), bytes(row["password_salt"]), 210_000)
            if not hmac.compare_digest(digest, bytes(row["password_hash"])):
                return 403, error_body("invalid_password", "Password is incorrect.")
            self._conn.execute("DELETE FROM analytics_events WHERE user_id = ?", (user_id,))
            if installation_id:
                self._conn.execute(
                    "DELETE FROM analytics_events WHERE user_id IS NULL AND installation_id = ?",
                    (installation_id.strip(),),
                )
            self._conn.execute("DELETE FROM users WHERE id = ?", (user_id,))
            self._conn.commit()
        return 200, {"ok": True, "deleted": True}


def as_non_negative_int(value: Any) -> int:
    try:
        out = int(value)
    except (TypeError, ValueError):
        return 0
    return max(0, min(out, 1_000_000_000))


def error_body(code: str, message: str) -> dict[str, Any]:
    return {"ok": False, "error": code, "message": message}


class LiveOpsHTTPServer(ThreadingHTTPServer):
    daemon_threads = True
    allow_reuse_address = True

    def __init__(
        self,
        address: tuple[str, int],
        store: Store,
        allow_origin: str = "*",
        quiet: bool = False,
        rate_limits: dict[str, int] | None = None,
        support_contact: str = "",
    ) -> None:
        super().__init__(address, LiveOpsHandler)
        self.store = store
        self.allow_origin = allow_origin
        self.quiet = quiet
        self.rate_limits = {**DEFAULT_RATE_LIMITS, **(rate_limits or {})}
        self.rate_limiter = RateLimiter()
        self.support_contact = support_contact.strip()


class LiveOpsHandler(BaseHTTPRequestHandler):
    server: LiveOpsHTTPServer

    def log_message(self, fmt: str, *args: Any) -> None:
        # Keep access logs free of bodies and credentials.
        if getattr(self.server, "quiet", False):
            return
        print("%s - %s" % (self.address_string(), fmt % args))

    def _cors_headers(self) -> None:
        self.send_header("Access-Control-Allow-Origin", self.server.allow_origin)
        self.send_header("Access-Control-Allow-Headers", "Authorization, Content-Type")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")

    def _send_json(
        self,
        status: int,
        payload: dict[str, Any],
        extra_headers: dict[str, str] | None = None,
    ) -> None:
        raw = json.dumps(payload, separators=(",", ":"), ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self._cors_headers()
        for key, value in (extra_headers or {}).items():
            self.send_header(key, value)
        self.end_headers()
        self.wfile.write(raw)

    def _rate_allow(self, scope: str, bucket: str) -> bool:
        limit = int(self.server.rate_limits.get(bucket, 0))
        if limit <= 0:
            return True
        addr = self.client_address[0] if self.client_address else "unknown"
        allowed, retry_after = self.server.rate_limiter.check("%s:%s" % (scope, addr), limit, 60)
        if allowed:
            return True
        self._send_json(
            429,
            error_body("rate_limited", "Too many requests. Please try again shortly."),
            {"Retry-After": str(retry_after)},
        )
        return False

    def _account_rate_allow(self, user: dict[str, Any]) -> bool:
        limit = int(self.server.rate_limits.get("account_per_minute", 0))
        if limit <= 0:
            return True
        allowed, retry_after = self.server.rate_limiter.check("account:%s" % user["id"], limit, 60)
        if allowed:
            return True
        self._send_json(
            429,
            error_body("rate_limited", "Too many requests for this account. Please try again shortly."),
            {"Retry-After": str(retry_after)},
        )
        return False

    def _read_json(self) -> dict[str, Any] | None:
        try:
            length = int(self.headers.get("Content-Length", "0"))
        except ValueError:
            length = 0
        if length > MAX_BODY_BYTES:
            self._send_json(413, error_body("payload_too_large", "Request body is too large."))
            return None
        if length <= 0:
            self._send_json(422, error_body("invalid_json", "A JSON request body is required."))
            return None
        raw = self.rfile.read(length)
        try:
            parsed = json.loads(raw.decode("utf-8"))
        except (ValueError, UnicodeDecodeError):
            self._send_json(422, error_body("invalid_json", "Request body must be valid UTF-8 JSON."))
            return None
        if not isinstance(parsed, dict):
            self._send_json(422, error_body("invalid_json", "Request body must be a JSON object."))
            return None
        return parsed

    def _optional_user(self) -> tuple[dict[str, Any] | None, bool]:
        header = self.headers.get("Authorization", "")
        if not header:
            return None, True
        if not header.startswith("Bearer "):
            self._send_json(401, error_body("unauthorized", "Bearer token required."))
            return None, False
        token = header[len("Bearer ") :].strip()
        user = self.server.store.authenticate(token)
        if user is None:
            self._send_json(401, error_body("unauthorized", "Session is missing or expired."))
            return None, False
        if not self._account_rate_allow(user):
            return None, False
        return user, True

    def _require_user(self) -> dict[str, Any] | None:
        header = self.headers.get("Authorization", "")
        if not header.startswith("Bearer "):
            self._send_json(401, error_body("unauthorized", "Bearer token required."))
            return None
        user = self.server.store.authenticate(header[len("Bearer ") :].strip())
        if user is None:
            self._send_json(401, error_body("unauthorized", "Session is missing or expired."))
            return None
        if not self._account_rate_allow(user):
            return None
        return user

    def do_OPTIONS(self) -> None:  # noqa: N802 - BaseHTTPRequestHandler API
        self.send_response(204)
        self._cors_headers()
        self.end_headers()

    def do_GET(self) -> None:  # noqa: N802
        if not self._rate_allow("ip-all", "requests_per_minute"):
            return
        parsed = urlparse(self.path)
        path = parsed.path
        if path in {"/delete-account", "/delete-account/"}:
            try:
                page = (PUBLIC_DIR / "delete-account.html").read_text(encoding="utf-8")
            except OSError:
                self._send_json(500, error_body("page_unavailable", "The account-deletion page is not available."))
                return
            contact = (
                html.escape(self.server.support_contact)
                if self.server.support_contact
                else "Support contact is not configured for this reference deployment. "
                "Set ART_SUPPORT_CONTACT before publishing a production deletion route."
            )
            raw = page.replace("{{SUPPORT_CONTACT}}", contact).encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(raw)))
            self._cors_headers()
            self.send_header("Referrer-Policy", "no-referrer")
            self.send_header("X-Frame-Options", "DENY")
            self.send_header(
                "Content-Security-Policy",
                "default-src 'self'; img-src 'self' data:; style-src 'self' 'unsafe-inline'; "
                "script-src 'self' 'unsafe-inline'; connect-src 'self'; form-action 'self'; "
                "base-uri 'none'; frame-ancestors 'none'",
            )
            self.end_headers()
            self.wfile.write(raw)
            return
        if path == "/v1/health":
            self._send_json(
                200,
                {
                    "ok": True,
                    "service": SERVICE_NAME,
                    "version": SERVICE_VERSION,
                    "time": utc_now(),
                    "db": "ok" if self.server.store.ping() else "error",
                },
            )
            return
        if path == "/v1/config":
            self._send_json(200, {"ok": True, "service": SERVICE_NAME, "config": DEFAULT_REMOTE_CONFIG})
            return
        if path == "/v1/leaderboard":
            query = parse_qs(parsed.query)
            try:
                limit = int(query.get("limit", ["20"])[0])
            except ValueError:
                limit = 20
            self._send_json(200, {"ok": True, "entries": self.server.store.leaderboard(limit)})
            return
        if path == "/v1/cloud-save":
            user = self._require_user()
            if user is None:
                return
            self._send_json(200, self.server.store.get_save(user["id"]))
            return
        if path == "/v1/me":
            user = self._require_user()
            if user is None:
                return
            self._send_json(200, {"ok": True, "user": user})
            return
        if path == "/v1/entitlements":
            user = self._require_user()
            if user is None:
                return
            self._send_json(
                200,
                {
                    "ok": True,
                    "products": self.server.store.purchase_list(user["id"]),
                    "entitlements": self.server.store.entitlements(user["id"]),
                },
            )
            return
        if path == "/v1/me/export":
            user = self._require_user()
            if user is None:
                return
            self._send_json(200, self.server.store.export_account(user))
            return
        self._send_json(404, error_body("not_found", "Unknown endpoint."))

    def do_POST(self) -> None:  # noqa: N802
        if not self._rate_allow("ip-all", "requests_per_minute"):
            return
        parsed = urlparse(self.path)
        path = parsed.path
        if path in {"/v1/auth/register", "/v1/auth/login"} and not self._rate_allow("ip-auth", "auth_per_minute"):
            return
        body = self._read_json()
        if body is None:
            return
        if path == "/v1/auth/register":
            status, payload = self.server.store.register(
                str(body.get("email", "")),
                str(body.get("display_name", "")),
                str(body.get("password", "")),
            )
            self._send_json(status, payload)
            return
        if path == "/v1/auth/login":
            status, payload = self.server.store.login(str(body.get("email", "")), str(body.get("password", "")))
            self._send_json(status, payload)
            return
        if path == "/v1/auth/logout":
            header = self.headers.get("Authorization", "")
            if header.startswith("Bearer "):
                self.server.store.logout(header[len("Bearer ") :].strip())
            self._send_json(200, {"ok": True})
            return
        if path == "/v1/cloud-save":
            user = self._require_user()
            if user is None:
                return
            payload = body.get("payload", "")
            base_revision = as_non_negative_int(body.get("base_revision", 0))
            status, result = self.server.store.put_save(
                user["id"],
                payload,
                base_revision,
                str(body.get("client_updated_at", "")),
            )
            self._send_json(status, result)
            return
        if path == "/v1/analytics/batch":
            user, ok = self._optional_user()
            if not ok:
                return
            if body.get("consent") is not True:
                self._send_json(422, error_body("consent_required", "Analytics cannot be sent without consent."))
                return
            events = body.get("events", [])
            if not isinstance(events, list):
                self._send_json(422, error_body("invalid_events", "Events must be a list."))
                return
            if user is None:
                return_status, result = self.server.store.record_analytics(None, str(body.get("installation_id", "")), events)
            else:
                return_status, result = self.server.store.record_analytics(user, str(body.get("installation_id", "")), events)
            self._send_json(return_status, result)
            return
        if path == "/v1/consent":
            user = self._require_user()
            if user is None:
                return
            if not isinstance(body.get("analytics"), bool):
                self._send_json(422, error_body("invalid_consent", "analytics must be true or false."))
                return
            status, result = self.server.store.update_consent(user["id"], bool(body["analytics"]))
            self._send_json(status, result)
            return
        if path == "/v1/purchase/verify":
            user = self._require_user()
            if user is None:
                return
            status, result = self.server.store.grant_purchase(
                user["id"],
                str(body.get("platform", "")),
                str(body.get("product_id", "")),
                str(body.get("purchase_token", "")),
            )
            self._send_json(status, result)
            return
        if path == "/v1/account/delete":
            user = self._require_user()
            if user is None:
                return
            status, result = self.server.store.delete_account(
                user["id"],
                str(body.get("password", "")),
                str(body.get("installation_id", "")),
            )
            self._send_json(status, result)
            return
        self._send_json(404, error_body("not_found", "Unknown endpoint."))

    def do_PUT(self) -> None:  # noqa: N802
        if not self._rate_allow("ip-all", "requests_per_minute"):
            return
        if urlparse(self.path).path != "/v1/cloud-save":
            self._send_json(404, error_body("not_found", "Unknown endpoint."))
            return
        body = self._read_json()
        if body is None:
            return
        user = self._require_user()
        if user is None:
            return
        status, result = self.server.store.put_save(
            user["id"],
            body.get("payload", ""),
            as_non_negative_int(body.get("base_revision", 0)),
            str(body.get("client_updated_at", "")),
        )
        self._send_json(status, result)

    def do_DELETE(self) -> None:  # noqa: N802
        if not self._rate_allow("ip-all", "requests_per_minute"):
            return
        if urlparse(self.path).path != "/v1/account":
            self._send_json(404, error_body("not_found", "Unknown endpoint."))
            return
        user = self._require_user()
        if user is None:
            return
        body = self._read_json()
        if body is None:
            return
        status, result = self.server.store.delete_account(
            user["id"],
            str(body.get("password", "")),
            str(body.get("installation_id", "")),
        )
        self._send_json(status, result)


def create_server(
    host: str = "127.0.0.1",
    port: int = 8787,
    db_path: str | Path | None = None,
    allow_origin: str = "*",
    quiet: bool = False,
    rate_limits: dict[str, int] | None = None,
    support_contact: str = "",
) -> LiveOpsHTTPServer:
    if db_path is None:
        db_path = Path(__file__).resolve().parent / "data" / "art_live_ops.sqlite3"
    store = Store(db_path)
    return LiveOpsHTTPServer(
        (host, port),
        store,
        allow_origin=allow_origin,
        quiet=quiet,
        rate_limits=rate_limits,
        support_contact=support_contact,
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Run the ART Simulator reference live-ops server.")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8787)
    parser.add_argument("--db", default=str(Path(__file__).resolve().parent / "data" / "art_live_ops.sqlite3"))
    parser.add_argument("--allow-origin", default="*")
    parser.add_argument("--support-contact", default=os.environ.get("ART_SUPPORT_CONTACT", ""))
    parser.add_argument("--requests-per-minute", type=int, default=DEFAULT_RATE_LIMITS["requests_per_minute"])
    parser.add_argument("--auth-per-minute", type=int, default=DEFAULT_RATE_LIMITS["auth_per_minute"])
    parser.add_argument("--account-per-minute", type=int, default=DEFAULT_RATE_LIMITS["account_per_minute"])
    args = parser.parse_args(argv)
    httpd = create_server(
        args.host,
        args.port,
        args.db,
        args.allow_origin,
        rate_limits={
            "requests_per_minute": args.requests_per_minute,
            "auth_per_minute": args.auth_per_minute,
            "account_per_minute": args.account_per_minute,
        },
        support_contact=args.support_contact,
    )
    print(f"{SERVICE_NAME} {SERVICE_VERSION} listening on http://{args.host}:{httpd.server_address[1]}")
    print(f"Public account-deletion page: http://{args.host}:{httpd.server_address[1]}/delete-account")
    print("Reference API only. Put behind TLS and real provider verification before production.")
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        httpd.shutdown()
        httpd.server_close()
        httpd.store.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
