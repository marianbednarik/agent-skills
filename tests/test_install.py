"""Run with python3 -m unittest discover -s tests. All installs use a disposable home."""

import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import tomllib
import unittest


SOURCE = Path(__file__).resolve().parents[1]
ROOTS = (".agents/skills", ".claude/skills", ".gemini/config/skills")
POWERSHELL = shutil.which("powershell") or shutil.which("pwsh")


class InstallerTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        base = Path(temp.name).resolve()
        self.home = base / "test home"
        self.home.mkdir()
        self.repo = base / "initial checkout"
        for folder in ("context", "skills", "scripts"):
            shutil.copytree(SOURCE / folder, self.repo / folder)
        for script in ("install.sh", "install.ps1"):
            shutil.copy2(SOURCE / script, self.repo / script)
        self.env = dict(os.environ, HOME=str(self.home), USERPROFILE=str(self.home),
                        GIT_CEILING_DIRECTORIES=str(base), POWERSHELL_TELEMETRY_OPTOUT="1")

    def install(self, *command):
        run = subprocess.run(command, cwd=self.repo, env=self.env, text=True, capture_output=True)
        self.assertEqual(run.returncode, 0, run.stdout + run.stderr)

    @unittest.skipIf(os.name == "nt", "Unix installer")
    def test_move_checkout(self):
        self.install("sh", "install.sh")
        claude = self.home / ".claude/CLAUDE.md"
        notes = "Personal notes\n@/elsewhere/context/AGENTS.md"
        claude.write_text(claude.read_text() + notes)
        scratch = claude.with_suffix(".md.tmp")
        scratch.write_text("unrelated")
        self.repo = self.repo.rename(self.repo.with_name("new & moved"))
        local = self.home / ".agents/local.md"
        local.write_text("test constraint")
        shutil.rmtree(self.repo / "skills/retro")
        self.install("sh", "install.sh")
        self.install("sh", "install.sh")
        self.assertEqual(claude.read_text().splitlines()[1], f"@{self.repo}/context/AGENTS.md")
        self.assertIn(notes, claude.read_text())
        self.assertEqual(claude.read_text().splitlines().count(f"@{local}"), 1)
        local.unlink()
        self.install("sh", "install.sh")
        self.assertNotIn(f"@{local}", claude.read_text())
        self.assertEqual(scratch.read_text(), "unrelated")
        for folder in ROOTS:
            self.assertEqual((self.home / folder / "council").resolve(), self.repo / "skills/council")
            self.assertFalse((self.home / folder / "retro").is_symlink())
        claude.write_text(notes)
        self.install("sh", "install.sh")
        self.assertEqual(claude.read_text(), notes)

    @unittest.skipIf(os.name == "nt", "Unix installer")
    def test_move_with_personal_claude_guidance(self):
        self.check_retired_links_after_move()

    @unittest.skipIf(os.name == "nt", "Unix installer")
    def test_move_with_personal_claude_and_generated_guidance(self):
        local = self.home / ".agents/local.md"
        local.parent.mkdir()
        local.write_text("test constraint")
        self.check_retired_links_after_move()

    def check_retired_links_after_move(self):
        claude = self.home / ".claude/CLAUDE.md"
        claude.parent.mkdir()
        claude.write_text("Personal instructions")
        self.install("sh", "install.sh")
        roots = [self.home / folder for folder in ROOTS]
        for root in roots:
            (root / "unrelated").symlink_to(self.home / "other/skills/unrelated")
            (root / "alias").symlink_to(self.repo / "skills/retro")

        self.repo = self.repo.rename(self.repo.with_name("moved checkout"))
        shutil.rmtree(self.repo / "skills/retro")
        self.install("sh", "install.sh")
        self.assertEqual(claude.read_text(), "Personal instructions")
        for root in roots:
            self.assertFalse((root / "retro").is_symlink())
            self.assertEqual((root / "council").resolve(), self.repo / "skills/council")
            self.assertTrue((root / "unrelated").is_symlink())
            self.assertTrue((root / "alias").is_symlink())

    def test_merge_codex_config_keeps_tables_in_lists(self):
        target = self.home / "config.toml"
        original = """[[skills.config]]
path = 'C:\\Users\\test\\SKILL.md'
enabled = false

[[skills.config]]
name = "docs"
options = { "dotted.key" = [1, 2] }
"""
        target.write_text(original)
        shared = self.repo / "context/codex-config.toml"
        self.install(sys.executable, "scripts/merge-config.py", str(shared), str(target))
        merged = tomllib.loads(target.read_text())
        self.assertEqual(merged["skills"], tomllib.loads(original)["skills"])
        self.assertEqual(merged["features"], tomllib.loads(shared.read_text())["features"])

    @unittest.skipUnless(POWERSHELL, "PowerShell unavailable")
    def test_retire_managed_copies(self):
        command = (POWERSHELL, "-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass", "-Command",
                   'if ($HOME -ne $env:HOME) { throw "Expected temporary home" }; ./install.ps1')
        roots = [self.home / folder for folder in ROOTS]
        (roots[0] / "council").mkdir(parents=True)
        (roots[0] / "council/local").write_text("prior install")
        self.install(*command)
        (roots[1] / "council/local").write_text("edited after install")
        (self.repo / "skills/council/SKILL.md").write_text("update")
        self.install(*command)
        for root, expected in zip(roots, ["prior install", "edited after install"]):
            backups = (root.parent / "agent-skills-backups").glob("council-*/local")
            self.assertEqual([backup.read_text() for backup in backups], [expected])
        self.assertFalse((roots[2].parent / "agent-skills-backups").exists())
        for root in roots:
            self.assertEqual((root / "council/SKILL.md").read_text(), "update")
            self.assertTrue((root / "retro/SKILL.md").is_file())
            (root / "unmanaged").mkdir()
        (roots[1] / "retro/SKILL.md").write_text("local edits")
        (roots[2] / "retro/.notes").write_text("keep")
        shutil.rmtree(self.repo / "skills/retro")
        self.install(*command)
        self.install(*command)
        self.assertFalse((roots[0] / "retro").exists())
        self.assertEqual((roots[1] / "retro/SKILL.md").read_text(), "local edits")
        self.assertTrue((roots[2] / "retro/.notes").exists())
        for root in roots:
            self.assertTrue((root / "unmanaged").exists())
