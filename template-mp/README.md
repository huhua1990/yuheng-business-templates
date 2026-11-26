# MP 公众号业务模板

本目录提供微信公众号管理、素材、菜单、消息、自动回复、模板消息、标签和粉丝业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 8 个业务表 changeset：

- `mp_account`
- `mp_auto_reply`
- `mp_material`
- `mp_menu`
- `mp_message`
- `mp_message_template`
- `mp_tag`
- `mp_user`

脚本目标为 MySQL 8.0+。结构以当前模板 DO、Mapper 和 service 为准，并使用公开历史 MP MySQL 快照 `3166cd7063:sql/mysql/optional/mp.sql` 做交叉核对。当前源码差异已体现在迁移中：`mp_user.union_id`、`mp_message_template`，以及 `MpMenuDO.parentId` 对应的 bigint；历史 `mp_account.url` 已移除。脚本不写入公众号 app secret、token、AES key 或任何历史样例数据。

该迁移只创建 MP 业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。复制后应将 `changelog.yaml` include 到消费项目的 Liquibase 主入口，并先核对已有同名表及 `DATABASECHANGELOG`。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 完成 8 个 changeset 的首次执行、重复执行（0 变更）、8 张业务表空表核对及首张表已存在时 HALT 验证，迁移矩阵标记为 `delivered`。该数据库迁移验证不替代消费端编译、启动及真实公众号回调等业务端到端验收。
