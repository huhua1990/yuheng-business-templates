import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class ErpTenantContractTests(unittest.TestCase):
    def test_erp_document_prices_and_discount_percentages_stay_in_range(self):
        paths = [
            "template-erp/controller/admin/purchase/vo/order/ErpPurchaseOrderSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/in/ErpPurchaseInSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/returns/ErpPurchaseReturnSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/order/ErpSaleOrderSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/out/ErpSaleOutSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/returns/ErpSaleReturnSaveReqVO.java",
        ]
        for relative_path in paths:
            source = (ROOT / relative_path).read_text(encoding="utf-8")
            with self.subTest(vo=relative_path):
                self.assertRegex(
                    source,
                    r'@DecimalMin\(value = "0", message = "产品单价不能小于 0"\)\s+'
                    r'private BigDecimal productPrice;',
                )
                if "private BigDecimal discountPercent;" in source:
                    field = source.split("private BigDecimal discountPercent;", 1)[0].rsplit("\n", 3)[-3:]
                    self.assertRegex(
                        "\n".join(field),
                        r'@DecimalMin\(value = "0", message = "优惠率不能小于 0"\)',
                    )
                    self.assertRegex(
                        source.split("private BigDecimal discountPercent;", 1)[0],
                        r'@DecimalMax\(value = "100", message = "优惠率不能大于 100"\)\s+$',
                    )

    def test_physical_stock_movement_quantities_must_be_positive(self):
        paths = [
            "template-erp/controller/admin/purchase/vo/in/ErpPurchaseInSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/returns/ErpPurchaseReturnSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/out/ErpSaleOutSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/returns/ErpSaleReturnSaveReqVO.java",
            "template-erp/controller/admin/stock/vo/in/ErpStockInSaveReqVO.java",
            "template-erp/controller/admin/stock/vo/out/ErpStockOutSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/order/ErpPurchaseOrderSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/order/ErpSaleOrderSaveReqVO.java",
        ]
        for relative_path in paths:
            source = (ROOT / relative_path).read_text(encoding="utf-8")
            item = source.split("private BigDecimal count;", 1)[0].rsplit("public static class Item", 1)[-1]
            with self.subTest(vo=relative_path):
                self.assertRegex(source, r"@Valid\s+(?:@NotEmpty\([^\n]+\)\s+)?private List<Item> items;")
                self.assertRegex(
                    item,
                    r'@DecimalMin\(value = "0", inclusive = false, message = "产品数量必须大于 0"\)',
                )

    def test_erp_tax_percentages_stay_within_zero_and_one_hundred(self):
        paths = [
            "template-erp/controller/admin/purchase/vo/order/ErpPurchaseOrderSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/in/ErpPurchaseInSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/returns/ErpPurchaseReturnSaveReqVO.java",
            "template-erp/controller/admin/purchase/vo/supplier/ErpSupplierSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/order/ErpSaleOrderSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/out/ErpSaleOutSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/returns/ErpSaleReturnSaveReqVO.java",
            "template-erp/controller/admin/sale/vo/customer/ErpCustomerSaveReqVO.java",
        ]
        for relative_path in paths:
            source = (ROOT / relative_path).read_text(encoding="utf-8")
            with self.subTest(vo=relative_path):
                self.assertRegex(
                    source,
                    r'@DecimalMin\(value = "0", message = "税率不能小于 0"\)'
                    r'[\s\S]{0,100}@DecimalMax\(value = "100", message = "税率不能大于 100"\)'
                    r'[\s\S]{0,100}private BigDecimal taxPercent;',
                )

    def test_product_and_inventory_unit_prices_cannot_be_negative(self):
        cases = {
            "template-erp/controller/admin/product/vo/product/ProductSaveReqVO.java": [
                ("weight", "基础重量"), ("purchasePrice", "采购价格"),
                ("salePrice", "销售价格"), ("minPrice", "最低价格"),
            ],
            "template-erp/controller/admin/stock/vo/check/ErpStockCheckSaveReqVO.java": [
                ("productPrice", "产品单价"),
            ],
            "template-erp/controller/admin/stock/vo/in/ErpStockInSaveReqVO.java": [
                ("productPrice", "产品单价"),
            ],
            "template-erp/controller/admin/stock/vo/move/ErpStockMoveSaveReqVO.java": [
                ("productPrice", "产品单价"),
            ],
            "template-erp/controller/admin/stock/vo/out/ErpStockOutSaveReqVO.java": [
                ("productPrice", "产品单价"),
            ],
        }
        for relative_path, fields in cases.items():
            source = (ROOT / relative_path).read_text(encoding="utf-8")
            for field_name, label in fields:
                with self.subTest(vo=relative_path, field=field_name):
                    self.assertRegex(
                        source,
                        rf'@DecimalMin\(value = "0", message = "{label}不能小于 0"\)'
                        rf'[\s\S]{{0,100}}private BigDecimal {field_name};',
                    )

    def test_erp_entities_use_core_tenant_base_type_for_tenant_interception(self):
        entity_paths = sorted((ROOT / "template-erp/dal/dataobject").rglob("*.java"))
        entity_paths = [
            path for path in entity_paths
            if re.search(r'@TableName\(', path.read_text(encoding="utf-8"))
        ]
        self.assertTrue(entity_paths)
        for path in entity_paths:
            with self.subTest(entity=path.name):
                source = path.read_text(encoding="utf-8")
                self.assertIn(
                    "import com.yuheng.platform.framework.tenant.core.db.TenantBaseDO;",
                    source,
                )
                self.assertRegex(source, r"class\s+\w+\s+extends\s+TenantBaseDO\b")

    def test_erp_migration_has_tenant_column_for_every_entity(self):
        migration = (ROOT / "template-erp/db/changelog/001-erp-schema.sql").read_text(
            encoding="utf-8"
        )
        table_blocks = re.findall(
            r"CREATE TABLE `([^`]+)`\s*\((.*?)\)\s*ENGINE=", migration, flags=re.S
        )
        self.assertTrue(table_blocks)
        for table_name, columns in table_blocks:
            with self.subTest(table=table_name):
                self.assertRegex(columns, r"(?m)^\s*`tenant_id`\s+bigint\b")

    def test_stock_active_row_uniqueness_is_tenant_scoped_and_keeps_deleted_history(self):
        changelog = (ROOT / "template-erp/db/changelog/changelog.yaml").read_text(
            encoding="utf-8"
        )
        self.assertIn("003-erp-stock-active-uniqueness.sql", changelog)
        migration = (
            ROOT / "template-erp/db/changelog/003-erp-stock-active-uniqueness.sql"
        ).read_text(encoding="utf-8")
        self.assertIn("IF(`deleted` = b'0', 1, NULL)", migration)
        self.assertRegex(
            migration,
            r"UNIQUE KEY `uk_tenant_product_warehouse_active`\s*"
            r"\(`tenant_id`,`product_id`,`warehouse_id`,`active_marker`\)",
        )
        self.assertRegex(migration, r"GROUP BY tenant_id, product_id, warehouse_id")

    def test_inventory_mutation_locks_the_row_inside_a_transaction(self):
        mapper = (ROOT / "template-erp/dal/mysql/stock/ErpStockMapper.java").read_text(
            encoding="utf-8"
        )
        service = (ROOT / "template-erp/service/stock/ErpStockServiceImpl.java").read_text(
            encoding="utf-8"
        )
        self.assertIn("insertIfAbsent", mapper)
        self.assertIn("selectByProductIdAndWarehouseIdForUpdate", mapper)
        self.assertIn("@Transactional(rollbackFor = Exception.class)", service)
        self.assertIn("stockMapper.insertIfAbsent(tenantId, productId, warehouseId)", service)
        self.assertIn("stockMapper.selectByProductIdAndWarehouseIdForUpdate", service)

    def test_stock_initialization_skips_department_data_permission_sql_parser(self):
        mapper = (ROOT / "template-erp/dal/mysql/stock/ErpStockMapper.java").read_text(
            encoding="utf-8"
        )
        endpoint = mapper.split("int insertIfAbsent", 1)[0].rsplit("@Update", 1)[-1]
        self.assertIn('@InterceptorIgnore(dataPermission = "1")', endpoint)

    def test_default_status_mutations_require_update_permission(self):
        expected = {
            "template-erp/controller/admin/stock/ErpWarehouseController.java":
                "@ss.hasPermission('erp:warehouse:update')",
            "template-erp/controller/admin/finance/ErpAccountController.java":
                "@ss.hasPermission('erp:account:update')",
        }
        for relative_path, permission in expected.items():
            source = (ROOT / relative_path).read_text(encoding="utf-8")
            endpoint = source.split('@PutMapping("/update-default-status")', 1)[1]
            endpoint = endpoint.split("@DeleteMapping", 1)[0]
            with self.subTest(endpoint=relative_path):
                self.assertIn(permission, endpoint)

    def test_default_account_switch_rolls_back_when_new_default_update_fails(self):
        source = (ROOT / "template-erp/service/finance/ErpAccountServiceImpl.java").read_text(encoding="utf-8")
        method = source.split("public void updateAccountDefaultStatus", 1)[0].rsplit("@Override", 1)[-1]
        self.assertRegex(method, r"@Transactional\(rollbackFor = Exception\.class\)\s*$")

    def test_audit_status_mutations_validate_the_supported_status_enum(self):
        controllers = sorted(
            (ROOT / "template-erp/controller/admin").rglob("*Controller.java")
        )
        status_controllers = []
        for path in controllers:
            source = path.read_text(encoding="utf-8")
            if '@PutMapping("/update-status")' not in source:
                continue
            status_controllers.append(path)
            endpoint = source.split('@PutMapping("/update-status")', 1)[1]
            endpoint = endpoint.split("\n    }", 1)[0]
            with self.subTest(controller=path.name):
                self.assertIn("ErpAuditStatusValidation.validate(status);", endpoint)
                self.assertIn("import com.yuheng.template.erp.enums.ErpAuditStatus;", source)
                self.assertIn("import com.yuheng.template.erp.enums.ErpAuditStatusValidation;", source)
        self.assertEqual(len(status_controllers), 12)

    def test_audit_status_validation_uses_core_validator_and_the_status_enum(self):
        source = (ROOT / "template-erp/enums/ErpAuditStatusValidation.java").read_text(
            encoding="utf-8"
        )
        self.assertIn("ValidationUtils.validate(new StatusRequest(status));", source)
        self.assertRegex(
            source,
            r"@NotNull[\s\S]*@InEnum\(value = ErpAuditStatus.class,",
        )


if __name__ == "__main__":
    unittest.main()
