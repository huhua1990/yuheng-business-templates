import json
import unittest
from pathlib import Path

import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from template_update import collect_sources, load_mapping  # noqa: E402


ROOT = Path(__file__).resolve().parents[1]


class TemplateMappingContractTests(unittest.TestCase):
    CASES = {
        "pay": {
            "mapping": ROOT / "docs/template-pay-mapping.example.json",
            "sources": {
                "template-pay/api",
                "template-pay/controller",
                "template-pay/convert",
                "template-pay/dal",
                "template-pay/enums",
                "template-pay/framework",
                "template-pay/job",
                "template-pay/service",
                "template-pay/db/changelog",
                "template-pay/ui/api/pay",
                "template-pay/ui/pay",
            },
            "package": "com.yuheng.template.pay",
        },
        "pms": {
            "mapping": ROOT / "docs/template-pms-mapping.example.json",
            "sources": {
                "template-pms/controller",
                "template-pms/dal",
                "template-pms/enums",
                "template-pms/framework",
                "template-pms/job",
                "template-pms/service",
                "template-pms/db/changelog",
                "template-pms/ui/api/pms",
                "template-pms/ui/pms",
            },
            "package": "com.yuheng.template.pms",
        },
    }

    def test_pay_and_pms_examples_are_complete_and_renderable(self):
        for module, case in self.CASES.items():
            with self.subTest(module=module):
                mapping = load_mapping(case["mapping"])
                self.assertEqual(module, mapping["module"])
                self.assertEqual(case["sources"], {item["source"] for item in mapping["mappings"]})

                rendered = collect_sources(ROOT, mapping)
                self.assertTrue(rendered)
                self.assertTrue(any(path.endswith("/changelog.yaml") for path in rendered))
                self.assertTrue(any(path.startswith("yuheng-demo-ui/src/") for path in rendered))
                for content in rendered.values():
                    if b"com.yuheng.template." in content:
                        self.fail(f"{module} mapping left a template package reference")

    def test_examples_have_consumer_targets_and_only_use_known_replacements(self):
        for module, case in self.CASES.items():
            with self.subTest(module=module):
                payload = json.loads(case["mapping"].read_text(encoding="utf-8"))
                self.assertEqual([[case["package"], f"com.yuheng.demo.module.{module}"]], payload["replacements"])
                targets = [item["target"] for item in payload["mappings"]]
                self.assertTrue(all(target.startswith("yuheng-demo-") for target in targets))


if __name__ == "__main__":
    unittest.main()
