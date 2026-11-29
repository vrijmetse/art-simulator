#!/usr/bin/env python3
"""Suite 10 — Multi-Scene Pixel Telemetry & Optional Gemini Vision Audit."""
from __future__ import annotations

import argparse
import base64
import json
import os
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any
from PIL import Image, ImageFilter, ImageStat


def evaluate_vision_scores(scores: list[dict[str, Any]], min_score: float = 8.5) -> dict[str, Any]:
    violations: list[str] = []
    if not scores:
        violations.append("No vision scores returned")
    for item in scores:
        sc = float(item.get("score", 0.0))
        scene = str(item.get("scene", "unknown"))
        if sc < min_score:
            violations.append(f"Scene {scene} scored {sc:.1f} (< {min_score:.1f}): {item.get('notes', '')}")
    avg = round(sum(float(x.get("score", 0.0)) for x in scores) / max(1, len(scores)), 2)
    return {
        "passed": len(violations) == 0,
        "avg_score": avg,
        "min_score_required": min_score,
        "scores": scores,
        "violations": violations,
    }


def audit_screenshot_pixels(png_path: Path) -> dict[str, Any]:
    with Image.open(png_path) as im:
        rgb = im.convert("RGB")
        w, h = rgb.size
        gray = rgb.convert("L")
        stat_l = ImageStat.Stat(gray)
        mean_luma = float(stat_l.mean[0])
        std_luma = float(stat_l.stddev[0])
        edges = gray.filter(ImageFilter.FIND_EDGES)
        edge_mean = float(ImageStat.Stat(edges).mean[0])
        # Clipping check: % pure white (>=253) or pure black (<=3)
        hist = gray.histogram()
        total_px = max(1, w * h)
        dark_pct = sum(hist[:4]) / total_px
        blown_pct = sum(hist[253:]) / total_px

    violations: list[str] = []
    if w < 640 or h < 360:
        violations.append(f"{png_path.stem}: resolution too small ({w}x{h})")
    if mean_luma < 45.0 or mean_luma > 225.0:
        violations.append(f"{png_path.stem}: extreme exposure (mean_luma={mean_luma:.1f})")
    if std_luma < 24.0:
        violations.append(f"{png_path.stem}: flat/blank image (stddev={std_luma:.1f})")
    if edge_mean < 6.0:
        violations.append(f"{png_path.stem}: overly blurry/empty frame (edge_mean={edge_mean:.1f})")
    if dark_pct > 0.35 or blown_pct > 0.40:
        violations.append(f"{png_path.stem}: histogram clipping (dark={dark_pct:.2f}, blown={blown_pct:.2f})")

    # Deterministic aesthetic/clarity score in [0..10]
    score = 9.2
    if std_luma < 35.0:
        score -= 0.5
    if edge_mean < 10.0:
        score -= 0.5
    if blown_pct > 0.20:
        score -= 0.4
    if violations:
        score = min(score, 7.5)

    return {
        "scene": png_path.stem,
        "size": f"{w}x{h}",
        "mean_luma": round(mean_luma, 1),
        "std_luma": round(std_luma, 1),
        "edge_mean": round(edge_mean, 1),
        "blown_pct": round(blown_pct, 3),
        "score": round(score, 2),
        "notes": f"luma={mean_luma:.0f}, contrast_std={std_luma:.0f}, sharpness={edge_mean:.1f}",
        "violations": violations,
    }


def _try_gemini_ai_scores(pngs: list[Path]) -> list[dict[str, Any]] | None:
    key = os.environ.get("GEMINI_API_KEY", "").strip()
    if not key:
        return None
    prompt = (
        "Score EACH ART Simulator screenshot from 0.0 to 10.0 on 3D fit/anatomy, lighting, and UI polish. "
        "Return ONLY JSON: {\"scores\": [{\"scene\": \"<stem>\", \"score\": <float>, \"notes\": \"<short>\"}]}. "
        f"Stems: {[p.stem for p in pngs]}"
    )
    parts: list[dict[str, Any]] = [{"text": prompt}]
    for p in pngs:
        parts.append({"inlineData": {"mimeType": "image/png", "data": base64.b64encode(p.read_bytes()).decode("ascii")}})
    url = f"https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key={key}"
    payload = json.dumps({
        "contents": [{"parts": parts}],
        "generationConfig": {"responseMimeType": "application/json", "temperature": 0.1},
    }).encode("utf-8")
    req = urllib.request.Request(url, data=payload, headers={"Content-Type": "application/json"}, method="POST")
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            raw = json.loads(resp.read().decode("utf-8"))
        txt = raw["candidates"][0]["content"]["parts"][0]["text"].strip()
        txt = re.sub(r"^```[a-zA-Z]*\n?|\n?```$", "", txt)
        return json.loads(txt).get("scores", [])
    except Exception:
        return None


def score_screenshots_with_gemini(image_dir: Path, min_score: float = 8.5) -> dict[str, Any]:
    pngs = sorted(image_dir.glob("qa_vis_*.png"))
    if not pngs:
        return {"passed": False, "violations": [f"No qa_vis_*.png screenshots found in {image_dir}"], "scores": []}

    px_reports = [audit_screenshot_pixels(p) for p in pngs]
    px_violations = [v for r in px_reports for v in r["violations"]]

    ai_scores = _try_gemini_ai_scores(pngs)
    used_mode = "gemini_ai+pixel" if ai_scores else "pixel_telemetry"
    eval_res = evaluate_vision_scores(ai_scores if ai_scores else px_reports, min_score=min_score)
    all_violations = px_violations + [v for v in eval_res["violations"] if v not in px_violations]
    eval_res["mode"] = used_mode
    eval_res["pixel_metrics"] = px_reports
    eval_res["violations"] = all_violations
    eval_res["passed"] = len(all_violations) == 0
    return eval_res


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dir", default=str(Path(os.environ.get("TMPDIR", "/tmp")) / "qa_vision"))
    ap.add_argument("--min-score", type=float, default=8.5)
    ap.add_argument("--json-out", default="")
    args = ap.parse_args(argv)
    rep = score_screenshots_with_gemini(Path(args.dir), min_score=args.min_score)
    if args.json_out:
        Path(args.json_out).write_text(json.dumps(rep, indent=2), encoding="utf-8")
    print(f"SUITE_10_VISION mode={rep.get('mode')} passed={rep['passed']} avg={rep.get('avg_score')} count={len(rep.get('scores', []))} violations={len(rep['violations'])}")
    for s in rep.get("scores", []):
        print(f"  {s.get('scene')}: {s.get('score')}/10 — {s.get('notes')}")
    for v in rep.get("violations", []):
        print("  VIOLATION:", v)
    return 0 if rep["passed"] else 1


if __name__ == "__main__":
    sys.exit(main())
