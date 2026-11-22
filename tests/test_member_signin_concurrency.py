import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SERVICE = ROOT / "template-member/service/signin/MemberSignInRecordServiceImpl.java"
MAPPER = ROOT / "template-member/dal/mysql/user/MemberUserMapper.java"


class MemberSignInConcurrencyContractTests(unittest.TestCase):
    def test_sign_in_locks_member_row_before_reading_last_record(self):
        service = SERVICE.read_text(encoding="utf-8")
        mapper = MAPPER.read_text(encoding="utf-8")

        self.assertIn("memberUserMapper", service)
        self.assertIn("selectByIdForUpdate(userId)", service)
        self.assertIn("MemberUserMapper", service)
        self.assertIn("default MemberUserDO selectByIdForUpdate(Long id)", mapper)
        self.assertIn("selectOneForUpdate(MemberUserDO::getId, id)", mapper)


if __name__ == "__main__":
    unittest.main()
