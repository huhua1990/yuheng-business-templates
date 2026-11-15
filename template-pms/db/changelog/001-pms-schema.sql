--liquibase formatted sql

-- Yuheng business template database migration
-- Source: current template @TableName/DO code; upstream PMS H2 test structure at ruoyi-vue-pro commit 128a0e3bd3
-- Purpose: create business-owned PMS tables for a new consumer schema.
-- Target database: MySQL 8.0+
-- No sample rows, platform tables, Flowable tables, Quartz tables, or yudao_demo tables are included.

--changeset yuheng-template-pms:pms-schema-001 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project'
CREATE TABLE `pms_project` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(50) NOT NULL,
    `status` int NOT NULL DEFAULT 1,
    `type` int NOT NULL,
    `level` int NOT NULL,
    `description` text DEFAULT NULL,
    `open_status` bit(1) NOT NULL DEFAULT b'1',
    `icon` varchar(255) DEFAULT NULL,
    `sort` int DEFAULT NULL,
    `start_time` datetime DEFAULT NULL,
    `end_time` datetime DEFAULT NULL,
    `archive_time` datetime DEFAULT NULL,
    `recycle_time` datetime DEFAULT NULL,
    `access_time` datetime DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-002 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project_template'
CREATE TABLE `pms_project_template` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(100) NOT NULL,
    `description` varchar(500) DEFAULT NULL,
    `project_type` int NOT NULL,
    `status` tinyint NOT NULL DEFAULT 0,
    `sort` int NOT NULL DEFAULT 0,
    `item_types` text NOT NULL,
    `statuses` text NOT NULL,
    `boards` text NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-003 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_library_template'
CREATE TABLE `pms_knowledge_library_template` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(100) NOT NULL,
    `description` varchar(500) DEFAULT NULL,
    `cover_url` varchar(255) DEFAULT NULL,
    `status` tinyint NOT NULL DEFAULT 0,
    `sort` int NOT NULL DEFAULT 0,
    `documents` text NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-004 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project_member'
CREATE TABLE `pms_project_member` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `level` tinyint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-005 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project_group'
CREATE TABLE `pms_project_group` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `name` varchar(100) NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `type` tinyint NOT NULL DEFAULT 3,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-006 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project_group_relation'
CREATE TABLE `pms_project_group_relation` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `group_id` bigint NOT NULL,
    `project_id` bigint NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-007 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project_favorite'
CREATE TABLE `pms_project_favorite` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-008 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_project_announcement'
CREATE TABLE `pms_project_announcement` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `content` text NOT NULL,
    `file_urls` text NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-009 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_iteration'
CREATE TABLE `pms_iteration` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `name` varchar(100) NOT NULL,
    `owner_user_id` bigint DEFAULT NULL,
    `status` int NOT NULL DEFAULT 1,
    `start_time` datetime DEFAULT NULL,
    `end_time` datetime DEFAULT NULL,
    `finish_time` datetime DEFAULT NULL,
    `target` varchar(255) DEFAULT NULL,
    `description` text DEFAULT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-010 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_status'
CREATE TABLE `pms_work_item_status` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `work_item_type` int NOT NULL,
    `name` varchar(50) NOT NULL,
    `status_type` int NOT NULL,
    `description` varchar(255) DEFAULT NULL,
    `board_name` varchar(50) DEFAULT NULL,
    `system_code` varchar(20) DEFAULT NULL,
    `default_status` bit(1) NOT NULL DEFAULT b'0',
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-011 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_board'
CREATE TABLE `pms_work_item_board` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `work_item_type` int NOT NULL,
    `name` varchar(50) NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-012 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item'
CREATE TABLE `pms_work_item` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `type` int NOT NULL,
    `serial_number` int NOT NULL,
    `name` varchar(100) NOT NULL,
    `description` text DEFAULT NULL,
    `priority` int NOT NULL,
    `assignee_user_id` bigint DEFAULT NULL,
    `status_id` bigint NOT NULL,
    `status` int NOT NULL,
    `lifecycle_status` int NOT NULL DEFAULT 1,
    `archive_time` datetime DEFAULT NULL,
    `recycle_time` datetime DEFAULT NULL,
    `iteration_id` bigint DEFAULT NULL,
    `parent_id` bigint DEFAULT NULL,
    `related_requirement_id` bigint DEFAULT NULL,
    `defect_type` int DEFAULT NULL,
    `start_time` datetime DEFAULT NULL,
    `end_time` datetime DEFAULT NULL,
    `estimated_hours` int DEFAULT NULL,
    `progress` int NOT NULL DEFAULT 0,
    `file_urls` text NULL,
    `label_ids` text NULL,
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-013 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_member'
CREATE TABLE `pms_work_item_member` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `work_item_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-014 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_user_sort'
CREATE TABLE `pms_work_item_user_sort` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `work_item_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_tenant_project_work_item_user_deleted` (`tenant_id`, `project_id`, `work_item_id`, `user_id`, `deleted`)
);

--changeset yuheng-template-pms:pms-schema-015 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_work_log'
CREATE TABLE `pms_work_item_work_log` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `work_item_id` bigint NOT NULL,
    `actual_hours` int NOT NULL,
    `remaining_hours` int NOT NULL DEFAULT 0,
    `description` varchar(500) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-016 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_label'
CREATE TABLE `pms_work_item_label` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(50) NOT NULL,
    `color` varchar(20) NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-017 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_comment'
CREATE TABLE `pms_work_item_comment` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `work_item_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `main_id` bigint NOT NULL DEFAULT 0,
    `reply_user_id` bigint DEFAULT NULL,
    `content` varchar(2000) NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-018 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_work_item_activity'
CREATE TABLE `pms_work_item_activity` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `project_id` bigint NOT NULL,
    `work_item_id` bigint NOT NULL,
    `operator_user_id` bigint NOT NULL,
    `content` varchar(500) NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-019 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_library'
CREATE TABLE `pms_knowledge_library` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(300) DEFAULT NULL,
    `open_status` bit(1) NOT NULL DEFAULT b'0',
    `cover_url` varchar(255) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 1,
    `delete_user_id` bigint DEFAULT NULL,
    `delete_time` datetime DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-020 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_library_member'
CREATE TABLE `pms_knowledge_library_member` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `user_id` bigint DEFAULT NULL,
    `dept_id` bigint DEFAULT NULL,
    `level` int NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-021 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_folder'
CREATE TABLE `pms_knowledge_folder` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `permission_id` bigint NOT NULL,
    `parent_id` bigint NOT NULL DEFAULT 0,
    `title` varchar(255) NOT NULL,
    `status` int NOT NULL DEFAULT 1,
    `delete_user_id` bigint DEFAULT NULL,
    `delete_time` datetime DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-022 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_document'
CREATE TABLE `pms_knowledge_document` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `permission_id` bigint NOT NULL,
    `folder_id` bigint NOT NULL DEFAULT 0,
    `parent_id` bigint NOT NULL DEFAULT 0,
    `title` varchar(255) NOT NULL,
    `content` text DEFAULT NULL,
    `type` int NOT NULL,
    `file_type` varchar(50) DEFAULT NULL,
    `file_size` bigint DEFAULT NULL,
    `status` int NOT NULL DEFAULT 1,
    `label_ids` text NULL,
    `delete_user_id` bigint DEFAULT NULL,
    `delete_time` datetime DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-023 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_content_permission'
CREATE TABLE `pms_knowledge_content_permission` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `open_status` bit(1) NOT NULL DEFAULT b'1',
    `open_level` tinyint NOT NULL DEFAULT 3,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-024 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_content_permission_member'
CREATE TABLE `pms_knowledge_content_permission_member` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `permission_id` bigint NOT NULL,
    `user_id` bigint DEFAULT NULL,
    `dept_id` bigint DEFAULT NULL,
    `level` tinyint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-025 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_document_comment'
CREATE TABLE `pms_knowledge_document_comment` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `document_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `main_id` bigint NOT NULL DEFAULT 0,
    `reply_user_id` bigint DEFAULT NULL,
    `content` varchar(2000) NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-026 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_recycle_record'
CREATE TABLE `pms_knowledge_recycle_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `type` int NOT NULL,
    `entity_id` bigint NOT NULL,
    `name` varchar(255) NOT NULL,
    `delete_user_id` bigint NOT NULL,
    `delete_time` datetime NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);
CREATE INDEX `idx_tenant_type_entity` ON `pms_knowledge_recycle_record`
    (`tenant_id`, `type`, `entity_id`);
CREATE INDEX `idx_tenant_delete_time_id` ON `pms_knowledge_recycle_record`
    (`tenant_id`, `delete_time`, `id`);
CREATE INDEX `idx_tenant_library_delete_time` ON `pms_knowledge_recycle_record`
    (`tenant_id`, `library_id`, `delete_time`);
CREATE INDEX `idx_tenant_delete_user_type` ON `pms_knowledge_recycle_record`
    (`tenant_id`, `delete_user_id`, `type`);

--changeset yuheng-template-pms:pms-schema-027 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_favorite'
CREATE TABLE `pms_knowledge_favorite` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `type` int NOT NULL,
    `entity_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);
CREATE INDEX `idx_favorite_tenant_user_create_time_id` ON `pms_knowledge_favorite`
    (`tenant_id`, `user_id`, `create_time`, `id`);
CREATE INDEX `idx_favorite_tenant_user_library_create_time_id` ON `pms_knowledge_favorite`
    (`tenant_id`, `user_id`, `library_id`, `create_time`, `id`);
CREATE INDEX `idx_favorite_tenant_user_type_entity` ON `pms_knowledge_favorite`
    (`tenant_id`, `user_id`, `type`, `entity_id`);
CREATE INDEX `idx_favorite_tenant_library` ON `pms_knowledge_favorite`
    (`tenant_id`, `library_id`);
CREATE INDEX `idx_favorite_tenant_type_entity` ON `pms_knowledge_favorite`
    (`tenant_id`, `type`, `entity_id`);

--changeset yuheng-template-pms:pms-schema-028 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_document_like'
CREATE TABLE `pms_knowledge_document_like` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `document_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);
CREATE INDEX `idx_like_tenant_document_create_time` ON `pms_knowledge_document_like`
    (`tenant_id`, `document_id`, `create_time`);
CREATE INDEX `idx_like_tenant_user_document` ON `pms_knowledge_document_like`
    (`tenant_id`, `user_id`, `document_id`);

--changeset yuheng-template-pms:pms-schema-029 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_view_record'
CREATE TABLE `pms_knowledge_view_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `library_id` bigint NOT NULL,
    `type` int NOT NULL,
    `entity_id` bigint NOT NULL,
    `user_id` bigint NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);
CREATE INDEX `idx_view_tenant_user_create_time_id` ON `pms_knowledge_view_record`
    (`tenant_id`, `user_id`, `create_time`, `id`);
CREATE INDEX `idx_view_tenant_user_type_entity` ON `pms_knowledge_view_record`
    (`tenant_id`, `user_id`, `type`, `entity_id`);
CREATE INDEX `idx_view_tenant_library_create_time_id` ON `pms_knowledge_view_record`
    (`tenant_id`, `library_id`, `create_time`, `id`);
CREATE INDEX `idx_view_tenant_type_entity` ON `pms_knowledge_view_record`
    (`tenant_id`, `type`, `entity_id`);

--changeset yuheng-template-pms:pms-schema-030 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_document_share'
CREATE TABLE `pms_knowledge_document_share` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `document_id` bigint NOT NULL,
    `share_user_ids` text NULL,
    `token` varchar(64) NOT NULL,
    `status` tinyint NOT NULL DEFAULT 0,
    `close_user_id` bigint DEFAULT NULL,
    `close_time` datetime DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE (`token`)
);
CREATE INDEX `idx_share_tenant_document` ON `pms_knowledge_document_share`
    (`tenant_id`, `document_id`);

--changeset yuheng-template-pms:pms-schema-031 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_document_label'
CREATE TABLE `pms_knowledge_document_label` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `color` varchar(20) NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);

--changeset yuheng-template-pms:pms-schema-032 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_group'
CREATE TABLE `pms_knowledge_group` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `name` varchar(100) NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `type` tinyint NOT NULL DEFAULT 3,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);
CREATE INDEX `idx_group_tenant_user_type` ON `pms_knowledge_group`
    (`tenant_id`, `user_id`, `type`);
CREATE INDEX `idx_group_tenant_user_sort` ON `pms_knowledge_group`
    (`tenant_id`, `user_id`, `sort`);

--changeset yuheng-template-pms:pms-schema-033 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pms_knowledge_group_relation'
CREATE TABLE `pms_knowledge_group_relation` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `group_id` bigint NOT NULL,
    `library_id` bigint NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
);
CREATE INDEX `idx_group_relation_tenant_user_group_library` ON `pms_knowledge_group_relation`
    (`tenant_id`, `user_id`, `group_id`, `library_id`);
CREATE INDEX `idx_group_relation_tenant_user_library` ON `pms_knowledge_group_relation`
    (`tenant_id`, `user_id`, `library_id`);
CREATE INDEX `idx_group_relation_tenant_library` ON `pms_knowledge_group_relation`
    (`tenant_id`, `library_id`);
