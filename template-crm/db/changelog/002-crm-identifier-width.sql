--liquibase formatted sql

--changeset yuheng-template-crm:crm-identifier-width-001
ALTER TABLE `crm_contact_business`
  MODIFY COLUMN `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  MODIFY COLUMN `contact_id` bigint NULL DEFAULT NULL COMMENT '联系人id',
  MODIFY COLUMN `business_id` bigint NULL DEFAULT NULL COMMENT '商机id';

--changeset yuheng-template-crm:crm-identifier-width-002
ALTER TABLE `crm_contact`
  MODIFY COLUMN `qq` bigint NULL DEFAULT NULL;
