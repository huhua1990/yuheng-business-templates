import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class ConsumerContractTest(unittest.TestCase):
    def test_pay_pms_use_core_exports_for_platform_stores_and_selectors(self):
        forbidden = ("@/store/modules/", "@/views/system/")
        for module in ("template-pay/ui", "template-pms/ui"):
            for path in (ROOT / module).rglob("*.vue"):
                for alias in forbidden:
                    with self.subTest(path=path.relative_to(ROOT), alias=alias):
                        self.assertNotIn(alias, path.read_text())

    def test_member_after_sale_status_tabs_use_strings(self):
        text = (ROOT / 'template-member/ui/member/user/detail/UserAftersaleList.vue').read_text()
        self.assertIn('for (const dict of getStrDictOptions(DICT_TYPE.TRADE_AFTER_SALE_STATUS))', text)

    def test_pms_direct_dependencies_are_documented(self):
        text = (ROOT / 'template-pms/README.md').read_text()
        for dependency in ('`dayjs`', '`vuedraggable`', 'yuheng-ui > qs'):
            self.assertIn(dependency, text)

    def test_pms_lifecycle_hooks_are_explicit(self):
        for name in ("pm/iteration/list/IterationList.vue", "pm/workitem/list/WorkItemAllList.vue", "pm/workitem/list/WorkItemList.vue"):
            text = (ROOT / "template-pms/ui/pms" / name).read_text()
            self.assertIn("import { onDeactivated } from 'vue'", text, name)

    def test_pay_channel_status_uses_numeric_dictionary(self):
        for name in ("AlipayChannelForm.vue", "MockChannelForm.vue", "WalletChannelForm.vue", "WeixinChannelForm.vue"):
            text = (ROOT / "template-pay/ui/pay/app/components/channel" / name).read_text()
            self.assertIn("getIntDictOptions(DICT_TYPE.COMMON_STATUS)", text, name)
            self.assertNotIn("parseInt(dict.value)", text, name)


if __name__ == "__main__":
    unittest.main()
