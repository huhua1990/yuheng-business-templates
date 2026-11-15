import unittest
from pathlib import Path


class ErpStockPrecisionTests(unittest.TestCase):
    def test_inventory_sum_does_not_convert_through_double(self):
        source = (Path(__file__).resolve().parents[1] /
                  "template-erp/dal/mysql/stock/ErpStockMapper.java").read_text(encoding="utf-8")
        self.assertNotIn('MapUtil.getDouble(result.get(0), "sum_count"', source)
        self.assertIn('MapUtil.get(result.get(0), "sum_count", BigDecimal.class)', source)
