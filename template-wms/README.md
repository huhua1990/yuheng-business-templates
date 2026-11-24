# WMS 仓储业务模板

本目录提供仓库、商品、库存、入库、出库、移库和盘库业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不提供后续自动同步。

WMS 打印使用本模板内的条码组件，不依赖 MES 模板。消费端需按 `docs/template-wms-mapping.example.json` 声明并安装 `qrcode`、`@types/qrcode`、`jsbarcode` 与 `@types/jsbarcode`。这些是 WMS 页面直接导入的依赖，不能依赖 Core 或其它业务模块的传递依赖。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 16 个 WMS 业务表 changeset。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前脚本依据模板 `@TableName` 和上游 WMS 测试建表结构转换生成。库存唯一约束按租户、SKU 和仓库组合限定，以支持服务中的并发补建库存逻辑。没有复制商品、库存、订单或商户初始化数据。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 17 个 changeset，重复执行无变化；不同租户的相同库存维度可以共存，同一租户重复维度被拒绝；首张表已存在时预检查 HALT。当前仍需继续审查 Mapper 查询索引、库存初始化边界以及消费端业务调用，因此矩阵暂标为待复核草稿。
