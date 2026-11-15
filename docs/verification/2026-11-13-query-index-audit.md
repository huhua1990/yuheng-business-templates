# 业务模板查询索引审计

审计日期：2026-11-13。

本轮只落地能够由当前 Mapper 源码直接证明的等值组合查询、状态组合查询和关联加载索引。页面中的任意 `like`、低选择性状态字段和时间范围过滤没有机械地全部转换为索引；这些字段仍需结合真实数据量和可信生产 DDL 复核。已应用的 `001` changeset 未改写，新增索引均使用独立的 `002` changeset。

## AI

当前源码明确使用了以下查询路径：

- `AiChatMapper.selectListByStatusAndType` 按 `type`、`status`、可选 `platform` 排序 `sort`；
- `AiChatRoleMapper.selectListGroupByCategory` 按 `status` 分组 `category`。

因此新增：

- `ai_model(type, status, platform, sort)`；
- `ai_chat_role(status, category)`。

AI changelog 现在包含 16 个 changeset，首次执行创建 14 张表并建立新增索引，重复执行无变化。脚本不包含 API key、模型或其他初始化业务记录。

## IoT

当前源码明确使用了以下查询路径：

- 告警记录按 `scene_rule_id`、可选 `device_id`、可选 `process_status` 查询；
- 设备按当前租户、`product_key + device_name` 查找；
- 设备按当前租户、`serial_number` 查找；
- OTA 固件按 `product_id + version` 查找；
- OTA 任务按 `firmware_id + status` 统计或查询；
- OTA 任务记录按 `task_id + status` 查询；
- 物模型按 `product_id + name` 查找。

因此新增：

- `iot_alert_record(scene_rule_id, device_id, process_status)`；
- `iot_device(tenant_id, product_key, device_name)`；
- `iot_device(tenant_id, serial_number)`；
- `iot_ota_firmware(product_id, version)`；
- `iot_ota_task(firmware_id, status)`；
- `iot_ota_task_record(task_id, status)`；
- `iot_thing_model(product_id, name)`。

IoT changelog 现在包含 22 个 changeset，首次执行创建 15 张关系型表并建立新增索引，重复执行无变化。设备消息和属性仍由 TDengine/IoTDB 管理，没有进入 MySQL。

## MES

MES 当前有 133 张实体表，现有源码包含大量父子关系加载、删除和编号查找。由于 MES 没有完整可信的 MySQL 生产基线，本轮没有把 100 余张表的全部关系字段机械写成索引；已新增第一批 53 个由源码直接证明的索引 changeset。

第一批覆盖日历、设备维护、主数据、生产工艺/工单、质量模板与明细、库存和仓储层级。

后续需要按子域逐批完成：

- 生产工艺、工单、任务及其 BOM/工序关联；
- 计划、班组、排班及设备维护关联；
- 仓储单据、明细、批次、库存和库位关联；
- 质量单据、模板、指标和结果明细；
- 基础资料的编号/名称查找。

在这些索引按源码逐项核对并完成隔离库验证前，MES 继续保持 `generated-pending-verification`，不能作为完整生产迁移基线。

## 隔离库证据

验证使用本机 Docker MySQL 8.0.33 和 Liquibase 4.27.0，临时 schema 为 `yuheng_verify_ai_20261113`、`yuheng_verify_iot_20261113` 和 `yuheng_verify_mes_20261113`。三个 schema 均执行了首次更新、重复更新和索引存在性检查，随后删除；没有写入 `yuheng_demo` 或 `yuheng-demo`。

