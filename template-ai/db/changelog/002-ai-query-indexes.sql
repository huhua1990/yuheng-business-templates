--liquibase formatted sql

-- These indexes are derived from source Mapper equality/grouping paths.
-- They are incremental so the original source-derived schema changeset remains immutable.

--changeset yuheng-template-ai:ai-query-indexes-001
CREATE INDEX `idx_type_status_platform_sort`
    ON `ai_model` (`type`, `status`, `platform`, `sort`);

--changeset yuheng-template-ai:ai-query-indexes-002
CREATE INDEX `idx_status_category`
    ON `ai_chat_role` (`status`, `category`);
