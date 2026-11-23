import json
import unittest
from pathlib import Path

import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from template_update import collect_sources, load_mapping  # noqa: E402


ROOT = Path(__file__).resolve().parents[1]


class TemplateMappingContractTests(unittest.TestCase):
    CASES = {
        "member": {
            "mapping": ROOT / "docs/template-member-mapping.example.json",
            "sources": {
                "template-member/controller",
                "template-member/convert",
                "template-member/dal",
                "template-member/enums",
                "template-member/framework",
                "template-member/service",
                "template-member/db/changelog",
                "template-member/mq",
                "template-member/api",
                "template-member/package-info.java",
                "template-member/ui/api",
                "template-member/ui/member",
            },
            "package": "com.yuheng.template.member",
        },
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
        "crm": {
            "mapping": ROOT / "docs/template-crm-mapping.example.json",
            "sources": {
                "template-crm/controller",
                "template-crm/convert",
                "template-crm/dal",
                "template-crm/enums",
                "template-crm/framework",
                "template-crm/job",
                "template-crm/resources",
                "template-crm/service",
                "template-crm/util",
                "template-crm/db/changelog",
                "template-crm/package-info.java",
                "template-crm/ui/api/crm",
                "template-crm/ui/crm",
            },
            "package": "com.yuheng.template.crm",
        },
    }

    def test_module_examples_are_complete_and_renderable(self):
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
