# CRM 业务模板

本目录提供 CRM 业务源码和待复核的独立 Liquibase 数据库迁移草稿，暂勿用于生产。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

统计和负责人查询依赖 `resources/mapper/` 下的 XML。复制时将其放入消费工程 classpath 的 Mapper 资源位置，并同步修改 XML 中的业务包名、确认 MyBatis 实际加载这些映射。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 21 个 CRM 业务表 changeset，覆盖商机、线索、联系人、客户、合同、产品、回款和业绩配置。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前迁移依据模板源码生成，并以公开历史 CRM DDL 做结构交叉核对。没有复制历史样例客户、订单、联系人、账号或凭据。复制后应将 `changelog.yaml` include 到消费项目的 Liquibase 主入口，并先核对已有同名表及 `DATABASECHANGELOG`。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：原始 21 个 changeset 后增量执行 2 个编号扩容 changeset，原有记录保留，超过 32 位的联系人/商机编号和 QQ 可写入，重复执行无变化。此前验证过空表和首张表冲突保护。

`003-crm-contact-owner.sql` 将联系人负责人从字符串转为 bigint，转换前检查所有记录（含逻辑删除记录）：仅允许 NULL 或规范非负十进制且不大于 9223372036854775807。空串、前导零、负数、空白、非数字和越界值会使 changeset 停止，须由数据所有者核对处理后再重试；脚本不会自动清理异常数据。执行时应暂停对 `crm_contact` 的写入，防止检查后并发写入异常值。前面的独立 changeset 可能已执行，不保证整个更新批次原子回滚。

商机赢单率 DO 已改为 BigDecimal，与 VO 和数据库 decimal 对齐；独立对象转换及隔离库 JDBC 往返验证通过，完整 API 调用尚未验证。其他字段约束、初始化数据和消费端业务调用仍待复核，不能仅凭建表验证认定完整交付。
