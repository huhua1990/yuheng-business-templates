# FMS 财务业务模板

本目录提供财务业务源码和独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

消费端需按 `docs/template-fms-mapping.example.json` 声明的依赖接入 Core BOM 管理的 Aviator，以及由 `yuheng-ui` 提供版本基线的 `dayjs`。FMS DTO 和实体使用链式 Lombok setter；独立消费工程应将 Core 的 `lombok.config` 规则纳入业务源码根目录，至少保留 `lombok.accessors.chain=true`。用户选择性消费模板时，还需在业务工程加入 FMS Liquibase changelog 并注册 FMS 前端动态路由；映射文件记录了这些接线要求。

账套初始化读取 `resources/fms/` 下三个预置 JSON。复制源码时应将 `resources/` 的内容放入消费模块的 `src/main/resources/`，并确保构建后可通过 classpath 读取；预置内容由服务在初始化账套时使用，不会由 Liquibase 自动插入。

**P2 消费验证阻塞（2026-11-25 / 2026-11-26 阶段收尾冻结）：** 财政部《小企业会计准则——会计科目、主要账务处理和财务报表》提供 66 个编号科目，但明确允许企业自行设置明细科目，没有定义 FMS 预置结账模板和结账方案所需的产品兼容明细树。两类预置合计引用 32 个唯一编码，其中 22 个不在官方编号表内。模板及上游 `ruoyi-vue-pro` 均没有完整的 `fms_subject_template` 数据集；`FmsSubjectServiceImpl.initializeDefaultSubjects` 在空模板时直接返回，后续预置方案遇到缺失科目会抛错并回滚，例如 `daily-travel-reimbursement` 需要 `560107`。不得用临时明细科目或消费端夹具代替权威完整来源，也不把已有源码或财政部一级科目扩写成未经证实的完整产品科目树。用户已明确无法提供 `fms.sql.zip`，不再要求提供或重复访问知识星球下载入口，该初始化阻塞已冻结；仅当出现新的权威完整科目数据或用户明确批准调整 FMS 验收范围时才重新评估。审计见 `docs/verification/2026-11-25-fms-subject-source-audit.md`。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 30 个财务业务表 changeset 和 6 个唯一键修正 changeset，覆盖账套、科目、币种、辅助核算、凭证、财务报表和结账配置。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前脚本以模板源码中的 `@TableName`、DO 字段和上游 FMS 测试结构为基础转换生成。H2 的 identity、timestamp、布尔值、生成列和唯一约束已转换为 MySQL 语法；`fms_voucher.voucher_period` 与结账模板有效性索引保留。账套、币种、辅助核算及期初余额的唯一性只作用于未删除记录，已删除业务键可以重新使用。没有复制初始化科目、账套、凭证或报表数据。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 36 个 changeset，重复执行无变化；逻辑删除后的辅助项目编码可以重新使用，同一账套仍不能创建重复有效编码。当前仍需继续审查 Mapper 查询覆盖的索引、源码中的财务初始化数据边界以及消费端业务调用，因此矩阵暂标为待复核草稿。

## FMS 消费验收补充（2026-11-25）

新的 Skill 初始化干净隔离消费者已核对 376 个映射文件；使用实际本地 Core UI 归档完成严格类型检查、3,759 模块前端构建及后端构建，40 个已有后端测试通过。最终 JAR 在专用 MySQL 空库冷装 95 个 changeset（36 个 FMS），30 张 FMS 表、494 列均创建，同 JAR 重启执行 0 个新 changeset。Core UI 归档尚未发布 registry；消费端 Member 字典值到字符串的临时边界修正及其他接线前提均在验收记录中说明。

账套基础 API/SQL 和桌面列表、编辑已有证据，但**完整 FMS 消费验收仍未通过**：初始化缺少科目 `560107`，返回业务码 `1052105025`。失败前后 30 张 FMS 表的行数和完整行数据摘要一致。不能用官方 66 个编号科目推导本产品完整明细树，也不能用临时科目替代通过。FMS 当前准确状态为：**基础消费验证部分通过；完整账套初始化因缺少权威、版本匹配且允许使用的科目数据而阻塞**（用户已确认无法提供 `fms.sql.zip`，阻塞已冻结）。矩阵保持 `generated-pending-verification`。详见 [干净消费者验收记录](../docs/verification/2026-11-25-fms-p2-consumer/verification.md) 与 [权威来源审计](../docs/verification/2026-11-25-fms-subject-source-audit.md)。
