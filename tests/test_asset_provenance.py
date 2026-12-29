import importlib.util
import json
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "scripts" / "asset_provenance.py"


def load_provenance_module():
    spec = importlib.util.spec_from_file_location("asset_provenance", SCRIPT)
    if spec is None or spec.loader is None:
        raise RuntimeError(f"cannot load {SCRIPT}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class AssetProvenanceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.module = load_provenance_module()
        cls.ledger = cls.module.build_ledger()

    def test_ledger_is_current_complete_and_hashed(self):
        disk = json.loads(self.module.JSON_PATH.read_text(encoding="utf-8"))
        self.assertEqual(disk, self.ledger, "the provenance JSON is stale; run the generator with --write")
        self.assertEqual(
            self.module.MD_PATH.read_text(encoding="utf-8"),
            self.module.render_markdown(self.ledger),
            "the provenance Markdown is stale; run the generator with --write",
        )
        expected = [
            f"godot/assets/{path.relative_to(self.module.ASSET_DIR).as_posix()}"
            for path in self.module.asset_files()
        ]
        self.assertEqual([entry["path"] for entry in self.ledger["entries"]], expected, "ledger paths must match the release asset tree")
        self.assertEqual(len(expected), self.ledger["counts"]["included_files"])
        self.assertEqual(
            sum(self.ledger["category_counts"].values()),
            self.ledger["counts"]["included_files"],
            "category counts must sum to the inventory total",
        )
        for entry in self.ledger["entries"]:
            path = ROOT / entry["path"]
            self.assertTrue(path.is_file(), entry["path"])
            self.assertEqual(entry["bytes"], path.stat().st_size, entry["path"])
            self.assertEqual(entry["sha256"], self.module.sha256_file(path), entry["path"])
            self.assertTrue(entry["sources"], f"{entry['path']} has no source family")
            self.assertTrue(entry["licenses"], f"{entry['path']} has no licence")
            self.assertIn(entry["license_status"], {"cleared", "unresolved"})
            for source_id in entry["sources"]:
                self.assertIn(source_id, self.ledger["source_catalog"], f"{entry['path']} names an unknown source")
        self.assertFalse(self.ledger["release_ready"], "unresolved character motion must keep the ledger release-blocked")

    def test_unresolved_motion_and_notices_are_explicit(self):
        unresolved = [entry for entry in self.ledger["entries"] if entry["license_status"] == "unresolved"]
        self.assertEqual(len(unresolved), 15, "the 15 character GLBs are the only unresolved entries")
        expected_clips = {"Idle", "Jump", "Talk", "Turn_L", "Walk"}
        for entry in unresolved:
            self.assertEqual(entry["category"], "character_model")
            self.assertIn("charkit_motion", entry["sources"])
            self.assertTrue(entry["path"].startswith("godot/assets/models/char_"))
            self.assertEqual(
                set(entry["metadata"]["unresolved_animation_clips"]),
                expected_clips,
                entry["path"],
            )
            self.assertEqual(
                set(entry["metadata"]["project_animation_clips"]),
                {"Clean", "Celebrate"},
                entry["path"],
            )
        blockers = {blocker["id"] for blocker in self.ledger["open_blockers"]}
        self.assertIn("character-motion-licence", blockers)
        self.assertNotIn("package-third-party-notices", blockers, "both font notice files must be in the shipped Web PCK")
        self.assertNotIn("unclassified-assets", blockers, "every release asset must be classified")
        notice_paths = {notice["path"] for notice in self.ledger["notices"]}
        self.assertIn("godot/assets/fonts/Fraunces-OFL.txt", notice_paths)
        self.assertIn("godot/licenses/DejaVu-LICENSE.txt", notice_paths)
        self.assertTrue(self.ledger["notices_packaged_in_web_pck"])
        for notice in self.ledger["notices"]:
            notice_path = ROOT / notice["path"]
            self.assertTrue(notice_path.is_file(), notice["path"])
            self.assertEqual(notice["sha256"], self.module.sha256_file(notice_path), notice["path"])
            self.assertTrue(notice["web_pck_included"], notice["path"])
        self.assertIn("third-party motion capture", self.ledger["source_catalog"]["charkit_motion"]["notes"])


if __name__ == "__main__":
    unittest.main()
