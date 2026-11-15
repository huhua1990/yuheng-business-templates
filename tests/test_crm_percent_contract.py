import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class CrmBusinessPercentContractTests(unittest.TestCase):
    def test_business_status_retains_decimal_precision_across_persistence_contract(self):
        base = ROOT / "template-crm"
        for path in (
            "dal/dataobject/business/CrmBusinessStatusDO.java",
            "controller/admin/business/vo/status/CrmBusinessStatusSaveReqVO.java",
            "controller/admin/business/vo/status/CrmBusinessStatusRespVO.java",
        ):
            with self.subTest(path=path):
                source = (base / path).read_text(encoding="utf-8")
                self.assertRegex(source, r"private\s+BigDecimal\s+percent\s*;")
        schema = (base / "db/changelog/001-crm-schema.sql").read_text(encoding="utf-8")
        self.assertRegex(schema, r"`percent`\s+decimal\(24,\s*6\)")
