# 业务模板数据库迁移计划

**目标：** 每个需要数据库的业务模板交付自身可复制的 Liquibase 迁移和必要初始化数据，并提供可追溯来源及验证证据。

**约束：** 平台、Flowable 和 Quartz 资产由 core 管理；业务模板不依赖其他模板的运行时制品。复制后的迁移由消费端维护。禁止把测试建表脚本直接冒充生产基线，禁止改写已执行 changeset，不清理现有业务数据或历史用户密码。

## 任务

- [x] 盘点模板目录、原始仓库现有及历史 SQL，并记录已发现来源和限制。
- [x] 为会员模板交付首版 MySQL 8.0+ Liquibase changelog；基于可追溯生产快照和当前源码补充字段，不复制样例数据。
- [x] 在隔离 MySQL 8.0.33 中验证首次执行 11 个 changeset、二次执行无变化，并核对表/字段/索引。
- [x] 为 report/GoView 提取上游历史 MySQL 生产快照的单表 DDL，省略示例记录并加入自身 Liquibase changelog。
- [x] 在隔离 MySQL 8.0.33 中验证 report 首次执行 1 个 changeset、重复执行无变化、12 列表结构及已有同名表时的 HALT 保护。
- [x] BPM 在隔离 MySQL 8.0.33 中通过 8 个 changeset 首次/重复执行及首表冲突 HALT 检查；2026-11-24 干净消费端前后端构建、冷装与重启、基础 API/SQL 流程及桌面代表页面通过（证据见 `docs/verification/2026-11-24-bpm-p2-consumer/`）。
- [ ] BPM 第三方 DDL 再分发授权尚未确认，其余字段约束与完整来源审查待完成；消费闭环证据不改变 `generated-pending-verification` 状态，也不构成生产迁移授权。
- [x] HRM 的 P2 严格 UI 类型消费门禁于 2026-11-24 在 Skill 初始化的隔离消费者通过：完整 strict `vue-tsc` 0 诊断，Core UI 141 项测试、隔离 consumer 21 项测试、Vite 4062 模块构建通过。修复 `yuheng-ui/compat/components/Icon/IconSelect.vue` 严格类型后，本地 Core tarball SHA-256 `18d3cbb224d3c9efff9567841465a283ce316fb783c4406ab57f8958fbb1c6e2` 消费通过；未发布或替换 registry 包。证据见 `docs/verification/2026-11-24-hrm-p2-strict-consumer/verification.md`。HRM 迁移仍待 mapper 索引、初始化边界和来源/约束审查，状态维持 `generated-pending-verification`。
- [x] OA 在 2026-11-24 隔离消费端通过前后端构建、117 changeset 冷装/重启、公告 API/SQL CRUD 和桌面公告新增/编辑/删除闭环；独立完整基线的 159 changeset、48 表冷装/重启证据已存在（两者为不同消费者基线，不混拼为同制品全业务验收）。后续在消费者副本使用本地 Core 归档 `98233183…` 通过完整 strict 类型检查（0 诊断）、20 项 UI 测试和 4095 模块构建；该归档未发布 registry。证据见 `docs/verification/2026-11-24-oa-p2-consumer/`。OA 迁移来源、约束、索引及完整性审查仍未完成，迁移状态维持 `generated-pending-verification`。
- [ ] ERP 草稿通过隔离库首次和重复执行；仍需解决第三方来源授权，审查租户和逻辑删除行为，并验证冲突和业务调用。
- [ ] 对每个模板核对全部 `@TableName`、Mapper SQL、跨模块依赖及表归属，获取与模板版本相匹配的可信结构和必要数据；解析需处理 `value =`、空格及多行注解。CRM、Pay、MP 已完成本轮源码和迁移核对，FMS 已完成表级核对并修正六项逻辑删除唯一键，HRM 已完成表级核对、修正 MySQL 行宽及薪资项删除后编码重用，仍需复核索引和初始化边界。
- [x] AI 于 2026-11-25 在 Skill 初始化的隔离消费者完成 P2 基础消费闭环：297 个映射文件源/目标哈希一致，前端 strict typecheck/生产构建、Maven bootstrap package、40 项后端测试和 4 项 AI 迁移测试通过；最终制品 90 changesets 冷装/独立重启一致（AI 31），14 张 AI 表均有 tenant_id 与 idx_tenant_id；预检在有历史行时 HALT 且不添加租户列；真实双租户 API/SQL 与 API key 桌面新增、编辑、刷新、删除通过。证据见 `docs/verification/2026-11-25-ai-p2-consumer/verification.md`。字段精确约束、剩余索引及来源/初始化审查仍未完成，迁移矩阵继续保持 `generated-pending-verification`。
- [x] 对 AI、IoT、MES 完成字段级契约检查：逐实体核对顶层持久化字段、Java 驼峰到下划线转换、`BaseDO`/`TenantBaseDO` 继承字段和基础 Java 类型；确认 IoT 时序实体未进入 MySQL。业务索引、精确长度/默认值及消费端调用仍待完成。
- [ ] 按模块交付遵循 core 规则的独立 Liquibase changelog：结构与初始化数据分开，记录来源、版本、适用数据库和未覆盖范围；不得包含示例业务记录或凭据。CRM、Pay、MP 已交付，FMS、HRM、WMS、PMS、IM 已生成待复核 changelog，且均未包含样例业务记录或凭据。
- [ ] 每个模块在隔离 MySQL 库验证首次执行、重复运行、表字段和索引、已有数据兼容及失败行为。检查初始化数据、权限和租户隔离；不执行共享库写操作。CRM、Pay、MP 已完成首次、重复、字段、空数据和冲突保护验证；FMS、HRM、WMS、PMS、IM 已完成首次、重复、表级、空数据和冲突保护验证。FMS、HRM、IM 的有效/删除行唯一性已按源码行为实测；PMS 排序关系及分享 token 唯一性已按 Mapper/service/test 核对。其余业务级、初始化和消费工程验证仍待完成。
- [x] BPM 在隔离消费工程验证复制、主 changelog 注册、编译和对应业务调用；BPM 消费闭环通过，迁移来源授权与字段审查继续单独跟踪。
- [x] IM 于 2026-11-24 在全新 Skill 初始化消费者通过 450 文件映射核对、无宽泛 shim 的严格类型、20 项 UI 测试、Vite 构建、40 项后端测试和打包；MySQL 冷装/重启均 77 changeset（IM 18）、17 张初始空表、249 列；好友/私聊/群组 API/SQL 与敏感词桌面 CRUD/刷新通过，隔离资源已清理。使用本地重打包 Core `98233183…`，未发布 registry。证据见 `docs/verification/2026-11-24-im-p2-consumer/verification.md`；完整来源/约束、Mapper 索引及初始化审查待完成，迁移维持 `generated-pending-verification`。LiveKit 和真实推送仍为 P3。
- [ ] 其他模块继续按批次在隔离消费工程验证复制、主 changelog 注册、构建和对应业务调用；仅实际通过的模块记录消费闭环证据。

首个试点为会员：历史快照提供 11 张表，但比当前模板旧，必须对照当前实体和服务补齐差异并验证；不能照搬样例数据。其他模块可独立开展来源审计。

模块逐项状态维护在 [`docs/migration-matrix.json`](../migration-matrix.json)。原先列为已交付的 CRM 在进一步字段核对中发现类型差异，已恢复为待验证；已有执行证据不代表字段和业务集成全部验收。其他模块的字段约束、来源、初始化数据和消费端验证同样必须明确记录。

## 2026-11-13 编号宽度复核

- [x] CRM 联系人商机关联主键和关联编号、联系人 QQ 及 ERP 商品单位编号增量扩为 bigint；隔离库验证存量保留、大编号写入和重复执行。
- [x] CRM 负责人转换增加异常值 HALT 检查，隔离库验证有效值、异常值保留和重复执行；执行期间需暂停联系人写入。赢单率已改为 BigDecimal 并完成对象及 JDBC 往返检查。
- [ ] CRM 剩余字段和消费端调用仍待审计。ERP 第三方 DDL 授权和业务验证仍待解决。


## 2026-11-13 继续推进

AI 已生成 14 表源代码推导草稿并完成隔离 MySQL 首次/重复/空数据/冲突保护验证；IoT 已生成 15 表关系型草稿并完成同类验证，时序消息和属性仍由 TDengine/IoTDB 管理。两者均保持 `generated-pending-verification`，字段基线、完整索引和消费端调用仍待核对。MES 仍需按 133 张实体表分批处理。

## 2026-11-13 字段契约和隔离库复核

- [x] AI 字段契约：14 张表、219 列，包含全部顶层 DO 字段和 `BaseDO` 审计/逻辑删除字段。
- [x] IoT 字段契约：15 张关系型表、221 列；`TenantBaseDO` 实体包含 `tenant_id`；`IotDeviceMessageDO` 和 `IotDevicePropertyDO` 没有误建为 MySQL 表。
- [x] MES 字段契约：133 张表、2044 列，包含全部当前实体和 `BaseDO` 字段。
- [x] AI、IoT、MES 在 MySQL 8.0.33 隔离 schema 中首次执行、重复执行和首表冲突保护均通过，业务表估算行数均为 0；临时 schema 已清理。
- [ ] AI、IoT、MES 的业务索引完整性、精确长度/默认值和初始化边界仍未完成，状态保持 `generated-pending-verification`。AI 已完成隔离消费构建及 API/桌面流程；IoT 已完成隔离消费构建、API/SQL 和桌面 CRUD，截图、脱敏浏览器事件和逻辑删除 SQL 摘要见 `docs/verification/2026-11-25-iot-p2-consumer/`；MES 已完成完整 strict 消费类型门禁、Vite 构建、Maven bootstrap package（40 项测试）、同一最终 JAR 的 MySQL 冷装/重启、真实角色权限拒绝、API/SQL CRUD 和最终 strict JAR 桌面 CRUD。Core 本地 archive `e3d54b2b…` 未发布 registry；MES 最终 JAR SHA-256 `0f075268…`。两者的生产字段约束、完整索引和来源/初始化审查未完成，不因消费闭环通过而标记迁移交付。

## 2026-11-25 P2 消费验收续记

- [x] IoT：隔离消费者的前后端消费构建、MySQL 冷装与重启、权限 API/SQL 和产品分类桌面新增/编辑/筛选/删除通过。空名称校验无写请求；SQL 确认探针行 `deleted=1`、活动行为 0。截图、脱敏 network 事件及 SQL 摘要位于 `docs/verification/2026-11-25-iot-p2-consumer/`。此前深链在菜单初始化前进入错误边界；从首页完成动态菜单初始化后已成功验收。IoT 迁移仍 `generated-pending-verification`，生产字段长度/默认值、完整索引、初始化边界和来源审查未完成；外部 broker、硬件、时序库及复杂规则留在 P3。
- [x] MES：映射哈希、无宽泛 shim/排除项的完整 strict UI typecheck、Vite 构建、Maven bootstrap package（40 项测试）、最终 strict JAR 的 MySQL 8.0.33 冷装/重启（379 changesets，133 表，2,177 列）、query-only 角色权限验证、API/SQL CRUD 和桌面新增/编辑/筛选/删除均通过。冷装和重启分别记录 379/0 新执行；匿名 page 返回 401，query-only 用户 page 通过、create 返回 403，SQL 无未授权活动行。最终本地 Core archive SHA-256 `e3d54b2b…`（`0.1.0-SNAPSHOT`，未发布 registry），最终 JAR SHA-256 `0f075268…`。消费验收证据见 `docs/verification/2026-11-25-mes-p2-consumer/verification.md`。MES 生产来源/字段约束/完整索引/初始化审查仍未完成，故消费闭环通过但迁移矩阵保持 `generated-pending-verification`。
- [ ] FMS 已找到并核验财政部 2013 小企业会计准则官方 66 科目表；标准允许企业自行设置明细科目，但没有提供产品预置所需的完整明细树。模板预置引用 32 个唯一科目编码，其中 22 个不在官方编号表内；`daily-travel-reimbursement` 的 `560107` 缺失时，隔离账套初始化以业务码 `1052105025` 失败并回滚。仍需取得版本、编码/名称/父级映射明确且获准用于模板的完整产品兼容科目树，不能用临时数据代替。审计见 `docs/verification/2026-11-25-fms-subject-source-audit.md`，矩阵保持 `generated-pending-verification`。
- [x] FMS 干净消费者的独立通过项已登记：376 文件映射哈希一致；实际本地 Core 归档 `e3d54b2b…` 的 strict 类型、3,759 模块前端构建和 Maven 打包（40 项已有测试）通过，消费端 Member 字典字符串边界前提已记录；最终 JAR `c3e0ef9a…` 在新隔离 schema 冷装 95/36 changeset、30 表/494 列，并以同 JAR 重启 0 新 changeset。基础账套 API/SQL、桌面列表/编辑通过；初始化失败前后全 30 表行数及完整行数据摘要相同。完整初始化继续 BLOCKED，不能称为 FMS 消费闭环通过。详见 `docs/verification/2026-11-25-fms-p2-consumer/verification.md`。
- [ ] AI 的 P2 消费闭环已通过，但来源/精确约束/索引/初始化审查仍待完成；BPM、OA、HRM 类型门禁与 IM 仅登记现有证据，不在本批重复扩测。迁移矩阵 `generated-pending-verification` 不因消费验收而转为已交付。

## 2026-11-26 P2 阶段收尾状态

- 用户已明确无法提供 `fms.sql.zip`。因此不再要求提供该文件，也不再将获取该 ZIP、登录知识星球或重复访问同一下载入口列为下一步任务；FMS 准确状态为“基础消费验证部分通过；完整账套初始化因缺少权威、版本匹配且允许使用的科目数据而阻塞”，该阻塞已冻结。只有出现新的权威完整科目数据或用户明确批准调整 FMS 验收范围时才重新评估。
- 不依赖 FMS 科目数据的 P2 必要消费工作（AI、IoT、MES 以及既有的 BPM、OA、HRM 严格类型门禁、IM）已全部收尾；复杂 BPM 建模/表单/打印、真实消息通道与推送、外部模型、IoT 硬件/时序库及复杂制造流程仍留 P3。
- 整体目标因 FMS 完整账套初始化阻塞而仍未全部完成；本地 Core UI 归档均未发布 registry；生产迁移来源、约束、索引及初始化审查继续独立保留，矩阵维持 `generated-pending-verification`。

本批目标与完成条件统一维护在 [剩余 P2 消费验收目标](2026-11-25-remaining-p2-goal.md)；当前整体目标未完成，剩余阻塞是已冻结的 FMS 完整权威科目树与账套初始化。
