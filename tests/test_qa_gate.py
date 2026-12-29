import json
import os
import struct
import sys
import tempfile
import unittest
from unittest import mock
from pathlib import Path

from scripts.quiet_render import run_rendered
from scripts.qa_assets_audit import audit_project, parse_glb_stats, parse_pck_paths
from scripts.qa_gate import build_scorecard, rendered_command_prefix, resolve_godot_bin
from scripts.qa_live_web import compute_4g_eta_s
from scripts.qa_vision_audit import evaluate_vision_scores


class QaGateRedTests(unittest.TestCase):
    def test_parse_glb_handles_non_indexed_and_triangle_strip(self) -> None:
        gltf = {
            "asset": {"version": "2.0"},
            "buffers": [{"byteLength": 12}],
            "bufferViews": [{"buffer": 0, "byteOffset": 0, "byteLength": 12}],
            "accessors": [{"bufferView": 0, "componentType": 5126, "count": 9, "type": "VEC3"}],
            "meshes": [
                {"primitives": [{"attributes": {"POSITION": 0}, "mode": 4}]},
                {"primitives": [{"attributes": {"POSITION": 0}, "mode": 5}]},
            ],
            "materials": [{"name": "TestMat"}],
            "images": [],
        }
        jbytes = json.dumps(gltf).encode("utf-8")
        while len(jbytes) % 4 != 0:
            jbytes += b" "
        bbin = b"\x00" * 12
        total_len = 12 + 8 + len(jbytes) + 8 + len(bbin)
        glb = (
            struct.pack("<III", 0x46546C67, 2, total_len)
            + struct.pack("<II", len(jbytes), 0x4E4F534A)
            + jbytes
            + struct.pack("<II", len(bbin), 0x004E4942)
            + bbin
        )
        with tempfile.NamedTemporaryFile(suffix=".glb", delete=False) as tf:
            tf.write(glb)
            tmp_path = Path(tf.name)
        try:
            stats = parse_glb_stats(tmp_path)
            # mode 4 with 9 verts => 3 tris; mode 5 strip with 9 verts => 7 tris => 10 tris
            self.assertEqual(stats["triangles"], 10)
            self.assertEqual(stats["materials"], 1)
        finally:
            tmp_path.unlink(missing_ok=True)

    def test_parse_pck_paths_catches_raw_leak(self) -> None:
        # Synthetic Godot v2 GDPC header with 1 file entry containing _raw
        path_bytes = b"res://assets/portraits/_raw/leak.png"
        while len(path_bytes) % 4 != 0:
            path_bytes += b"\x00"
        header = struct.pack("<IIIIII", 0x43504447, 2, 4, 7, 2, 0) + b"\x00" * (16 * 4) + struct.pack("<Q", 0)
        entry = struct.pack("<I", len(path_bytes)) + path_bytes + struct.pack("<QQ", 0, 128) + b"\x00" * 16 + struct.pack("<I", 0)
        pck = header + struct.pack("<I", 1) + entry
        with tempfile.NamedTemporaryFile(suffix=".pck", delete=False) as tf:
            tf.write(pck)
            tmp_pck = Path(tf.name)
        try:
            paths = parse_pck_paths(tmp_pck)
            self.assertIn("res://assets/portraits/_raw/leak.png", paths)
        finally:
            tmp_pck.unlink(missing_ok=True)

    def test_audit_catches_uncompressed_lightmap(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            (root / "godot" / "assets" / "lightmaps").mkdir(parents=True)
            (root / "godot" / "assets" / "models").mkdir(parents=True)
            (root / "godot" / "export_presets.cfg").write_text(
                'exclude_filter="assets/portraits/_raw/*,assets/textures/*,blender/*,tests/*"\n'
                'exclude_filter="assets/portraits/_raw/*,assets/textures/*,blender/*,tests/*"\n',
                encoding="utf-8",
            )
            (root / "godot" / "assets" / "lightmaps" / "bad_lm.png.import").write_text(
                "[params]\ncompress/mode=0\ncompress/high_quality=false\n", encoding="utf-8"
            )
            res = audit_project(root)
            self.assertFalse(res["passed"])
            self.assertTrue(any("bad_lm.png.import" in v for v in res["violations"]))

    def test_scorecard_aggregates_all_8_suites(self) -> None:
        sc = build_scorecard({"unit_tests": {"passed": True}, "suite_2_assets": {"passed": False}})
        self.assertFalse(sc["overall_passed"])

    def test_qa_gate_godot_bin_is_portable(self) -> None:
        self.assertEqual(resolve_godot_bin("/custom/Godot"), "/custom/Godot")
        self.assertIsInstance(rendered_command_prefix(), list)

    def test_vision_score_threshold_rejects_below_85(self) -> None:
        bad = evaluate_vision_scores([{"scene": "walk", "score": 7.9, "notes": "hem clip"}], min_score=8.5)
        self.assertFalse(bad["passed"])
        ok = evaluate_vision_scores([{"scene": "home", "score": 8.8, "notes": "clean"}], min_score=8.5)
        self.assertTrue(ok["passed"])

    def test_4g_eta_estimate(self) -> None:
        # 30 MB @ 12 Mbps (= 1.5 MB/s) => 20.0s
        self.assertAlmostEqual(compute_4g_eta_s(30 * 1024 * 1024, mbps=12.0), 20.97, places=1)

    def test_rendered_godot_checks_use_the_quiet_launcher(self) -> None:
        source = Path("scripts/qa_gate.py").read_text(encoding="utf-8")
        self.assertIn("def _run_rendered_cmd(", source)
        self.assertIn("rc_qm_pf, out_qm_pf = _run_rendered_cmd(", source)
        self.assertIn("rc_cap, out_cap = _run_rendered_cmd(", source)
        with mock.patch.dict(os.environ, {"ART_QA_VISIBLE_RENDER": "1"}):
            returncode, output = run_rendered(
                [sys.executable, "-c", "print('quiet-ok')"], Path.cwd(), timeout=20
            )
        self.assertEqual(returncode, 0)
        self.assertIn("quiet-ok", output)


if __name__ == "__main__":
    unittest.main()
