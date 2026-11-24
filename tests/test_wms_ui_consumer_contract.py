import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class WmsUiConsumerContractTests(unittest.TestCase):
    def test_platform_imports_use_public_core_entries(self):
        forbidden = re.compile(r"from ['\"]@/(?:utils/(?:dict|formatTime|download|tree|constants)|views/system/user/components/UserSelectV2\.vue)['\"]")
        for path in (ROOT / "template-wms/ui/wms").rglob("*"):
            if path.suffix in (".ts", ".vue"):
                with self.subTest(path=path.relative_to(ROOT)):
                    self.assertIsNone(forbidden.search(path.read_text(encoding="utf-8")))

    def test_platform_null_guard_uses_public_core_entry(self):
        for relative in ("md/item/index.vue", "utils/format.ts"):
            with self.subTest(path=relative):
                source = (ROOT / "template-wms/ui/wms" / relative).read_text(encoding="utf-8")
                self.assertIn("from 'yuheng-ui/compat/utils/is'", source)
                self.assertNotIn("from '@/utils/is'", source)

    def test_export_api_parameters_have_explicit_types(self):
        for relative in ("md/item/brand/index.ts", "md/warehouse/index.ts"):
            with self.subTest(path=relative):
                source = (ROOT / "template-wms/ui/api/wms" / relative).read_text(encoding="utf-8")
                self.assertIsNone(re.search(r"async\s*\(\s*params\s*\)", source))

    def test_print_pages_use_wms_owned_barcode_assets(self):
        for relative in (
            "order/check/CheckOrderPrint.vue",
            "order/movement/MovementOrderPrint.vue",
            "order/receipt/ReceiptOrderPrint.vue",
            "order/shipment/ShipmentOrderPrint.vue",
        ):
            with self.subTest(path=relative):
                source = (ROOT / "template-wms/ui/wms" / relative).read_text(encoding="utf-8")
                self.assertIn("@/views/wms/components/Barcode.vue", source)
                self.assertIn("@/views/wms/utils/barcode", source)
                self.assertNotIn("@/views/mes/", source)
        self.assertTrue((ROOT / "template-wms/ui/wms/components/Barcode.vue").is_file())
        self.assertTrue((ROOT / "template-wms/ui/wms/utils/barcode.ts").is_file())
        component = (ROOT / "template-wms/ui/wms/components/Barcode.vue").read_text(encoding="utf-8")
        self.assertIn("BARCODE_FORMAT_MAP[props.format as BarcodeFormatEnum]", component)

    def test_wms_mapping_declares_barcode_package_dependencies(self):
        import json

        mapping = json.loads((ROOT / "docs/template-wms-mapping.example.json").read_text(encoding="utf-8"))
        dependencies = mapping["consumerDependencies"]["npm"]
        self.assertEqual(
            {"qrcode", "@types/qrcode", "jsbarcode", "@types/jsbarcode"},
            {item["name"] for item in dependencies},
        )
        self.assertIn("direct dependencies", mapping["consumerDependencies"]["reason"])


if __name__ == "__main__":
    unittest.main()
