import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BASE_FIELDS = {
    "createTime": "LocalDateTime",
    "updateTime": "LocalDateTime",
    "creator": "String",
    "updater": "String",
    "deleted": "Boolean",
}
TENANT_FIELDS = {"tenantId": "Long"}
JAVA_TO_SQL_PREFIX = {
    "Long": "bigint",
    "Integer": "int",
    "Boolean": "bit(1)",
    "BigDecimal": "decimal",
    "LocalDateTime": "datetime",
    "LocalDate": "date",
}


def camel_to_snake(value):
    return re.sub(r"(?<!^)(?=[A-Z])", "_", value).lower()


def strip_java_comments(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    return re.sub(r"//.*", "", text)


def parse_java_entity(path):
    text = strip_java_comments(path.read_text(encoding="utf-8"))
    table_annotation = re.search(r"@TableName\((.*?)\)", text, flags=re.S)
    if not table_annotation:
        return None

    table_name = re.search(r'"([^"]+)"', table_annotation.group(1)).group(1)
    class_match = re.search(
        r"public\s+(?:abstract\s+)?class\s+\w+"
        r"(?:\s+extends\s+(\w+))?[^\\{]*\{",
        text,
    )
    if not class_match:
        raise AssertionError(f"cannot locate class body: {path}")

    superclass = class_match.group(1)
    depth = 1
    fields = {}
    non_persistent_field = False
    for line in text[class_match.end():].splitlines():
        if depth == 1:
            stripped = line.strip()
            if stripped.startswith("@TableField"):
                non_persistent_field = "exist=false" in stripped.replace(" ", "")
            if (
                stripped
                and not stripped.startswith("@")
                and not stripped.startswith("static ")
                and " static " not in f" {stripped} "
            ):
                field_match = re.match(
                    r"(?:private|protected|public)\s+"
                    r"([\w<>?, .]+)\s+(\w+)\s*(?:=[^;]+)?;",
                    stripped,
                )
                if field_match:
                    field_type, field_name = field_match.groups()
                    if not non_persistent_field:
                        fields[field_name] = field_type.strip()
                    non_persistent_field = False

        depth += line.count("{") - line.count("}")
        if depth <= 0:
            break

    if superclass == "BaseDO":
        fields.update(BASE_FIELDS)
    elif superclass == "TenantBaseDO":
        fields.update(BASE_FIELDS)
        fields.update(TENANT_FIELDS)
    return table_name, fields


def parse_sql_tables(path):
    tables = {}
    text = path.read_text(encoding="utf-8")
    for match in re.finditer(
        r"CREATE TABLE `([^`]+)`\s*\((.*?)\)\s*ENGINE=",
        text,
        flags=re.S,
    ):
        columns = {}
        for line in match.group(2).splitlines():
            column_match = re.match(r"\s*`([^`]+)`\s+(.+?)(?:,\s*)?$", line)
            if column_match:
                column_name, definition = column_match.groups()
                columns[column_name] = definition.lower()
        tables[match.group(1)] = columns
    return tables


class SourceSchemaContractTests(unittest.TestCase):
    MODULES = ("ai", "iot", "mes", "fms", "hrm", "im", "oa")
    TYPE_CONTRACT_MODULES = ("ai", "iot", "mes")

    def test_current_entity_fields_match_generated_mysql_columns(self):
        for module in self.MODULES:
            with self.subTest(module=module):
                sql_tables = parse_sql_tables(
                    ROOT / f"template-{module}/db/changelog/001-{module}-schema.sql"
                )
                entity_tables = {}
                for source in (
                    ROOT / f"template-{module}/dal/dataobject"
                ).rglob("*.java"):
                    entity = parse_java_entity(source)
                    if entity:
                        table_name, fields = entity
                        entity_tables[table_name] = fields

                self.assertEqual(set(entity_tables), set(sql_tables))
                for table_name, fields in entity_tables.items():
                    with self.subTest(table=table_name):
                        expected_columns = {
                            camel_to_snake(field_name): field_type
                            for field_name, field_type in fields.items()
                        }
                        actual_columns = set(sql_tables[table_name])
                        generated_columns = {
                            name for name, definition in sql_tables[table_name].items()
                            if "generated always" in definition
                        }
                        implicit_columns = {"tenant_id"} | generated_columns
                        self.assertFalse(
                            set(expected_columns) - actual_columns,
                            f"{table_name}: entity columns missing from SQL: "
                            f"{sorted(set(expected_columns) - actual_columns)}",
                        )
                        self.assertFalse(
                            actual_columns - set(expected_columns) - implicit_columns,
                            f"{table_name}: SQL columns have no entity or platform/generated source: "
                            f"{sorted(actual_columns - set(expected_columns) - implicit_columns)}",
                        )
                        if module in self.TYPE_CONTRACT_MODULES:
                            for column_name, field_type in expected_columns.items():
                                sql_definition = sql_tables[table_name][column_name]
                                sql_prefix = JAVA_TO_SQL_PREFIX.get(field_type)
                                if sql_prefix:
                                    self.assertTrue(
                                        sql_definition.startswith(sql_prefix),
                                        f"{table_name}.{column_name}: "
                                        f"{field_type} must map to {sql_prefix}, "
                                        f"got {sql_definition}",
                                    )

    def test_iot_time_series_entities_are_excluded_from_mysql_schema(self):
        sql_tables = parse_sql_tables(
            ROOT / "template-iot/db/changelog/001-iot-schema.sql"
        )
        message = ROOT / "template-iot/dal/dataobject/device/IotDeviceMessageDO.java"
        property_ = ROOT / "template-iot/dal/dataobject/device/IotDevicePropertyDO.java"
        self.assertIsNone(parse_java_entity(message))
        self.assertIsNone(parse_java_entity(property_))
        self.assertNotIn("iot_device_message", sql_tables)
        self.assertNotIn("iot_device_property", sql_tables)

    def test_tenant_base_entities_have_tenant_columns_without_expanding_base_entities(self):
        for module in self.MODULES:
            with self.subTest(module=module):
                sql_tables = parse_sql_tables(
                    ROOT / f"template-{module}/db/changelog/001-{module}-schema.sql"
                )
                for source in (
                    ROOT / f"template-{module}/dal/dataobject"
                ).rglob("*.java"):
                    entity = parse_java_entity(source)
                    if not entity:
                        continue
                    table_name, fields = entity
                    if "tenantId" in fields:
                        self.assertIn("tenant_id", sql_tables[table_name])


if __name__ == "__main__":
    unittest.main()
