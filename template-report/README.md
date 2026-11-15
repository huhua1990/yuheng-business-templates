# 报表业务模板

## 数据库迁移

GoView 项目表迁移位于 `db/changelog/`，入口为 `changelog.yaml`。迁移来源为 `ruoyi-vue-pro` 历史提交中的 MySQL 生产快照 `sql/mysql/optional/go-view.sql`（blob `210cff3f94faa867a7f68294549d82bda75979fb`，MySQL 8.0.26，2023-02-07）。脚本只创建 `report_go_view_project`，不复制上游示例项目数据。

消费端复制所选报表源码时一并复制 `db/changelog/`，并在消费端 Liquibase 主 changelog 中 include 此模块的 `changelog.yaml`。复制后迁移由消费端独立维护。发现已有同名表时 changeset 会停止；已有报表库应先核对表结构和 Liquibase 历史，再制定兼容迁移。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行成功，重复执行无变化，创建表含 12 列。该验证只覆盖数据库迁移，不代表报表业务在消费端已完成端到端验收。
