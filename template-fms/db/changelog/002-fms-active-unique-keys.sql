--liquibase formatted sql

-- Preserve uniqueness for active business rows while allowing deleted keys to be reused.
-- MySQL permits multiple NULL values in a unique index.
--changeset yuheng-template-fms:fms-active-unique-keys-001
ALTER TABLE `fms_account_set`
    DROP INDEX `company_code`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_fms_account_set_company_code_active`
        (`company_code`, `tenant_id`, `active_unique`);

--changeset yuheng-template-fms:fms-active-unique-keys-002
ALTER TABLE `fms_finance_parameter`
    DROP INDEX `account_set_id`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_fms_finance_parameter_account_set_active`
        (`account_set_id`, `tenant_id`, `active_unique`);

--changeset yuheng-template-fms:fms-active-unique-keys-003
ALTER TABLE `fms_currency`
    DROP INDEX `account_set_id`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_fms_currency_account_code_active`
        (`account_set_id`, `code`, `tenant_id`, `active_unique`);

--changeset yuheng-template-fms:fms-active-unique-keys-004
ALTER TABLE `fms_auxiliary_type`
    DROP INDEX `account_set_id`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_fms_auxiliary_type_name_active`
        (`account_set_id`, `name`, `tenant_id`, `active_unique`);

--changeset yuheng-template-fms:fms-active-unique-keys-005
ALTER TABLE `fms_auxiliary_item`
    DROP INDEX `account_set_id`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_fms_auxiliary_item_code_active`
        (`account_set_id`, `auxiliary_type_id`, `code`, `tenant_id`, `active_unique`);

--changeset yuheng-template-fms:fms-active-unique-keys-006
ALTER TABLE `fms_initial_balance`
    DROP INDEX `account_set_id`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_fms_initial_balance_subject_active`
        (`account_set_id`, `subject_id`, `tenant_id`, `active_unique`);
