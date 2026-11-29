#!/usr/bin/env python3
"""Suite 2 — Asset, Mesh, Texture & Bundle Budget Audit for ART Simulator."""
from __future__ import annotations

import argparse
import io
import json
import struct
import sys
from pathlib import Path
from typing import Any


MAX_WEB_PCK_BYTES = 95 * 1024 * 1024  # 99,614,720 bytes

REQUIRED_EXCLUDES = (
    "assets/portraits/_raw/*",
    "assets/textures/*",
    "blender/*",
    "tests/*",
)


def _sniff_image_dims(blob: bytes) -> tuple[int, int] | None:
    if len(blob) >= 24 and blob[:8] == b"\x89PNG\r\n\x1a\n":
        w, h = struct.unpack(">II", blob[16:24])
        return int(w), int(h)
    if len(blob) >= 4 and blob[:2] == b"\xff\xd8":
        bio = io.BytesIO(blob[2:])
        while True:
            b = bio.read(1)
            if not b:
                break
            while b == b"\xff":
                b = bio.read(1)
            if not b:
                break
            marker = b[0]
            if marker in (0xD8, 0xD9, 0x01) or (0xD0 <= marker <= 0xD7):
                continue
            seg_len_bytes = bio.read(2)
            if len(seg_len_bytes) < 2:
                break
            seg_len = struct.unpack(">H", seg_len_bytes)[0]
            if marker in (0xC0, 0xC1, 0xC2, 0xC3, 0xC5, 0xC6, 0xC7, 0xC9, 0xCA, 0xCB, 0xCD, 0xCE, 0xCF):
                sof = bio.read(5)
                if len(sof) == 5:
                    h, w = struct.unpack(">HH", sof[1:5])
                    return int(w), int(h)
                break
            bio.seek(max(0, seg_len - 2), io.SEEK_CUR)
    return None


def parse_glb_stats(glb_path: Path) -> dict[str, Any]:
    data = glb_path.read_bytes()
    if len(data) < 20 or data[:4] != b"glTF":
        raise ValueError(f"Not a valid binary GLB: {glb_path}")
    offset = 12
    gltf: dict[str, Any] = {}
    bin_chunk = b""
    while offset + 8 <= len(data):
        chunk_len, chunk_type = struct.unpack("<II", data[offset : offset + 8])
        offset += 8
        chunk_bytes = data[offset : offset + chunk_len]
        offset += chunk_len
        if chunk_type == 0x4E4F534A:  # JSON
            gltf = json.loads(chunk_bytes.decode("utf-8"))
        elif chunk_type == 0x004E4942:  # BIN
            bin_chunk = chunk_bytes

    accessors = gltf.get("accessors", [])
    buffer_views = gltf.get("bufferViews", [])
    meshes = gltf.get("meshes", [])
    materials = gltf.get("materials", [])
    images = gltf.get("images", [])

    triangles = 0
    vertices = 0
    for mesh in meshes:
        for prim in mesh.get("primitives", []):
            attrs = prim.get("attributes", {})
            pos_idx = attrs.get("POSITION")
            pos_count = int(accessors[pos_idx]["count"]) if pos_idx is not None and pos_idx < len(accessors) else 0
            vertices += pos_count
            mode = int(prim.get("mode", 4))
            idx_acc = prim.get("indices")
            if idx_acc is not None and idx_acc < len(accessors):
                cnt = int(accessors[idx_acc]["count"])
            else:
                cnt = pos_count
            if mode == 4:
                triangles += cnt // 3
            elif mode == 5 and cnt >= 3:
                triangles += cnt - 2
            elif mode == 6 and cnt >= 3:
                triangles += cnt - 2

    max_img_dim = 0
    for img in images:
        bv_idx = img.get("bufferView")
        if bv_idx is not None and bv_idx < len(buffer_views) and bin_chunk:
            bv = buffer_views[bv_idx]
            boff = int(bv.get("byteOffset", 0))
            blen = int(bv.get("byteLength", 0))
            dims = _sniff_image_dims(bin_chunk[boff : boff + blen])
            if dims:
                max_img_dim = max(max_img_dim, dims[0], dims[1])

    return {
        "file": glb_path.name,
        "size_bytes": len(data),
        "meshes": len(meshes),
        "materials": len(materials),
        "vertices": vertices,
        "triangles": triangles,
        "images": len(images),
        "max_image_dim": max_img_dim,
    }


def parse_pck_paths(pck_path: Path) -> list[str]:
    data = pck_path.read_bytes()
    if len(data) < 40 or data[:4] != b"GDPC":
        raise ValueError(f"Invalid Godot PCK header: {pck_path}")
    pack_ver = struct.unpack("<I", data[4:8])[0]
    pos = 4 + 4 + 12  # magic + pack_ver + 3*major/minor/patch
    pos += 4  # flags
    if pack_ver >= 2:
        pos += 8  # file_base uint64
    if pack_ver >= 3:
        dir_offset = struct.unpack("<Q", data[pos : pos + 8])[0]
        pos = dir_offset
    else:
        pos += 16 * 4  # reserved[16]
    file_count = struct.unpack("<I", data[pos : pos + 4])[0]
    pos += 4
    paths: list[str] = []
    for _ in range(file_count):
        if pos + 4 > len(data):
            break
        slen = struct.unpack("<I", data[pos : pos + 4])[0]
        pos += 4
        raw_path = data[pos : pos + slen].rstrip(b"\x00").decode("utf-8", errors="replace")
        pos += slen
        pos += 8 + 8 + 16 + 4  # offset(8) + size(8) + md5(16) + flags(4)
        paths.append(raw_path)
    return paths


def _budget_for_glb(name: str) -> tuple[int, int]:
    low = name.lower()
    if low.startswith("char_art"):
        return 4000, 45000
    if low.startswith("char_"):
        return 100, 35000
    if low.startswith(("kampung_street", "cluster_")):
        return 500, 220000
    if low.startswith(("room_", "kampung_", "kamar_")):
        return 500, 140000
    return 12, 60000


def audit_project(root_dir: Path | str) -> dict[str, Any]:
    root = Path(root_dir)
    violations: list[str] = []
    glb_reports: list[dict[str, Any]] = []

    models_dir = root / "godot" / "assets" / "models"
    if models_dir.is_dir():
        for glb in sorted(models_dir.glob("*.glb")):
            try:
                st = parse_glb_stats(glb)
                glb_reports.append(st)
                min_tris, max_tris = _budget_for_glb(glb.name)
                if st["triangles"] < min_tris or st["triangles"] > max_tris:
                    violations.append(
                        f"GLB {glb.name} triangle budget out of range [{min_tris}, {max_tris}]: {st['triangles']}"
                    )
                if st["max_image_dim"] > 2048:
                    violations.append(
                        f"GLB {glb.name} embedded texture exceeds 2048px: {st['max_image_dim']}px"
                    )
            except Exception as exc:
                violations.append(f"GLB {glb.name} parse error: {exc}")

    lm_dir = root / "godot" / "assets" / "lightmaps"
    lm_count = 0
    if lm_dir.is_dir():
        for imp in sorted(lm_dir.glob("*.png.import")):
            lm_count += 1
            txt = imp.read_text(encoding="utf-8", errors="replace")
            if "compress/mode=2" not in txt or "compress/high_quality=true" not in txt:
                violations.append(f"Lightmap not VRAM-compressed (mode=2 + high_quality=true): {imp.name}")

    ep_path = root / "godot" / "export_presets.cfg"
    if ep_path.is_file():
        ep_txt = ep_path.read_text(encoding="utf-8", errors="replace")
        for req in REQUIRED_EXCLUDES:
            if req not in ep_txt:
                violations.append(f"export_presets.cfg missing exclude_filter token: {req}")
    else:
        violations.append("Missing godot/export_presets.cfg")

    pck_path = root / "web-dist" / "index.pck"
    pck_size = None
    pck_files_checked = 0
    if pck_path.is_file():
        pck_size = pck_path.stat().st_size
        if pck_size > MAX_WEB_PCK_BYTES:
            violations.append(f"web-dist/index.pck exceeds 95 MB budget: {pck_size} > {MAX_WEB_PCK_BYTES}")
        try:
            pck_paths = parse_pck_paths(pck_path)
            pck_files_checked = len(pck_paths)
            leaks = [
                p for p in pck_paths
                if "/_raw/" in p
                or "assets/textures/" in p
                or p.startswith(("tests/", "res://tests/", "blender/", "res://blender/", "assets/raw/", "res://assets/raw/"))
            ]
            if leaks:
                violations.append(f"web-dist/index.pck leaked excluded paths: {leaks[:5]}")
        except Exception as exc:
            violations.append(f"web-dist/index.pck parse error: {exc}")

    max_tris_seen = max((g["triangles"] for g in glb_reports), default=0)
    return {
        "passed": len(violations) == 0,
        "glb_count": len(glb_reports),
        "max_glb_triangles": max_tris_seen,
        "lightmaps_checked": lm_count,
        "web_pck_bytes": pck_size,
        "web_pck_files": pck_files_checked,
        "violations": violations,
        "glbs": glb_reports,
    }


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=".")
    ap.add_argument("--json-out", default="")
    args = ap.parse_args(argv)
    report = audit_project(Path(args.root).resolve())
    if args.json_out:
        Path(args.json_out).write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(
        f"SUITE_2_ASSETS passed={report['passed']} glbs={report['glb_count']} "
        f"lightmaps={report['lightmaps_checked']} pck_bytes={report['web_pck_bytes']} "
        f"violations={len(report['violations'])}"
    )
    for v in report["violations"]:
        print("  VIOLATION:", v)
    return 0 if report["passed"] else 1


if __name__ == "__main__":
    sys.exit(main())
