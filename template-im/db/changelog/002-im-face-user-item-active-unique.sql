--liquibase formatted sql

-- Face URLs must be unique among a user's active items; deleted items can be recreated.
--changeset yuheng-template-im:im-face-user-item-active-unique-001
ALTER TABLE `im_face_user_item`
    DROP INDEX `uk_im_face_user_item_user_url_deleted`,
    ADD COLUMN `active_unique` tinyint GENERATED ALWAYS AS
        (CASE WHEN `deleted` = b'0' THEN 1 ELSE NULL END) STORED,
    ADD UNIQUE KEY `uk_im_face_user_item_active_url` (`user_id`, `url`, `active_unique`);
