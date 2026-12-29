#!/usr/bin/env python3
"""Unified release QA gate & scorecard generator for ART Simulator."""
from __future__ import annotations

import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
import threading
from pathlib import Path
from typing import Any


def resolve_godot_bin(explicit: str = "") -> str:
    """Resolve an existing Godot executable portably.

    Precedence: explicit argument, GODOT_BIN, godot4/godot on PATH, then the
    legacy Linux profile path for backwards compatibility.
    """
    if explicit:
        return explicit
    env_bin = os.environ.get("GODOT_BIN", "").strip()
    if env_bin:
        return env_bin
    for name in ("godot4", "godot"):
        found = shutil.which(name)
        if found:
            return found
    return "/home/ubuntu/.local/bin/godot4"


def rendered_command_prefix() -> list[str]:
    """Wrap GUI-requiring Godot runs in xvfb only when Linux needs a display."""
    if sys.platform.startswith("linux") and not os.environ.get("DISPLAY") and shutil.which("xvfb-run"):
        return ["xvfb-run", "-a", "-s", "-screen 0 1280x720x24"]
    return []


def build_scorecard(suites: dict[str, dict[str, Any]]) -> dict[str, Any]:
    overall = all(bool(s.get("passed", False)) for s in suites.values()) and len(suites) > 0
    failed = [k for k, v in suites.items() if not bool(v.get("passed", False))]
    return {
        "overall_passed": overall,
        "suite_count": len(suites),
        "failed_suites": failed,
        "suites": suites,
    }


def _run_cmd(cmd: list[str], cwd: Path, timeout: int = 240) -> tuple[int, str]:
    proc = subprocess.run(cmd, cwd=str(cwd), capture_output=True, text=True, timeout=timeout)
    out = (proc.stdout or "") + ("\n" + proc.stderr if proc.stderr else "")
    return int(proc.returncode), out.strip()


def _run_rendered_cmd(cmd: list[str], cwd: Path, timeout: int = 240) -> tuple[int, str]:
    """Run a renderer-dependent check without showing a window on macOS."""
    from scripts.quiet_render import run_rendered

    return run_rendered(cmd, cwd, timeout)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=".")
    ap.add_argument("--url", default="https://game.shr.co.id")
    ap.add_argument("--skip-live-web", action="store_true")
    ap.add_argument("--skip-vision", action="store_true")
    ap.add_argument("--godot-bin", default="", help="Godot 4.7.2 executable (else GODOT_BIN or PATH)")
    ap.add_argument("--perf-strict", action="store_true", help="enforce 11.2 ms avg / 16.7 ms p95 on reference hardware")
    ap.add_argument("--report", default="")
    args = ap.parse_args(argv)

    root = Path(args.root).resolve()
    if str(root) not in sys.path:
        sys.path.insert(0, str(root))
    godot = resolve_godot_bin(args.godot_bin)
    suites: dict[str, dict[str, Any]] = {}

    # 0. Import + unit tests (Godot TDD + Smoke + Vitest + Python QA unit tests)
    rc_import, out_import = _run_cmd(
        [godot, "--headless", "--path", str(root / "godot"), "--import"],
        root,
        timeout=300,
    )
    rc_gd, out_gd = _run_cmd([godot, "--headless", "--path", str(root / "godot"), "--script", "res://tests/run_tests.gd"], root)
    rc_sm, out_sm = _run_cmd([godot, "--headless", "--path", str(root / "godot"), "--", "--smoke-test"], root)
    rc_vt, out_vt = _run_cmd(["npm", "test"], root)
    rc_py, out_py = _run_cmd(
        [sys.executable, "-m", "unittest", "discover", "-s", "tests", "-p", "test_*.py"],
        root,
    )
    suites["unit_and_smoke"] = {
        "passed": (rc_import == 0 and rc_gd == 0 and rc_sm == 0 and rc_vt == 0 and rc_py == 0),
        "godot_import_rc": rc_import,
        "godot_tdd_rc": rc_gd,
        "smoke_rc": rc_sm,
        "vitest_rc": rc_vt,
        "py_unittest_rc": rc_py,
        "summary": [l for l in out_gd.splitlines() if "GODOT TDD RESULT" in l] + [l for l in out_sm.splitlines() if "SMOKE TEST" in l],
    }

    # 0b. Live-ops client integration: Godot HTTP client against the reference service.
    live_httpd = None
    live_thread = None
    live_tmp = None
    try:
        from services.live_ops.server import create_server as create_live_ops_server

        live_tmp = tempfile.TemporaryDirectory(prefix="art-liveops-")
        live_httpd = create_live_ops_server(
            "127.0.0.1",
            0,
            os.path.join(live_tmp.name, "live_ops.sqlite3"),
            quiet=True,
        )
        live_thread = threading.Thread(target=live_httpd.serve_forever, daemon=True)
        live_thread.start()
        live_url = "http://127.0.0.1:%d" % live_httpd.server_address[1]
        rc_live, out_live = _run_cmd(
            [
                godot, "--headless", "--path", str(root / "godot"),
                "--script", "res://tests/live_ops_client_smoke.gd", "--", "--url=" + live_url,
            ],
            root,
            timeout=120,
        )
        live_lines = [
            line for line in out_live.splitlines()
            if "LIVE_OPS_CLIENT_SMOKE" in line or "LIVE OPS CLIENT FAIL" in line
        ]
        suites["suite_12_live_ops_client"] = {
            "passed": rc_live == 0 and "LIVE_OPS_CLIENT_SMOKE PASS" in out_live,
            "rc": rc_live,
            "summary": live_lines[-8:],
        }
    except Exception as exc:  # pragma: no cover - depends on local service/runtime
        suites["suite_12_live_ops_client"] = {
            "passed": False,
            "violations": [f"live-ops client integration could not run: {exc}"],
        }
    finally:
        if live_httpd is not None:
            live_httpd.shutdown()
            if live_thread is not None:
                live_thread.join(timeout=5)
            live_httpd.server_close()
            live_httpd.store.close()
        if live_tmp is not None:
            live_tmp.cleanup()

    # 1 via Godot OpenGL3 --perf-only (xvfb-run on Linux; hidden app on macOS).
    # 3,4,5,6,8 stay truly headless via --ui-only.
    rc_qm_ui, out_qm_ui = _run_cmd(
        [godot, "--headless", "--path", str(root / "godot"), "--script", "res://tests/run_qa_metrics.gd", "--", "--ui-only"],
        root,
        timeout=90,
    )
    rc_qm_pf, out_qm_pf = _run_rendered_cmd(
        [
            *rendered_command_prefix(),
            godot, "--rendering-driver", "opengl3", "--audio-driver", "Dummy", "--path", str(root / "godot"),
            "--script", "res://tests/run_qa_metrics.gd", "--", "--perf-only",
            *(["--perf-strict"] if args.perf_strict else []),
        ],
        root,
        timeout=240,
    )
    for raw_out in (out_qm_pf, out_qm_ui):
        for line in raw_out.splitlines():
            if line.startswith("QA_METRICS_JSON:"):
                payload = json.loads(line.split("QA_METRICS_JSON:", 1)[1])
                for k, v in payload.get("suites", {}).items():
                    suites[k] = v
                break
    if "suite_1_performance" not in suites:
        suites["suite_1_performance"] = {"passed": False, "violations": [f"--perf-only exited rc={rc_qm_pf} without QA_METRICS_JSON"]}
    if "suite_3_ui_layout" not in suites:
        suites["suite_3_ui_layout"] = {"passed": False, "violations": [f"--ui-only exited rc={rc_qm_ui} without QA_METRICS_JSON"]}

    # 2. Asset & Bundle Audit
    from scripts.qa_assets_audit import audit_project
    suites["suite_2_assets"] = audit_project(root)

    # 7. Live Web & PWA Check
    if not args.skip_live_web:
        from scripts.qa_live_web import audit_live_web
        suites["suite_7_live_web"] = audit_live_web(args.url)

    # 10. Multi-Scene Vision AI Audit (xvfb capture + Gemini Vision scoring)
    if not args.skip_vision:
        vis_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir())) / "qa_vision"
        vis_dir.mkdir(parents=True, exist_ok=True)
        rc_cap, out_cap = _run_rendered_cmd(
            [
                *rendered_command_prefix(),
                godot, "--rendering-driver", "opengl3", "--audio-driver", "Dummy", "--path", str(root / "godot"),
                "--script", "res://tests/capture_qa_scenes.gd", "--", "--out", str(vis_dir),
            ],
            root,
            timeout=180,
        )
        if rc_cap != 0:
            suites["suite_10_visual_ai"] = {"passed": False, "violations": [f"capture_qa_scenes exited {rc_cap}"]}
        else:
            from scripts.qa_vision_audit import score_screenshots_with_gemini
            suites["suite_10_visual_ai"] = score_screenshots_with_gemini(vis_dir, min_score=8.5)

    scorecard = build_scorecard(suites)
    if args.report:
        Path(args.report).write_text(json.dumps(scorecard, indent=2), encoding="utf-8")

    print("\n================ ART SIMULATOR QA SCORECARD ================")
    for name, data in suites.items():
        status = "PASS" if data.get("passed") else "FAIL"
        v_cnt = len(data.get("violations", [])) if isinstance(data.get("violations"), list) else 0
        print(f"  [{status}] {name} (violations={v_cnt})")
        if not data.get("passed"):
            for v in (data.get("violations") or [])[:5]:
                print(f"         -> {v}")
    print(f"OVERALL: {'PASS' if scorecard['overall_passed'] else 'FAIL'} ({scorecard['suite_count']} suites)")
    print("====================================================================")
    return 0 if scorecard["overall_passed"] else 1


if __name__ == "__main__":
    sys.exit(main())
