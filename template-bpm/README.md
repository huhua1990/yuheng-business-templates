# BPM 业务模板

该目录提供 BPM 业务源码和待复核的 MySQL Liquibase 迁移草稿。暂勿用于生产；完成复核后，复制到消费项目并由消费项目注册、独立维护。

## 消费端依赖

BPM 是可选业务模块。初始化模板后，消费工程需在承载 BPM 源码的 Maven 模块中声明 `org.flowable:flowable-spring-boot-starter-process` 和 `org.flowable:flowable-bpmn-layout`。版本由 `yuheng-core` BOM 管理，消费端不要自行覆盖版本；未选择 BPM 的工程不需要添加这些依赖。Flowable 引擎表仍由 Core 的 Liquibase 统一管理，模板迁移只管理 BPM 业务表。

模板映射中的 `consumerDependencies` 是 Skill 和初始化流程读取的接线提示，不表示模板仓库成为运行时依赖，也不会自动修改消费端 POM。运行 `tools/template_update.py` 时，工具会把此依赖清单随预览结果输出；使用者确认选择 BPM 后，应按清单更新承载业务源码的 POM，并检查 Core BOM 能解析全部依赖版本。未选择 BPM 的消费工程不应因此引入 Flowable。

复制 BPM 后，还需将 `db/changelog/business/bpm/changelog.yaml` include 到消费工程统一 Liquibase 入口 `db/changelog/business/changelog.yaml`。仅复制迁移文件不会自动注册 changeset；Flowable `ACT_*` 引擎表仍由 Core 管理。

初始化 BPM 前端后，P2 基础页面包含流程分类、用户组、表达式、监听器、流程实例及管理列表，以及待办、已办和任务管理列表。组件 glob 只需注册这些已映射页面，并合并 `bpmViewComponents`；不要对整个 `views/bpm` 目录无条件 glob。P3 排除项集中列在 mapping 的 `consumerDependencies.uiP3Excludes`，包括表单/流程建模、简易建模、请假示例、流程发起/详情/报表和抄送管理页面。P2 的基础流程创建、部署、发起与审批通过 API/SQL 验收，不要求流程建模器 UI。`tools/template_update.py` 会按 UI mapping 的 `exclude` 字段省略这些可选源码，P3 单独启用时再使用扩展映射和相应依赖。没有选择 BPM 的消费端无需添加 BPM 路由映射。

P2 页面使用的流程状态、任务耗时格式和监听器事件选项由 `ui/bpm/processInstance/constants.ts`、`ui/bpm/utils/formatPast.ts` 与 `ui/bpm/processListener/constants.ts` 提供，避免依赖 Core compat 中尚未承诺的 BPM 专用导出。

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

P3 页面扩展使用的流程建模、表单设计器、打印富文本、文件上传/签名和复杂流程详情不属于基础消费包；扩展前需显式接入对应资产和 npm 依赖，并独立验证，不以基础页面构建通过表示扩展页面已验证。

Flowable 引擎表由 `yuheng-core` 统一管理，本迁移不创建 `ACT_*` 表；平台表、Quartz 表和 `yudao_demo*` 示例表也不属于本模板。脚本不包含示例流程、测试业务记录、账号密码或第三方凭据。

隔离消费闭环已于 2026-11-24 在干净消费者中通过：前后端消费构建、后端 clean test 与 bootstrap JAR 打包通过；MySQL 8.0.33 冷装 67 个 changeset（包含 BPM 8 个业务 changeset），重启后计数不变；已有 `bpm_category` 时启动被 Liquibase HALT；分类/用户组 API 与 SQL、流程部署/发起/待办/审批/已办/任务管理 API 与 SQL，以及流程分类、用户组、流程实例、待办桌面页面均通过。脱敏摘要和截图见 `docs/verification/2026-11-24-bpm-p2-consumer/`。

消费闭环通过不代表 BPM Liquibase 草稿可用于生产。第三方 DDL 再分发授权仍未确认，除 `bpm_oa_leave.day` 外的字段约束还需复核；迁移状态继续为 `generated-pending-verification`，不得作为生产发布依据。
