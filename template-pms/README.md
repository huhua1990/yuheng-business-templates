# PMS 项目管理与知识库业务模板

本目录提供项目管理、工作项和知识库业务源码，以及独立 Liquibase 数据库迁移。复制模板后，消费项目自行维护代码和迁移；模板不会作为运行时依赖被引入，也不会自动同步。使用者可以明确发起模板更新，先预览差异并选择性合并，保留消费端定制；具体流程见 Core 的 `yuheng-business-template-migration` Skill。

前端接入时，消费工程需直接声明 `sortablejs` 运行时依赖和 `@types/sortablejs` 开发依赖；项目模板表单还使用 `lodash-es` 及其类型声明 `@types/lodash-es`。不要依赖其他包的传递依赖，安装后执行消费工程的类型检查和构建。

项目看板和工作项状态使用 `vuedraggable`，项目时间线、工时和日期工具使用 `dayjs`；这两个包也需在消费工程中直接声明为运行时依赖。

PMS 页面还调用消费工程提供的共享应用契约：`@/utils/auth`（当前用户和令牌）、`@/utils/page`（分页聚合）、`@/utils/file`（文件名和大小）、`@/utils/dict`（字典读取）、`@/utils/formatTime`（日期格式化和日期快捷选项）以及 `@/components/Echart/src/Echart.vue`。这些路径属于消费工程的共享 UI 资产，不由 PMS 模板复制，也不应通过空实现或 `any` 绕过类型检查。用户状态使用 Core 的 `yuheng-ui/compat/store/modules/user`，用户和部门选择器使用 Core 的公开 compat 入口。消费工程应先按自己的 Core UI 版本提供这些契约，再运行 PMS 类型检查。

## 公开分享页面接入

知识文档公开分享需要消费工程在顶层路由中注册 `/pms/kb/document/share/:token`，组件为 `ui/pms/kb/document/share/index.vue`；该路由必须允许匿名访问，并在部署子路径时由服务端将页面请求回退到前端入口。Core 的默认白名单仅控制导航，不会注册业务路由。分享链接使用消费工程 Vue Router 的 history base 生成，不能依赖固定的站点根路径。

如果消费工程的 Vite 配置排除了 `yuheng-ui` 的依赖预构建，开发模式需要在 `optimizeDeps.include` 加入 `yuheng-ui > qs`，使 Core 兼容模块使用的 CommonJS 依赖正确转换；安装或配置变化后重新启动 Vite 并强制预构建。

`tests/ui/pms-share-url.test.ts` 使用 Vue Router 和 Vitest 验证根路径、子路径及令牌编码。Templates 不提供独立前端依赖；可在已安装这两个依赖的隔离消费工程中运行该测试，并将测试中的模板导入路径调整为复制后的实际路径。该测试不替代公开分享的真实浏览器和接口验证。

## 数据库迁移

入口是 `db/changelog/changelog.yaml`，包含 33 个 PMS 业务表 changeset。脚本目标为 MySQL 8.0+，只创建当前模板 DO、Mapper 和 service 使用的业务表，不创建 yuheng-core 平台表、Flowable 表、Quartz 表或 `yudao_demo*` 示例表。

当前脚本依据模板 `@TableName` 和上游 PMS 测试建表结构转换生成，保留知识库、收藏、浏览、分组和回收记录的查询索引。用于保存模板、文档和权限集合的超大字段改为 `TEXT`，避免 MySQL 行宽问题。没有复制项目、知识库、文档或成员初始化数据。

已使用 Liquibase 4.29.2 和隔离 MySQL 8.0.33 验证：首次执行 33 个 changeset，重复执行无变化；业务表为空；首张表已存在时预检查 HALT。当前仍需继续审查跨租户唯一约束、初始化边界以及消费端业务调用，因此矩阵暂标为待复核草稿。
