import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "template-member/ui/member/integrations.ts"


class MemberOptionalIntegrationTests(unittest.TestCase):
    def test_member_core_pages_have_no_static_optional_business_imports(self):
        for relative in (
            "template-member/ui/member/user/index.vue",
            "template-member/ui/member/user/detail/index.vue",
            "template-member/ui/member/user/detail/UserAccountInfo.vue",
        ):
            source = (ROOT / relative).read_text(encoding="utf-8")
            self.assertNotRegex(source, r"@/(?:api/(?:pay|mall)|views/mall)")
        self.assertTrue((ROOT / "template-member/ui/member/integration-components.ts").is_file())

    def test_member_only_consumer_defaults_optional_modules_to_off(self):
        source = SOURCE.read_text(encoding="utf-8")
        self.assertIn("VITE_MEMBER_ENABLE_PAY", source)
        self.assertIn("VITE_MEMBER_ENABLE_PRODUCT", source)
        self.assertIn("VITE_MEMBER_ENABLE_TRADE", source)
        self.assertIn("VITE_MEMBER_ENABLE_PROMOTION", source)
        self.assertIn("=== 'true'", source)

    def test_member_detail_and_list_gate_cross_module_entrypoints(self):
        for relative in (
            "template-member/ui/member/user/detail/index.vue",
            "template-member/ui/member/user/index.vue",
        ):
            source = (ROOT / relative).read_text(encoding="utf-8")
            self.assertIn("resolveMemberIntegrations", source)
        detail = (ROOT / "template-member/ui/member/user/detail/index.vue").read_text(encoding="utf-8")
        for marker in (
            "integrations.pay",
            "integrations.trade",
            "integrations.product",
            "integrations.promotion",
        ):
            self.assertIn(marker, detail)
        listing = (ROOT / "template-member/ui/member/user/index.vue").read_text(encoding="utf-8")
        self.assertIn("integrations.pay", listing)
        self.assertIn("integrations.promotion", listing)

    def test_member_account_info_hides_wallet_fields_when_pay_is_disabled(self):
        source = (ROOT / "template-member/ui/member/user/detail/UserAccountInfo.vue").read_text(
            encoding="utf-8"
        )
        self.assertIn("showWallet", source)
        self.assertEqual(source.count('v-if="showWallet"'), 3)
        for field in ("member_balance", "member_expenditure_balance", "member_recharge_balance"):
            self.assertIn(f'<el-descriptions-item v-if="showWallet">\n      <template #label>\n        <descriptions-item-label icon="svg-icon:{field}"', source)
        self.assertIn('<el-descriptions-item>\n      <template #label>\n        <descriptions-item-label icon="ep:coin" label=" 总积分 "', source)


if __name__ == "__main__":
    unittest.main()
