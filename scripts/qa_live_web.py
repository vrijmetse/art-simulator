#!/usr/bin/env python3
"""Suite 7 — Live Web, Cache Headers, Service Worker & Snap-Safe Headless Chromium CDP QA."""
from __future__ import annotations

import argparse
import base64
import hashlib
import json
import os
import shutil
import socket
import struct
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any


class SimpleCDPClient:
    """Minimal RFC 6455 stdlib WebSocket client for Chromium CDP."""

    def __init__(self, ws_url: str, timeout: float = 15.0) -> None:
        if not ws_url.startswith("ws://"):
            raise ValueError(f"Unsupported ws_url: {ws_url}")
        rest = ws_url[5:]
        host_port, path = rest.split("/", 1)
        path = "/" + path
        host, port_s = host_port.split(":")
        self.sock = socket.create_connection((host, int(port_s)), timeout=timeout)
        key = base64.b64encode(os.urandom(16)).decode("ascii")
        req = (
            f"GET {path} HTTP/1.1\r\n"
            f"Host: {host_port}\r\n"
            "Upgrade: websocket\r\n"
            "Connection: Upgrade\r\n"
            f"Sec-WebSocket-Key: {key}\r\n"
            "Sec-WebSocket-Version: 13\r\n\r\n"
        )
        self.sock.sendall(req.encode("ascii"))
        buf = b""
        while b"\r\n\r\n" not in buf:
            chunk = self.sock.recv(4096)
            if not chunk:
                raise RuntimeError("WebSocket handshake closed")
            buf += chunk
        if b"101 " not in buf.split(b"\r\n", 1)[0]:
            raise RuntimeError(f"WebSocket upgrade failed: {buf[:120]!r}")
        self._msg_id = 0
        self._rx = buf.split(b"\r\n\r\n", 1)[1]

    def _read_exact(self, n: int) -> bytes:
        while len(self._rx) < n:
            chunk = self.sock.recv(65536)
            if not chunk:
                raise RuntimeError("WebSocket stream EOF")
            self._rx += chunk
        out = self._rx[:n]
        self._rx = self._rx[n:]
        return out

    def _send_frame(self, payload: bytes) -> None:
        mask = os.urandom(4)
        length = len(payload)
        header = bytearray([0x81])
        if length < 126:
            header.append(0x80 | length)
        elif length < 65536:
            header.append(0x80 | 126)
            header.extend(struct.pack(">H", length))
        else:
            header.append(0x80 | 127)
            header.extend(struct.pack(">Q", length))
        header.extend(mask)
        masked = bytes(b ^ mask[i % 4] for i, b in enumerate(payload))
        self.sock.sendall(bytes(header) + masked)

    def _recv_frame(self) -> dict[str, Any] | None:
        while True:
            b1, b2 = self._read_exact(2)
            opcode = b1 & 0x0F
            length = b2 & 0x7F
            if length == 126:
                length = struct.unpack(">H", self._read_exact(2))[0]
            elif length == 127:
                length = struct.unpack(">Q", self._read_exact(8))[0]
            if b2 & 0x80:
                mask = self._read_exact(4)
                raw = bytes(c ^ mask[i % 4] for i, c in enumerate(self._read_exact(length)))
            else:
                raw = self._read_exact(length)
            if opcode == 0x8:
                return None
            if opcode == 0x9:  # ping -> pong
                mask = os.urandom(4)
                plen = len(raw)
                if plen < 126:
                    pong = bytearray([0x8A, 0x80 | plen])
                    pong.extend(mask)
                    pong.extend(bytes(c ^ mask[i % 4] for i, c in enumerate(raw)))
                    self.sock.sendall(bytes(pong))
                continue
            if opcode == 0x1:
                return json.loads(raw.decode("utf-8"))

    def call(self, method: str, params: dict[str, Any] | None = None) -> dict[str, Any]:
        self._msg_id += 1
        mid = self._msg_id
        self._send_frame(json.dumps({"id": mid, "method": method, "params": params or {}}).encode("utf-8"))
        deadline = time.monotonic() + 45.0
        events: list[dict[str, Any]] = []
        while time.monotonic() < deadline:
            msg = self._recv_frame()
            if msg is None:
                break
            if msg.get("id") == mid:
                res = msg.get("result", {})
                res["_events"] = events
                return res
            events.append(msg)
        return {"_events": events}

    def close(self) -> None:
        try:
            self.sock.close()
        except Exception:
            pass


def compute_4g_eta_s(wire_bytes: int, mbps: float = 12.0) -> float:
    if wire_bytes <= 0 or mbps <= 0.0:
        return 0.0
    bytes_per_s = (mbps * 1_000_000.0) / 8.0
    return round(float(wire_bytes) / bytes_per_s, 2)


def _stream_compressed_size(url: str, timeout: float = 60.0) -> tuple[int, int, str]:
    req = urllib.request.Request(
        url,
        method="GET",
        headers={"User-Agent": "ART-QA-Gate/1.0", "Accept-Encoding": "gzip, br"},
    )
    total = 0
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        enc = str(resp.headers.get("Content-Encoding", "identity"))
        while True:
            chunk = resp.read(65536)
            if not chunk:
                break
            total += len(chunk)
        return int(resp.status), total, enc


def _http_probe(url: str, method: str = "GET") -> tuple[int, dict[str, str], bytes]:
    req = urllib.request.Request(
        url,
        method=method,
        headers={"User-Agent": "ART-QA-Gate/1.0", "Accept-Encoding": "identity"},
    )
    with urllib.request.urlopen(req, timeout=25) as resp:
        hdrs = {k.lower(): v for k, v in resp.headers.items()}
        body = b"" if method == "HEAD" else resp.read()
        return int(resp.status), hdrs, body


def _pick_free_port() -> int:
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return int(s.getsockname()[1])


def audit_live_web(base_url: str, timeout_s: float = 45.0) -> dict[str, Any]:
    base = base_url.rstrip("/")
    violations: list[str] = []
    metrics: dict[str, Any] = {"url": base}

    # 1. HTTP & PWA asset verification
    try:
        st_idx, hdr_idx, body_idx = _http_probe(f"{base}/?qa_bust={int(time.time())}")
        metrics["index_status"] = st_idx
        metrics["index_cache_control"] = hdr_idx.get("cache-control", "")
        if st_idx != 200:
            violations.append(f"GET / returned {st_idx}")
        if b"<canvas" not in body_idx.lower():
            violations.append("GET / missing <canvas> tag")
    except Exception as exc:
        violations.append(f"GET / failed: {exc}")

    try:
        st_pck, wire_bytes, wire_enc = _stream_compressed_size(f"{base}/index.pck", timeout=60.0)
        metrics["pck_status"] = st_pck
        metrics["pck_wire_bytes"] = wire_bytes
        metrics["pck_encoding"] = wire_enc
        metrics["pck_4g_eta_s"] = compute_4g_eta_s(wire_bytes, mbps=12.0)
        if st_pck != 200:
            violations.append(f"GET /index.pck returned {st_pck}")
        if wire_bytes > 95 * 1024 * 1024:
            violations.append(f"Live /index.pck wire payload exceeds 95 MB: {wire_bytes}")
    except Exception as exc:
        violations.append(f"GET /index.pck failed: {exc}")

    try:
        st_sw, _, body_sw = _http_probe(f"{base}/index.service.worker.js")
        sw_txt = body_sw.decode("utf-8", errors="replace")
        metrics["sw_status"] = st_sw
        metrics["sw_has_skip_waiting"] = "skipWaiting" in sw_txt
        metrics["sw_has_clients_claim"] = "clients.claim" in sw_txt
        if st_sw != 200:
            violations.append(f"GET /index.service.worker.js returned {st_sw}")
        if not metrics["sw_has_skip_waiting"] or not metrics["sw_has_clients_claim"]:
            violations.append("Service worker missing skipWaiting / clients.claim")
    except Exception as exc:
        violations.append(f"GET /index.service.worker.js failed: {exc}")

    # 2. Snap-safe Headless Chromium CDP check
    chromium_bin = shutil.which("chromium") or shutil.which("chromium-browser") or "/snap/bin/chromium"
    real_home = Path(os.environ.get("HERMES_REAL_HOME") or os.path.expanduser("~"))
    profile_dir = real_home / f"qa_chromium_profile_{os.getpid()}"
    profile_dir.mkdir(parents=True, exist_ok=True)
    port = _pick_free_port()
    proc: subprocess.Popen[bytes] | None = None
    cdp: SimpleCDPClient | None = None
    t0 = time.monotonic()
    try:
        proc = subprocess.Popen(
            [
                chromium_bin,
                "--headless=new",
                "--no-sandbox",
                "--disable-gpu-sandbox",
                "--use-gl=angle",
                "--use-angle=swiftshader",
                "--enable-webgl",
                "--ignore-gpu-blocklist",
                f"--remote-debugging-port={port}",
                f"--user-data-dir={profile_dir}",
                "--window-size=1280,720",
                f"{base}/?qa_cdp={int(time.time())}",
            ],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        ws_url = ""
        for _ in range(40):
            try:
                with urllib.request.urlopen(f"http://127.0.0.1:{port}/json/list", timeout=2) as r:
                    targets = json.loads(r.read().decode("utf-8"))
                for t in targets:
                    if t.get("type") == "page" and t.get("webSocketDebuggerUrl"):
                        ws_url = t["webSocketDebuggerUrl"]
                        break
                if ws_url:
                    break
            except Exception:
                time.sleep(0.3)
        if not ws_url:
            violations.append("Chromium CDP failed to expose page WebSocket target")
        else:
            cdp = SimpleCDPClient(ws_url, timeout=75.0)
            cdp.call("Runtime.enable")
            cdp.call("Log.enable")
            cdp.call("Network.enable")
            time.sleep(15.0)
            canvas_ready = False
            console_errors: list[str] = []
            http_errors: list[str] = []
            deadline = time.monotonic() + timeout_s
            while time.monotonic() < deadline:
                ev_res = cdp.call(
                    "Runtime.evaluate",
                    {
                        "expression": (
                            "(() => { const c = document.querySelector('canvas');"
                            " return {w: c ? c.width : 0, h: c ? c.height : 0, title: document.title}; })()"
                        ),
                        "returnByValue": True,
                    },
                )
                for ev in ev_res.get("_events", []):
                    if ev.get("method") == "Runtime.exceptionThrown":
                        console_errors.append(str(ev.get("params", {}))[:160])
                    elif ev.get("method") == "Log.entryAdded":
                        entry = ev.get("params", {}).get("entry", {})
                        if entry.get("level") == "error":
                            console_errors.append(str(entry.get("text", ""))[:160])
                    elif ev.get("method") == "Network.responseReceived":
                        resp_o = ev.get("params", {}).get("response", {})
                        if int(resp_o.get("status", 200)) >= 400 and "favicon" not in str(resp_o.get("url", "")):
                            http_errors.append(f"{resp_o.get('status')} {resp_o.get('url')}")
                val = ev_res.get("result", {}).get("value", {})
                if isinstance(val, dict) and int(val.get("w", 0)) > 300 and int(val.get("h", 0)) > 150:
                    metrics["canvas_w"] = int(val["w"])
                    metrics["canvas_h"] = int(val["h"])
                    metrics["cold_load_s"] = round(time.monotonic() - t0, 2)
                    canvas_ready = True
                    break
                time.sleep(1.5)
            # Real Mobile Portrait 390x844 check via dedicated --window-size=390,844 pass (reusing warmed SW profile)
            if canvas_ready:
                cdp.close()
                cdp = None
                proc.terminate()
                try:
                    proc.wait(timeout=5)
                except Exception:
                    proc.kill()
                proc = None
                m_port = _pick_free_port()
                proc = subprocess.Popen(
                    [
                        chromium_bin,
                        "--headless=new",
                        "--no-sandbox",
                        "--disable-gpu-sandbox",
                        "--use-gl=angle",
                        "--use-angle=swiftshader",
                        "--enable-webgl",
                        "--ignore-gpu-blocklist",
                        f"--remote-debugging-port={m_port}",
                        f"--user-data-dir={profile_dir}",
                        "--window-size=390,844",
                        f"{base}/?qa_mob={int(time.time())}",
                    ],
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                )
                m_ws = ""
                for _ in range(30):
                    try:
                        with urllib.request.urlopen(f"http://127.0.0.1:{m_port}/json/list", timeout=2) as mr:
                            m_targets = json.loads(mr.read().decode("utf-8"))
                        for mt in m_targets:
                            if mt.get("type") == "page" and mt.get("webSocketDebuggerUrl"):
                                m_ws = mt["webSocketDebuggerUrl"]
                                break
                        if m_ws:
                            break
                    except Exception:
                        time.sleep(0.3)
                if not m_ws:
                    violations.append("Mobile 390x844 Chromium CDP failed to open target")
                else:
                    cdp = SimpleCDPClient(m_ws, timeout=75.0)
                    cdp.call("Runtime.enable")
                    time.sleep(15.0)
                    mob_ok = False
                    m_dead = time.monotonic() + timeout_s
                    while time.monotonic() < m_dead:
                        mr_eval = cdp.call(
                            "Runtime.evaluate",
                            {
                                "expression": "(() => { const c = document.querySelector('canvas'); return {w: c ? c.clientWidth : 0, h: c ? c.clientHeight : 0, cw: c ? c.width : 0, ch: c ? c.height : 0}; })()",
                                "returnByValue": True,
                            },
                        )
                        mv = mr_eval.get("result", {}).get("value", {})
                        if isinstance(mv, dict) and int(mv.get("cw", 0)) >= 300 and int(mv.get("ch", 0)) >= 600:
                            metrics["mobile_canvas_css_w"] = int(mv.get("w", 0))
                            metrics["mobile_canvas_css_h"] = int(mv.get("h", 0))
                            metrics["mobile_canvas_w"] = int(mv.get("cw", 0))
                            metrics["mobile_canvas_h"] = int(mv.get("ch", 0))
                            mob_ok = True
                            break
                        time.sleep(1.5)
                    if not mob_ok:
                        violations.append("Mobile 390x844 WebGL canvas did not initialize cleanly")
            metrics["console_errors"] = console_errors
            metrics["http_errors"] = http_errors
            if not canvas_ready:
                violations.append(f"WebGL canvas did not initialize >300x150 within {timeout_s}s")
            if console_errors:
                violations.append(f"Chromium console/runtime errors: {console_errors[:3]}")
            if http_errors:
                violations.append(f"HTTP >=400 asset errors: {http_errors[:3]}")
    except Exception as exc:
        import traceback
        violations.append(f"Chromium CDP check failed: {exc} | {traceback.format_exc().splitlines()[-3:]}")
    finally:
        if cdp is not None:
            cdp.close()
        if proc is not None:
            proc.terminate()
            try:
                proc.wait(timeout=5)
            except Exception:
                proc.kill()
        shutil.rmtree(profile_dir, ignore_errors=True)

    metrics["passed"] = len(violations) == 0
    metrics["violations"] = violations
    return metrics


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--url", default="https://game.shr.co.id")
    ap.add_argument("--timeout", type=float, default=45.0)
    ap.add_argument("--json-out", default="")
    args = ap.parse_args(argv)
    rep = audit_live_web(args.url, timeout_s=args.timeout)
    if args.json_out:
        Path(args.json_out).write_text(json.dumps(rep, indent=2), encoding="utf-8")
    print(
        f"SUITE_7_LIVE_WEB passed={rep['passed']} status={rep.get('index_status')} "
        f"canvas={rep.get('canvas_w', 0)}x{rep.get('canvas_h', 0)} "
        f"load_s={rep.get('cold_load_s')} violations={len(rep['violations'])}"
    )
    for v in rep["violations"]:
        print("  VIOLATION:", v)
    return 0 if rep["passed"] else 1


if __name__ == "__main__":
    sys.exit(main())
