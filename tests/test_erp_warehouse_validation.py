"""Keep the copyable warehouse boundary aligned with the existing DDL."""
from pathlib import Path
import re
import unittest


ROOT = Path(__file__).resolve().parents[1]


class ErpWarehouseValidationContractTests(unittest.TestCase):
    def test_warehouse_name_validation_matches_its_database_limit(self):
        ddl = (ROOT / "template-erp/db/changelog/001-erp-schema.sql").read_text()
        table = ddl.split("CREATE TABLE `erp_warehouse`", 1)[1].split("ENGINE=", 1)[0]
        limit = re.search(r"`name` varchar\((\d+)\)", table).group(1)
        source = (ROOT / "template-erp/controller/admin/stock/vo/warehouse/ErpWarehouseSaveReqVO.java").read_text()
        name_declaration = source.split("private String name;", 1)[0].rsplit("private Long id;", 1)[1]
        self.assertRegex(name_declaration, rf"@Size\(max\s*=\s*{limit}\b")

    def test_warehouse_form_declares_the_same_limit(self):
        form = (ROOT / "template-erp/ui/erp/stock/warehouse/WarehouseForm.vue").read_text()
        self.assertRegex(form, r'<el-input[^>]*v-model="formData.name"[^>]*maxlength="20"')
        name_rules = form.split("const formRules", 1)[1].split("sort:", 1)[0]
        self.assertRegex(name_rules, r"max:\s*20\b")


if __name__ == "__main__":
    unittest.main()
