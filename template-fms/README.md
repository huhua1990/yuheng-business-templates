# FMS 财务业务模板

本目录提供财务业务源码和独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

消费端需按 `docs/template-fms-mapping.example.json` 声明的依赖接入 Core BOM 管理的 Aviator，以及由 `yuheng-ui` 提供版本基线的 `dayjs`。FMS DTO 和实体使用链式 Lombok setter；独立消费工程应将 Core 的 `lombok.config` 规则纳入业务源码根目录，至少保留 `lombok.accessors.chain=true`。用户选择性消费模板时，还需在业务工程加入 FMS Liquibase changelog 并注册 FMS 前端动态路由；映射文件记录了这些接线要求。

账套初始化读取 `resources/fms/` 下三个预置 JSON。复制源码时应将 `resources/` 的内容放入消费模块的 `src/main/resources/`，并确保构建后可通过 classpath 读取；预置内容由服务在初始化账套时使用，不会由 Liquibase 自动插入。

**P2 消费验证阻塞（2026-11-24）：** 当前模板及上游 `ruoyi-vue-pro` 工作树没有 `fms_subject_template` 的标准科目数据。`FmsSubjectServiceImpl.initializeDefaultSubjects` 在查询结果为空时直接返回，但后续结账模板初始化需要这些科目；例如 `daily-travel-reimbursement` 引用 `560107`。因此，Liquibase 仅建表后，账套创建可用，账套初始化会失败并回滚。不可把某一条临时科目或消费端验证夹具当作完整标准科目初始化数据。取得有来源依据、可说明授权的科目模板数据后，应把独立数据脚本随 FMS 模板维护，并验证编码规则转换与全部预置结账模板；在此之前 FMS 模板保持待验证状态。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 30 个财务业务表 changeset 和 6 个唯一键修正 changeset，覆盖账套、科目、币种、辅助核算、凭证、财务报表和结账配置。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前脚本以模板源码中的 `@TableName`、DO 字段和上游 FMS 测试结构为基础转换生成。H2 的 identity、timestamp、布尔值、生成列和唯一约束已转换为 MySQL 语法；`fms_voucher.voucher_period` 与结账模板有效性索引保留。账套、币种、辅助核算及期初余额的唯一性只作用于未删除记录，已删除业务键可以重新使用。没有复制初始化科目、账套、凭证或报表数据。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 36 个 changeset，重复执行无变化；逻辑删除后的辅助项目编码可以重新使用，同一账套仍不能创建重复有效编码。当前仍需继续审查 Mapper 查询覆盖的索引、源码中的财务初始化数据边界以及消费端业务调用，因此矩阵暂标为待复核草稿。
