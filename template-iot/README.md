# IoT 物联网业务模板

本目录提供产品、设备、物模型、告警、OTA、Modbus、场景规则和数据流转业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

TDengine 和 IoTDB 的时序查询依赖 `resources/mapper/` 下的 XML。复制时将其放入消费工程 classpath 的 Mapper 资源位置，按消费端业务包名调整 XML，并验证相应时序数据源及映射加载。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含当前模板 15 张关系型 `@TableName` 业务表 changeset。继承 `TenantBaseDO` 的设备、产品、Modbus 和场景规则表包含 `tenant_id`；所有关系型实体包含 `BaseDO` 的审计和逻辑删除字段。

`IotDeviceMessageDO`、`IotDevicePropertyDO` 没有 `@TableName`，由 TDengine 或 IoTDB DAO 管理，不能放入 MySQL Liquibase。脚本不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表，也不写入设备、产品、密钥或其他业务记录。

当前没有完整可追溯的 IoT MySQL 生产 DDL；迁移依据当前模板 DO、父类字段、Mapper 查询路径以及 IoT 时序存储边界推导。源码明确的设备、告警、OTA 和物模型组合查询索引通过独立的 `002-iot-query-indexes.sql` 增量 changeset 管理，`001-iot-schema.sql` 保持不变。字段存在性、继承字段、基础 Java 类型映射和本轮源码可证明的组合索引已通过契约测试；字段长度、默认值、剩余索引覆盖、设备接入和消费端业务调用仍需与对应版本的完整上游基线核对，因此矩阵暂标为待复核草稿。

已使用 Liquibase 4.27.0、MySQL Connector/J 和隔离 MySQL 8.0.33 验证：首次执行 22 个 changeset，重复执行 0 变更；15 张表、221 列创建成功，新增组合索引已存在且业务表为空；首张表已存在时在 precondition 阶段 HALT 并保留原有记录。验证未写入 yuheng_demo 或其他共享数据库。

2026-11-25 在 Skill 初始化的隔离消费者中已完成关系型 P2 限定范围消费验收：450 个映射文件哈希一致，严格类型、Vite 3,815 模块构建及 40 项后端测试通过；冷装/重启 81 changeset（IoT 22）；产品分类共享维度下的权限 API/SQL 与桌面 CRUD 通过。本地 Core UI 归档未发布 registry，IoT 硬件、外部 broker、TDengine/IoTDB 时序库与复杂规则仍留 P3，矩阵保持 `generated-pending-verification`。详见 [IoT P2 验收记录](../docs/verification/2026-11-25-iot-p2-consumer/verification.md)。
