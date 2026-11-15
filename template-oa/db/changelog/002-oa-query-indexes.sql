--liquibase formatted sql

-- Indexes declared separately in the upstream OA test structure.
--changeset yuheng-template-oa:oa-query-indexes-001
CREATE INDEX `idx_schedule_id_user_id` ON `oa_schedule_participant` (`schedule_id`, `user_id`, `deleted`);

--changeset yuheng-template-oa:oa-query-indexes-002
CREATE INDEX `idx_note_id_user_id` ON `oa_note_receiver` (`note_id`, `user_id`, `deleted`);
