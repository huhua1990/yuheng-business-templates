--liquibase formatted sql

-- Source-derived from current template-iot DOs. Device message/property time-series data is external to MySQL.

--changeset yuheng-template-iot:iot-schema-001 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_alert_config'
CREATE TABLE `iot_alert_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `level` int NOT NULL DEFAULT 0,
    `status` int NOT NULL DEFAULT 0,
    `scene_rule_ids` text,
    `receive_user_ids` text,
    `receive_types` text,
    `sms_template_code` varchar(128) DEFAULT NULL,
    `mail_template_code` varchar(128) DEFAULT NULL,
    `notify_template_code` varchar(128) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-002 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_alert_record'
CREATE TABLE `iot_alert_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `config_id` bigint NOT NULL,
    `config_name` varchar(255) NOT NULL,
    `config_level` int NOT NULL DEFAULT 0,
    `scene_rule_id` bigint DEFAULT NULL,
    `product_id` bigint DEFAULT NULL,
    `device_id` bigint DEFAULT NULL,
    `device_message` text,
    `process_status` bit(1) DEFAULT b'0',
    `process_remark` varchar(1024) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_config_id` (`config_id`),
    KEY `idx_device_id` (`device_id`),
    KEY `idx_process_status` (`process_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-003 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_device'
CREATE TABLE `iot_device` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `device_name` varchar(255) NOT NULL,
    `nickname` varchar(255) DEFAULT NULL,
    `serial_number` varchar(255) DEFAULT NULL,
    `pic_url` varchar(1024) DEFAULT NULL,
    `group_ids` text,
    `product_id` bigint NOT NULL,
    `product_key` varchar(128) DEFAULT NULL,
    `device_type` int DEFAULT NULL,
    `gateway_id` bigint DEFAULT NULL,
    `state` int DEFAULT NULL,
    `online_time` datetime DEFAULT NULL,
    `offline_time` datetime DEFAULT NULL,
    `active_time` datetime DEFAULT NULL,
    `firmware_id` bigint DEFAULT NULL,
    `device_secret` varchar(256) DEFAULT NULL,
    `latitude` decimal(10,6) DEFAULT NULL,
    `longitude` decimal(10,6) DEFAULT NULL,
    `config` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_product_id` (`product_id`),
    KEY `idx_gateway_id` (`gateway_id`),
    KEY `idx_state` (`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-004 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_device_group'
CREATE TABLE `iot_device_group` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `status` int NOT NULL DEFAULT 0,
    `description` varchar(1024) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-005 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_device_modbus_config'
CREATE TABLE `iot_device_modbus_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `product_id` bigint DEFAULT NULL,
    `device_id` bigint DEFAULT NULL,
    `ip` varchar(128) NOT NULL,
    `port` int NOT NULL DEFAULT 502,
    `slave_id` int NOT NULL DEFAULT 1,
    `timeout` int DEFAULT NULL,
    `retry_interval` int DEFAULT NULL,
    `mode` int DEFAULT NULL,
    `frame_format` int DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_product_id` (`product_id`),
    KEY `idx_device_id` (`device_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-006 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_device_modbus_point'
CREATE TABLE `iot_device_modbus_point` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `device_id` bigint NOT NULL,
    `thing_model_id` bigint NOT NULL,
    `identifier` varchar(128) NOT NULL,
    `name` varchar(255) NOT NULL,
    `function_code` int NOT NULL,
    `register_address` int NOT NULL,
    `register_count` int NOT NULL DEFAULT 1,
    `byte_order` varchar(32) DEFAULT NULL,
    `raw_data_type` varchar(32) DEFAULT NULL,
    `scale` decimal(20,6) DEFAULT NULL,
    `poll_interval` int DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_device_id_identifier` (`device_id`, `identifier`),
    KEY `idx_thing_model_id` (`thing_model_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-007 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_ota_firmware'
CREATE TABLE `iot_ota_firmware` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `version` varchar(128) NOT NULL,
    `product_id` bigint NOT NULL,
    `file_url` varchar(1024) DEFAULT NULL,
    `file_size` bigint DEFAULT NULL,
    `file_digest_algorithm` varchar(32) DEFAULT NULL,
    `file_digest_value` varchar(256) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-008 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_ota_task'
CREATE TABLE `iot_ota_task` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `firmware_id` bigint NOT NULL,
    `status` int NOT NULL DEFAULT 0,
    `device_scope` int NOT NULL DEFAULT 0,
    `device_total_count` int NOT NULL DEFAULT 0,
    `device_success_count` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_firmware_id` (`firmware_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-009 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_ota_task_record'
CREATE TABLE `iot_ota_task_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `firmware_id` bigint NOT NULL,
    `task_id` bigint NOT NULL,
    `device_id` bigint NOT NULL,
    `from_firmware_id` bigint DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `progress` int NOT NULL DEFAULT 0,
    `description` varchar(1024) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_task_id_device_id` (`task_id`, `device_id`),
    KEY `idx_device_id` (`device_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-010 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_product_category'
CREATE TABLE `iot_product_category` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `status` int NOT NULL DEFAULT 0,
    `description` varchar(1024) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status_sort` (`status`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-011 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_product'
CREATE TABLE `iot_product` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `product_key` varchar(128) NOT NULL,
    `product_secret` varchar(256) DEFAULT NULL,
    `register_enabled` bit(1) DEFAULT b'0',
    `category_id` bigint DEFAULT NULL,
    `icon` varchar(1024) DEFAULT NULL,
    `pic_url` varchar(1024) DEFAULT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `device_type` int NOT NULL DEFAULT 0,
    `net_type` int NOT NULL DEFAULT 0,
    `protocol_type` varchar(64) DEFAULT NULL,
    `serialize_type` varchar(64) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_product_key` (`product_key`),
    KEY `idx_category_id` (`category_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-012 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_data_rule'
CREATE TABLE `iot_data_rule` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(128) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `source_configs` text NOT NULL,
    `sink_ids` text NOT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-013 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_data_sink'
CREATE TABLE `iot_data_sink` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `type` int NOT NULL,
    `config` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status_type` (`status`, `type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-014 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_scene_rule'
CREATE TABLE `iot_scene_rule` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `last_trigger_time` datetime DEFAULT NULL,
    `triggers` text,
    `actions` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-iot:iot-schema-015 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'iot_thing_model'
CREATE TABLE `iot_thing_model` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `identifier` varchar(128) NOT NULL,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `product_id` bigint NOT NULL,
    `product_key` varchar(128) DEFAULT NULL,
    `type` int NOT NULL DEFAULT 1,
    `property` text,
    `event` text,
    `service` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_product_id_identifier` (`product_id`, `identifier`),
    KEY `idx_product_key` (`product_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
