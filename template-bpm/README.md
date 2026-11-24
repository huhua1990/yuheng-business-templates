# BPM 业务模板

该目录提供 BPM 业务源码和待复核的 MySQL Liquibase 迁移草稿。暂勿用于生产；完成复核后，复制到消费项目并由消费项目注册、独立维护。

## 消费端依赖

BPM 是可选业务模块。初始化模板后，消费工程需在承载 BPM 源码的 Maven 模块中声明 `org.flowable:flowable-spring-boot-starter-process` 和 `org.flowable:flowable-bpmn-layout`。版本由 `yuheng-core` BOM 管理，消费端不要自行覆盖版本；未选择 BPM 的工程不需要添加这些依赖。Flowable 引擎表仍由 Core 的 Liquibase 统一管理，模板迁移只管理 BPM 业务表。

模板映射中的 `consumerDependencies` 是 Skill 和初始化流程读取的接线提示，不表示模板仓库成为运行时依赖，也不会自动修改消费端 POM。运行 `tools/template_update.py` 时，工具会把此依赖清单随预览结果输出；使用者确认选择 BPM 后，应按清单更新承载业务源码的 POM，并检查 Core BOM 能解析全部依赖版本。未选择 BPM 的消费工程不应因此引入 Flowable。

复制 BPM 后，还需将 `db/changelog/business/bpm/changelog.yaml` include 到消费工程统一 Liquibase 入口 `db/changelog/business/changelog.yaml`。仅复制迁移文件不会自动注册 changeset；Flowable `ACT_*` 引擎表仍由 Core 管理。

初始化 BPM 前端后，还需在消费端动态菜单组件注册表加入 `import.meta.glob('../views/bpm/**/*.{vue,tsx}')` 并合并 `bpmViewComponents`。按 `docs/template-bpm-mapping.example.json` 中的 `consumerIntegration.uiRoutes` 接线；没有选择 BPM 的消费端无需添加 BPM 路由映射。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 8 个业务表 changeset：

- `bpm_category`
- `bpm_form`
- `bpm_oa_leave`
- `bpm_process_definition_info`
- `bpm_process_expression`
- `bpm_process_instance_copy`
- `bpm_process_listener`
- `bpm_user_group`

脚本目标为 MySQL 8.0+。草稿部分提取自公开第三方 BPM SQL，并按当前实体补充字段；第三方 SQL 的再分发授权尚未确认。当前 `bpm_oa_leave.day` 已是 bigint，与实体 Long 一致；其他字段约束仍须复核。

Flowable 引擎表由 `yuheng-core` 统一管理，本迁移不创建 `ACT_*` 表；平台表、Quartz 表和 `yudao_demo*` 示例表也不属于本模板。脚本不包含示例流程、测试业务记录、账号密码或第三方凭据。

隔离验证结果：Liquibase 4.29.2 + MySQL 8.0.33 首次执行 8 个 changeset 成功，重复执行无变化；首张表已存在时预检查 `HALT`。字段取值范围、菜单和字典初始化及消费端业务调用尚未验收。
