--liquibase formatted sql

-- Salary option codes can be reused after a custom option is logically deleted.
--changeset yuheng-template-hrm:hrm-salary-option-active-unique-001
ALTER TABLE `hrm_salary_option`
    DROP INDEX `uk_hrm_salary_option_tenant_code`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_hrm_salary_option_active_code` (`tenant_id`, `code`, `active_unique`);
