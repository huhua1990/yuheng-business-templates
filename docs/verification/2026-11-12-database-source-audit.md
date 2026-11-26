# 业务模板数据库来源审计

审计日期：2026-11-12。模板工作区基于 `a754b17` 并含未提交变更；上游 `ruoyi-vue-pro` 工作区为 `128a0e3bd3`。本记录仅为来源盘点，不代表 SQL 或业务通过验收。

当前 16 个模板中，会员和 report/GoView 已有独立结构迁移，BPM 和 ERP 为待复核草稿。上述四个脚本均执行过隔离 MySQL 8.0.33 首次/重复测试，但这不代表消费端业务通过验收。上游测试脚本使用 H2 风格语法，可能省略索引、约束、字段或表，不能直接作为 MySQL 生产迁移。逐模块状态和来源以 [迁移矩阵](../migration-matrix.json) 为准。

| 模板 | 当前已发现的上游参考 | 当前状态 |
| --- | --- | --- |
| ai | 当前模板 `template-ai` DO、BaseDO 和 Mapper；AI1 测试结构仅作反例 | 已生成 14 表源代码推导草稿；隔离 MySQL 首次/重复/空数据/冲突保护通过，字段和完整索引仍待复核 |
| bpm | 当前模板源码；公开 `ruoyi-spring-boot-all@0f3548c74766cb1eb83efdfdfb890935a0da6f55:ruoyi-bpm.sql`；上游测试 SQL | 待复核草稿。部分 DDL 从第三方 SQL 提取，授权未确认；`bpm_oa_leave.day` 当前为 bigint，与 Long 实体一致。隔离库首次执行 8 changesets、重复执行及首表冲突 HALT 已验证；Flowable 归 core |
| crm | 历史 `sql/mysql/crm.sql`（有效历史版本有 9 张表）和 `sql/mysql/optinal/crm.sql` | 最多覆盖当前 21 张表中的 9 张；不完整 |
| erp | 当前模板源码；公开 `ruoyi-spring-boot-all@0f3548c74766cb1eb83efdfdfb890935a0da6f55:ruoyi-erp.sql` | 待复核草稿。部分 DDL 从第三方 SQL 机械提取，授权未确认；新增唯一约束需检查租户及逻辑删除行为。隔离库首次执行 33 changesets、重复执行已验证；ERP 冲突及业务调用尚未验证 |
| fms | 上游模块测试建表 30 张；历史 `sql/mysql/upgrade/20260926-fms-report-template.sql` | 测试结构和升级脚本不构成完整基线 |
| hrm | 上游模块测试建表 50 张 | 测试结构，生产索引及数据待核实 |
| im | 历史 `sql/mysql/im/im20240316.sql` 有 5 张表；测试建表覆盖当前模板 17 张表 | 历史生产 SQL 和测试均不完整；平台表 `system_users` 不得复制为业务表 |
| iot | 当前模板 DO/Mapper、上游测试 SQL、TDengine/IoTDB DAO | 已生成 15 表关系型草稿并验证；时序消息/属性排除，字段和完整索引仍待复核 |
| member | 历史生产快照 `5e8988b73b:sql/mysql/ruoyi-vue-pro.sql` 含 11 张 `member_*` 表；`email` 来源为 `e44011754c583ad7d6b397a53382e6b511f26a7c` 的当前源码/测试结构更新 | 已交付 `template-member/db/changelog/`。隔离 MySQL 8.0.33 首次执行 11 changesets 成功，第二次无变化；11 张表字段和原始二级索引已核对。历史样例数据未复制。实际消费端和已有业务数据库兼容性尚未验收 |
| mes | 当前模板 133 个 DO；上游模块测试建表 33 张 | 已生成 133 表源码推导草稿并验证；字段长度、索引和子域依赖仍待复核 |
| mp | 历史 `sql/mysql/optional/mp.sql` | 覆盖当前 8 张表中的 7 张，缺 `mp_message_template`；暂不交付 |
| oa | 上游模块测试建表 48 张 | 生产索引、约束及数据待核实 |
| pay | 历史全量 MySQL 快照最多命中当前 14 张表中的 8 张；测试 SQL 为 H2 风格 | 不完整；支付与钱包历史脚本未构成当前全量生产基线 |
| pms | 上游模块测试建表 33 张 | 生产索引、约束及数据待核实 |
| report | 历史 GoView MySQL 快照 `210cff3f94faa867a7f68294549d82bda75979fb:sql/mysql/optional/go-view.sql` | 已从 2023-02-07 MySQL 8.0.26 快照提取 `report_go_view_project` DDL；样例记录未迁移；Liquibase 4.29.2 + MySQL 8.0.33 首次执行 1 changeset 成功，重复执行无变化，表含 12 列；已有同名表时 HALT 且不写 Liquibase 历史 |
| wms | 上游模块测试建表 16 张 | 测试结构使用 H2 风格，生产索引和约束待核实 |

历史文件可能已从当前分支删除；应通过具体提交核对内容与模板版本，不应直接执行。表数量仅描述参考文件中的建表语句，不等于完整业务表清单。BPM、ERP 本轮验证使用独立临时 schema，未写入本机 `yuheng_demo` 库。下一步按 [迁移计划](../plans/2026-11-12-business-database-migration.md) 逐模块核对并补齐验证证据。

## 2026-11-13 继续验证记录

CRM、Pay 和 MP 已完成独立 Liquibase 迁移验证，临时 schema 均在验证结束后清理，未写入 `yuheng_demo`。

| 模板 | changeset / 表 | 首次执行 | 重复执行 | 冲突保护 | 空业务数据 | 当前状态 |
| --- | ---: | --- | --- | --- | --- | --- |
| crm | 21 / 21 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | generated-pending-verification：后续审计发现字段类型差异，见迁移矩阵 |
| pay | 14 / 14 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | delivered |
| mp | 8 / 8 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | delivered |

这三个模块的迁移以当前模板 DO、Mapper 和 service 源码作为字段契约，历史公开 SQL 只用于交叉核对。MP 额外校正了 `mp_user.union_id`、`mp_message_template` 和 `mp_menu.parent_id` 的当前源码差异。BPM、ERP 仍保留为待复核草稿；其余模块继续按源码、表归属和可追溯结构来源推进。

| 模板 | changeset / 表 | 首次执行 | 重复执行 | 冲突保护 | 空业务数据 | 当前状态 |
| --- | ---: | --- | --- | --- | --- | --- |
| fms | 30 / 30 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | generated-pending-verification |

FMS 当前迁移将上游 H2 测试结构转换为 MySQL，并依据当前模板的 30 个 `@TableName` 做了表级核对。它已经过真实 MySQL 语法和 Liquibase 执行验证，但 Mapper 索引覆盖、财务初始化范围及消费端业务调用仍未完成，因此暂不标记为正式交付。

| 模板 | changeset / 表 | 首次执行 | 重复执行 | 冲突保护 | 空业务数据 | 当前状态 |
| --- | ---: | --- | --- | --- | --- | --- |
| hrm | 50 / 50 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | generated-pending-verification |

HRM 初次转换在 `hrm_attendance_group` 处触发 MySQL InnoDB 行宽超限；根因是多个 List/JSON 字段仍使用大 `varchar`。依据当前 DO 的集合字段语义改为 `TEXT` 后，50 个 changeset 全部通过。该修正已纳入模板脚本和静态测试，后续仍需审查业务索引和初始化范围。

| 模板 | changeset / 表 | 首次执行 | 重复执行 | 冲突保护 | 空业务数据 | 当前状态 |
| --- | ---: | --- | --- | --- | --- | --- |
| wms | 16 / 16 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | generated-pending-verification |

WMS 当前迁移与模板的 16 个 `@TableName` 完整对应，库存 SKU 与仓库组合唯一约束已保留。它已经过真实 MySQL 语法和 Liquibase 执行验证，但 Mapper 索引覆盖、库存初始化范围及消费端业务调用仍未完成。

| 模板 | changeset / 表 | 首次执行 | 重复执行 | 冲突保护 | 空业务数据 | 当前状态 |
| --- | ---: | --- | --- | --- | --- | --- |
| pms | 33 / 33 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | generated-pending-verification |

PMS 当前迁移与模板的 33 个 `@TableName` 完整对应，并保留测试结构中的知识库和项目查询索引。集合字段已按 MySQL 行宽要求转换为 `TEXT`；跨租户唯一约束和初始化范围仍需继续复核。

| 模板 | changeset / 表 | 首次执行 | 重复执行 | 冲突保护 | 空业务数据 | 当前状态 |
| --- | ---: | --- | --- | --- | --- | --- |
| im | 17 / 17 | 通过 | 0 变更 | 首表已存在时 HALT | 通过 | generated-pending-verification |

IM 测试结构中的 `system_users` 已确认属于 core 平台表并被排除；当前迁移只创建模板 17 个业务 `@TableName` 对应表。H2 `CLOB` 已转换为 MySQL `TEXT`，真实 MySQL 验证通过。

HRM 源码测试 `testCreateSalaryOption_deletedCode` 明确要求逻辑删除的自定义薪资项编码可以重建；原 `(tenant_id, code)` 唯一键会阻止该行为。新增 `002-hrm-salary-option-active-unique.sql`，在保留 `001` 历史 changeset 的前提下改为有效行唯一。隔离 MySQL 首次执行 51 个 changeset、重复执行 0 变更；多条同租户同编码的删除历史与一条有效记录可共存，重复有效编码被拒绝。

IM 源码按 `(user_id, url)` 查重，删除为逻辑删除；原 `(user_id, url, deleted)` 唯一键会限制删除记录的重复重建。新增 `002-im-face-user-item-active-unique.sql`，仅约束有效表情 URL。隔离 MySQL 18 个 changeset 首次执行成功且重跑 0 变更；多个删除历史与一条有效行可共存，重复有效行被拒绝。

截至此记录仍未完成各模块 Mapper 索引覆盖、初始化数据边界及消费端业务调用检查。上述变更验证的是数据库结构和特定唯一性行为，不能据此将 HRM 或 IM 状态升级为 `delivered`。

## 2026-11-13 唯一约束源码复核

PMS `pms_work_item_user_sort` 的唯一键包含 `deleted`，源码 Mapper 明确说明个人排序无需保留删除历史，并通过物理 `DELETE` 后重建；对应测试覆盖重复排序更新。因此该键用于并发/重复关系约束，当前无需改成有效行生成列。`pms_knowledge_document_share.token` 在关闭分享后仍保留，重新开启会生成新 token；源码通过 token 查询分享，测试也验证重开后 token 改变，因此全局 token 唯一约束符合当前行为。

WMS 仓库、物料、品牌、商户编码和名称的唯一性由服务层校验并通过 Mapper 查询；删除使用 MyBatis 逻辑删除过滤，故已删除记录允许复用编码/名称。当前 H2 结构及 MySQL 草稿没有对应唯一键，未发现迁移额外强加约束。库存例外：源码按当前租户下 SKU、仓库维度查询并在并发冲突时回查，已将唯一键增加 `tenant_id`，隔离 MySQL 验证不同租户可有相同库存维度。

ERP 当前草稿没有新增业务唯一键。服务和 Mapper 对单据编号、产品单位名称、分类名称等执行应用层 `selectOne` 查重，业务表使用逻辑删除；数据库缺少唯一键意味着并发写入保障仍需结合原始可信 MySQL DDL及业务需求核实，不能从应用校验推断数据库约束。ERP 仍保持待复核，第三方结构来源授权及全量字段契约尚未解决。

IM 其余唯一键以租户为作用域，并承担并发幂等语义。源码显示群成员离群只把 `status` 设为停用，重新加入会复用原行并重置状态；好友删除/重加同样复用停用行；好友申请会按发起人和接收人重置旧申请。因此这些行不是逻辑删除后可新建的独立历史记录，现有 `(业务键, tenant_id)` 唯一约束应保留。消息 sender/client message id 用于客户端重试幂等，群申请等也按服务复用记录；未发现需要对这些约束追加 `deleted` 条件的源码证据。

IoT 当前模板有 15 张 MySQL `@TableName` 实体表。上游测试 DDL 只有 9 张当前实体表，并含 `iot_device_data`、`iot_ota_record` 两张与当前模型不符的旧表；遗漏分组、Modbus 配置/点位、产品分类、数据流转目的、OTA 任务记录等当前表。公开 SQL 检索未发现这些缺失表的可用 MySQL DDL。设备消息与属性通过 TDengine/IoTDB DAO 按运行时模型存储，不属于这 15 张 MySQL 元数据表。后续应逐 DO 对字段继承、Java 类型、type handler、索引和服务查重行为生成草稿，再隔离库验证；在完成之前继续标记 `blocked-source-incomplete`。

## 2026-11-13 补充核对

OA 当前上游测试结构包含全部 48 张实体表，先前“仅 26 张”的结论已过时。已生成待复核迁移：48 个建表及 2 个索引 changeset 在隔离 MySQL 首次执行成功、重复执行 0 变更，48 张业务表为空，两项独立声明的查询索引已核对；首表冲突时停止并保留原有记录。字段约束、初始化和消费工程业务调用仍需复核。

WMS 库存服务以 SKU 和仓库作为库存维度，并依靠唯一冲突处理并发建行。原草稿唯一索引缺少租户字段，现通过独立增量 changeset 调整为 `(tenant_id, sku_id, warehouse_id)`。隔离 MySQL 中 17 个 changeset 首次执行成功、再次执行 0 变更；不同租户相同维度可共存，同一租户重复维度被拒绝。未修改已有 changeset，业务调用仍待验证。

IoT 表归属复核：当前模板的 15 个 `@TableName` 均为 MySQL 元数据表；上游 IoT 测试结构只覆盖 9 个同名当前实体，另外含已过期的 `iot_device_data` 和 `iot_ota_record`，漏掉 6 张当前表。设备消息及属性没有 MySQL `@TableName`，由 TDengine 或 IoTDB DAO 在对应时序数据库中动态建表，不能混入 MySQL Liquibase。尚未生成 IoT changelog。

AI 来源复核：当前 AI 模板是上游 `yudao-module-ai` 的 14 张 `ai_*` 实体表；可见 `ai1-springai` 测试 SQL 的 11 张 `ai1_*` 表属于另一实现，不能作为当前模板结构。需依据当前实体继续推导字段和索引。

MES 当前模板有 133 张实体表，而 H2 测试结构只有 33 张，不能据此声称迁移完整；剩余 100 张表仍需逐实体推导，并在隔离 MySQL 验证。

FMS 服务会逻辑删除币种、辅助类别和辅助项目等配置，再通过业务键查重与重建。原结构唯一索引包含 `deleted`，会把逻辑删除历史也纳入唯一键。新增的 `002-fms-active-unique-keys.sql` 用生成列将未删除行标记为 1、已删除行设为 NULL。隔离 MySQL 中 6 个 changeset 首次执行通过、再次执行 0 变更；同一辅助类别的两条已删除同码历史可共存，创建有效记录成功，第二条有效记录被拒绝。未改写 001 changeset。

## 2026-11-13 查询索引增量审计

AI 新增 `002-ai-query-indexes.sql`，覆盖模型按 `type/status/platform/sort` 查询以及聊天角色按 `status/category` 分组；IoT 新增 `002-iot-query-indexes.sql`，覆盖告警、设备、OTA 和物模型的源码明确组合查询；MES 新增 `002-mes-query-indexes.sql`，先覆盖日历、设备维护、主数据、生产关联、质量明细、库存和仓储层级的 53 个直接关联/查找索引。

三套增量 changelog 均在本机 Docker MySQL 8.0.33 隔离 schema 中首次执行、重复执行和索引存在性检查通过，验证后清理临时 schema。AI、IoT、MES 的矩阵状态仍为 `generated-pending-verification`，因为字段精确约束、剩余索引、初始化范围和消费端业务调用尚未全部核验。

## 2026-11-13 AI 迁移草稿

AI 当前模板有 14 张 `ai_*` `@TableName` 实体表，均继承 `BaseDO`，不带 `tenant_id`；AI1 Spring AI 的 `ai1_*` 测试结构属于另一实现，不能作为当前 AI 模块生产结构。当前工作区没有完整可追溯的 AI MySQL 生产 DDL，因此新增的 `template-ai/db/changelog/001-ai-schema.sql` 仅依据当前 DO、BaseDO 和 Mapper 查询路径生成，未复制 API key、模型或其他示例记录。

AI 草稿使用 14 个 changeset，长文本及 JSON/list 序列化字段使用 `TEXT` 或 `LONGTEXT`，普通索引依据当前 Mapper 的用户、状态、会话、知识库、任务和排序查询加入。隔离 MySQL 8.0.33 首次执行成功、重复执行 0 变更；14 张表均已创建且为空；预先存在 `ai_api_key` 时首个 changeset 的 precondition HALT。字段长度、默认值、完整索引契约和消费端业务调用仍未完成，状态保持 `generated-pending-verification`。

2026-11-25 补充：隔离消费者消费闭环已记录于 `docs/verification/2026-11-25-ai-p2-consumer/verification.md`，包括最终 JAR 的冷装/重启、14 张表租户列、AI API/SQL、租户隔离和桌面 API key CRUD，以及历史数据下租户迁移预检 HALT。该证据不补足可信完整生产 DDL、精确长度/默认值、全部索引和初始化边界审查；矩阵状态仍为 `generated-pending-verification`。

## 2026-11-13 IoT 迁移草稿

IoT 当前模板有 15 张关系型 `@TableName` 实体表；`IotDeviceMessageDO` 和 `IotDevicePropertyDO` 没有 `@TableName`，由 TDengine/IoTDB DAO 管理，已排除出 MySQL changelog。上游测试 SQL 只覆盖 9 张当前实体，并含过期的 `iot_device_data`、`iot_ota_record`，不能作为完整基线；公开 SQL 中未找到缺失当前表的完整 MySQL DDL。

新增 `template-iot/db/changelog/001-iot-schema.sql`，依据当前 DO、`BaseDO`/`TenantBaseDO`、Mapper 查询路径和时序存储边界推导 15 个 changeset。隔离 MySQL 8.0.33 首次执行成功、重复执行 0 变更；15 张关系型表为空，TenantBaseDO 表含 `tenant_id`，没有创建设备消息/属性时序表。字段长度、默认值、完整索引、接入链路及消费端业务调用仍需核对，状态保持 `generated-pending-verification`。

## 2026-11-13 MES 迁移草稿

MES 当前模板包含 133 张 `@TableName` 实体表，而上游测试结构只有 33 张，不能作为完整生产基线。新增 `template-mes/db/changelog/001-mes-schema.sql`，依据 133 个当前 DO 的字段和 `BaseDO` 继承字段生成 133 个 changeset；复杂 Java 集合/对象字段采用 `TEXT`，未加入未经证据支持的业务唯一键、复合索引或初始化记录。

隔离 MySQL 8.0.33 首次执行 133 个 changeset 成功、重复执行 0 变更；133 张表创建成功，抽查 MES 业务表为空。字段长度、默认值、业务索引、跨子域依赖、初始化范围和消费端业务调用仍未完成，状态保持 `generated-pending-verification`。

## 2026-11-14 ERP 仓库名称边界补验

关联 `workId: YH-20261111-full-source-migration` 的 T4-WH 子项。此前真实请求暴露 `erp_warehouse.name` 超出当前 `varchar(20)` 时返回业务码 500；根因是模板与 Demo 保存 VO 只有非空校验，前端也没有长度限制。此次在两份 VO 增加 `@Size(max = 20)`，两份仓库表单增加 `maxlength` 与 max 规则，没有修改 SQL、已执行 changeset、Service 或 Core 异常处理。

真实 Hibernate Validator 测试先红后绿；新 JAR 在独立 MySQL schema、端口 48089 和专用 Redis DB 15 上完成 23 次请求。ASCII 和中文 BMP 的 20 字符名称可新增/修改；21 字符、空串、null 和缺失名称在 POST/PUT 均返回业务码 400，逐次 SQL 核对仓库记录及名称未改变。浏览器验证输入 21 个字母只保留 20 个、空名称必填提示、取消和路由刷新。首次 HTTP 探针遗漏 Core 参数错误消息前缀而断言失败，保留失败证据；修正探针后在另一全新 schema 重跑通过，没有改动生产异常处理。

模板全量测试 60 项通过；Demo 后端 8 项、前端 8 项通过，类型检查、导入边界、前端构建和 Maven package 成功。实际执行与脱敏请求记录见消费端 `docs/verification/2026-11-11-full-source-migration/verification.md`、`warehouse-name-boundaries.json` 和 `warehouse-name-first-attempt.json`。回归结束后已停止专用实例，精确删除两个临时 schema 及授权，清理开始前为空的专用缓存；共享库与历史密码未修改。

本次只关闭仓库名称的已知 500 缺口，不提供原始生产 DDL 来源或许可证明，也未覆盖补充 Unicode 字符计数及其它字段边界。ERP 状态继续为 `generated-pending-verification`。

## 2026-11-14 ERP 退货与精度补验

`YH-20261111-full-source-migration` 的 T4-RET 使用独立 MySQL schema 和真实 Demo JAR，执行 51 次请求，核对采购/销售双明细退货的金额、库存、订单数量、状态与超量事务回滚。六位小数单价和三位小数数量的测试符合 Core `MoneyUtils` 两位 HALF_UP 逐行计算口径；明细金额和主单汇总同时核对真实 MySQL 值。两次探针字段/表名假设失败及修正后全新库的通过证据均保存在相邻 Demo 的 workId 验证目录。

这些消费端验证不证明第三方 DDL 可再分发或覆盖所有字段、约束、退款、并发和其他消费工程，也不改变已有迁移脚本；ERP 继续为 `generated-pending-verification`。所有测试库和专用用户已清理，共享库和历史密码未修改。

## 2026-11-14 ERP 退款财务补验

`YH-20261111-full-source-migration` 的 T4-REFUND 在隔离 MySQL 和真实 Demo JAR 上执行 77 次请求，覆盖采购和销售退货对应负数财务明细、退款金额占用、超额回滚、审核限制及删除释放。测试金额分别为 1.05、0.46，详细请求与限定范围见相邻 Demo 验证目录的 `erp-refund-boundaries.json` 和 `verification.md`。财务明细的 SQL decimal 汇总经 double 转换，不能由本次小额验证推断大金额或高精度安全；DDL 来源许可、财务编辑及并发等仍待核验，ERP 继续为 `generated-pending-verification`。

## 2026-11-14 ERP 财务汇总精度修复

T4-MONEY 修复上段财务明细 SUM 经 double 导致精度损失的问题：模板与 Demo 的付款/收款 Mapper 直接使用 BigDecimal，空结果仍为 0。Mapper 方法测试先红后绿；隔离 MySQL/JAR 的 26 请求验证 9007199254740991.12 付款及收款和超额 0.01 回滚，另一个空库重跑 77 次退货退款通过。测试未更改 DDL、共享库或历史密码；前端大数、六位金额真实数据库端到端、财务编辑和并发等未覆盖。原 DDL 来源和许可仍待核验，状态保持 `generated-pending-verification`。

## 2026-11-14 ERP 财务编辑补验

T4-FIN-EDIT 在隔离环境复现付款明细保留 ID 切换源单后旧单金额未释放；模板和 Demo 付款/收款 Service 修复为重算旧、新关联业务单。新库 66 请求覆盖采购/销售同类型及跨入库/出库和退货类型切换、金额编辑、明细替换和超额事务回滚；另一新库 77 请求验证退货退款回归。独立 schema/用户/缓存已清理，未改 SQL 或共享库。跨单据明细归属、恶意租户输入和并发未覆盖，第三方 DDL 来源许可仍待核验，ERP 状态不变。

## 2026-11-14 ERP 财务明细归属补验

T4-FIN-OWNER 修复付款和收款新增自带明细 ID，以及编辑借用外单、不存在或重复明细 ID 的边界，返回明确业务错误；真实请求红灯为外单付款明细 ID 返回 500。隔离库 40 次请求覆盖上述负例和合法编辑，其中异租户明细通过 SQL 构造而非异租户用户创建；另一库 66 请求复验财务编辑。临时环境已清理，未改 DDL 或共享数据；完整跨租户用户权限、并发和第三方 DDL 来源许可仍待核验，ERP 状态不变。

## 2026-11-14 ERP 采购订单明细归属补验

T4-PO-OWNER 修复采购订单新增自带明细 ID 和编辑外单、不存在、重复明细 ID 的边界；旧实现外单 ID 返回 500。隔离库 16 次请求覆盖上述负例、SQL 构造的孤立异租户明细和合法编辑，另一库 66 次请求通过财务编辑及采购销售链路回归。未改 DDL；其余九类类似单据、完整跨租户权限及第三方 DDL 来源许可仍待审计，ERP 状态不变。

## 2026-11-14 ERP 销售订单明细归属初验

T4-SO-OWNER 在模板和 Demo 增加销售订单明细归属与重复校验。Service 使用模拟 Mapper 的测试已覆盖非法 ID 与合法混合编辑；真实 HTTP、数据库回滚和跨租户权限尚未验证。未改 DDL，另有八类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 采购入库明细归属初验

T4-PI-OWNER 在模板和 Demo 增加采购入库新增 ID 拒绝及编辑时本单归属/唯一性检查。Service 模拟 Mapper 测试覆盖外单、不存在、重复、新增自带 ID 与合法混合更新；真实 HTTP、事务回滚和跨租户用户权限仍待验证。未改 DDL，另有七类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 采购退货明细归属初验

T4-PR-OWNER 在模板和 Demo 增加采购退货新增 ID 拒绝及编辑时本单归属/唯一性检查。Service 模拟 Mapper 测试覆盖非法 ID 和合法混合更新；真实 HTTP、事务回滚及跨租户用户权限仍待验证。未改 DDL，另有六类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 销售出库明细归属初验

T4-SO-OUT-OWNER 在模板和 Demo 增加销售出库新增 ID 拒绝及编辑时本单归属/唯一性检查。Service 模拟 Mapper 测试覆盖非法 ID 和合法混合更新；真实 HTTP、事务回滚及跨租户用户权限仍待验证。未改 DDL，另有五类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 销售退货明细归属初验

T4-SR-OWNER 在模板和 Demo 增加销售退货新增 ID 拒绝及编辑时本单归属/唯一性检查。Service 模拟 Mapper 测试覆盖非法 ID 和合法混合更新；真实 HTTP、事务回滚及跨租户用户权限仍待验证。未改 DDL，另有四类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 其它出库明细归属初验

T4-STOCK-OUT-OWNER 在模板和 Demo 增加其它出库新增 ID 拒绝及编辑时本单归属/唯一性检查，业务码 `1030402099`。Service 模拟 Mapper 测试通过；真实 HTTP、事务回滚及跨租户用户权限仍待验证。未改 DDL，另有三类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 其它入库明细归属初验

T4-STOCK-IN-OWNER 在模板和 Demo 增加其它入库新增 ID 拒绝及编辑时本单归属/唯一性检查，业务码 `1030401099`。Service 模拟 Mapper 测试通过；真实 HTTP、事务回滚及跨租户用户权限仍待验证。未改 DDL，另有两类类似单据及第三方 DDL 来源许可待审计，ERP 状态不变。

## 2026-11-14 ERP 盘点/调拨明细归属初验

T4-STOCK-CHECK-OWNER、T4-STOCK-MOVE-OWNER 在模板和 Demo 增加盘点及调拨新增 ID 拒绝和编辑本单归属/唯一性检查，错误码使用新编号 `1030410000`、`1030410001`，避开库存子域历史重复编号。Service 模拟 Mapper 测试通过；真实 HTTP、事务回滚及跨租户用户权限仍待验证。未改 DDL，ERP 状态不变。
