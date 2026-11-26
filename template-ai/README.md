# AI 人工智能业务模板

本目录提供 AI 对话、模型、知识库、绘画、音乐、写作和工作流业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含当前模板 14 张 `@TableName` 业务表的独立 changeset。脚本只创建 AI 模块业务表及 `BaseDO` 的创建/更新/创建者/更新者/逻辑删除字段，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表，也不写入 API key、示例模型或其他业务记录。

当前 AI 没有可追溯且完整的 MySQL 生产 DDL；迁移依据当前模板 DO、`BaseDO` 和 Mapper 查询路径推导，长文本与 JSON/list 字段使用 `TEXT`/`LONGTEXT`，并加入查询所需的普通索引。查询索引采用独立的 `002-ai-query-indexes.sql` 增量 changeset，保留 `001-ai-schema.sql` 不变。字段存在性、继承字段、基础 Java 类型映射和本轮源码可证明的组合索引已通过检查；字段长度、默认值、剩余索引覆盖和消费端业务调用仍需与对应版本的完整上游基线核对，因此矩阵暂标为待复核草稿，不能直接视为正式生产基线。

已使用 Liquibase 4.27.0、MySQL Connector/J 和隔离 MySQL 8.0.33 验证：首次执行 16 个 changeset，重复执行 0 变更；14 张表、219 列创建成功，新增组合索引已存在且业务表为空；首张表已存在时在 precondition 阶段 HALT 并保留原有记录。验证未写入 yuheng_demo 或其他共享数据库。

2026-11-25 在 Skill 初始化的干净隔离消费者中已完成 P2 限定范围消费验收：297 个映射文件哈希一致，严格类型检查、生产构建、40 项后端测试及 4 项 AI 迁移测试通过；最终 JAR 冷装/同库重启均为 90 changeset（AI 31），14 张 AI 表均有 `tenant_id` 与 `idx_tenant_id`；双租户 API/SQL 隔离与 API key 桌面 CRUD 通过。本地 Core UI 归档未发布 registry，外部模型与向量库仍留 P3，消费验收不代替生产迁移审查，矩阵保持 `generated-pending-verification`。详见 [AI P2 验收记录](../docs/verification/2026-11-25-ai-p2-consumer/verification.md)。
