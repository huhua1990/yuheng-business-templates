# HRM 人力资源业务模板

本目录提供人事、考勤、招聘、薪资、社保和绩效业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 50 个 HRM 业务表 changeset，以及一个薪资项编码逻辑删除唯一键修正 changeset。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前脚本依据模板 `@TableName` 和上游 HRM 测试建表结构转换生成。H2 identity、timestamp、布尔值和命名唯一约束已转换为 MySQL 语法；用于保存 List/JSON 的大字段改为 `TEXT`，避免 InnoDB 行宽超过 65535 字节。没有复制员工、薪资、考勤、招聘或绩效初始化数据。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 51 个 changeset，重复执行无变化；业务表为空；首张表已存在时预检查 HALT。源码测试明确要求自定义薪资项逻辑删除后可复用编码，因此 `002-hrm-salary-option-active-unique.sql` 将唯一性限制在有效行。真实 MySQL 已验证多条已删除历史与一条有效记录可共存，重复有效编码被拒绝。Mapper 查询索引、薪资和绩效初始化边界以及消费端业务调用仍需审查，因此矩阵暂标为待复核草稿。

2026-11-24 在 Skill 初始化的隔离消费者中已使用本地 Core UI 归档 `18d3cbb2…`（未发布 registry）通过 P2 严格 UI 类型消费门禁（完整 strict `vue-tsc` 0 诊断、21 项消费者测试、Vite 4,062 模块构建、Core UI 38 文件/141 项测试）；该结果不代表生产迁移审查完成，矩阵维持 `generated-pending-verification`。详见 [HRM 严格类型门禁记录](../docs/verification/2026-11-24-hrm-p2-strict-consumer/verification.md)。
