import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class MemberUiContractTests(unittest.TestCase):
    def test_point_record_page_does_not_render_unimplemented_form(self):
        source = (ROOT / "template-member/ui/member/point/record/index.vue").read_text()
        self.assertNotIn("<RecordForm", source)
        self.assertNotIn("formRef", source)

    def test_sign_in_config_does_not_log_member_configuration(self):
        source = (ROOT / "template-member/ui/member/signin/config/index.vue").read_text()
        self.assertNotRegex(source, r"console\.(?:log|info|debug)\s*\(")


if __name__ == "__main__":
    unittest.main()
