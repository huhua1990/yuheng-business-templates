# OA 业务模板

本目录提供 OA 业务源码和独立数据库迁移。消费项目复制源码及迁移后自行维护，不通过运行时依赖引入模板，也不自动同步模板更新。

`resources/bpm/` 保留上游 OA 流程定义，供消费端审查、配置或导入；复制文件不会自动部署流程。实际流程版本、发起权限和租户配置需在消费工程验证。

## 数据库迁移

入口为 `db/changelog/changelog.yaml`，适用于 MySQL 8.0+。脚本只创建 48 张 OA 业务表，不创建 core 平台表、Flowable、Quartz 或 `yudao_demo*` 表，也不导入账号、密码、凭据或示例业务数据。

当前迁移是待复核草稿，以当前 OA 实体和上游 OA 测试表结构为依据转换生成；测试结构并非完整生产基线。业务字段约束、查询索引、初始化配置和消费工程集成仍需核验，完成前不应作为生产迁移使用。已有表的数据库需要另行设计增量迁移，不可直接执行此新库建表脚本。

消费项目应复制整个 `db/changelog` 目录，并在自己的 Liquibase 主入口注册该目录的 `changelog.yaml`。Flowable 由 core 管理，OA 审批功能还需消费项目配置对应流程和权限。

2026-11-24 的 BPM+OA 隔离消费验收记录在 `../docs/verification/2026-11-24-oa-p2-consumer/`：117 个总 changeset（其中 OA 50 个）冷装并重启无新增变更；前后端构建及公告 CRUD/API/SQL 回读通过。桌面页面仍被隔离 Vite compat 运行错误阻塞，严格类型检查仍有发布包内部 compat 错误。本次消费证据不改变迁移草稿的 `generated-pending-verification` 状态，也不作为生产授权。
