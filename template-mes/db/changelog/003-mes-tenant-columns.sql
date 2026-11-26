--liquibase formatted sql

-- Core's TenantDatabaseInterceptor applies tenant predicates to mapped BaseDO tables.
-- Existing rows need an explicit owner before this migration can be applied.

--changeset yuheng-template-mes:mes-tenant-columns-000 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:0 SELECT (SELECT COUNT(*) FROM `mes_cal_holiday`) + (SELECT COUNT(*) FROM `mes_cal_plan`) + (SELECT COUNT(*) FROM `mes_cal_plan_shift`) + (SELECT COUNT(*) FROM `mes_cal_plan_team`) + (SELECT COUNT(*) FROM `mes_cal_team`) + (SELECT COUNT(*) FROM `mes_cal_team_member`) + (SELECT COUNT(*) FROM `mes_cal_team_shift`) + (SELECT COUNT(*) FROM `mes_dv_check_plan`) + (SELECT COUNT(*) FROM `mes_dv_check_plan_machinery`) + (SELECT COUNT(*) FROM `mes_dv_check_plan_subject`) + (SELECT COUNT(*) FROM `mes_dv_check_record`) + (SELECT COUNT(*) FROM `mes_dv_check_record_line`) + (SELECT COUNT(*) FROM `mes_dv_machinery`) + (SELECT COUNT(*) FROM `mes_dv_machinery_type`) + (SELECT COUNT(*) FROM `mes_dv_mainten_record`) + (SELECT COUNT(*) FROM `mes_dv_mainten_record_line`) + (SELECT COUNT(*) FROM `mes_dv_repair`) + (SELECT COUNT(*) FROM `mes_dv_repair_line`) + (SELECT COUNT(*) FROM `mes_dv_subject`) + (SELECT COUNT(*) FROM `mes_md_auto_code_part`) + (SELECT COUNT(*) FROM `mes_md_auto_code_record`) + (SELECT COUNT(*) FROM `mes_md_auto_code_rule`) + (SELECT COUNT(*) FROM `mes_md_client`) + (SELECT COUNT(*) FROM `mes_md_item_batch_config`) + (SELECT COUNT(*) FROM `mes_md_item`) + (SELECT COUNT(*) FROM `mes_md_item_type`) + (SELECT COUNT(*) FROM `mes_md_product_bom`) + (SELECT COUNT(*) FROM `mes_md_product_sip`) + (SELECT COUNT(*) FROM `mes_md_product_sop`) + (SELECT COUNT(*) FROM `mes_md_unit_measure`) + (SELECT COUNT(*) FROM `mes_md_vendor`) + (SELECT COUNT(*) FROM `mes_md_workshop`) + (SELECT COUNT(*) FROM `mes_md_workstation`) + (SELECT COUNT(*) FROM `mes_md_workstation_machine`) + (SELECT COUNT(*) FROM `mes_md_workstation_tool`) + (SELECT COUNT(*) FROM `mes_md_workstation_worker`) + (SELECT COUNT(*) FROM `mes_pro_andon_config`) + (SELECT COUNT(*) FROM `mes_pro_andon_record`) + (SELECT COUNT(*) FROM `mes_pro_card`) + (SELECT COUNT(*) FROM `mes_pro_card_process`) + (SELECT COUNT(*) FROM `mes_pro_feedback`) + (SELECT COUNT(*) FROM `mes_pro_process_content`) + (SELECT COUNT(*) FROM `mes_pro_process`) + (SELECT COUNT(*) FROM `mes_pro_route`) + (SELECT COUNT(*) FROM `mes_pro_route_process`) + (SELECT COUNT(*) FROM `mes_pro_route_product_bom`) + (SELECT COUNT(*) FROM `mes_pro_route_product`) + (SELECT COUNT(*) FROM `mes_pro_task`) + (SELECT COUNT(*) FROM `mes_pro_task_issue`) + (SELECT COUNT(*) FROM `mes_pro_work_order_bom`) + (SELECT COUNT(*) FROM `mes_pro_work_order`) + (SELECT COUNT(*) FROM `mes_pro_work_record`) + (SELECT COUNT(*) FROM `mes_pro_work_record_log`) + (SELECT COUNT(*) FROM `mes_qc_defect`) + (SELECT COUNT(*) FROM `mes_qc_defect_record`) + (SELECT COUNT(*) FROM `mes_qc_indicator`) + (SELECT COUNT(*) FROM `mes_qc_indicator_result`) + (SELECT COUNT(*) FROM `mes_qc_indicator_result_detail`) + (SELECT COUNT(*) FROM `mes_qc_ipqc`) + (SELECT COUNT(*) FROM `mes_qc_ipqc_line`) + (SELECT COUNT(*) FROM `mes_qc_iqc`) + (SELECT COUNT(*) FROM `mes_qc_iqc_line`) + (SELECT COUNT(*) FROM `mes_qc_oqc`) + (SELECT COUNT(*) FROM `mes_qc_oqc_line`) + (SELECT COUNT(*) FROM `mes_qc_rqc`) + (SELECT COUNT(*) FROM `mes_qc_rqc_line`) + (SELECT COUNT(*) FROM `mes_qc_template`) + (SELECT COUNT(*) FROM `mes_qc_template_indicator`) + (SELECT COUNT(*) FROM `mes_qc_template_item`) + (SELECT COUNT(*) FROM `mes_tm_tool`) + (SELECT COUNT(*) FROM `mes_tm_tool_type`) + (SELECT COUNT(*) FROM `mes_wm_arrival_notice`) + (SELECT COUNT(*) FROM `mes_wm_arrival_notice_line`) + (SELECT COUNT(*) FROM `mes_wm_barcode_config`) + (SELECT COUNT(*) FROM `mes_wm_barcode`) + (SELECT COUNT(*) FROM `mes_wm_batch`) + (SELECT COUNT(*) FROM `mes_wm_item_consume`) + (SELECT COUNT(*) FROM `mes_wm_item_consume_detail`) + (SELECT COUNT(*) FROM `mes_wm_item_consume_line`) + (SELECT COUNT(*) FROM `mes_wm_item_receipt`) + (SELECT COUNT(*) FROM `mes_wm_item_receipt_detail`) + (SELECT COUNT(*) FROM `mes_wm_item_receipt_line`) + (SELECT COUNT(*) FROM `mes_wm_material_stock`) + (SELECT COUNT(*) FROM `mes_wm_misc_issue`) + (SELECT COUNT(*) FROM `mes_wm_misc_issue_detail`) + (SELECT COUNT(*) FROM `mes_wm_misc_issue_line`) + (SELECT COUNT(*) FROM `mes_wm_misc_receipt`) + (SELECT COUNT(*) FROM `mes_wm_misc_receipt_detail`) + (SELECT COUNT(*) FROM `mes_wm_misc_receipt_line`) + (SELECT COUNT(*) FROM `mes_wm_outsource_issue`) + (SELECT COUNT(*) FROM `mes_wm_outsource_issue_detail`) + (SELECT COUNT(*) FROM `mes_wm_outsource_issue_line`) + (SELECT COUNT(*) FROM `mes_wm_outsource_receipt`) + (SELECT COUNT(*) FROM `mes_wm_outsource_receipt_detail`) + (SELECT COUNT(*) FROM `mes_wm_outsource_receipt_line`) + (SELECT COUNT(*) FROM `mes_wm_package`) + (SELECT COUNT(*) FROM `mes_wm_package_line`) + (SELECT COUNT(*) FROM `mes_wm_product_issue`) + (SELECT COUNT(*) FROM `mes_wm_product_issue_detail`) + (SELECT COUNT(*) FROM `mes_wm_product_issue_line`) + (SELECT COUNT(*) FROM `mes_wm_product_produce`) + (SELECT COUNT(*) FROM `mes_wm_product_produce_detail`) + (SELECT COUNT(*) FROM `mes_wm_product_produce_line`) + (SELECT COUNT(*) FROM `mes_wm_product_receipt`) + (SELECT COUNT(*) FROM `mes_wm_product_receipt_detail`) + (SELECT COUNT(*) FROM `mes_wm_product_receipt_line`) + (SELECT COUNT(*) FROM `mes_wm_product_sales`) + (SELECT COUNT(*) FROM `mes_wm_product_sales_detail`) + (SELECT COUNT(*) FROM `mes_wm_product_sales_line`) + (SELECT COUNT(*) FROM `mes_wm_return_issue`) + (SELECT COUNT(*) FROM `mes_wm_return_issue_detail`) + (SELECT COUNT(*) FROM `mes_wm_return_issue_line`) + (SELECT COUNT(*) FROM `mes_wm_return_sales`) + (SELECT COUNT(*) FROM `mes_wm_return_sales_detail`) + (SELECT COUNT(*) FROM `mes_wm_return_sales_line`) + (SELECT COUNT(*) FROM `mes_wm_return_vendor`) + (SELECT COUNT(*) FROM `mes_wm_return_vendor_detail`) + (SELECT COUNT(*) FROM `mes_wm_return_vendor_line`) + (SELECT COUNT(*) FROM `mes_wm_sales_notice`) + (SELECT COUNT(*) FROM `mes_wm_sales_notice_line`) + (SELECT COUNT(*) FROM `mes_wm_sn`) + (SELECT COUNT(*) FROM `mes_wm_stock_taking_plan`) + (SELECT COUNT(*) FROM `mes_wm_stock_taking_plan_param`) + (SELECT COUNT(*) FROM `mes_wm_stock_taking_task`) + (SELECT COUNT(*) FROM `mes_wm_stock_taking_task_line`) + (SELECT COUNT(*) FROM `mes_wm_stock_taking_task_result`) + (SELECT COUNT(*) FROM `mes_wm_transaction`) + (SELECT COUNT(*) FROM `mes_wm_transfer`) + (SELECT COUNT(*) FROM `mes_wm_transfer_detail`) + (SELECT COUNT(*) FROM `mes_wm_transfer_line`) + (SELECT COUNT(*) FROM `mes_wm_warehouse_area`) + (SELECT COUNT(*) FROM `mes_wm_warehouse`) + (SELECT COUNT(*) FROM `mes_wm_warehouse_location`)
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name IN ('mes_cal_holiday','mes_cal_plan','mes_cal_plan_shift','mes_cal_plan_team','mes_cal_team','mes_cal_team_member','mes_cal_team_shift','mes_dv_check_plan','mes_dv_check_plan_machinery','mes_dv_check_plan_subject','mes_dv_check_record','mes_dv_check_record_line','mes_dv_machinery','mes_dv_machinery_type','mes_dv_mainten_record','mes_dv_mainten_record_line','mes_dv_repair','mes_dv_repair_line','mes_dv_subject','mes_md_auto_code_part','mes_md_auto_code_record','mes_md_auto_code_rule','mes_md_client','mes_md_item_batch_config','mes_md_item','mes_md_item_type','mes_md_product_bom','mes_md_product_sip','mes_md_product_sop','mes_md_unit_measure','mes_md_vendor','mes_md_workshop','mes_md_workstation','mes_md_workstation_machine','mes_md_workstation_tool','mes_md_workstation_worker','mes_pro_andon_config','mes_pro_andon_record','mes_pro_card','mes_pro_card_process','mes_pro_feedback','mes_pro_process_content','mes_pro_process','mes_pro_route','mes_pro_route_process','mes_pro_route_product_bom','mes_pro_route_product','mes_pro_task','mes_pro_task_issue','mes_pro_work_order_bom','mes_pro_work_order','mes_pro_work_record','mes_pro_work_record_log','mes_qc_defect','mes_qc_defect_record','mes_qc_indicator','mes_qc_indicator_result','mes_qc_indicator_result_detail','mes_qc_ipqc','mes_qc_ipqc_line','mes_qc_iqc','mes_qc_iqc_line','mes_qc_oqc','mes_qc_oqc_line','mes_qc_rqc','mes_qc_rqc_line','mes_qc_template','mes_qc_template_indicator','mes_qc_template_item','mes_tm_tool','mes_tm_tool_type','mes_wm_arrival_notice','mes_wm_arrival_notice_line','mes_wm_barcode_config','mes_wm_barcode','mes_wm_batch','mes_wm_item_consume','mes_wm_item_consume_detail','mes_wm_item_consume_line','mes_wm_item_receipt','mes_wm_item_receipt_detail','mes_wm_item_receipt_line','mes_wm_material_stock','mes_wm_misc_issue','mes_wm_misc_issue_detail','mes_wm_misc_issue_line','mes_wm_misc_receipt','mes_wm_misc_receipt_detail','mes_wm_misc_receipt_line','mes_wm_outsource_issue','mes_wm_outsource_issue_detail','mes_wm_outsource_issue_line','mes_wm_outsource_receipt','mes_wm_outsource_receipt_detail','mes_wm_outsource_receipt_line','mes_wm_package','mes_wm_package_line','mes_wm_product_issue','mes_wm_product_issue_detail','mes_wm_product_issue_line','mes_wm_product_produce','mes_wm_product_produce_detail','mes_wm_product_produce_line','mes_wm_product_receipt','mes_wm_product_receipt_detail','mes_wm_product_receipt_line','mes_wm_product_sales','mes_wm_product_sales_detail','mes_wm_product_sales_line','mes_wm_return_issue','mes_wm_return_issue_detail','mes_wm_return_issue_line','mes_wm_return_sales','mes_wm_return_sales_detail','mes_wm_return_sales_line','mes_wm_return_vendor','mes_wm_return_vendor_detail','mes_wm_return_vendor_line','mes_wm_sales_notice','mes_wm_sales_notice_line','mes_wm_sn','mes_wm_stock_taking_plan','mes_wm_stock_taking_plan_param','mes_wm_stock_taking_task','mes_wm_stock_taking_task_line','mes_wm_stock_taking_task_result','mes_wm_transaction','mes_wm_transfer','mes_wm_transfer_detail','mes_wm_transfer_line','mes_wm_warehouse_area','mes_wm_warehouse','mes_wm_warehouse_location') AND column_name = 'tenant_id'
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.statistics WHERE table_schema = DATABASE() AND table_name IN ('mes_cal_holiday','mes_cal_plan','mes_cal_plan_shift','mes_cal_plan_team','mes_cal_team','mes_cal_team_member','mes_cal_team_shift','mes_dv_check_plan','mes_dv_check_plan_machinery','mes_dv_check_plan_subject','mes_dv_check_record','mes_dv_check_record_line','mes_dv_machinery','mes_dv_machinery_type','mes_dv_mainten_record','mes_dv_mainten_record_line','mes_dv_repair','mes_dv_repair_line','mes_dv_subject','mes_md_auto_code_part','mes_md_auto_code_record','mes_md_auto_code_rule','mes_md_client','mes_md_item_batch_config','mes_md_item','mes_md_item_type','mes_md_product_bom','mes_md_product_sip','mes_md_product_sop','mes_md_unit_measure','mes_md_vendor','mes_md_workshop','mes_md_workstation','mes_md_workstation_machine','mes_md_workstation_tool','mes_md_workstation_worker','mes_pro_andon_config','mes_pro_andon_record','mes_pro_card','mes_pro_card_process','mes_pro_feedback','mes_pro_process_content','mes_pro_process','mes_pro_route','mes_pro_route_process','mes_pro_route_product_bom','mes_pro_route_product','mes_pro_task','mes_pro_task_issue','mes_pro_work_order_bom','mes_pro_work_order','mes_pro_work_record','mes_pro_work_record_log','mes_qc_defect','mes_qc_defect_record','mes_qc_indicator','mes_qc_indicator_result','mes_qc_indicator_result_detail','mes_qc_ipqc','mes_qc_ipqc_line','mes_qc_iqc','mes_qc_iqc_line','mes_qc_oqc','mes_qc_oqc_line','mes_qc_rqc','mes_qc_rqc_line','mes_qc_template','mes_qc_template_indicator','mes_qc_template_item','mes_tm_tool','mes_tm_tool_type','mes_wm_arrival_notice','mes_wm_arrival_notice_line','mes_wm_barcode_config','mes_wm_barcode','mes_wm_batch','mes_wm_item_consume','mes_wm_item_consume_detail','mes_wm_item_consume_line','mes_wm_item_receipt','mes_wm_item_receipt_detail','mes_wm_item_receipt_line','mes_wm_material_stock','mes_wm_misc_issue','mes_wm_misc_issue_detail','mes_wm_misc_issue_line','mes_wm_misc_receipt','mes_wm_misc_receipt_detail','mes_wm_misc_receipt_line','mes_wm_outsource_issue','mes_wm_outsource_issue_detail','mes_wm_outsource_issue_line','mes_wm_outsource_receipt','mes_wm_outsource_receipt_detail','mes_wm_outsource_receipt_line','mes_wm_package','mes_wm_package_line','mes_wm_product_issue','mes_wm_product_issue_detail','mes_wm_product_issue_line','mes_wm_product_produce','mes_wm_product_produce_detail','mes_wm_product_produce_line','mes_wm_product_receipt','mes_wm_product_receipt_detail','mes_wm_product_receipt_line','mes_wm_product_sales','mes_wm_product_sales_detail','mes_wm_product_sales_line','mes_wm_return_issue','mes_wm_return_issue_detail','mes_wm_return_issue_line','mes_wm_return_sales','mes_wm_return_sales_detail','mes_wm_return_sales_line','mes_wm_return_vendor','mes_wm_return_vendor_detail','mes_wm_return_vendor_line','mes_wm_sales_notice','mes_wm_sales_notice_line','mes_wm_sn','mes_wm_stock_taking_plan','mes_wm_stock_taking_plan_param','mes_wm_stock_taking_task','mes_wm_stock_taking_task_line','mes_wm_stock_taking_task_result','mes_wm_transaction','mes_wm_transfer','mes_wm_transfer_detail','mes_wm_transfer_line','mes_wm_warehouse_area','mes_wm_warehouse','mes_wm_warehouse_location') AND index_name = 'idx_tenant_id'
SELECT 1;

--changeset yuheng-template-mes:mes-tenant-columns-001 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_holiday` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-002 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_plan` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-003 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_plan_shift` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-004 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_plan_team` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-005 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_team` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-006 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_team_member` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-007 splitStatements:true endDelimiter:;
ALTER TABLE `mes_cal_team_shift` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-008 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_check_plan` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-009 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_check_plan_machinery` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-010 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_check_plan_subject` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-011 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_check_record` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-012 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_check_record_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-013 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_machinery` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-014 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_machinery_type` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-015 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_mainten_record` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-016 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_mainten_record_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-017 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_repair` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-018 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_repair_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-019 splitStatements:true endDelimiter:;
ALTER TABLE `mes_dv_subject` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-020 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_auto_code_part` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-021 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_auto_code_record` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-022 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_auto_code_rule` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-023 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_client` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-024 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_item_batch_config` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-025 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_item` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-026 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_item_type` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-027 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_product_bom` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-028 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_product_sip` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-029 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_product_sop` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-030 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_unit_measure` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-031 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_vendor` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-032 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_workshop` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-033 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_workstation` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-034 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_workstation_machine` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-035 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_workstation_tool` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-036 splitStatements:true endDelimiter:;
ALTER TABLE `mes_md_workstation_worker` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-037 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_andon_config` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-038 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_andon_record` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-039 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_card` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-040 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_card_process` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-041 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_feedback` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-042 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_process_content` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-043 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_process` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-044 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_route` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-045 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_route_process` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-046 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_route_product_bom` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-047 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_route_product` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-048 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_task` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-049 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_task_issue` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-050 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_work_order_bom` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-051 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_work_order` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-052 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_work_record` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-053 splitStatements:true endDelimiter:;
ALTER TABLE `mes_pro_work_record_log` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-054 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_defect` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-055 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_defect_record` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-056 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_indicator` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-057 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_indicator_result` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-058 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_indicator_result_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-059 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_ipqc` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-060 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_ipqc_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-061 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_iqc` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-062 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_iqc_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-063 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_oqc` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-064 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_oqc_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-065 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_rqc` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-066 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_rqc_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-067 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_template` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-068 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_template_indicator` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-069 splitStatements:true endDelimiter:;
ALTER TABLE `mes_qc_template_item` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-070 splitStatements:true endDelimiter:;
ALTER TABLE `mes_tm_tool` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-071 splitStatements:true endDelimiter:;
ALTER TABLE `mes_tm_tool_type` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-072 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_arrival_notice` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-073 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_arrival_notice_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-074 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_barcode_config` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-075 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_barcode` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-076 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_batch` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-077 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_item_consume` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-078 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_item_consume_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-079 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_item_consume_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-080 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_item_receipt` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-081 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_item_receipt_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-082 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_item_receipt_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-083 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_material_stock` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-084 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_misc_issue` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-085 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_misc_issue_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-086 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_misc_issue_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-087 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_misc_receipt` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-088 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_misc_receipt_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-089 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_misc_receipt_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-090 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_outsource_issue` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-091 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_outsource_issue_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-092 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_outsource_issue_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-093 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_outsource_receipt` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-094 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_outsource_receipt_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-095 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_outsource_receipt_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-096 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_package` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-097 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_package_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-098 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_issue` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-099 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_issue_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-100 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_issue_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-101 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_produce` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-102 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_produce_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-103 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_produce_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-104 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_receipt` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-105 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_receipt_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-106 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_receipt_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-107 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_sales` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-108 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_sales_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-109 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_product_sales_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-110 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_issue` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-111 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_issue_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-112 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_issue_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-113 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_sales` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-114 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_sales_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-115 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_sales_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-116 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_vendor` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-117 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_vendor_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-118 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_return_vendor_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-119 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_sales_notice` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-120 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_sales_notice_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-121 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_sn` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-122 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_stock_taking_plan` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-123 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_stock_taking_plan_param` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-124 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_stock_taking_task` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-125 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_stock_taking_task_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-126 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_stock_taking_task_result` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-127 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_transaction` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-128 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_transfer` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-129 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_transfer_detail` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-130 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_transfer_line` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-131 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_warehouse_area` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-132 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_warehouse` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);

--changeset yuheng-template-mes:mes-tenant-columns-133 splitStatements:true endDelimiter:;
ALTER TABLE `mes_wm_warehouse_location` ADD COLUMN `tenant_id` bigint NOT NULL, ADD KEY `idx_tenant_id` (`tenant_id`);
