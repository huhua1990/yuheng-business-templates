--liquibase formatted sql

--changeset yuheng-template-pay:pay-transfer-notify-nullable-001 splitStatements:true endDelimiter:;
--preconditions onFail:HALT onError:HALT
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'pay_app'
ALTER TABLE `pay_app`
  MODIFY COLUMN `transfer_notify_url` varchar(1024) NULL DEFAULT NULL COMMENT '转账结果的回调地址';
