import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class MemberMigrationTests(unittest.TestCase):
    def test_member_migration_is_self_contained_and_matches_current_tables(self):
        migration = ROOT / "template-member/db/changelog/001-member-schema.sql"
        self.assertTrue(migration.is_file(), "member template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(11, len(tables))
        self.assertEqual(11, len(set(tables)))
        self.assertIn("`email` varchar(50) NULL DEFAULT NULL", text)
        self.assertIn("`experience` int NULL DEFAULT NULL COMMENT '签到的经验'", text)
        self.assertNotIn("uk_mobile", text)
        self.assertIn("`idx_user_biz_type` (`user_id`,`biz_type`)", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_member_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-member/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "member schema must be discoverable by the consumer Liquibase root")
        self.assertIn("001-member-schema.sql", entry.read_text(encoding="utf-8"))

    def test_member_mobile_uniqueness_is_tenant_scoped_and_allows_deleted_reuse(self):
        changelog = (ROOT / "template-member/db/changelog/changelog.yaml").read_text(
            encoding="utf-8"
        )
        self.assertIn("002-member-mobile-uniqueness.sql", changelog)
        migration = ROOT / "template-member/db/changelog/002-member-mobile-uniqueness.sql"
        self.assertTrue(migration.is_file())
        text = migration.read_text(encoding="utf-8")
        self.assertIn("DROP INDEX `uk_mobile`", text)
        self.assertIn("GROUP BY tenant_id, mobile", text)
        self.assertIn("deleted = b'0'", text)
        self.assertIn("active_mobile_marker", text)
        self.assertIn("UNIQUE KEY `uk_tenant_mobile_active`", text)
        self.assertIn("MODIFY COLUMN `mobile` varchar(11) NULL", text)
        self.assertIn("MODIFY COLUMN `email` varchar(50) NULL", text)
        self.assertIn("onFail:HALT", text)
        first_ddl = min(position for position in (text.find("DROP INDEX"), text.find("ALTER TABLE")) if position >= 0)
        self.assertLess(text.find("GROUP BY tenant_id, mobile"), first_ddl)
        self.assertLess(text.find("CHAR_LENGTH(`mobile`) > 11"), first_ddl)
        self.assertLess(text.find("CHAR_LENGTH(`email`) > 50"), first_ddl)
        self.assertNotRegex(text, r"(?im)^\s*(?:DELETE|UPDATE)\s+`?member_user`?")

class ReportMigrationTests(unittest.TestCase):
    def test_report_migration_contains_only_the_source_backed_business_table(self):
        migration = ROOT / "template-report/db/changelog/001-report-go-view-project.sql"
        self.assertTrue(migration.is_file(), "report template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(["report_go_view_project"], tables)
        self.assertIn("`tenant_id` bigint NOT NULL DEFAULT 0", text)
        self.assertIn("`content` text", text)
        self.assertNotRegex(text, r"(?im)^\s*(?:INSERT|REPLACE)\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_report_liquibase_entry_registers_formatted_sql(self):
        entry = ROOT / "template-report/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "report schema must be discoverable by consumer Liquibase")
        self.assertIn("001-report-go-view-project.sql", entry.read_text(encoding="utf-8"))


class BpmMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "bpm_category",
        "bpm_form",
        "bpm_oa_leave",
        "bpm_process_definition_info",
        "bpm_process_expression",
        "bpm_process_instance_copy",
        "bpm_process_listener",
        "bpm_user_group",
    }

    def test_bpm_migration_matches_current_source_and_excludes_shared_flowable(self):
        migration = ROOT / "template-bpm/db/changelog/001-bpm-schema.sql"
        self.assertTrue(migration.is_file(), "bpm template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`allow_cancel_running_process` bit(1)", text)
        self.assertIn("`start_user_ids` varchar(1000)", text)
        self.assertIn("`print_template_setting` text", text)
        self.assertIn("`activity_id` varchar(64)", text)
        self.assertNotIn("ACT_RU_", text)
        self.assertNotIn("ACT_HI_", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_bpm_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-bpm/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "bpm schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-bpm-schema.sql", entry.read_text(encoding="utf-8"))


class IdentifierWidthMigrationTests(unittest.TestCase):
    def test_crm_and_erp_register_identifier_width_corrections(self):
        for module, filename, columns in (
            ("crm", "002-crm-identifier-width.sql", ("`contact_id`", "`business_id`", "`qq`")),
            ("erp", "002-erp-identifier-width.sql", ("`unit_id`",)),
        ):
            with self.subTest(module=module):
                directory = ROOT / f"template-{module}/db/changelog"
                self.assertIn(filename, (directory / "changelog.yaml").read_text(encoding="utf-8"))
                text = (directory / filename).read_text(encoding="utf-8")
                for column in columns:
                    self.assertRegex(text, re.escape(column) + r"\s+bigint\b")
                if module == "crm":
                    self.assertRegex(text, r"`id`\s+bigint\s+NOT NULL\s+AUTO_INCREMENT")


class ErpMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "erp_account",
        "erp_customer",
        "erp_finance_payment",
        "erp_finance_payment_item",
        "erp_finance_receipt",
        "erp_finance_receipt_item",
        "erp_product",
        "erp_product_category",
        "erp_product_unit",
        "erp_purchase_in",
        "erp_purchase_in_items",
        "erp_purchase_order",
        "erp_purchase_order_items",
        "erp_purchase_return",
        "erp_purchase_return_items",
        "erp_sale_order",
        "erp_sale_order_items",
        "erp_sale_out",
        "erp_sale_out_items",
        "erp_sale_return",
        "erp_sale_return_items",
        "erp_stock",
        "erp_stock_check",
        "erp_stock_check_item",
        "erp_stock_in",
        "erp_stock_in_item",
        "erp_stock_move",
        "erp_stock_move_item",
        "erp_stock_out",
        "erp_stock_out_item",
        "erp_stock_record",
        "erp_supplier",
        "erp_warehouse",
    }

    def test_erp_migration_matches_current_source_and_has_business_indexes(self):
        migration = ROOT / "template-erp/db/changelog/001-erp-schema.sql"
        self.assertTrue(migration.is_file(), "erp template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`move_id` bigint NOT NULL", text)
        self.assertIn("`from_warehouse_id` bigint NOT NULL", text)
        self.assertIn("`to_warehouse_id` bigint NOT NULL", text)
        self.assertIn("KEY `idx_no` (`no`)", text)
        self.assertIn("KEY `idx_tenant_status` (`tenant_id`,`status`)", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_erp_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-erp/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "erp schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-erp-schema.sql", entry.read_text(encoding="utf-8"))


class AiMigrationTests(unittest.TestCase):
    def test_ai_migration_covers_current_entities_and_excludes_credentials_data(self):
        migration = ROOT / "template-ai/db/changelog/001-ai-schema.sql"
        self.assertTrue(migration.is_file(), "ai template must ship a source-derived MySQL schema")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))
        source_tables = set()
        for source in (ROOT / "template-ai/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"',
                                            source.read_text(encoding="utf-8")))
        self.assertEqual(14, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertIn("`deleted` bit(1) NOT NULL DEFAULT b'0'", text)
        self.assertIn("`creator` varchar(64) DEFAULT ''", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_ai_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-ai/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "ai schema must be discoverable by consumer Liquibase")
        self.assertIn("001-ai-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-ai-query-indexes.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("003-ai-tenant-columns.sql", entry.read_text(encoding="utf-8"))

    def test_ai_query_indexes_cover_source_verified_composite_filters(self):
        migration = ROOT / "template-ai/db/changelog/002-ai-query-indexes.sql"
        self.assertTrue(migration.is_file(), "ai query indexes must be an incremental changeset")
        text = re.sub(r"\s+", " ", migration.read_text(encoding="utf-8"))
        self.assertIn(
            "CREATE INDEX `idx_type_status_platform_sort` ON `ai_model` "
            "(`type`, `status`, `platform`, `sort`)",
            text,
        )
        self.assertIn(
            "CREATE INDEX `idx_status_category` ON `ai_chat_role` "
            "(`status`, `category`)",
            text,
        )
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_ai_tenant_migration_requires_empty_tables_and_adds_tenant_columns(self):
        schema = (ROOT / "template-ai/db/changelog/001-ai-schema.sql").read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", schema)
        migration = ROOT / "template-ai/db/changelog/003-ai-tenant-columns.sql"
        self.assertTrue(migration.is_file(), "AI tenant columns must be added in a forward changeset")
        text = migration.read_text(encoding="utf-8")
        normalized = re.sub(r"\s+", " ", text)

        self.assertEqual(14, len(tables))
        preflight = re.search(
            r"--changeset yuheng-template-ai:ai-tenant-columns-000.*?(?=--changeset|\Z)",
            text,
            flags=re.DOTALL,
        )
        self.assertIsNotNone(preflight)
        preflight_body = re.sub(r"\s+", " ", preflight.group(0))
        self.assertIn("onFail:HALT", preflight_body)
        self.assertIn("onError:HALT", preflight_body)
        for table in tables:
            self.assertIn(f"SELECT COUNT(*) FROM `{table}`", preflight_body)
        self.assertIn("information_schema.columns", preflight_body)
        self.assertIn("information_schema.statistics", preflight_body)
        for table in tables:
            self.assertIn(f"'{table}'", preflight_body)

        table_changesets = {}
        for changeset in re.finditer(
            r"--changeset yuheng-template-ai:ai-tenant-columns-(?!000)(\d{3}).*?(?=--changeset|\Z)",
            text,
            flags=re.DOTALL,
        ):
            table_match = re.search(r"ALTER TABLE `([a-z0-9_]+)`", changeset.group(0))
            self.assertIsNotNone(table_match)
            table_changesets[table_match.group(1)] = changeset.group(0)

        self.assertEqual(set(tables), set(table_changesets))
        self.assertEqual(14, len(table_changesets))
        for table in tables:
            with self.subTest(table=table):
                body = re.sub(r"\s+", " ", table_changesets[table])
                self.assertRegex(
                    body,
                    rf"ALTER TABLE `{table}` ADD COLUMN `tenant_id` bigint NOT NULL, "
                    rf"ADD KEY `idx_tenant_id` \(`tenant_id`\)",
                )
        self.assertEqual(15, len(re.findall(r"--changeset yuheng-template-ai:ai-tenant-columns-", text)))
        self.assertNotRegex(normalized, r"(?i)UPDATE `[^`]+` SET `tenant_id`\s*=")
        self.assertNotRegex(normalized, r"(?i)`tenant_id` bigint NOT NULL DEFAULT")


class IotMigrationTests(unittest.TestCase):
    def test_iot_migration_covers_current_relational_entities_and_excludes_timeseries_data(self):
        migration = ROOT / "template-iot/db/changelog/001-iot-schema.sql"
        self.assertTrue(migration.is_file(), "iot template must ship a source-derived MySQL schema")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))
        source_tables = set()
        for source in (ROOT / "template-iot/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"',
                                            source.read_text(encoding="utf-8")))
        self.assertEqual(15, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertNotIn("iot_device_message", text)
        self.assertNotIn("iot_device_property", text)
        self.assertIn("`deleted` bit(1) NOT NULL DEFAULT b'0'", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")


    def test_iot_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-iot/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "iot schema must be discoverable by consumer Liquibase")
        self.assertIn("001-iot-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-iot-query-indexes.sql", entry.read_text(encoding="utf-8"))

    def test_iot_query_indexes_cover_source_verified_composite_filters(self):
        migration = ROOT / "template-iot/db/changelog/002-iot-query-indexes.sql"
        self.assertTrue(migration.is_file(), "iot query indexes must be an incremental changeset")
        text = re.sub(r"\s+", " ", migration.read_text(encoding="utf-8"))
        expected = [
            "CREATE INDEX `idx_scene_rule_device_process` ON `iot_alert_record` "
            "(`scene_rule_id`, `device_id`, `process_status`)",
            "CREATE INDEX `idx_tenant_product_key_device_name` ON `iot_device` "
            "(`tenant_id`, `product_key`, `device_name`)",
            "CREATE INDEX `idx_tenant_serial_number` ON `iot_device` "
            "(`tenant_id`, `serial_number`)",
            "CREATE INDEX `idx_product_id_version` ON `iot_ota_firmware` "
            "(`product_id`, `version`)",
            "CREATE INDEX `idx_firmware_id_status` ON `iot_ota_task` "
            "(`firmware_id`, `status`)",
            "CREATE INDEX `idx_task_id_status` ON `iot_ota_task_record` "
            "(`task_id`, `status`)",
            "CREATE INDEX `idx_product_id_name` ON `iot_thing_model` "
            "(`product_id`, `name`)",
        ]
        for statement in expected:
            with self.subTest(statement=statement):
                self.assertIn(statement, text)
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")


class MesTenantMigrationTests(unittest.TestCase):
    def test_mes_tenant_migration_is_registered_and_protects_existing_data(self):
        changelog = ROOT / "template-mes/db/changelog/changelog.yaml"
        self.assertIn("003-mes-tenant-columns.sql", changelog.read_text(encoding="utf-8"))

        schema = (ROOT / "template-mes/db/changelog/001-mes-schema.sql").read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", schema)
        self.assertEqual(133, len(tables))

        migration = ROOT / "template-mes/db/changelog/003-mes-tenant-columns.sql"
        self.assertTrue(migration.is_file(), "MES tenant columns must be added in a forward changeset")
        text = migration.read_text(encoding="utf-8")
        normalized = re.sub(r"\s+", " ", text)
        preflight = re.search(
            r"--changeset yuheng-template-mes:mes-tenant-columns-000.*?(?=--changeset|\Z)",
            text,
            flags=re.DOTALL,
        )
        self.assertIsNotNone(preflight)
        preflight_body = re.sub(r"\s+", " ", preflight.group(0))
        self.assertIn("onFail:HALT", preflight_body)
        self.assertIn("onError:HALT", preflight_body)
        self.assertIn("information_schema.columns", preflight_body)
        self.assertIn("information_schema.statistics", preflight_body)
        for table in tables:
            self.assertIn(f"SELECT COUNT(*) FROM `{table}`", preflight_body)
            self.assertIn(f"'{table}'", preflight_body)
            with self.subTest(table=table):
                self.assertRegex(
                    normalized,
                    rf"ALTER TABLE `{table}` ADD COLUMN `tenant_id` bigint NOT NULL, "
                    rf"ADD KEY `idx_tenant_id` \(`tenant_id`\)",
                )
        self.assertEqual(134, len(re.findall(r"--changeset yuheng-template-mes:mes-tenant-columns-", text)))
        self.assertNotRegex(normalized, r"(?i)UPDATE `[^`]+` SET `tenant_id`\s*=")
        self.assertNotRegex(normalized, r"(?i)`tenant_id` bigint NOT NULL DEFAULT")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")


class MesMigrationTests(unittest.TestCase):
    def test_mes_migration_covers_all_current_entities_and_excludes_data(self):
        migration = ROOT / "template-mes/db/changelog/001-mes-schema.sql"
        self.assertTrue(migration.is_file(), "mes template must ship a source-derived MySQL schema")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))
        source_tables = set()
        for source in (ROOT / "template-mes/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"',
                                            source.read_text(encoding="utf-8")))
        self.assertEqual(133, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertIn("`deleted` bit(1) NOT NULL DEFAULT b'0'", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_mes_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-mes/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "mes schema must be discoverable by consumer Liquibase")
        self.assertIn("001-mes-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-mes-query-indexes.sql", entry.read_text(encoding="utf-8"))

    def test_mes_query_indexes_cover_first_source_verified_association_batch(self):
        migration = ROOT / "template-mes/db/changelog/002-mes-query-indexes.sql"
        self.assertTrue(migration.is_file(), "mes query indexes must be an incremental changeset")
        text = re.sub(r"\s+", " ", migration.read_text(encoding="utf-8"))
        expected = [
            "CREATE INDEX `idx_day` ON `mes_cal_holiday` (`day`)",
            "CREATE INDEX `idx_plan_id_sort` ON `mes_cal_plan_shift` (`plan_id`, `sort`)",
            "CREATE INDEX `idx_code` ON `mes_pro_process` (`code`)",
            "CREATE INDEX `idx_route_id_sort` ON `mes_pro_route_process` (`route_id`, `sort`)",
            "CREATE INDEX `idx_template_id_item_id` ON `mes_qc_template_item` (`template_id`, `item_id`)",
            "CREATE INDEX `idx_item_warehouse_location_area_batch` ON `mes_wm_material_stock` "
            "(`item_id`, `warehouse_id`, `location_id`, `area_id`, `batch_id`)",
            "CREATE INDEX `idx_warehouse_id_code` ON `mes_wm_warehouse_location` "
            "(`warehouse_id`, `code`)",
        ]
        for statement in expected:
            with self.subTest(statement=statement):
                self.assertIn(statement, text)
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")


class CrmMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "crm_business",
        "crm_business_product",
        "crm_business_status",
        "crm_business_status_type",
        "crm_clue",
        "crm_contact",
        "crm_contact_business",
        "crm_contract",
        "crm_contract_config",
        "crm_contract_product",
        "crm_customer",
        "crm_customer_limit_config",
        "crm_customer_pool_config",
        "crm_follow_up_record",
        "crm_owner_record",
        "crm_permission",
        "crm_performance_config",
        "crm_product",
        "crm_product_category",
        "crm_receivable",
        "crm_receivable_plan",
    }

    def test_crm_migration_matches_current_source_and_excludes_sample_data(self):
        migration = ROOT / "template-crm/db/changelog/001-crm-schema.sql"
        self.assertTrue(migration.is_file(), "crm template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`owner_user_id` bigint NOT NULL", text)
        self.assertIn("`max_count` int NOT NULL", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_crm_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-crm/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "crm schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-crm-schema.sql", entry.read_text(encoding="utf-8"))


class PayMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "pay_app",
        "pay_channel",
        "pay_demo_order",
        "pay_demo_withdraw",
        "pay_notify_log",
        "pay_notify_task",
        "pay_order",
        "pay_order_extension",
        "pay_refund",
        "pay_transfer",
        "pay_wallet",
        "pay_wallet_recharge",
        "pay_wallet_recharge_package",
        "pay_wallet_transaction",
    }

    def test_pay_migration_matches_current_source_and_excludes_credentials(self):
        migration = ROOT / "template-pay/db/changelog/001-pay-schema.sql"
        self.assertTrue(migration.is_file(), "pay template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`app_key` varchar(64)", text)
        self.assertIn("`merchant_refund_id` varchar(64)", text)
        self.assertIn("`user_type` tinyint", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")
        self.assertNotRegex(text, r"(?i)(secret|private[_ ]?key|api[_ ]?key).{0,20}['\"]")

    def test_pay_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-pay/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "pay schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-pay-schema.sql", entry.read_text(encoding="utf-8"))

    def test_pay_optional_transfer_callback_is_nullable_and_has_forward_fix(self):
        source = (ROOT / "template-pay/controller/admin/app/vo/PayAppBaseVO.java").read_text(
            encoding="utf-8"
        )
        migration = (ROOT / "template-pay/db/changelog/001-pay-schema.sql").read_text(encoding="utf-8")
        changelog = (ROOT / "template-pay/db/changelog/changelog.yaml").read_text(encoding="utf-8")
        self.assertIn("private String transferNotifyUrl;", source)
        self.assertRegex(migration, r"`transfer_notify_url` varchar\(1024\) NOT NULL")
        self.assertIn("002-pay-transfer-notify-nullable.sql", changelog)
        forward = (ROOT / "template-pay/db/changelog/002-pay-transfer-notify-nullable.sql").read_text(
            encoding="utf-8"
        )
        self.assertIn("MODIFY COLUMN `transfer_notify_url` varchar(1024) NULL DEFAULT NULL", forward)


class MpMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "mp_account",
        "mp_auto_reply",
        "mp_material",
        "mp_menu",
        "mp_message",
        "mp_message_template",
        "mp_tag",
        "mp_user",
    }

    def test_mp_migration_matches_current_source_and_excludes_credentials(self):
        migration = ROOT / "template-mp/db/changelog/001-mp-schema.sql"
        self.assertTrue(migration.is_file(), "mp template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`union_id` varchar(64)", text)
        self.assertIn("`parent_id` bigint", text)
        self.assertIn("`template_id` varchar(128)", text)
        self.assertNotIn("`url` varchar(100)", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_mp_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-mp/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "mp schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-mp-schema.sql", entry.read_text(encoding="utf-8"))


class FmsMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "fms_account_set",
        "fms_account_user",
        "fms_assist_combination",
        "fms_auxiliary_item",
        "fms_auxiliary_type",
        "fms_balance_sheet_config",
        "fms_balance_sheet_report",
        "fms_cash_flow_extend_config",
        "fms_cash_flow_extend_data",
        "fms_cash_flow_statement_config",
        "fms_cash_flow_statement_report",
        "fms_closing",
        "fms_closing_period",
        "fms_closing_template",
        "fms_closing_voucher",
        "fms_currency",
        "fms_digest",
        "fms_finance_indicator",
        "fms_finance_parameter",
        "fms_income_statement_config",
        "fms_income_statement_report",
        "fms_initial_balance",
        "fms_report_template",
        "fms_subject",
        "fms_subject_template",
        "fms_voucher",
        "fms_voucher_entry",
        "fms_voucher_template",
        "fms_voucher_template_category",
        "fms_voucher_word",
    }

    def test_fms_migration_matches_current_source_and_excludes_data(self):
        migration = ROOT / "template-fms/db/changelog/001-fms-schema.sql"
        self.assertTrue(migration.is_file(), "fms template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`voucher_period` int GENERATED ALWAYS AS", text)
        self.assertIn("`unique_active` int GENERATED ALWAYS AS", text)
        self.assertIn("uk_fms_closing_template_active", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_fms_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-fms/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "fms schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-fms-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-fms-active-unique-keys.sql", entry.read_text(encoding="utf-8"))

    def test_fms_business_uniqueness_applies_only_to_active_rows(self):
        migration = ROOT / "template-fms/db/changelog/002-fms-active-unique-keys.sql"
        self.assertTrue(migration.is_file(), "fms must scope reusable keys to active rows")
        text = migration.read_text(encoding="utf-8")
        self.assertIn("CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END", text)
        self.assertIn("uk_fms_account_set_company_code_active", text)
        self.assertIn("uk_fms_currency_account_code_active", text)
        self.assertIn("uk_fms_auxiliary_item_code_active", text)
        self.assertEqual(6, len(re.findall(r"(?im)^ALTER TABLE `fms_", text)))


class HrmMigrationTests(unittest.TestCase):
    def test_hrm_migration_matches_current_table_annotations_and_excludes_data(self):
        migration = ROOT / "template-hrm/db/changelog/001-hrm-schema.sql"
        self.assertTrue(migration.is_file(), "hrm template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))

        source_tables = set()
        for source in (ROOT / "template-hrm/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"', source.read_text(encoding="utf-8")))

        self.assertEqual(50, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertNotRegex(text, r"varchar\((?:4000|10000|20000)\)")
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_hrm_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-hrm/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "hrm schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-hrm-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-hrm-salary-option-active-unique.sql", entry.read_text(encoding="utf-8"))

    def test_hrm_salary_option_code_can_be_reused_after_logical_delete(self):
        migration = ROOT / "template-hrm/db/changelog/002-hrm-salary-option-active-unique.sql"
        self.assertTrue(migration.is_file(), "hrm salary codes must be reusable after logical deletion")
        text = migration.read_text(encoding="utf-8")
        self.assertIn("uk_hrm_salary_option_active_code", text)
        self.assertRegex(text, r"CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END")


class WmsMigrationTests(unittest.TestCase):
    def test_wms_migration_matches_current_table_annotations_and_excludes_data(self):
        migration = ROOT / "template-wms/db/changelog/001-wms-schema.sql"
        self.assertTrue(migration.is_file(), "wms template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))

        source_tables = set()
        for source in (ROOT / "template-wms/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"', source.read_text(encoding="utf-8")))

        self.assertEqual(16, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertIn("uk_sku_id_warehouse_id", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_wms_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-wms/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "wms schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-wms-schema.sql", entry.read_text(encoding="utf-8"))

    def test_inventory_uniqueness_is_scoped_to_tenant(self):
        entry = (ROOT / "template-wms/db/changelog/changelog.yaml").read_text(encoding="utf-8")
        migration = ROOT / "template-wms/db/changelog/002-wms-inventory-tenant-index.sql"
        self.assertIn(migration.name, entry)
        text = migration.read_text(encoding="utf-8")
        self.assertRegex(text, r"(?i)UNIQUE\s+KEY\s+`\w+`\s*\(\s*`tenant_id`\s*,\s*`sku_id`\s*,\s*`warehouse_id`\s*\)")


class PmsMigrationTests(unittest.TestCase):
    def test_pms_migration_matches_current_table_annotations_and_excludes_data(self):
        migration = ROOT / "template-pms/db/changelog/001-pms-schema.sql"
        self.assertTrue(migration.is_file(), "pms template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))

        source_tables = set()
        for source in (ROOT / "template-pms/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"', source.read_text(encoding="utf-8")))

        self.assertEqual(33, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertIn("idx_view_tenant_user_type_entity", text)
        self.assertIn("idx_group_relation_tenant_library", text)
        self.assertNotRegex(text, r"varchar\((?:5000|10000|20000|1000000)\)")
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_pms_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-pms/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "pms schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-pms-schema.sql", entry.read_text(encoding="utf-8"))


class ImMigrationTests(unittest.TestCase):
    def test_im_migration_matches_current_table_annotations_and_excludes_platform_tables(self):
        migration = ROOT / "template-im/db/changelog/001-im-schema.sql"
        self.assertTrue(migration.is_file(), "im template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = set(re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text))

        source_tables = set()
        for source in (ROOT / "template-im/dal/dataobject").rglob("*.java"):
            source_tables.update(re.findall(r'@TableName\((?:value\s*=\s*)?"([^"]+)"', source.read_text(encoding="utf-8")))

        self.assertEqual(17, len(source_tables))
        self.assertEqual(source_tables, tables)
        self.assertNotRegex(text, r"CREATE TABLE `system_users`")
        self.assertIn("system_users is a yuheng-core platform table", text)
        self.assertNotRegex(text, r"\bclob\b")
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_im_liquibase_entry_registers_the_formatted_sql_changelog(self):
        entry = ROOT / "template-im/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "im schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-im-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-im-face-user-item-active-unique.sql", entry.read_text(encoding="utf-8"))

    def test_im_face_url_uniqueness_allows_multiple_deleted_history_rows(self):
        migration = ROOT / "template-im/db/changelog/002-im-face-user-item-active-unique.sql"
        self.assertTrue(migration.is_file(), "im must allow reusing a soft-deleted face URL")
        text = migration.read_text(encoding="utf-8")
        self.assertIn("CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END", text)
        self.assertIn("uk_im_face_user_item_active_url", text)


class OaMigrationTests(unittest.TestCase):
    EXPECTED_TABLES = {
        "oa_announcement",
        "oa_announcement_receiver",
        "oa_attendance",
        "oa_contact",
        "oa_contact_category",
        "oa_contact_share",
        "oa_discussion",
        "oa_discussion_like",
        "oa_discussion_reply",
        "oa_file_favorite",
        "oa_file_node",
        "oa_file_permission",
        "oa_leave_apply",
        "oa_mail_account",
        "oa_mail_folder",
        "oa_mail_message",
        "oa_mail_provider",
        "oa_meeting_room",
        "oa_meeting_room_booking",
        "oa_note",
        "oa_note_category",
        "oa_note_receiver",
        "oa_official_doc_receive",
        "oa_official_doc_send",
        "oa_official_doc_template",
        "oa_overtime_apply",
        "oa_plan",
        "oa_regular_apply",
        "oa_reimbursement",
        "oa_resign_apply",
        "oa_schedule",
        "oa_schedule_participant",
        "oa_seal",
        "oa_seal_apply",
        "oa_supply_apply",
        "oa_supply_apply_item",
        "oa_supply_item",
        "oa_task",
        "oa_task_log",
        "oa_task_receiver",
        "oa_travel_apply",
        "oa_travel_reimbursement",
        "oa_vehicle",
        "oa_vehicle_apply",
        "oa_vehicle_return",
        "oa_vote_option",
        "oa_vote_record",
        "oa_work_report",
    }

    def test_oa_migration_matches_current_source_and_excludes_credentials(self):
        migration = ROOT / "template-oa/db/changelog/001-oa-schema.sql"
        self.assertTrue(migration.is_file(), "oa template must ship its own schema migration")
        text = migration.read_text(encoding="utf-8")
        tables = re.findall(r"CREATE TABLE `([a-z0-9_]+)`", text)
        self.assertEqual(self.EXPECTED_TABLES, set(tables))
        self.assertEqual(len(self.EXPECTED_TABLES), len(tables))
        self.assertIn("`process_instance_id` varchar(64)", text)
        self.assertIn("`tenant_id` bigint NOT NULL DEFAULT 0", text)
        self.assertNotRegex(text, r"(?im)^\s*INSERT\s+INTO\s+")
        self.assertNotRegex(text, r"(?im)^\s*DROP\s+TABLE\s+")

    def test_oa_liquibase_entry_registers_formatted_sql(self):
        entry = ROOT / "template-oa/db/changelog/changelog.yaml"
        self.assertTrue(entry.is_file(), "oa schema must be discoverable by the consumer Liquibase")
        self.assertIn("001-oa-schema.sql", entry.read_text(encoding="utf-8"))
        self.assertIn("002-oa-query-indexes.sql", entry.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
