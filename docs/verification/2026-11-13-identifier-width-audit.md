# CRM 和 ERP 编号宽度审计

当前 CRM `CrmContactBusinessDO` 的 `id`、`contactId`、`businessId` 和 `CrmContactDO.qq` 均为 Long，原始迁移使用 int。ERP `ErpProductDO.unitId` 和被引用的 `ErpProductUnitDO.id` 为 Long，而原始商品表使用 int。编号超出有符号 32 位范围时，原结构无法保存。

保留原有 changeset，分别在 CRM 和 ERP 添加增量脚本，将上述列扩为 bigint，保留原有空值、默认值、自增和注释设置。MySQL 结构变更仍需消费端按实际数据量安排执行窗口。

在 Docker MySQL 8.0.33、Liquibase 4.29.2 和 Connector/J 8.3.0 中，使用两个全新隔离 schema，先执行原始脚本并写入测试记录，再执行模块主 changelog。CRM 追加 2 个 changeset，ERP 追加 1 个，旧值保留；大于 2147483647 的各目标字段写入并读回成功；重复执行各为 0 个 changeset。测试结束后仅删除本次创建的两个临时 schema，没有修改共享业务库。

后续新增 `003-crm-contact-owner.sql`：在转换为 bigint 前检查全表，要求 NULL 或规范非负十进制且在有符号 bigint 范围内。隔离 MySQL 8.0.33 验证了 NULL、0、3000000000 和最大值转换及重复运行；另一隔离库中空串、前导零、字母、越界、负数、尾部空格、小数及超长数字共 8 行均被检查识别，changeset 停止，varchar 列和值保留，转换 changeset 未写入历史。先前独立的 002 changeset 已执行。执行该迁移须暂停联系人表写入，以避免检查和 ALTER 之间的并发写入。

`crm_business_status.percent` 保持 decimal，实体已调整为 BigDecimal 并验证对象转换与隔离库往返，见运行资源审计。CRM、ERP 的字段、初始化和消费端业务验收仍未完成；ERP 的第三方来源授权仍未解决。
