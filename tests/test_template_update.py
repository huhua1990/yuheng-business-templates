import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from template_update import TemplateUpdateError, apply_safe_updates, build_state, classify, collect_sources, load_mapping  # noqa: E402


class TemplateUpdateTests(unittest.TestCase):
    def init_git(self, root: Path, *paths: Path) -> None:
        subprocess.run(["git", "init", "-q", str(root)], check=True)
        subprocess.run(["git", "-C", str(root), "add", *[str(path.relative_to(root)) for path in paths]], check=True)
        subprocess.run([
            "git", "-C", str(root), "-c", "user.name=Test", "-c", "user.email=test@example.invalid",
            "commit", "-qm", "baseline",
        ], check=True)

    def mapping(self, root: Path) -> Path:
        path = root / "mapping.json"
        path.write_text(json.dumps({
            "module": "sample",
            "mappings": [{"source": "src", "target": "module"}],
            "replacements": [["com.yuheng.template", "com.consumer"]],
        }), encoding="utf-8")
        return path

    def state_for(self, template: Path, consumer: Path, relative: str) -> dict:
        from template_update import collect_sources, sha256_bytes
        source = collect_sources(template, {"mappings": [{"source": "src", "target": "module"}], "replacements": [["com.yuheng.template", "com.consumer"]]})[relative]
        target = consumer / relative
        return {"files": {relative: {"source_sha256": sha256_bytes(source), "target_sha256": sha256_bytes(target.read_bytes())}}}

    def test_preview_classifies_template_and_consumer_changes_without_writing(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("com.yuheng.template new\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("com.consumer new\n", encoding="utf-8")
            self.init_git(root, consumer / "module/a.txt")
            state = self.state_for(template, consumer, "module/a.txt")
            (template / "src/a.txt").write_text("com.yuheng.template fixed\n", encoding="utf-8")
            (consumer / "module/custom.txt").write_text("consumer only\n", encoding="utf-8")
            report = classify(template, consumer, json.loads(self.mapping(root).read_text()), state)
            self.assertEqual(report["template_changed"], ["module/a.txt"])
            self.assertEqual(report["consumer_only"], ["module/custom.txt"])
            self.assertEqual((consumer / "module/a.txt").read_text(), "com.consumer new\n")

    def test_apply_updates_only_template_changed_files_and_preserves_custom_files(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("v1\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("v1\n", encoding="utf-8")
            self.init_git(root, consumer / "module/a.txt")
            state = self.state_for(template, consumer, "module/a.txt")
            (template / "src/a.txt").write_text("v2\n", encoding="utf-8")
            (template / "src/new.txt").write_text("new\n", encoding="utf-8")
            (consumer / "module/custom.txt").write_text("keep\n", encoding="utf-8")
            mapping = load_mapping(self.mapping(root))
            report = classify(template, consumer, mapping, state)
            applied = apply_safe_updates(template, consumer, mapping, state, report)
            self.assertCountEqual(applied, ["module/a.txt", "module/new.txt"])
            self.assertEqual((consumer / "module/a.txt").read_text(), "v2\n")
            self.assertEqual((consumer / "module/custom.txt").read_text(), "keep\n")

    def test_apply_stops_on_conflict_and_deletion_by_default(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("v1\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("v1\n", encoding="utf-8")
            state = self.state_for(template, consumer, "module/a.txt")
            (template / "src/a.txt").write_text("template\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("consumer\n", encoding="utf-8")
            report = classify(template, consumer, load_mapping(self.mapping(root)), state)
            with self.assertRaises(TemplateUpdateError):
                apply_safe_updates(template, consumer, load_mapping(self.mapping(root)), state, report)

    def test_cli_preview_does_not_modify_consumer(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("v1\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("v0\n", encoding="utf-8")
            mapping = self.mapping(root)
            completed = subprocess.run([
                sys.executable, str(Path(__file__).parents[1] / "tools/template_update.py"),
                "--template-root", str(template), "--consumer-root", str(consumer), "--mapping", str(mapping),
            ], capture_output=True, text=True, check=False)
            self.assertEqual(completed.returncode, 0)
            self.assertEqual((consumer / "module/a.txt").read_text(), "v0\n")

    def test_records_baseline_without_modifying_consumer(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("v1\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("v1\n", encoding="utf-8")
            state = build_state(template, consumer, json.loads(self.mapping(root).read_text()))
            self.assertEqual(state["files"]["module/a.txt"]["target_sha256"], state["files"]["module/a.txt"]["source_sha256"])
            self.assertEqual((consumer / "module/a.txt").read_text(), "v1\n")

    def test_mapping_excludes_optional_source_paths_from_consumer_payload(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template = root / "template"
            (template / "src/standard").mkdir(parents=True)
            (template / "src/advanced").mkdir(parents=True)
            (template / "src/standard/page.vue").write_text("standard\n", encoding="utf-8")
            (template / "src/advanced/designer.vue").write_text("advanced\n", encoding="utf-8")
            mapping = {
                "module": "sample",
                "mappings": [{
                    "source": "src",
                    "target": "module",
                    "exclude": ["advanced/**"],
                }],
            }

            rendered = collect_sources(template, mapping)

            self.assertEqual(set(rendered), {"module/standard/page.vue"})

    def test_baseline_preserves_known_consumer_adaptation_as_unchanged(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("template package\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("consumer package\n", encoding="utf-8")
            mapping = load_mapping(self.mapping(root))
            state = build_state(template, consumer, mapping)

            report = classify(template, consumer, mapping, state)

            self.assertEqual(report["unchanged"], ["module/a.txt"])
            self.assertEqual(report["unclassified_difference"], [])

    def test_template_change_against_adapted_baseline_is_a_conflict(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            (consumer / "module").mkdir(parents=True)
            (template / "src/a.txt").write_text("template v1\n", encoding="utf-8")
            (consumer / "module/a.txt").write_text("consumer adaptation v1\n", encoding="utf-8")
            mapping = load_mapping(self.mapping(root))
            state = build_state(template, consumer, mapping)

            (template / "src/a.txt").write_text("template v2\n", encoding="utf-8")
            report = classify(template, consumer, mapping, state)

            self.assertEqual(report["conflict"], ["module/a.txt"])
            self.assertEqual(report["template_changed"], [])

    def test_cli_apply_with_record_state_applies_before_recording_baseline(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            template, consumer = root / "template", root / "consumer"
            (template / "src").mkdir(parents=True)
            consumer.mkdir(parents=True)
            subprocess.run(["git", "init", "-q", str(consumer)], check=True)
            (template / "src/a.txt").write_text("com.yuheng.template v1\n", encoding="utf-8")
            mapping = self.mapping(root)
            state_path = root / "state.json"
            completed = subprocess.run([
                sys.executable, str(Path(__file__).parents[1] / "tools/template_update.py"),
                "--template-root", str(template), "--consumer-root", str(consumer),
                "--mapping", str(mapping), "--apply", "--record-state", str(state_path),
            ], capture_output=True, text=True, check=False)
            self.assertEqual(completed.returncode, 0, completed.stderr)
            self.assertEqual((consumer / "module/a.txt").read_text(encoding="utf-8"), "com.consumer v1\n")
            state = json.loads(state_path.read_text(encoding="utf-8"))
            self.assertIn("module/a.txt", state["files"])
            self.assertEqual(state["files"]["module/a.txt"]["target_sha256"], state["files"]["module/a.txt"]["source_sha256"])


if __name__ == "__main__":
    unittest.main()
