import json
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
MATRIX = ROOT / "docs/migration-matrix.json"
EXPECTED_MODULES = {
    "ai", "bpm", "crm", "erp", "fms", "hrm", "im", "iot",
    "member", "mes", "mp", "oa", "pay", "pms", "report", "wms",
}


class MigrationMatrixTests(unittest.TestCase):
    def test_matrix_covers_every_business_template_once(self):
        payload = json.loads(MATRIX.read_text(encoding="utf-8"))
        modules = payload["modules"]
        self.assertEqual(EXPECTED_MODULES, set(modules))
        self.assertEqual(len(EXPECTED_MODULES), len(modules))

    def test_delivered_module_has_real_entry_and_verification(self):
        payload = json.loads(MATRIX.read_text(encoding="utf-8"))
        delivered = {
            name: module for name, module in payload["modules"].items()
            if module["status"] == "delivered"
        }
        self.assertEqual({"member", "mp", "pay", "report"}, set(delivered))
        for name, module in delivered.items():
            with self.subTest(module=name):
                self.assertTrue((ROOT / module["migration"]).is_file())
                self.assertTrue(module["verification"])

    def test_blocked_modules_explain_missing_production_source(self):
        payload = json.loads(MATRIX.read_text(encoding="utf-8"))
        for name, module in payload["modules"].items():
            if module["status"] == "delivered":
                continue
            if module["status"] == "generated-pending-verification":
                self.assertTrue((ROOT / module["migration"]).is_file(), name)
                self.assertTrue(module["reason"], name)
                continue
            self.assertEqual("blocked-source-incomplete", module["status"], name)
            self.assertTrue(module["reason"], name)
            self.assertTrue(module["references"], name)


if __name__ == "__main__":
    unittest.main()
