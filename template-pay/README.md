# Pay 业务模板

本目录提供支付业务源码和独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不会自动同步。使用者可以明确发起模板更新，先预览差异并选择性合并，保留消费端定制；具体流程见 Core 的 `yuheng-business-template-migration` Skill。

## 消费端编译要求

Pay 模板遵循 `yuheng-core` 的编程规则。消费项目必须从 Core 工程同步根目录的 `lombok.config`，至少保留：

```properties
lombok.accessors.chain=true
```

该规则决定 Core 和模板中 Lombok `@Data` 类型的 setter 返回当前对象，模板中的链式 setter 依赖这一统一规则。模板源码不单独声明 Maven 工程，消费项目负责把源码复制到自己的业务模块并继承 Core 的编译配置。

Pay 模板还需要消费项目显式提供支付渠道 SDK，版本应与 Core 的依赖管理保持一致：

```text
com.alipay.sdk:alipay-sdk-java:4.40.1014.ALL
com.github.binarywang:weixin-java-pay:4.8.6-20260919.232150
```

这些依赖属于模板的消费端接入要求，不代表模板成为 Core 的运行时依赖。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 14 个支付和钱包业务表 changeset，覆盖应用、渠道、订单、退款、通知、转账、钱包及支付示例业务表。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前迁移依据模板源码生成，并以公开历史 Pay DDL 和测试结构做结构交叉核对。脚本保留支付配置字段的表结构，但不写入 app secret、私钥、API key、商户号或示例凭据，也不复制历史样例订单和钱包数据。复制后应将 `changelog.yaml` include 到消费项目的 Liquibase 主入口，并先核对已有同名表及 `DATABASECHANGELOG`。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 14 个 changeset，重复执行无变化；业务表为空；首张表已存在时预检查 HALT。该验证覆盖数据库迁移，不替代消费端的编译、启动和支付业务端到端验收。
