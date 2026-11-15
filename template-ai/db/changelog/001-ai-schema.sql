--liquibase formatted sql

-- Source-derived from current template-ai DOs and BaseDO. No sample rows or secrets are included.

--changeset yuheng-template-ai:ai-schema-001 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_api_key'
CREATE TABLE `ai_api_key` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(128) NOT NULL,
    `api_key` varchar(512) NOT NULL,
    `platform` varchar(64) NOT NULL,
    `url` varchar(512) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_platform_status` (`platform`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-002 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_model'
CREATE TABLE `ai_model` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `key_id` bigint NOT NULL,
    `name` varchar(128) NOT NULL,
    `model` varchar(128) NOT NULL,
    `platform` varchar(64) NOT NULL,
    `type` int NOT NULL,
    `sort` int NOT NULL DEFAULT 0,
    `status` int NOT NULL DEFAULT 0,
    `temperature` double DEFAULT NULL,
    `max_tokens` int DEFAULT NULL,
    `max_contexts` int DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_type_status_sort` (`type`, `status`, `sort`),
    KEY `idx_key_id` (`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-003 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_tool'
CREATE TABLE `ai_tool` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(128) NOT NULL,
    `description` varchar(512) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status_id` (`status`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-004 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_chat_role'
CREATE TABLE `ai_chat_role` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(128) NOT NULL,
    `avatar` varchar(512) DEFAULT NULL,
    `category` varchar(128) DEFAULT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `system_message` text,
    `user_id` bigint DEFAULT NULL,
    `model_id` bigint DEFAULT NULL,
    `knowledge_ids` text,
    `tool_ids` text,
    `mcp_client_names` text,
    `public_status` bit(1) DEFAULT b'0',
    `sort` int NOT NULL DEFAULT 0,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_public_status_sort` (`public_status`, `status`, `sort`),
    KEY `idx_user_id_sort` (`user_id`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-005 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_chat_conversation'
CREATE TABLE `ai_chat_conversation` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `title` varchar(512) DEFAULT NULL,
    `pinned` bit(1) DEFAULT b'0',
    `pinned_time` datetime DEFAULT NULL,
    `role_id` bigint DEFAULT NULL,
    `model_id` bigint DEFAULT NULL,
    `model` varchar(128) DEFAULT NULL,
    `system_message` text,
    `temperature` double DEFAULT NULL,
    `max_tokens` int DEFAULT NULL,
    `max_contexts` int DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_id` (`user_id`, `id`),
    KEY `idx_user_pinned_time` (`user_id`, `pinned`, `pinned_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-006 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_chat_message'
CREATE TABLE `ai_chat_message` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `conversation_id` bigint NOT NULL,
    `reply_id` bigint DEFAULT NULL,
    `type` varchar(32) NOT NULL,
    `user_id` bigint DEFAULT NULL,
    `role_id` bigint DEFAULT NULL,
    `model` varchar(128) DEFAULT NULL,
    `model_id` bigint DEFAULT NULL,
    `content` longtext,
    `reasoning_content` longtext,
    `use_context` bit(1) DEFAULT NULL,
    `segment_ids` text,
    `web_search_pages` text,
    `attachment_urls` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_conversation_id_id` (`conversation_id`, `id`),
    KEY `idx_user_id_id` (`user_id`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-007 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_image'
CREATE TABLE `ai_image` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `prompt` text,
    `platform` varchar(64) NOT NULL,
    `model_id` bigint DEFAULT NULL,
    `model` varchar(128) DEFAULT NULL,
    `width` int DEFAULT NULL,
    `height` int DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `finish_time` datetime DEFAULT NULL,
    `error_message` text,
    `pic_url` varchar(1024) DEFAULT NULL,
    `public_status` bit(1) DEFAULT b'0',
    `options` text,
    `buttons` text,
    `task_id` varchar(128) DEFAULT NULL,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_task_id` (`task_id`),
    KEY `idx_user_id_id` (`user_id`, `id`),
    KEY `idx_status_platform` (`status`, `platform`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-008 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_knowledge'
CREATE TABLE `ai_knowledge` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` varchar(1024) DEFAULT NULL,
    `embedding_model_id` bigint DEFAULT NULL,
    `embedding_model` varchar(128) DEFAULT NULL,
    `top_k` int NOT NULL DEFAULT 0,
    `similarity_threshold` double DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-009 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_knowledge_document'
CREATE TABLE `ai_knowledge_document` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `knowledge_id` bigint NOT NULL,
    `name` varchar(255) NOT NULL,
    `url` varchar(1024) DEFAULT NULL,
    `content` longtext,
    `content_length` int DEFAULT NULL,
    `tokens` int DEFAULT NULL,
    `segment_max_tokens` int DEFAULT NULL,
    `retrieval_count` int NOT NULL DEFAULT 0,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_knowledge_id` (`knowledge_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-010 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_knowledge_segment'
CREATE TABLE `ai_knowledge_segment` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `knowledge_id` bigint NOT NULL,
    `document_id` bigint NOT NULL,
    `content` longtext,
    `content_length` int DEFAULT NULL,
    `vector_id` varchar(128) DEFAULT NULL,
    `tokens` int DEFAULT NULL,
    `retrieval_count` int NOT NULL DEFAULT 0,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_vector_id` (`vector_id`),
    KEY `idx_document_id_id` (`document_id`, `id`),
    KEY `idx_knowledge_id_status` (`knowledge_id`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-011 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_mind_map'
CREATE TABLE `ai_mind_map` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `platform` varchar(64) NOT NULL,
    `model_id` bigint DEFAULT NULL,
    `model` varchar(128) DEFAULT NULL,
    `prompt` text,
    `generated_content` longtext,
    `error_message` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_id` (`user_id`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-012 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_music'
CREATE TABLE `ai_music` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `title` varchar(512) DEFAULT NULL,
    `lyric` longtext,
    `image_url` varchar(1024) DEFAULT NULL,
    `audio_url` varchar(1024) DEFAULT NULL,
    `video_url` varchar(1024) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `generate_mode` int DEFAULT NULL,
    `description` text,
    `platform` varchar(64) NOT NULL,
    `model` varchar(128) DEFAULT NULL,
    `tags` text,
    `duration` double DEFAULT NULL,
    `public_status` bit(1) DEFAULT b'0',
    `task_id` varchar(128) DEFAULT NULL,
    `error_message` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_id` (`user_id`, `id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-013 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_workflow'
CREATE TABLE `ai_workflow` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `code` varchar(128) NOT NULL,
    `graph` longtext,
    `remark` varchar(1024) DEFAULT NULL,
    `status` int NOT NULL DEFAULT 0,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_code` (`code`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--changeset yuheng-template-ai:ai-schema-014 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'ai_write'
CREATE TABLE `ai_write` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NOT NULL,
    `type` int DEFAULT NULL,
    `platform` varchar(64) NOT NULL,
    `model_id` bigint DEFAULT NULL,
    `model` varchar(128) DEFAULT NULL,
    `prompt` text,
    `generated_content` longtext,
    `original_content` longtext,
    `length` int DEFAULT NULL,
    `format` int DEFAULT NULL,
    `tone` int DEFAULT NULL,
    `language` int DEFAULT NULL,
    `error_message` text,
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `creator` varchar(64) DEFAULT '',
    `updater` varchar(64) DEFAULT '',
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_id` (`user_id`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
