#!/usr/bin/env python3
"""Unified 8-Suite Release QA Gate & Scorecard Generator for ART Simulator."""
from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys
from pathlib import Path
from typing import Any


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


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=".")
    ap.add_argument("--url", default="https://game.shr.co.id")
    ap.add_argument("--skip-live-web", action="store_true")
    ap.add_argument("--skip-vision", action="store_true")
    ap.add_argument("--report", default="")
    args = ap.parse_args(argv)

    root = Path(args.root).resolve()
    if str(root) not in sys.path:
        sys.path.insert(0, str(root))
    godot = os.environ.get("GODOT_BIN", "/home/ubuntu/.local/bin/godot4")
    suites: dict[str, dict[str, Any]] = {}

    # 0. Unit tests (Godot TDD + Smoke + Vitest + Python QA unit tests)
    rc_gd, out_gd = _run_cmd([godot, "--headless", "--path", str(root / "godot"), "--script", "res://tests/run_tests.gd"], root)
    rc_sm, out_sm = _run_cmd([godot, "--headless", "--path", str(root / "godot"), "--", "--smoke-test"], root)
    rc_vt, out_vt = _run_cmd(["npm", "test"], root)
    rc_py, out_py = _run_cmd([sys.executable, "-m", "unittest", "tests/test_qa_gate.py"], root)
    suites["unit_and_smoke"] = {
        "passed": (rc_gd == 0 and rc_sm == 0 and rc_vt == 0 and rc_py == 0),
        "godot_tdd_rc": rc_gd,
        "smoke_rc": rc_sm,
        "vitest_rc": rc_vt,
        "py_unittest_rc": rc_py,
        "summary": [l for l in out_gd.splitlines() if "GODOT TDD RESULT" in l] + [l for l in out_sm.splitlines() if "SMOKE TEST" in l],
    }

    # 1 via Godot OpenGL3 (xvfb-run) --perf-only; 3,4,5,6,8 via --headless --ui-only
    rc_qm_ui, out_qm_ui = _run_cmd(
        [godot, "--headless", "--path", str(root / "godot"), "--script", "res://tests/run_qa_metrics.gd", "--", "--ui-only"],
        root,
        timeout=90,
    )
    rc_qm_pf, out_qm_pf = _run_cmd(
        [
            "xvfb-run", "-a", "-s", "-screen 0 1280x720x24",
            godot, "--rendering-driver", "opengl3", "--path", str(root / "godot"),
            "--script", "res://tests/run_qa_metrics.gd", "--", "--perf-only",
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
        vis_dir = Path(os.environ.get("TMPDIR", "/home/ubuntu/.hermes/profiles/dsa-commerce/cache/scratch")) / "qa_vision"
        vis_dir.mkdir(parents=True, exist_ok=True)
        rc_cap, out_cap = _run_cmd(
            [
                "xvfb-run", "-a", "-s", "-screen 0 1280x720x24",
                godot, "--rendering-driver", "opengl3", "--path", str(root / "godot"),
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

    print("\n================ ART SIMULATOR 8-SUITE QA SCORECARD ================")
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
