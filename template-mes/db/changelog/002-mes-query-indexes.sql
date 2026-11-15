--liquibase formatted sql

-- First batch of MES indexes derived from direct selectOne/selectListBy/deleteBy paths.
-- The broad remaining MES index audit is tracked separately by subdomain.

--changeset yuheng-template-mes:mes-query-indexes-001
CREATE INDEX `idx_day` ON `mes_cal_holiday` (`day`);
--changeset yuheng-template-mes:mes-query-indexes-002
CREATE INDEX `idx_code` ON `mes_cal_plan` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-003
CREATE INDEX `idx_plan_id_sort` ON `mes_cal_plan_shift` (`plan_id`, `sort`);
--changeset yuheng-template-mes:mes-query-indexes-004
CREATE INDEX `idx_plan_id_team_id` ON `mes_cal_plan_team` (`plan_id`, `team_id`);
--changeset yuheng-template-mes:mes-query-indexes-005
CREATE INDEX `idx_code` ON `mes_cal_team` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-006
CREATE INDEX `idx_team_id` ON `mes_cal_team_member` (`team_id`);
--changeset yuheng-template-mes:mes-query-indexes-007
CREATE INDEX `idx_user_id` ON `mes_cal_team_member` (`user_id`);

--changeset yuheng-template-mes:mes-query-indexes-008
CREATE INDEX `idx_code` ON `mes_dv_machinery` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-009
CREATE INDEX `idx_machinery_type_id` ON `mes_dv_machinery` (`machinery_type_id`);
--changeset yuheng-template-mes:mes-query-indexes-010
CREATE INDEX `idx_code` ON `mes_dv_machinery_type` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-011
CREATE INDEX `idx_parent_id_name` ON `mes_dv_machinery_type` (`parent_id`, `name`);
--changeset yuheng-template-mes:mes-query-indexes-012
CREATE INDEX `idx_code` ON `mes_dv_repair` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-013
CREATE INDEX `idx_machinery_id` ON `mes_dv_repair` (`machinery_id`);

--changeset yuheng-template-mes:mes-query-indexes-014
CREATE INDEX `idx_code` ON `mes_md_client` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-015
CREATE INDEX `idx_name` ON `mes_md_client` (`name`);
--changeset yuheng-template-mes:mes-query-indexes-016
CREATE INDEX `idx_code` ON `mes_md_vendor` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-017
CREATE INDEX `idx_name` ON `mes_md_vendor` (`name`);
--changeset yuheng-template-mes:mes-query-indexes-018
CREATE INDEX `idx_code` ON `mes_md_item` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-019
CREATE INDEX `idx_name` ON `mes_md_item` (`name`);
--changeset yuheng-template-mes:mes-query-indexes-020
CREATE INDEX `idx_item_type_id` ON `mes_md_item` (`item_type_id`);
--changeset yuheng-template-mes:mes-query-indexes-021
CREATE INDEX `idx_code` ON `mes_md_unit_measure` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-022
CREATE INDEX `idx_code` ON `mes_md_workstation` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-023
CREATE INDEX `idx_workshop_id` ON `mes_md_workstation` (`workshop_id`);

--changeset yuheng-template-mes:mes-query-indexes-024
CREATE INDEX `idx_code` ON `mes_pro_process` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-025
CREATE INDEX `idx_code` ON `mes_pro_route` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-026
CREATE INDEX `idx_process_id` ON `mes_pro_process_content` (`process_id`);
--changeset yuheng-template-mes:mes-query-indexes-027
CREATE INDEX `idx_route_id_sort` ON `mes_pro_route_process` (`route_id`, `sort`);
--changeset yuheng-template-mes:mes-query-indexes-028
CREATE INDEX `idx_route_id_process_id` ON `mes_pro_route_process` (`route_id`, `process_id`);
--changeset yuheng-template-mes:mes-query-indexes-029
CREATE INDEX `idx_process_id` ON `mes_pro_route_process` (`process_id`);
--changeset yuheng-template-mes:mes-query-indexes-030
CREATE INDEX `idx_route_id` ON `mes_pro_route_product` (`route_id`);
--changeset yuheng-template-mes:mes-query-indexes-031
CREATE INDEX `idx_item_id` ON `mes_pro_route_product` (`item_id`);
--changeset yuheng-template-mes:mes-query-indexes-032
CREATE INDEX `idx_route_id_product_id` ON `mes_pro_route_product_bom` (`route_id`, `product_id`);
--changeset yuheng-template-mes:mes-query-indexes-033
CREATE INDEX `idx_item_id_process_id_product_id`
    ON `mes_pro_route_product_bom` (`item_id`, `process_id`, `product_id`);
--changeset yuheng-template-mes:mes-query-indexes-034
CREATE INDEX `idx_code` ON `mes_pro_work_order` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-035
CREATE INDEX `idx_work_order_id` ON `mes_pro_work_order_bom` (`work_order_id`);
--changeset yuheng-template-mes:mes-query-indexes-036
CREATE INDEX `idx_work_order_id` ON `mes_pro_task` (`work_order_id`);
--changeset yuheng-template-mes:mes-query-indexes-037
CREATE INDEX `idx_route_id_process_id` ON `mes_pro_task` (`route_id`, `process_id`);
--changeset yuheng-template-mes:mes-query-indexes-038
CREATE INDEX `idx_task_id` ON `mes_pro_task_issue` (`task_id`);

--changeset yuheng-template-mes:mes-query-indexes-039
CREATE INDEX `idx_code` ON `mes_qc_defect` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-040
CREATE INDEX `idx_code` ON `mes_qc_indicator` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-041
CREATE INDEX `idx_code` ON `mes_qc_template` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-042
CREATE INDEX `idx_template_id` ON `mes_qc_template_indicator` (`template_id`);
--changeset yuheng-template-mes:mes-query-indexes-043
CREATE INDEX `idx_template_id_item_id` ON `mes_qc_template_item` (`template_id`, `item_id`);
--changeset yuheng-template-mes:mes-query-indexes-044
CREATE INDEX `idx_ipqc_id` ON `mes_qc_ipqc_line` (`ipqc_id`);
--changeset yuheng-template-mes:mes-query-indexes-045
CREATE INDEX `idx_iqc_id` ON `mes_qc_iqc_line` (`iqc_id`);
--changeset yuheng-template-mes:mes-query-indexes-046
CREATE INDEX `idx_oqc_id` ON `mes_qc_oqc_line` (`oqc_id`);
--changeset yuheng-template-mes:mes-query-indexes-047
CREATE INDEX `idx_rqc_id` ON `mes_qc_rqc_line` (`rqc_id`);

--changeset yuheng-template-mes:mes-query-indexes-048
CREATE INDEX `idx_item_warehouse_location_area_batch`
    ON `mes_wm_material_stock` (`item_id`, `warehouse_id`, `location_id`, `area_id`, `batch_id`);
--changeset yuheng-template-mes:mes-query-indexes-049
CREATE INDEX `idx_code` ON `mes_wm_warehouse` (`code`);
--changeset yuheng-template-mes:mes-query-indexes-050
CREATE INDEX `idx_warehouse_id_code`
    ON `mes_wm_warehouse_location` (`warehouse_id`, `code`);
--changeset yuheng-template-mes:mes-query-indexes-051
CREATE INDEX `idx_warehouse_id_name`
    ON `mes_wm_warehouse_location` (`warehouse_id`, `name`);
--changeset yuheng-template-mes:mes-query-indexes-052
CREATE INDEX `idx_location_id_code`
    ON `mes_wm_warehouse_area` (`location_id`, `code`);
--changeset yuheng-template-mes:mes-query-indexes-053
CREATE INDEX `idx_location_id_name`
    ON `mes_wm_warehouse_area` (`location_id`, `name`);
