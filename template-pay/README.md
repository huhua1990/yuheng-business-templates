# Pay 业务模板

本目录提供支付业务源码和独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 14 个支付和钱包业务表 changeset，覆盖应用、渠道、订单、退款、通知、转账、钱包及支付示例业务表。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前迁移依据模板源码生成，并以公开历史 Pay DDL 和测试结构做结构交叉核对。脚本保留支付配置字段的表结构，但不写入 app secret、私钥、API key、商户号或示例凭据，也不复制历史样例订单和钱包数据。复制后应将 `changelog.yaml` include 到消费项目的 Liquibase 主入口，并先核对已有同名表及 `DATABASECHANGELOG`。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 14 个 changeset，重复执行无变化；业务表为空；首张表已存在时预检查 HALT。该验证覆盖数据库迁移，不替代消费端的编译、启动和支付业务端到端验收。
