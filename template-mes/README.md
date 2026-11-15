# MES 制造执行业务模板

首页统计、批次和质检待办查询依赖 `resources/mapper/` 下的 XML。复制时将其放入消费工程 classpath 的 Mapper 资源位置，并同步修改 XML 中的业务包名、确认 MyBatis 实际加载这些映射。

本目录提供生产制造、物料、工艺、质量、设备、仓储和计划等 MES 业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含当前模板 133 张 `@TableName` 业务表 changeset。迁移依据当前 MES DO 和 `BaseDO` 字段生成，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表，也不写入生产订单、物料、库存或其他业务记录。

上游 MES 测试 SQL 只覆盖 33 张表，不能作为当前 133 张实体表的完整 MySQL 生产基线。当前草稿采用保守的 Java 类型到 MySQL 类型映射，复杂对象和集合使用 `TEXT`。独立的 `002-mes-query-indexes.sql` 已加入第一批由源码直接证明的主数据、生产关联、质量明细和仓储层级索引，`001-mes-schema.sql` 保持不变；剩余子域索引、字段长度、默认值、跨模块依赖和消费端业务调用仍需逐项复核，矩阵暂标为待复核草稿。

已使用 Liquibase 4.27.0、MySQL Connector/J 和隔离 MySQL 8.0.33 验证：首次执行 186 个 changeset，重复执行 0 变更；133 张表、2044 列创建成功，第一批新增索引已存在且业务表为空；首张表已存在时在 precondition 阶段 HALT 并保留原有记录。验证未写入 yuheng_demo 或其他共享数据库。
