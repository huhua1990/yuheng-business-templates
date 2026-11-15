# 业务模板运行资源审计

对照本机 `ruoyi-vue-pro` 工作树（HEAD `128a0e3bd3847d11b7f2f9e169dd36fce3b0b581`），发现模板提取时遗漏了原始 `src/main/resources`：CRM 8、ERP 2、MES 3、IoT 4 个 MyBatis XML，以及 FMS 的 3 个预置 JSON 和 OA 的 14 个流程 JSON。相关上游资源路径的 Git 工作树无未提交修改。

FMS 账套初始化会通过 classpath 加载结账模板、结账方案和财务指标，缺失文件会导致该初始化路径失败。CRM、ERP 和 MES 的统计及业务查询，以及 IoT 的时序查询依赖相应 XML 映射。OA 服务通过流程 key 发起审批，JSON 资源本身不会自动部署流程。

本轮将这些资源分别放入对应模板的 `resources/`，机械替换 XML 内的原始包名为 `com.yuheng.template.*` 和 `com.yuheng.platform.*`，并保留原始 SQL 与 JSON 内容。验证覆盖 JSON 解析、XML 解析、数量和 XML namespace 对应模板接口；没有执行消费端构建、实际 Mapper 查询、账套初始化或流程部署。消费项目须将所选资源接入 classpath、按实际包名调整并完成对应业务验证。

另发现 CRM 商机赢单率页面支持两位小数、请求和响应 VO 为 BigDecimal、数据库为 decimal，但上游 DO 为 Integer。模板 DO 已调整为 BigDecimal；独立 Java 程序使用真实 VO/DO、Hutool 对象转换和隔离 MySQL JDBC 验证 12.34 往返。该验证没有启动消费端服务或调用 API，数据库迁移未改变。
