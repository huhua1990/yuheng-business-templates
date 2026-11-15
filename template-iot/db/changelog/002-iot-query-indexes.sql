--liquibase formatted sql

-- These indexes are derived from source Mapper equality and association paths.
-- They are incremental so the original source-derived schema changeset remains immutable.

--changeset yuheng-template-iot:iot-query-indexes-001
CREATE INDEX `idx_scene_rule_device_process`
    ON `iot_alert_record` (`scene_rule_id`, `device_id`, `process_status`);

--changeset yuheng-template-iot:iot-query-indexes-002
CREATE INDEX `idx_tenant_product_key_device_name`
    ON `iot_device` (`tenant_id`, `product_key`, `device_name`);

--changeset yuheng-template-iot:iot-query-indexes-003
CREATE INDEX `idx_tenant_serial_number`
    ON `iot_device` (`tenant_id`, `serial_number`);

--changeset yuheng-template-iot:iot-query-indexes-004
CREATE INDEX `idx_product_id_version`
    ON `iot_ota_firmware` (`product_id`, `version`);

--changeset yuheng-template-iot:iot-query-indexes-005
CREATE INDEX `idx_firmware_id_status`
    ON `iot_ota_task` (`firmware_id`, `status`);

--changeset yuheng-template-iot:iot-query-indexes-006
CREATE INDEX `idx_task_id_status`
    ON `iot_ota_task_record` (`task_id`, `status`);

--changeset yuheng-template-iot:iot-query-indexes-007
CREATE INDEX `idx_product_id_name`
    ON `iot_thing_model` (`product_id`, `name`);
