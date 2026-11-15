import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1] / "template-crm/db/changelog"


class CrmOwnerMigrationTests(unittest.TestCase):
    def test_owner_conversion_is_registered_and_rejects_unsafe_values(self):
        self.assertIn("003-crm-contact-owner.sql", (ROOT / "changelog.yaml").read_text())
        sql = (ROOT / "003-crm-contact-owner.sql").read_text()
        self.assertIn("--preconditions onFail:HALT onError:HALT", sql)
        self.assertIn("9223372036854775807", sql)
        self.assertIn("REGEXP_LIKE", sql)
        self.assertIn("MODIFY COLUMN `owner_user_id` bigint NULL DEFAULT NULL", sql)
