import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ITEM_FORMS = (
    "purchase/order/components/PurchaseOrderItemForm.vue",
    "sale/order/components/SaleOrderItemForm.vue",
    "stock/in/components/StockInItemForm.vue",
    "stock/out/components/StockOutItemForm.vue",
    "stock/move/components/StockMoveItemForm.vue",
    "stock/check/components/StockCheckItemForm.vue",
)


class ErpProductUnitSelectionTest(unittest.TestCase):
    def test_selecting_product_sets_required_unit_id_on_every_document_line(self):
        for relative_path in ITEM_FORMS:
            with self.subTest(form=relative_path):
                source = (ROOT / "template-erp/ui/erp" / relative_path).read_text()
                handler = re.search(
                    r"const onChangeProduct\s*=\s*\([^)]*\)\s*=>\s*\{(.*?)\n\}",
                    source,
                    re.S,
                )
                self.assertIsNotNone(handler, relative_path)
                self.assertRegex(handler.group(1), r"row\.productUnitId\s*=\s*product\.unitId")


if __name__ == "__main__":
    unittest.main()
