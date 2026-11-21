# Yuheng Business Templates

## ⚠️ 这不是依赖库！

本仓库提供**业务模板代码**，用于快速启动业务开发。

## 使用方式

### ❌ 不要这样做

```xml
<!-- 不要作为 Maven 依赖引入 -->
<dependency>
    <groupId>com.yuheng.templates</groupId>
    <artifactId>template-member</artifactId>
</dependency>
```

### ✅ 正确做法

```bash
# 1. 拷贝模板到你的项目
cp -r template-member your-project/your-member-module

# 2. 修改包名
find your-member-module -name "*.java" \
  -exec sed -i '' 's/com\.yuheng\.template\.member/com.yourcompany.member/g' {} +

# 3. 根据业务需求自由开发
```

## 模板列表

仓库中包含会员、工作流、商城、CRM 等业务源码目录。每个需要数据库的业务模板应随自身源码交付对应的数据库迁移，包括业务表和必要的业务初始化数据，并说明平台数据及其他模块的依赖。所有现有模板均有独立结构迁移及隔离数据库执行证据；多数仍是待复核草稿，详细状态和限制以 [迁移矩阵](docs/migration-matrix.json) 和 [数据库来源审计](docs/verification/2026-11-12-database-source-audit.md) 为准。CRM 因发现字段类型差异已重新列为待验证。

模板迁移由消费项目在复制时一并接入其 Liquibase 主入口，复制后由消费项目独立维护，不与模板仓库保持运行时依赖。用户也可以通过 Skill 预览和合并模板修复，保留消费端定制并逐项处理冲突，不清空或重建消费工程。表结构及数据须以可追溯的源码和数据库基线为依据，在隔离数据库验证首次执行、重启及数据兼容；不得将未核实的脚本视为可交付。平台表和平台初始化数据由 core 管理，Flowable、Quartz 等共享资产遵循 core 的归属约定。

## 模板结构

当前模板按业务领域组织源码，实际目录因模块而异。以会员模板为例：

```
template-xxx/
├── README.md                         # 模板说明文档
├── api/                              # 对外接口
├── controller/                       # API层
├── service/                          # 业务逻辑
├── dal/                              # 数据访问
├── resources/                        # Mapper XML、预置数据或流程定义（按模块提供）
└── ui/
    ├── api/xxx.ts                    # 前端API
    └── views/xxx/                    # 前端页面
```

## template-member 会员管理模板

### 功能清单

目录包含会员用户、等级、积分等前后端源码及独立数据库迁移；数据库迁移已完成隔离验证；消费端复制后的构建和业务联调仍由消费项目负责。

### 使用步骤

1. **按会员模板说明分别拷贝后端和前端源码**，并将业务包名替换为消费端包名。保留 `com.yuheng.platform` 平台包名。

2. **检查并完善业务逻辑**
   - 在 `MemberServiceImpl` 中实现完整的业务逻辑
   - 集成 yuheng-core 的平台服务（AdminUserService、SmsService等）
   - 完善前端页面

3. **接入数据库迁移**
   复制模板中 `db/changelog/`，并在消费端 Liquibase 主 changelog 中 include `changelog.yaml`。当前迁移只创建会员业务表，不插入示例会员、平台数据或凭据。复制后由消费端独立维护；已有会员表的项目应先核对实际结构及 Liquibase 历史。

## 模板代码来源

从 [ruoyi-vue-pro](https://gitee.com/zhijiantianya/ruoyi-vue-pro) 提取，经过以下调整：

1. 包名改为 `com.yuheng.template.*`
2. 移除对 ruoyi 特定依赖
3. 适配 yuheng-core 框架
4. 标注未完成部分（TODO）
5. 添加详细注释

## 与 yuheng-demo 的关系

- **yuheng-business-templates**: 提供业务源码起点
- **yuheng-demo**: 消费端工程，可复制并完善选中的业务代码；当前尚无会员模板端到端实现。

工作流程：
```
模板库 → 拷贝代码 → 定制开发 → 完整业务
```

## 贡献模板

欢迎贡献新的业务领域模板！

### 模板要求

1. **交付状态**: 准确说明源码范围和验证结果
2. **标注**: 使用 TODO 标注待实现部分
3. **文档**: 包含详细的 README.md
4. **规范**: 遵循 yuheng-core 的代码规范
5. **依赖**: 明确列出 core 能力和其他业务模块的实际依赖，不隐藏跨模块依赖
6. **数据库**: 交付模块自身的 Liquibase 迁移、必要业务初始化数据、来源与验证记录；没有数据库资产时说明原因。不得重复创建 core 或其他模块拥有的表

### 提交流程

1. Fork 本仓库
2. 创建模板目录 `template-xxx/`
3. 按照标准结构组织代码
4. 编写 README.md
5. 提交 Pull Request

## 常见问题

### Q: 模板更新了，我的项目需要同步吗？

**A**: 不会自动更新。拷贝后代码由消费项目维护；需要模板修复时，使用 `tools/template_update.py` 和业务模板迁移 Skill 记录基线、预览差异并有选择地合并。模板新增或模板单方修改可以安全带入，消费端定制会保留；如果基线已经记录了消费端适配，模板后续修改会归类为冲突并停止自动应用；冲突和删除必须人工确认，整个消费工程不会被重建或清空。数据库修复使用新的前向 Liquibase changeset。

### Q: 模板可以直接用于生产吗？

**A**: 不能。模板只是起点代码，需要根据实际业务完善。

### Q: 如何选择合适的模板？

**A**: 
1. 查看模板目录和业务范围
2. 阅读模板的 README.md
3. 查看模板的功能清单
4. 核对消费端对所选功能的构建和运行验证结果

### Q: 模板支持哪些技术栈？

**A**: 基于 yuheng-core v0.1.0
- Spring Boot 3.5.15
- Java 17
- MyBatis Plus
- Vue 3 + TypeScript

## 相关资源

- **yuheng-core**: https://github.com/your-org/yuheng-core
- **yuheng-demo**: https://github.com/your-org/yuheng-demo
- **架构文档**: 查看 yuheng 项目根目录的文档

## 许可证

[根据实际情况填写]

---

**维护者**: Yuheng 团队  
**版本**: v0.1.0  
**最后更新**: 2026-11-09
