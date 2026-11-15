# BPM 业务模板

该目录提供 BPM 业务源码和待复核的 MySQL Liquibase 迁移草稿。暂勿用于生产；完成复核后，复制到消费项目并由消费项目注册、独立维护。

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
