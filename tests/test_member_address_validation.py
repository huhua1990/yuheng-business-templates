import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class MemberAddressValidationTests(unittest.TestCase):
    def test_address_recipient_name_is_bounded_to_schema_width(self):
        source = (ROOT / "template-member/controller/app/address/vo/AppAddressBaseVO.java").read_text()
        self.assertIn("@Length(max = 10", source)
        self.assertIn("收件人名称不能超过 10 个字符", source)


if __name__ == "__main__":
    unittest.main()
