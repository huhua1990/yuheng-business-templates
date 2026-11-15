--liquibase formatted sql

-- Pause writes to crm_contact while this changeset runs.
--changeset yuheng-template-crm:crm-contact-owner-001
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM `crm_contact` WHERE `owner_user_id` IS NOT NULL AND (NOT REGEXP_LIKE(`owner_user_id`, '^(0|[1-9][0-9]{0,18})$', 'c') OR (CHAR_LENGTH(`owner_user_id`) = 19 AND BINARY `owner_user_id` > BINARY '9223372036854775807'))
ALTER TABLE `crm_contact`
  MODIFY COLUMN `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人用户编号';
