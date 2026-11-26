# IM 即时通讯业务模板

本目录提供私聊、群聊、好友、群组、表情、RTC、频道和敏感词业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 17 个 IM 业务表 changeset，以及一个表情 URL 逻辑删除唯一键修正 changeset。上游测试结构还包含 `system_users`，该表属于 yuheng-core 平台，已明确排除。脚本目标为 MySQL 8.0+，不创建平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前脚本依据模板 `@TableName` 和上游 IM 测试建表结构转换生成；H2 的 identity、timestamp、CLOB、布尔值和命名唯一约束已转换为 MySQL 语法。没有复制用户、消息、群组、频道或敏感词数据。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 18 个 changeset，重复执行无变化；业务表为空且未创建 `system_users`；首张表已存在时预检查 HALT。源码服务按用户与 URL 查重，删除采用逻辑删除，故 `002-im-face-user-item-active-unique.sql` 将唯一性限制在有效行。真实 MySQL 已验证多个已删除 URL 历史与单个有效行可共存，重复有效 URL 被拒绝。Mapper 查询索引、消息历史初始化边界以及消费端业务调用仍待审查，因此矩阵暂标为待复核草稿。

2026-11-24 在 Skill 初始化的隔离消费者中已使用本地 Core UI 归档 `98233183…`（未发布 registry）完成 P2 限定范围消费验收：450 个映射文件一致，完整 strict `vue-tsc` 0 诊断、20 项 UI 测试、Vite 3,877 模块构建与 40 项后端测试通过；MySQL 冷装/重启均 77 changeset（IM 18）、17 张初始空表/249 列；好友/私聊/群组 API/SQL 与敏感词桌面 CRUD/刷新通过。LiveKit、真实消息通道与推送仍留 P3，矩阵保持 `generated-pending-verification`。详见 [IM P2 验收记录](../docs/verification/2026-11-24-im-p2-consumer/verification.md)。
