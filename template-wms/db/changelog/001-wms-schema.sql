--liquibase formatted sql

-- Yuheng business template database migration
-- Source: current template @TableName/DO code; upstream WMS H2 test structure at ruoyi-vue-pro commit 128a0e3bd3
-- Purpose: create business-owned WMS tables for a new consumer schema.
-- Target database: MySQL 8.0+
-- No sample rows, platform tables, Flowable tables, Quartz tables, or yudao_demo tables are included.

--changeset yuheng-template-wms:wms-schema-001 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_warehouse'
CREATE TABLE `wms_warehouse` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(20) NOT NULL,
    `name` varchar(50) NOT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `sort` int DEFAULT '0',
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 仓库表';

--changeset yuheng-template-wms:wms-schema-002 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_merchant'
CREATE TABLE `wms_merchant` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(20) NOT NULL,
    `name` varchar(60) NOT NULL,
    `type` tinyint NOT NULL,
    `level` varchar(10) DEFAULT NULL,
    `bank_name` varchar(255) DEFAULT NULL,
    `bank_account` varchar(40) DEFAULT NULL,
    `address` varchar(200) DEFAULT NULL,
    `mobile` varchar(13) DEFAULT NULL,
    `telephone` varchar(13) DEFAULT NULL,
    `contact` varchar(30) DEFAULT NULL,
    `email` varchar(50) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 往来企业表';

--changeset yuheng-template-wms:wms-schema-003 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_item_brand'
CREATE TABLE `wms_item_brand` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(20) NOT NULL,
    `name` varchar(30) NOT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 商品品牌表';

--changeset yuheng-template-wms:wms-schema-004 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_item_category'
CREATE TABLE `wms_item_category` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `parent_id` bigint NOT NULL DEFAULT '0',
    `code` varchar(20) NOT NULL,
    `name` varchar(30) NOT NULL,
    `sort` int DEFAULT '0',
    `status` tinyint NOT NULL DEFAULT '1',
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 商品分类表';

--changeset yuheng-template-wms:wms-schema-005 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_item'
CREATE TABLE `wms_item` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `code` varchar(20) DEFAULT NULL,
    `name` varchar(60) NOT NULL,
    `category_id` bigint NOT NULL,
    `unit` varchar(20) DEFAULT NULL,
    `brand_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 商品表';

--changeset yuheng-template-wms:wms-schema-006 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_item_sku'
CREATE TABLE `wms_item_sku` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `item_id` bigint NOT NULL,
    `bar_code` varchar(64) DEFAULT NULL,
    `code` varchar(64) DEFAULT NULL,
    `length` decimal(10, 1) DEFAULT NULL,
    `width` decimal(10, 1) DEFAULT NULL,
    `height` decimal(10, 1) DEFAULT NULL,
    `gross_weight` decimal(10, 3) DEFAULT NULL,
    `net_weight` decimal(10, 3) DEFAULT NULL,
    `cost_price` decimal(16, 2) DEFAULT NULL,
    `selling_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 商品 SKU 表';

--changeset yuheng-template-wms:wms-schema-007 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_inventory'
CREATE TABLE `wms_inventory` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `sku_id` bigint NOT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `remark` varchar(255) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_sku_id_warehouse_id` (`sku_id`, `warehouse_id`)
) COMMENT 'WMS 库存表';

--changeset yuheng-template-wms:wms-schema-008 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_inventory_history'
CREATE TABLE `wms_inventory_history` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `sku_id` bigint NOT NULL,
    `quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `before_quantity` decimal(20, 2) DEFAULT NULL,
    `after_quantity` decimal(20, 2) DEFAULT NULL,
    `batch_no` varchar(64) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expiration_date` datetime DEFAULT NULL,
    `price` decimal(16, 2) DEFAULT NULL,
    `total_price` decimal(16, 2) DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `order_id` bigint DEFAULT NULL,
    `order_no` varchar(64) DEFAULT NULL,
    `order_type` int DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 库存流水表';

--changeset yuheng-template-wms:wms-schema-009 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_receipt_order'
CREATE TABLE `wms_receipt_order` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `no` varchar(64) NOT NULL,
    `type` int NOT NULL,
    `order_time` datetime NOT NULL,
    `status` int NOT NULL DEFAULT '0',
    `biz_order_no` varchar(64) DEFAULT NULL,
    `merchant_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `total_quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `total_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 入库单表';

--changeset yuheng-template-wms:wms-schema-010 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_receipt_order_detail'
CREATE TABLE `wms_receipt_order_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `order_id` bigint NOT NULL,
    `sku_id` bigint NOT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `batch_no` varchar(64) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expiration_date` datetime DEFAULT NULL,
    `quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `price` decimal(16, 2) DEFAULT NULL,
    `total_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 入库单明细表';

--changeset yuheng-template-wms:wms-schema-011 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_shipment_order'
CREATE TABLE `wms_shipment_order` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `no` varchar(64) NOT NULL,
    `type` int NOT NULL,
    `order_time` datetime NOT NULL,
    `status` int NOT NULL DEFAULT '0',
    `biz_order_no` varchar(64) DEFAULT NULL,
    `merchant_id` bigint DEFAULT NULL,
    `remark` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `total_quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `total_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 出库单表';

--changeset yuheng-template-wms:wms-schema-012 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_shipment_order_detail'
CREATE TABLE `wms_shipment_order_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `order_id` bigint NOT NULL,
    `sku_id` bigint NOT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `inventory_detail_id` bigint DEFAULT NULL,
    `batch_no` varchar(64) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expiration_date` datetime DEFAULT NULL,
    `quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `price` decimal(16, 2) DEFAULT NULL,
    `total_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 出库单明细表';

--changeset yuheng-template-wms:wms-schema-013 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_movement_order'
CREATE TABLE `wms_movement_order` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `no` varchar(64) NOT NULL,
    `order_time` datetime NOT NULL,
    `status` int NOT NULL DEFAULT '0',
    `remark` varchar(255) DEFAULT NULL,
    `source_warehouse_id` bigint NOT NULL,
    `target_warehouse_id` bigint NOT NULL,
    `total_quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `total_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 移库单表';

--changeset yuheng-template-wms:wms-schema-014 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_movement_order_detail'
CREATE TABLE `wms_movement_order_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `order_id` bigint NOT NULL,
    `sku_id` bigint NOT NULL,
    `source_warehouse_id` bigint NOT NULL,
    `target_warehouse_id` bigint NOT NULL,
    `inventory_detail_id` bigint DEFAULT NULL,
    `batch_no` varchar(64) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expiration_date` datetime DEFAULT NULL,
    `quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `price` decimal(16, 2) DEFAULT NULL,
    `total_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 移库单明细表';

--changeset yuheng-template-wms:wms-schema-015 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_check_order'
CREATE TABLE `wms_check_order` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `no` varchar(64) NOT NULL,
    `order_time` datetime NOT NULL,
    `status` int NOT NULL DEFAULT '0',
    `remark` varchar(255) DEFAULT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `total_quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `total_price` decimal(16, 2) DEFAULT NULL,
    `actual_price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 盘库单表';

--changeset yuheng-template-wms:wms-schema-016 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'wms_check_order_detail'
CREATE TABLE `wms_check_order_detail` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `order_id` bigint NOT NULL,
    `sku_id` bigint NOT NULL,
    `warehouse_id` bigint NOT NULL,
    `area_id` bigint NOT NULL DEFAULT '0',
    `inventory_id` bigint DEFAULT NULL,
    `inventory_detail_id` bigint DEFAULT NULL,
    `batch_no` varchar(64) DEFAULT NULL,
    `production_date` datetime DEFAULT NULL,
    `expiration_date` datetime DEFAULT NULL,
    `receipt_time` datetime DEFAULT NULL,
    `quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `check_quantity` decimal(20, 2) NOT NULL DEFAULT '0',
    `price` decimal(16, 2) DEFAULT NULL,
    `creator` varchar(64) DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT '0',
    PRIMARY KEY (`id`)
) COMMENT 'WMS 盘库单明细表';
