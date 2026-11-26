--liquibase formatted sql

-- Core's TenantDatabaseInterceptor applies tenant predicates to mapped BaseDO tables.
-- Existing rows need an explicit owner before this migration can be applied.

--changeset yuheng-template-ai:ai-tenant-columns-000 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT (SELECT COUNT(*) FROM `ai_api_key`) + (SELECT COUNT(*) FROM `ai_model`) + (SELECT COUNT(*) FROM `ai_tool`) + (SELECT COUNT(*) FROM `ai_chat_role`) + (SELECT COUNT(*) FROM `ai_chat_conversation`) + (SELECT COUNT(*) FROM `ai_chat_message`) + (SELECT COUNT(*) FROM `ai_image`) + (SELECT COUNT(*) FROM `ai_knowledge`) + (SELECT COUNT(*) FROM `ai_knowledge_document`) + (SELECT COUNT(*) FROM `ai_knowledge_segment`) + (SELECT COUNT(*) FROM `ai_mind_map`) + (SELECT COUNT(*) FROM `ai_music`) + (SELECT COUNT(*) FROM `ai_workflow`) + (SELECT COUNT(*) FROM `ai_write`)
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name IN ('ai_api_key','ai_model','ai_tool','ai_chat_role','ai_chat_conversation','ai_chat_message','ai_image','ai_knowledge','ai_knowledge_document','ai_knowledge_segment','ai_mind_map','ai_music','ai_workflow','ai_write') AND column_name = 'tenant_id'
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.statistics WHERE table_schema = DATABASE() AND table_name IN ('ai_api_key','ai_model','ai_tool','ai_chat_role','ai_chat_conversation','ai_chat_message','ai_image','ai_knowledge','ai_knowledge_document','ai_knowledge_segment','ai_mind_map','ai_music','ai_workflow','ai_write') AND index_name = 'idx_tenant_id'
SELECT 1;

--changeset yuheng-template-ai:ai-tenant-columns-001 splitStatements:true endDelimiter:;
ALTER TABLE `ai_api_key` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-002 splitStatements:true endDelimiter:;
ALTER TABLE `ai_model` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-003 splitStatements:true endDelimiter:;
ALTER TABLE `ai_tool` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-004 splitStatements:true endDelimiter:;
ALTER TABLE `ai_chat_role` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-005 splitStatements:true endDelimiter:;
ALTER TABLE `ai_chat_conversation` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-006 splitStatements:true endDelimiter:;
ALTER TABLE `ai_chat_message` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-007 splitStatements:true endDelimiter:;
ALTER TABLE `ai_image` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-008 splitStatements:true endDelimiter:;
ALTER TABLE `ai_knowledge` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-009 splitStatements:true endDelimiter:;
ALTER TABLE `ai_knowledge_document` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-010 splitStatements:true endDelimiter:;
ALTER TABLE `ai_knowledge_segment` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-011 splitStatements:true endDelimiter:;
ALTER TABLE `ai_mind_map` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-012 splitStatements:true endDelimiter:;
ALTER TABLE `ai_music` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-013 splitStatements:true endDelimiter:;
ALTER TABLE `ai_workflow` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-ai:ai-tenant-columns-014 splitStatements:true endDelimiter:;
ALTER TABLE `ai_write` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);
