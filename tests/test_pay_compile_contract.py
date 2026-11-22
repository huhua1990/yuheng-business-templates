import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
PAY = ROOT / "template-pay"


class PayCompileContractTests(unittest.TestCase):
    def test_pay_readme_declares_consumer_payment_sdk_dependencies(self):
        source = (PAY / "README.md").read_text(encoding="utf-8")
        self.assertIn("com.alipay.sdk:alipay-sdk-java:4.40.1014.ALL", source)
        self.assertIn(
            "com.github.binarywang:weixin-java-pay:4.8.6-20260919.232150",
            source,
        )

    def test_pay_readme_requires_core_lombok_rules_in_consumer_project(self):
        source = (PAY / "README.md").read_text(encoding="utf-8")
        self.assertIn("lombok.config", source)
        self.assertIn("lombok.accessors.chain=true", source)

    def test_module_readmes_describe_explicit_previewed_updates(self):
        for module in ("pay", "pms"):
            with self.subTest(module=module):
                source = (ROOT / f"template-{module}" / "README.md").read_text(encoding="utf-8")
                self.assertIn("明确发起", source)
                self.assertIn("预览", source)
                self.assertIn("保留消费端定制", source)


if __name__ == "__main__":
    unittest.main()
