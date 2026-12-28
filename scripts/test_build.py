"""Runs the real build.sh on a throwaway copy of the publishing scripts."""

import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
PAGE = ("<!doctype html><html><head><title>{0}</title></head><body><main>"
        "<h1>{0}</h1><p>Knowledge graph search.</p></main></body></html>")


class BuildTest(unittest.TestCase):
    def test_new_pages_are_discovered_and_stale_output_is_removed(self):
        with tempfile.TemporaryDirectory() as tmp:
            repo = Path(tmp)
            (repo / "scripts").mkdir()
            for name in ("build.sh", "llms_md.py"):
                shutil.copy(SCRIPTS / name, repo / "scripts" / name)
            (repo / "index.html").write_text(PAGE.format("Home"))
            (repo / "guide").mkdir()
            (repo / "guide/index.html").write_text(PAGE.format("Guide"))
            (repo / "dist").mkdir()
            (repo / "dist/removed.html").write_text(PAGE.format("Removed"))
            subprocess.run(["bash", str(repo / "scripts/build.sh")], check=True,
                           capture_output=True)
            self.assertTrue((repo / "dist/guide/index.md").is_file())
            self.assertIn("guide/index.md", (repo / "dist/llms.txt").read_text())
            self.assertFalse((repo / "dist/removed.html").exists())
            self.assertEqual(list(repo.glob(".build.*")), [])


if __name__ == "__main__":
    unittest.main()
