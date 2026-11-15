--liquibase formatted sql

-- The inventory service uses this key to resolve concurrent creation conflicts.
-- Tenant isolation must be part of that key.
--changeset yuheng-template-wms:wms-inventory-tenant-index-001
ALTER TABLE `wms_inventory`
    DROP INDEX `uk_sku_id_warehouse_id`,
    ADD UNIQUE KEY `uk_tenant_sku_warehouse` (`tenant_id`, `sku_id`, `warehouse_id`);
