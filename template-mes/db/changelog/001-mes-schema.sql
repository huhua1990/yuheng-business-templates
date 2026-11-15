--liquibase formatted sql

-- Source-derived from current template-mes DOs and BaseDO. No sample rows are included.

--changeset yuheng-template-mes:mes-schema-001 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_holiday'
CREATE TABLE `mes_cal_holiday` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `day` datetime DEFAULT NULL,
    `type` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-002 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_plan'
CREATE TABLE `mes_cal_plan` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `calendar_type` int DEFAULT NULL,
    `start_date` datetime DEFAULT NULL,
    `end_date` datetime DEFAULT NULL,
    `shift_type` int DEFAULT NULL,
    `shift_method` int DEFAULT NULL,
    `shift_count` int DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-003 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_plan_shift'
CREATE TABLE `mes_cal_plan_shift` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `start_time` varchar(255) DEFAULT NULL,
    `end_time` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-004 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_plan_team'
CREATE TABLE `mes_cal_plan_team` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `team_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-005 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_team'
CREATE TABLE `mes_cal_team` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `calendar_type` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-006 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_team_member'
CREATE TABLE `mes_cal_team_member` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `team_id` bigint DEFAULT NULL,
    `user_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-007 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_cal_team_shift'
CREATE TABLE `mes_cal_team_shift` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `team_id` bigint DEFAULT NULL,
    `shift_id` bigint DEFAULT NULL,
    `day` datetime DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-008 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_check_plan'
CREATE TABLE `mes_dv_check_plan` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `start_date` datetime DEFAULT NULL,
    `end_date` datetime DEFAULT NULL,
    `cycle_type` int DEFAULT NULL,
    `cycle_count` int DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-009 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_check_plan_machinery'
CREATE TABLE `mes_dv_check_plan_machinery` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `machinery_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-010 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_check_plan_subject'
CREATE TABLE `mes_dv_check_plan_subject` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `subject_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-011 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_check_record'
CREATE TABLE `mes_dv_check_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `machinery_id` bigint DEFAULT NULL,
    `check_time` datetime DEFAULT NULL,
    `user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-012 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_check_record_line'
CREATE TABLE `mes_dv_check_record_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `record_id` bigint DEFAULT NULL,
    `subject_id` bigint DEFAULT NULL,
    `check_status` int DEFAULT NULL,
    `check_result` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-013 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_machinery'
CREATE TABLE `mes_dv_machinery` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `brand` varchar(255) DEFAULT NULL,
    `specification` varchar(255) DEFAULT NULL,
    `machinery_type_id` bigint DEFAULT NULL,
    `workshop_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `last_mainten_time` datetime DEFAULT NULL,
    `last_check_time` datetime DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-014 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_machinery_type'
CREATE TABLE `mes_dv_machinery_type` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `parent_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-015 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_mainten_record'
CREATE TABLE `mes_dv_mainten_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `machinery_id` bigint DEFAULT NULL,
    `mainten_time` datetime DEFAULT NULL,
    `user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-016 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_mainten_record_line'
CREATE TABLE `mes_dv_mainten_record_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `record_id` bigint DEFAULT NULL,
    `subject_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `result` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-017 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_repair'
CREATE TABLE `mes_dv_repair` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `machinery_id` bigint DEFAULT NULL,
    `require_date` datetime DEFAULT NULL,
    `finish_date` datetime DEFAULT NULL,
    `confirm_date` datetime DEFAULT NULL,
    `result` int DEFAULT NULL,
    `accepted_user_id` bigint DEFAULT NULL,
    `confirm_user_id` bigint DEFAULT NULL,
    `source_doc_type` int DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-018 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_repair_line'
CREATE TABLE `mes_dv_repair_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `repair_id` bigint DEFAULT NULL,
    `subject_id` bigint DEFAULT NULL,
    `malfunction` varchar(255) DEFAULT NULL,
    `malfunction_url` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-019 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_dv_subject'
CREATE TABLE `mes_dv_subject` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `content` varchar(255) DEFAULT NULL,
    `standard` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-020 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_auto_code_part'
CREATE TABLE `mes_md_auto_code_part` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `rule_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `type` int DEFAULT NULL,
    `length` int DEFAULT NULL,
    `date_format` varchar(255) DEFAULT NULL,
    `fix_character` varchar(255) DEFAULT NULL,
    `serial_start_no` int DEFAULT NULL,
    `serial_step` int DEFAULT NULL,
    `cycle_flag` bit(1) DEFAULT NULL,
    `cycle_method` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-021 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_auto_code_record'
CREATE TABLE `mes_md_auto_code_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `rule_id` bigint DEFAULT NULL,
    `result` varchar(255) DEFAULT NULL,
    `serial_no` bigint DEFAULT NULL,
    `input_char` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-022 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_auto_code_rule'
CREATE TABLE `mes_md_auto_code_rule` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `max_length` int DEFAULT NULL,
    `padded` bit(1) DEFAULT NULL,
    `padded_char` varchar(255) DEFAULT NULL,
    `padded_method` int DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-023 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_client'
CREATE TABLE `mes_md_client` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `nickname` varchar(255) DEFAULT NULL,
    `english_name` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `logo` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `address` varchar(255) DEFAULT NULL,
    `website` varchar(255) DEFAULT NULL,
    `email` varchar(255) DEFAULT NULL,
    `telephone` varchar(255) DEFAULT NULL,
    `contact1_name` varchar(255) DEFAULT NULL,
    `contact1_telephone` varchar(255) DEFAULT NULL,
    `contact1_email` varchar(255) DEFAULT NULL,
    `contact2_name` varchar(255) DEFAULT NULL,
    `contact2_telephone` varchar(255) DEFAULT NULL,
    `contact2_email` varchar(255) DEFAULT NULL,
    `credit_code` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-024 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_item_batch_config'
CREATE TABLE `mes_md_item_batch_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `item_id` bigint DEFAULT NULL,
    `produce_date_flag` bit(1) DEFAULT NULL,
    `expire_date_flag` bit(1) DEFAULT NULL,
    `receipt_date_flag` bit(1) DEFAULT NULL,
    `vendor_flag` bit(1) DEFAULT NULL,
    `client_flag` bit(1) DEFAULT NULL,
    `sales_order_code_flag` bit(1) DEFAULT NULL,
    `purchase_order_code_flag` bit(1) DEFAULT NULL,
    `work_order_flag` bit(1) DEFAULT NULL,
    `task_flag` bit(1) DEFAULT NULL,
    `workstation_flag` bit(1) DEFAULT NULL,
    `tool_flag` bit(1) DEFAULT NULL,
    `mold_flag` bit(1) DEFAULT NULL,
    `lot_number_flag` bit(1) DEFAULT NULL,
    `quality_status_flag` bit(1) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-025 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_item'
CREATE TABLE `mes_md_item` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `specification` varchar(255) DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `item_type_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `safe_stock_flag` bit(1) DEFAULT NULL,
    `min_stock` decimal(20,6) DEFAULT NULL,
    `max_stock` decimal(20,6) DEFAULT NULL,
    `high_value` bit(1) DEFAULT NULL,
    `batch_flag` bit(1) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-026 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_item_type'
CREATE TABLE `mes_md_item_type` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `parent_id` bigint DEFAULT NULL,
    `item_or_product` varchar(255) DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-027 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_product_bom'
CREATE TABLE `mes_md_product_bom` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `item_id` bigint DEFAULT NULL,
    `bom_item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-028 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_product_sip'
CREATE TABLE `mes_md_product_sip` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `item_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `title` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `url` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-029 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_product_sop'
CREATE TABLE `mes_md_product_sop` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `item_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `title` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `url` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-030 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_unit_measure'
CREATE TABLE `mes_md_unit_measure` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `primary_flag` bit(1) DEFAULT NULL,
    `primary_id` bigint DEFAULT NULL,
    `change_rate` decimal(20,6) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-031 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_vendor'
CREATE TABLE `mes_md_vendor` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `nickname` varchar(255) DEFAULT NULL,
    `english_name` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `logo` varchar(255) DEFAULT NULL,
    `level` varchar(255) DEFAULT NULL,
    `score` int DEFAULT NULL,
    `address` varchar(255) DEFAULT NULL,
    `website` varchar(255) DEFAULT NULL,
    `email` varchar(255) DEFAULT NULL,
    `telephone` varchar(255) DEFAULT NULL,
    `contact1_name` varchar(255) DEFAULT NULL,
    `contact1_telephone` varchar(255) DEFAULT NULL,
    `contact1_email` varchar(255) DEFAULT NULL,
    `contact2_name` varchar(255) DEFAULT NULL,
    `contact2_telephone` varchar(255) DEFAULT NULL,
    `contact2_email` varchar(255) DEFAULT NULL,
    `credit_code` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-032 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_workshop'
CREATE TABLE `mes_md_workshop` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `area` decimal(20,6) DEFAULT NULL,
    `charge_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-033 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_workstation'
CREATE TABLE `mes_md_workstation` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `address` varchar(255) DEFAULT NULL,
    `workshop_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-034 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_workstation_machine'
CREATE TABLE `mes_md_workstation_machine` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `workstation_id` bigint DEFAULT NULL,
    `machinery_id` bigint DEFAULT NULL,
    `quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-035 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_workstation_tool'
CREATE TABLE `mes_md_workstation_tool` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `workstation_id` bigint DEFAULT NULL,
    `tool_type_id` bigint DEFAULT NULL,
    `quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-036 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_md_workstation_worker'
CREATE TABLE `mes_md_workstation_worker` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `workstation_id` bigint DEFAULT NULL,
    `post_id` bigint DEFAULT NULL,
    `quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-037 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_andon_config'
CREATE TABLE `mes_pro_andon_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `reason` varchar(255) DEFAULT NULL,
    `level` int DEFAULT NULL,
    `handler_role_id` bigint DEFAULT NULL,
    `handler_user_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-038 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_andon_record'
CREATE TABLE `mes_pro_andon_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `config_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `user_id` bigint DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `reason` varchar(255) DEFAULT NULL,
    `level` int DEFAULT NULL,
    `status` int DEFAULT NULL,
    `handle_time` datetime DEFAULT NULL,
    `handler_user_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-039 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_card'
CREATE TABLE `mes_pro_card` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `transfered_quantity` decimal(20,6) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-040 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_card_process'
CREATE TABLE `mes_pro_card_process` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `card_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `input_time` datetime DEFAULT NULL,
    `output_time` datetime DEFAULT NULL,
    `input_quantity` decimal(20,6) DEFAULT NULL,
    `output_quantity` decimal(20,6) DEFAULT NULL,
    `unqualified_quantity` decimal(20,6) DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `user_id` bigint DEFAULT NULL,
    `ipqc_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-041 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_feedback'
CREATE TABLE `mes_pro_feedback` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `channel` varchar(255) DEFAULT NULL,
    `feedback_time` datetime DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `route_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `task_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `expire_date` datetime DEFAULT NULL,
    `lot_number` varchar(255) DEFAULT NULL,
    `scheduled_quantity` decimal(20,6) DEFAULT NULL,
    `feedback_quantity` decimal(20,6) DEFAULT NULL,
    `qualified_quantity` decimal(20,6) DEFAULT NULL,
    `unqualified_quantity` decimal(20,6) DEFAULT NULL,
    `uncheck_quantity` decimal(20,6) DEFAULT NULL,
    `labor_scrap_quantity` decimal(20,6) DEFAULT NULL,
    `material_scrap_quantity` decimal(20,6) DEFAULT NULL,
    `other_scrap_quantity` decimal(20,6) DEFAULT NULL,
    `feedback_user_id` bigint DEFAULT NULL,
    `approve_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-042 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_process_content'
CREATE TABLE `mes_pro_process_content` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `process_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `content` varchar(255) DEFAULT NULL,
    `device` varchar(255) DEFAULT NULL,
    `material` varchar(255) DEFAULT NULL,
    `doc_url` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-043 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_process'
CREATE TABLE `mes_pro_process` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `attention` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-044 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_route'
CREATE TABLE `mes_pro_route` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `description` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-045 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_route_process'
CREATE TABLE `mes_pro_route_process` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `route_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `next_process_id` bigint DEFAULT NULL,
    `link_type` int DEFAULT NULL,
    `prepare_time` int DEFAULT NULL,
    `wait_time` int DEFAULT NULL,
    `color_code` varchar(255) DEFAULT NULL,
    `key_flag` bit(1) DEFAULT NULL,
    `check_flag` bit(1) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-046 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_route_product_bom'
CREATE TABLE `mes_pro_route_product_bom` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `route_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `product_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-047 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_route_product'
CREATE TABLE `mes_pro_route_product` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `route_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` int DEFAULT NULL,
    `production_time` decimal(20,6) DEFAULT NULL,
    `time_unit_type` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-048 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_task'
CREATE TABLE `mes_pro_task` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `route_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `produced_quantity` decimal(20,6) DEFAULT NULL,
    `qualify_quantity` decimal(20,6) DEFAULT NULL,
    `unqualify_quantity` decimal(20,6) DEFAULT NULL,
    `changed_quantity` decimal(20,6) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `start_time` datetime DEFAULT NULL,
    `duration` int DEFAULT NULL,
    `end_time` datetime DEFAULT NULL,
    `color_code` varchar(255) DEFAULT NULL,
    `finish_date` datetime DEFAULT NULL,
    `cancel_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-049 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_task_issue'
CREATE TABLE `mes_pro_task_issue` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `task_id` bigint DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `source_doc_type` varchar(255) DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_line_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `issued_quantity` decimal(20,6) DEFAULT NULL,
    `available_quantity` decimal(20,6) DEFAULT NULL,
    `used_quantity` decimal(20,6) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-050 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_work_order_bom'
CREATE TABLE `mes_pro_work_order_bom` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `work_order_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-051 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_work_order'
CREATE TABLE `mes_pro_work_order` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `order_source_type` int DEFAULT NULL,
    `order_source_code` varchar(255) DEFAULT NULL,
    `product_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `quantity_produced` decimal(20,6) DEFAULT NULL,
    `quantity_changed` decimal(20,6) DEFAULT NULL,
    `quantity_scheduled` decimal(20,6) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `request_date` datetime DEFAULT NULL,
    `parent_id` bigint DEFAULT NULL,
    `finish_date` datetime DEFAULT NULL,
    `cancel_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-052 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_work_record'
CREATE TABLE `mes_pro_work_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `type` int DEFAULT NULL,
    `clock_in_time` datetime DEFAULT NULL,
    `clock_out_time` datetime DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-053 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_pro_work_record_log'
CREATE TABLE `mes_pro_work_record_log` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `type` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-054 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_defect'
CREATE TABLE `mes_qc_defect` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `level` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-055 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_defect_record'
CREATE TABLE `mes_qc_defect_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `qc_type` int DEFAULT NULL,
    `qc_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `level` int DEFAULT NULL,
    `quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-056 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_indicator'
CREATE TABLE `mes_qc_indicator` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `tool` varchar(255) DEFAULT NULL,
    `result_type` int DEFAULT NULL,
    `result_specification` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-057 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_indicator_result'
CREATE TABLE `mes_qc_indicator_result` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `qc_id` bigint DEFAULT NULL,
    `qc_type` int DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `sn` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-058 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_indicator_result_detail'
CREATE TABLE `mes_qc_indicator_result_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `result_id` bigint DEFAULT NULL,
    `indicator_id` bigint DEFAULT NULL,
    `value` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-059 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_ipqc'
CREATE TABLE `mes_qc_ipqc` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `template_id` bigint DEFAULT NULL,
    `source_doc_type` int DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_line_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `task_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `check_quantity` decimal(20,6) DEFAULT NULL,
    `qualified_quantity` decimal(20,6) DEFAULT NULL,
    `unqualified_quantity` decimal(20,6) DEFAULT NULL,
    `labor_scrap_quantity` decimal(20,6) DEFAULT NULL,
    `material_scrap_quantity` decimal(20,6) DEFAULT NULL,
    `other_scrap_quantity` decimal(20,6) DEFAULT NULL,
    `critical_rate` decimal(20,6) DEFAULT NULL,
    `major_rate` decimal(20,6) DEFAULT NULL,
    `minor_rate` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `check_result` int DEFAULT NULL,
    `inspect_date` datetime DEFAULT NULL,
    `inspector_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-060 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_ipqc_line'
CREATE TABLE `mes_qc_ipqc_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `ipqc_id` bigint DEFAULT NULL,
    `indicator_id` bigint DEFAULT NULL,
    `tool` varchar(255) DEFAULT NULL,
    `check_method` varchar(255) DEFAULT NULL,
    `standard_value` decimal(20,6) DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `max_threshold` decimal(20,6) DEFAULT NULL,
    `min_threshold` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-061 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_iqc'
CREATE TABLE `mes_qc_iqc` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `template_id` bigint DEFAULT NULL,
    `source_doc_type` int DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_line_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `vendor_batch` varchar(255) DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `received_quantity` decimal(20,6) DEFAULT NULL,
    `check_quantity` decimal(20,6) DEFAULT NULL,
    `qualified_quantity` decimal(20,6) DEFAULT NULL,
    `unqualified_quantity` decimal(20,6) DEFAULT NULL,
    `critical_rate` decimal(20,6) DEFAULT NULL,
    `major_rate` decimal(20,6) DEFAULT NULL,
    `minor_rate` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `check_result` int DEFAULT NULL,
    `receive_date` datetime DEFAULT NULL,
    `inspect_date` datetime DEFAULT NULL,
    `inspector_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-062 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_iqc_line'
CREATE TABLE `mes_qc_iqc_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `iqc_id` bigint DEFAULT NULL,
    `indicator_id` bigint DEFAULT NULL,
    `tool` varchar(255) DEFAULT NULL,
    `check_method` varchar(255) DEFAULT NULL,
    `standard_value` decimal(20,6) DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `max_threshold` decimal(20,6) DEFAULT NULL,
    `min_threshold` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-063 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_oqc'
CREATE TABLE `mes_qc_oqc` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `template_id` bigint DEFAULT NULL,
    `source_doc_type` int DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_line_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `min_check_quantity` int DEFAULT NULL,
    `max_unqualified_quantity` int DEFAULT NULL,
    `out_quantity` decimal(20,6) DEFAULT NULL,
    `check_quantity` decimal(20,6) DEFAULT NULL,
    `qualified_quantity` decimal(20,6) DEFAULT NULL,
    `unqualified_quantity` decimal(20,6) DEFAULT NULL,
    `critical_rate` decimal(20,6) DEFAULT NULL,
    `major_rate` decimal(20,6) DEFAULT NULL,
    `minor_rate` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `check_result` int DEFAULT NULL,
    `out_date` datetime DEFAULT NULL,
    `inspect_date` datetime DEFAULT NULL,
    `inspector_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-064 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_oqc_line'
CREATE TABLE `mes_qc_oqc_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `oqc_id` bigint DEFAULT NULL,
    `indicator_id` bigint DEFAULT NULL,
    `tool` varchar(255) DEFAULT NULL,
    `check_method` varchar(255) DEFAULT NULL,
    `standard_value` decimal(20,6) DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `max_threshold` decimal(20,6) DEFAULT NULL,
    `min_threshold` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-065 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_rqc'
CREATE TABLE `mes_qc_rqc` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `template_id` bigint DEFAULT NULL,
    `source_doc_type` int DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_line_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `check_quantity` decimal(20,6) DEFAULT NULL,
    `qualified_quantity` decimal(20,6) DEFAULT NULL,
    `unqualified_quantity` decimal(20,6) DEFAULT NULL,
    `critical_rate` decimal(20,6) DEFAULT NULL,
    `major_rate` decimal(20,6) DEFAULT NULL,
    `minor_rate` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `check_result` int DEFAULT NULL,
    `inspect_date` datetime DEFAULT NULL,
    `inspector_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-066 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_rqc_line'
CREATE TABLE `mes_qc_rqc_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `rqc_id` bigint DEFAULT NULL,
    `indicator_id` bigint DEFAULT NULL,
    `tool` varchar(255) DEFAULT NULL,
    `check_method` varchar(255) DEFAULT NULL,
    `standard_value` decimal(20,6) DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `max_threshold` decimal(20,6) DEFAULT NULL,
    `min_threshold` decimal(20,6) DEFAULT NULL,
    `critical_quantity` int DEFAULT NULL,
    `major_quantity` int DEFAULT NULL,
    `minor_quantity` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-067 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_template'
CREATE TABLE `mes_qc_template` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `types` text,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-068 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_template_indicator'
CREATE TABLE `mes_qc_template_indicator` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `template_id` bigint DEFAULT NULL,
    `indicator_id` bigint DEFAULT NULL,
    `check_method` varchar(255) DEFAULT NULL,
    `standard_value` decimal(20,6) DEFAULT NULL,
    `unit_measure_id` bigint DEFAULT NULL,
    `threshold_max` decimal(20,6) DEFAULT NULL,
    `threshold_min` decimal(20,6) DEFAULT NULL,
    `doc_url` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-069 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_qc_template_item'
CREATE TABLE `mes_qc_template_item` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `template_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity_check` int DEFAULT NULL,
    `quantity_unqualified` int DEFAULT NULL,
    `critical_rate` decimal(20,6) DEFAULT NULL,
    `major_rate` decimal(20,6) DEFAULT NULL,
    `minor_rate` decimal(20,6) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-070 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_tm_tool'
CREATE TABLE `mes_tm_tool` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `brand` varchar(255) DEFAULT NULL,
    `specification` varchar(255) DEFAULT NULL,
    `tool_type_id` bigint DEFAULT NULL,
    `quantity` int DEFAULT NULL,
    `available_quantity` int DEFAULT NULL,
    `mainten_type` int DEFAULT NULL,
    `next_mainten_period` int DEFAULT NULL,
    `next_mainten_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-071 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_tm_tool_type'
CREATE TABLE `mes_tm_tool_type` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `code_flag` bit(1) DEFAULT NULL,
    `mainten_type` int DEFAULT NULL,
    `mainten_period` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-072 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_arrival_notice'
CREATE TABLE `mes_wm_arrival_notice` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `purchase_order_code` varchar(255) DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `arrival_date` datetime DEFAULT NULL,
    `contact_name` varchar(255) DEFAULT NULL,
    `contact_telephone` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-073 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_arrival_notice_line'
CREATE TABLE `mes_wm_arrival_notice_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `notice_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `arrival_quantity` decimal(20,6) DEFAULT NULL,
    `qualified_quantity` decimal(20,6) DEFAULT NULL,
    `iqc_check_flag` bit(1) DEFAULT NULL,
    `iqc_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-074 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_barcode_config'
CREATE TABLE `mes_wm_barcode_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `format` int DEFAULT NULL,
    `biz_type` int DEFAULT NULL,
    `content_format` varchar(255) DEFAULT NULL,
    `content_example` varchar(255) DEFAULT NULL,
    `auto_generate_flag` bit(1) DEFAULT NULL,
    `default_template` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-075 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_barcode'
CREATE TABLE `mes_wm_barcode` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `config_id` bigint DEFAULT NULL,
    `format` int DEFAULT NULL,
    `biz_type` int DEFAULT NULL,
    `content` varchar(255) DEFAULT NULL,
    `biz_id` bigint DEFAULT NULL,
    `biz_code` varchar(255) DEFAULT NULL,
    `biz_name` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-076 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_batch'
CREATE TABLE `mes_wm_batch` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `produce_date` datetime DEFAULT NULL,
    `expire_date` datetime DEFAULT NULL,
    `receipt_date` datetime DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `sales_order_code` varchar(255) DEFAULT NULL,
    `purchase_order_code` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `task_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `tool_id` bigint DEFAULT NULL,
    `mold_id` bigint DEFAULT NULL,
    `lot_number` varchar(255) DEFAULT NULL,
    `quality_status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-077 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_item_consume'
CREATE TABLE `mes_wm_item_consume` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `work_order_id` bigint DEFAULT NULL,
    `task_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `feedback_id` bigint DEFAULT NULL,
    `consume_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-078 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_item_consume_detail'
CREATE TABLE `mes_wm_item_consume_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `consume_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-079 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_item_consume_line'
CREATE TABLE `mes_wm_item_consume_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `consume_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-080 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_item_receipt'
CREATE TABLE `mes_wm_item_receipt` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `iqc_id` bigint DEFAULT NULL,
    `notice_id` bigint DEFAULT NULL,
    `purchase_order_code` varchar(255) DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `receipt_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-081 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_item_receipt_detail'
CREATE TABLE `mes_wm_item_receipt_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `line_id` bigint DEFAULT NULL,
    `receipt_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-082 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_item_receipt_line'
CREATE TABLE `mes_wm_item_receipt_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `receipt_id` bigint DEFAULT NULL,
    `arrival_notice_line_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `received_quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expire_date` datetime DEFAULT NULL,
    `lot_number` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-083 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_material_stock'
CREATE TABLE `mes_wm_material_stock` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `item_type_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `receipt_time` datetime DEFAULT NULL,
    `frozen` bit(1) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-084 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_misc_issue'
CREATE TABLE `mes_wm_misc_issue` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `source_doc_type` varchar(255) DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `issue_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-085 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_misc_issue_detail'
CREATE TABLE `mes_wm_misc_issue_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-086 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_misc_issue_line'
CREATE TABLE `mes_wm_misc_issue_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `source_doc_line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-087 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_misc_receipt'
CREATE TABLE `mes_wm_misc_receipt` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `source_doc_type` varchar(255) DEFAULT NULL,
    `source_doc_id` bigint DEFAULT NULL,
    `source_doc_code` varchar(255) DEFAULT NULL,
    `receipt_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-088 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_misc_receipt_detail'
CREATE TABLE `mes_wm_misc_receipt_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `receipt_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-089 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_misc_receipt_line'
CREATE TABLE `mes_wm_misc_receipt_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `receipt_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-090 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_outsource_issue'
CREATE TABLE `mes_wm_outsource_issue` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `issue_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-091 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_outsource_issue_detail'
CREATE TABLE `mes_wm_outsource_issue_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `line_id` bigint DEFAULT NULL,
    `issue_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-092 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_outsource_issue_line'
CREATE TABLE `mes_wm_outsource_issue_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-093 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_outsource_receipt'
CREATE TABLE `mes_wm_outsource_receipt` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `receipt_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-094 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_outsource_receipt_detail'
CREATE TABLE `mes_wm_outsource_receipt_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `line_id` bigint DEFAULT NULL,
    `receipt_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-095 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_outsource_receipt_line'
CREATE TABLE `mes_wm_outsource_receipt_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `receipt_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expire_date` datetime DEFAULT NULL,
    `lot_number` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `iqc_id` bigint DEFAULT NULL,
    `iqc_check_flag` bit(1) DEFAULT NULL,
    `quality_status` int DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-096 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_package'
CREATE TABLE `mes_wm_package` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `parent_id` bigint DEFAULT NULL,
    `package_date` datetime DEFAULT NULL,
    `sales_order_code` varchar(255) DEFAULT NULL,
    `invoice_code` varchar(255) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `length` decimal(20,6) DEFAULT NULL,
    `width` decimal(20,6) DEFAULT NULL,
    `height` decimal(20,6) DEFAULT NULL,
    `size_unit_id` bigint DEFAULT NULL,
    `net_weight` decimal(20,6) DEFAULT NULL,
    `gross_weight` decimal(20,6) DEFAULT NULL,
    `weight_unit_id` bigint DEFAULT NULL,
    `inspector_user_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-097 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_package_line'
CREATE TABLE `mes_wm_package_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `package_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `expire_date` datetime DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-098 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_issue'
CREATE TABLE `mes_wm_product_issue` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `task_id` bigint DEFAULT NULL,
    `issue_date` datetime DEFAULT NULL,
    `required_time` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-099 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_issue_detail'
CREATE TABLE `mes_wm_product_issue_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-100 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_issue_line'
CREATE TABLE `mes_wm_product_issue_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-101 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_produce'
CREATE TABLE `mes_wm_product_produce` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `work_order_id` bigint DEFAULT NULL,
    `feedback_id` bigint DEFAULT NULL,
    `task_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `process_id` bigint DEFAULT NULL,
    `produce_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-102 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_produce_detail'
CREATE TABLE `mes_wm_product_produce_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `produce_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-103 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_produce_line'
CREATE TABLE `mes_wm_product_produce_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `produce_id` bigint DEFAULT NULL,
    `feedback_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `expire_date` datetime DEFAULT NULL,
    `lot_number` varchar(255) DEFAULT NULL,
    `quality_status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-104 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_receipt'
CREATE TABLE `mes_wm_product_receipt` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `receipt_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-105 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_receipt_detail'
CREATE TABLE `mes_wm_product_receipt_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `line_id` bigint DEFAULT NULL,
    `receipt_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-106 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_receipt_line'
CREATE TABLE `mes_wm_product_receipt_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `receipt_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-107 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_sales'
CREATE TABLE `mes_wm_product_sales` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `sales_order_code` varchar(255) DEFAULT NULL,
    `notice_id` bigint DEFAULT NULL,
    `sales_date` datetime DEFAULT NULL,
    `contact_name` varchar(255) DEFAULT NULL,
    `contact_telephone` varchar(255) DEFAULT NULL,
    `contact_address` varchar(255) DEFAULT NULL,
    `carrier` varchar(255) DEFAULT NULL,
    `shipping_number` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-108 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_sales_detail'
CREATE TABLE `mes_wm_product_sales_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `line_id` bigint DEFAULT NULL,
    `sales_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-109 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_product_sales_line'
CREATE TABLE `mes_wm_product_sales_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `sales_id` bigint DEFAULT NULL,
    `notice_line_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `oqc_check_flag` bit(1) DEFAULT NULL,
    `oqc_id` bigint DEFAULT NULL,
    `quality_status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-110 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_issue'
CREATE TABLE `mes_wm_return_issue` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `workstation_id` bigint DEFAULT NULL,
    `type` int DEFAULT NULL,
    `return_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-111 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_issue_detail'
CREATE TABLE `mes_wm_return_issue_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-112 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_issue_line'
CREATE TABLE `mes_wm_return_issue_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `issue_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `rqc_id` bigint DEFAULT NULL,
    `rqc_check_flag` bit(1) DEFAULT NULL,
    `quality_status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-113 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_sales'
CREATE TABLE `mes_wm_return_sales` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `sales_order_code` varchar(255) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `return_date` datetime DEFAULT NULL,
    `return_reason` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-114 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_sales_detail'
CREATE TABLE `mes_wm_return_sales_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `return_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-115 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_sales_line'
CREATE TABLE `mes_wm_return_sales_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `return_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `rqc_id` bigint DEFAULT NULL,
    `rqc_check_flag` bit(1) DEFAULT NULL,
    `quality_status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-116 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_vendor'
CREATE TABLE `mes_wm_return_vendor` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `purchase_order_code` varchar(255) DEFAULT NULL,
    `vendor_id` bigint DEFAULT NULL,
    `return_date` datetime DEFAULT NULL,
    `return_reason` varchar(255) DEFAULT NULL,
    `transport_code` varchar(255) DEFAULT NULL,
    `transport_telephone` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-117 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_vendor_detail'
CREATE TABLE `mes_wm_return_vendor_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `return_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-118 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_return_vendor_line'
CREATE TABLE `mes_wm_return_vendor_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `return_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-119 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_sales_notice'
CREATE TABLE `mes_wm_sales_notice` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `sales_order_code` varchar(255) DEFAULT NULL,
    `client_id` bigint DEFAULT NULL,
    `sales_date` datetime DEFAULT NULL,
    `recipient_name` varchar(255) DEFAULT NULL,
    `recipient_telephone` varchar(255) DEFAULT NULL,
    `recipient_address` varchar(255) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-120 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_sales_notice_line'
CREATE TABLE `mes_wm_sales_notice_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `notice_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `oqc_check_flag` bit(1) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-121 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_sn'
CREATE TABLE `mes_wm_sn` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `uuid` varchar(255) DEFAULT NULL,
    `code` varchar(255) DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `work_order_id` bigint DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-122 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_stock_taking_plan'
CREATE TABLE `mes_wm_stock_taking_plan` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `start_time` datetime DEFAULT NULL,
    `end_time` datetime DEFAULT NULL,
    `blind_flag` bit(1) DEFAULT NULL,
    `frozen` bit(1) DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-123 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_stock_taking_plan_param'
CREATE TABLE `mes_wm_stock_taking_plan_param` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `plan_id` bigint DEFAULT NULL,
    `type` int DEFAULT NULL,
    `value_id` bigint DEFAULT NULL,
    `value_code` varchar(255) DEFAULT NULL,
    `value_name` varchar(255) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-124 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_stock_taking_task'
CREATE TABLE `mes_wm_stock_taking_task` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `taking_date` datetime DEFAULT NULL,
    `type` int DEFAULT NULL,
    `user_id` bigint DEFAULT NULL,
    `plan_id` bigint DEFAULT NULL,
    `blind_flag` bit(1) DEFAULT NULL,
    `frozen` bit(1) DEFAULT NULL,
    `start_time` datetime DEFAULT NULL,
    `end_time` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-125 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_stock_taking_task_line'
CREATE TABLE `mes_wm_stock_taking_task_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `task_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `taking_quantity` decimal(20,6) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-126 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_stock_taking_task_result'
CREATE TABLE `mes_wm_stock_taking_task_result` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `task_id` bigint DEFAULT NULL,
    `line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `taking_quantity` decimal(20,6) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-127 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_transaction'
CREATE TABLE `mes_wm_transaction` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `type` int DEFAULT NULL,
    `biz_type` int DEFAULT NULL,
    `biz_id` bigint DEFAULT NULL,
    `biz_code` varchar(255) DEFAULT NULL,
    `biz_line_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `related_transaction_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `batch_code` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area_id` bigint DEFAULT NULL,
    `transaction_time` datetime DEFAULT NULL,
    `erp_time` datetime DEFAULT NULL,
    `receipt_time` datetime DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-128 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_transfer'
CREATE TABLE `mes_wm_transfer` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `type` int DEFAULT NULL,
    `delivery_flag` bit(1) DEFAULT NULL,
    `recipient_name` varchar(255) DEFAULT NULL,
    `recipient_telephone` varchar(255) DEFAULT NULL,
    `destination_address` varchar(255) DEFAULT NULL,
    `carrier` varchar(255) DEFAULT NULL,
    `shipping_number` varchar(255) DEFAULT NULL,
    `confirm_flag` bit(1) DEFAULT NULL,
    `transfer_date` datetime DEFAULT NULL,
    `status` int DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-129 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_transfer_detail'
CREATE TABLE `mes_wm_transfer_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `line_id` bigint DEFAULT NULL,
    `transfer_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `to_warehouse_id` bigint DEFAULT NULL,
    `to_location_id` bigint DEFAULT NULL,
    `to_area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-130 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_transfer_line'
CREATE TABLE `mes_wm_transfer_line` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `transfer_id` bigint DEFAULT NULL,
    `material_stock_id` bigint DEFAULT NULL,
    `item_id` bigint DEFAULT NULL,
    `quantity` decimal(20,6) DEFAULT NULL,
    `batch_id` bigint DEFAULT NULL,
    `from_warehouse_id` bigint DEFAULT NULL,
    `from_location_id` bigint DEFAULT NULL,
    `from_area_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-131 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_warehouse_area'
CREATE TABLE `mes_wm_warehouse_area` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `location_id` bigint DEFAULT NULL,
    `area` decimal(20,6) DEFAULT NULL,
    `max_load` decimal(20,6) DEFAULT NULL,
    `position_x` int DEFAULT NULL,
    `position_y` int DEFAULT NULL,
    `position_z` int DEFAULT NULL,
    `status` int DEFAULT NULL,
    `frozen` bit(1) DEFAULT NULL,
    `allow_item_mixing` bit(1) DEFAULT NULL,
    `allow_batch_mixing` bit(1) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-132 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_warehouse'
CREATE TABLE `mes_wm_warehouse` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `address` varchar(255) DEFAULT NULL,
    `area` decimal(20,6) DEFAULT NULL,
    `charge_user_id` bigint DEFAULT NULL,
    `frozen` bit(1) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-mes:mes-schema-133 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'mes_wm_warehouse_location'
CREATE TABLE `mes_wm_warehouse_location` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(255) DEFAULT NULL,
    `name` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint DEFAULT NULL,
    `area` decimal(20,6) DEFAULT NULL,
    `frozen` bit(1) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
