import json
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class TemplateResourceTests(unittest.TestCase):
    def test_fms_initialization_presets_are_available(self):
        resources = ROOT / "template-fms/resources"
        paths = (
            "fms/config/finance-indicator-presets.json",
            "fms/closing/closing-template-presets.json",
            "fms/closing/closing-scheme-presets.json",
        )
        for path in paths:
            with self.subTest(path=path):
                payload = json.loads((resources / path).read_text(encoding="utf-8"))
                self.assertTrue(payload)

    def test_mapper_xml_namespaces_resolve_to_template_interfaces(self):
        expected = {"crm": 8, "erp": 2, "mes": 3, "iot": 4}
        for module, count in expected.items():
            root = ROOT / f"template-{module}"
            files = list((root / "resources/mapper").rglob("*.xml"))
            self.assertEqual(count, len(files), module)
            for path in files:
                with self.subTest(path=path):
                    text = path.read_text(encoding="utf-8")
                    self.assertNotIn("cn.iocoder.yudao", text)
                    namespace = ET.fromstring(text).attrib["namespace"]
                    prefix = f"com.yuheng.template.{module}."
                    self.assertTrue(namespace.startswith(prefix), namespace)
                    java = root / (namespace.removeprefix(prefix).replace(".", "/") + ".java")
                    self.assertTrue(java.is_file(), namespace)

    def test_oa_process_definitions_are_present_and_parseable(self):
        files = list((ROOT / "template-oa/resources/bpm").glob("*.json"))
        self.assertEqual(14, len(files))
        for path in files:
            with self.subTest(path=path):
                self.assertTrue(json.loads(path.read_text(encoding="utf-8")))
