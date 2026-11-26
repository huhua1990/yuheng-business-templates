<div align="center">

# 🧩 Yuheng Business Templates

**面向 Yuheng（聿珩）AI 原生体系的 16 套企业级业务领域源码模板库 · 支持包名重写与三路哈希安全合并**

[![Templates](https://img.shields.io/badge/Business%20Templates-16%20Domains-8B5CF6?style=flat-square)](#16-套业务领域模板矩阵)
[![Java](https://img.shields.io/badge/Java-17%2B%20%7C%20Spring%20Boot%203.5-ED8B00?style=flat-square&logo=openjdk&logoColor=white)](https://spring.io/projects/spring-boot)
[![Vue](https://img.shields.io/badge/Vue-3.5%20%7C%20TypeScript%206-4FC08D?style=flat-square&logo=vuedotjs&logoColor=white)](https://vuejs.org/)
[![Three-Way Merge](https://img.shields.io/badge/Sync%20Engine-Hash--Guarded%20Merge-10B981?style=flat-square)](#ai-辅助迁移与三路安全合并引擎)

[简体中文](./README.md) · [迁移状态矩阵](./docs/migration-matrix.json) · [数据库来源审计](./docs/verification/2026-11-12-database-source-audit.md) · [平台内核 (yuheng-core)](https://github.com/huhua1990/yuheng-core) · [消费端脚手架 (yuheng-demo)](https://github.com/huhua1990/yuheng-demo)

</div>

---

## ⚠️ 核心定位：这是「按需拷贝的源码模板」，不是 Maven 依赖！

为了彻底解决传统 RuoYi 单体仓库**“业务模块耦合、上下文爆炸、AI 改不动”**的问题，本仓库将 16 个垂直业务领域从平台底座剥离，重构为**独立的源码起点模板**：

| ❌ 严禁作为运行时依赖引入 | ✅ 正确用法：按需拷贝 + 包名重写 + 自主演进 |
| :--- | :--- |
| ```xml<br><!-- 不要这样做 --><br><dependency><br>  <groupId>com.yuheng.templates</groupId><br>  <artifactId>template-member</artifactId><br></dependency><br>``` | 1. 选定业务模板（如 `template-pay`、`template-erp`）<br>2. 通过 `tools/template_update.py` 与 AI Skill 自动拷贝、重写包名（`com.yuheng.template.*` → `com.<company>.<project>.*`）并接入 Liquibase 迁移<br>3. 在消费端（如 `yuheng-demo`）按 SDD 流程自由定制、测试与交付 |

---

## 📦 16 套业务领域模板矩阵

全部模板均重构自 [`ruoyi-vue-pro`](https://gitee.com/zhijiantianya/ruoyi-vue-pro)，已适配 `yuheng-core`（`com.yuheng.platform` + `yuheng-ui`）契约，并随模块交付独立的 Liquibase MySQL 迁移脚本（完整验证证据与限制见 [docs/migration-matrix.json](./docs/migration-matrix.json) 与 [数据库来源审计](./docs/verification/2026-11-12-database-source-audit.md)）：

### 轻量级独立域（适合快速起步验证）

| 模板目录 | 业务领域 | 核心范围 | 迁移与验证状态 |
| :--- | :--- | :--- | :--- |
| [`template-pay`](./template-pay/) | **支付中心** | 支付应用、渠道、订单、退款、钱包、转账、回调通知 | `delivered` · 14 张表 Liquibase 隔离验证通过 |
| [`template-member`](./template-member/) | **会员中心** | 会员用户、等级、积分、签到、标签、分组、收货地址 | `delivered` · 11 个 changeset 隔离验证通过 |
| [`template-mp`](./template-mp/) | **微信公众号** | 公众号账号、粉丝、标签、素材、菜单、自动回复、消息模板 | `delivered` · 8 张 MP 表隔离验证通过 |
| [`template-report`](./template-report/) | **报表与大屏** | GoView 大屏项目管理与报表设计器对接 | `delivered` · GoView 迁移隔离验证通过 |
| [`template-pms`](./template-pms/) | **基础产品主数据** | 品牌、分类、属性、SPU/SKU 商品主数据管理 | `generated-pending-verification` · 33 张表隔离验证 |
| [`template-wms`](./template-wms/) | **仓库管理** | 仓库、库区、库位、多租户库存唯一性管理 | `generated-pending-verification` · 17 个 changeset 验证 |

### 复杂核心业务与垂直行业域

| 模板目录 | 业务领域 | 核心范围 | 迁移与验证状态 |
| :--- | :--- | :--- | :--- |
| [`template-erp`](./template-erp/) | **企业资源计划** | 采购、销售、库存、出入库/盘点/调拨、财务收付款与单据审批 | `generated-pending-verification` · 35 changeset + 完整 P2 并发/权限/金额校验 |
| [`template-crm`](./template-crm/) | **客户关系管理** | 线索、客户、联系人、商机、合同、回款、公海与跟进记录 | `generated-pending-verification` · 24 changeset（生产使用前需复核约束） |
| [`template-bpm`](./template-bpm/) | **流程引擎与 OA 请假** | 流程分类、用户组、模型设计、表单、部署与待办/已办审批 | `generated-pending-verification` · 8 changeset + P2 消费端联调通过 |
| [`template-oa`](./template-oa/) | **协同办公** | 公告、日程、审批、车辆/会议/资产等协同模块 | `generated-pending-verification` · 50 changeset + 48 张表隔离验证 |
| [`template-im`](./template-im/) | **即时通讯** | 好友关系、私聊/群聊、消息撤回、敏感词管理 | `generated-pending-verification` · 18 changeset + 17 张 IM 表验证 |
| [`template-hrm`](./template-hrm/) | **人力资源** | 组织人事、考勤、薪酬方案与社保核算 | `generated-pending-verification` · 51 changeset + 50 张表隔离验证 |
| [`template-fms`](./template-fms/) | **财务会计** | 账套管理、会计科目、凭证与结账方案（完整预置科目表需自行准备） | `generated-pending-verification` · 36 changeset + 30 张表验证 |
| [`template-iot`](./template-iot/) | **物联网平台** | 产品分类、物模型、设备管理、规则告警、OTA（关系型部分） | `generated-pending-verification` · 22 changeset + 15 张表验证 |
| [`template-ai`](./template-ai/) | **AI 大模型应用** | API 密钥、模型配置、对话、知识库、绘画与思维导图 | `generated-pending-verification` · 31 AI changeset + 多租户隔离验证 |
| [`template-mes`](./template-mes/) | **制造执行系统** | 车间、工单、工艺路线、质检、设备与计量单位 | `generated-pending-verification` · 186 changeset + 133 张表 P2 验证 |

> 注：模板均不包含示例凭证或敏感密钥；标注为 `generated-pending-verification` 的数据库迁移草稿在用于正式生产前，需按自身业务核对字段长度、默认值与索引覆盖。

---

## 🔄 AI 辅助迁移与三路安全合并引擎

当消费项目引入模板并进行了二次开发后，如何在未来安全获取模板仓库的 Bug 修复？本仓库提供了确定性的三路哈希保护工具 [`tools/template_update.py`](./tools/template_update.py)，配合 `yuheng-core` 的 **`yuheng-business-template-migration`** Skill 使用：

```mermaid
flowchart LR
    Preview["1. 预览映射与差异\ntemplate_update.py --preview"] --> Apply["2. 首次应用并记录基线\n--apply --record-state\n自动重写包名 + 生成 .yuheng/template-sync-state.json"]
    Apply --> Custom["3. 消费端自由定制\n保留业务定制代码"]
    Custom --> Merge["4. 后续三路合并预览\n模板单方更新 → 安全带入\n双方均修改 → 标记冲突并停机保护"]
```

### 使用示例（以引入 `template-pay` 为例）

1. **准备映射配置**（参考 `docs/template-pay-mapping.example.json` 等示例，定义源目录、目标消费端模块、包名替换规则及 UI 路径）。
2. **预览迁移清单**：
   ```bash
   python3 tools/template_update.py \
     --template-repo /path/to/yuheng-business-templates \
     --target /path/to/your-consumer-project \
     --mapping path/to/template-pay-mapping.json \
     --preview --json
   ```
3. **应用迁移并锁定基线状态**（强烈建议初次迁移即加 `--record-state`）：
   ```bash
   python3 tools/template_update.py \
     --template-repo /path/to/yuheng-business-templates \
     --target /path/to/your-consumer-project \
     --mapping path/to/template-pay-mapping.json \
     --apply --record-state --json
   ```
4. **消费端收尾闭环**（可交由 AI Skill 自动完成）：
   * 检查消费端 `pom.xml` / `package.json` 补齐模块专属直接依赖（如支付 SDK、`sortablejs` 等）。
   * 在前端 `src/router/dynamicViews.ts` 与路由模块完成显式注册。
   * 在消费端 Liquibase `db.changelog-master.yaml` 中 `include` 模板的 `db/changelog/changelog.yaml`。
   * 运行后端编译测试、前端严格 `vue-tsc`、`vite build` 与真实联调验证。

---

## 📁 单个模板的标准目录解剖

```text
template-xxx/
├── README.md                         # 模块范围、外部依赖声明、Liquibase 接入与已知限制说明
├── api/                              # 跨模块 DTO / API 契约（如需要）
├── controller/                       # 管理端 / App 端 REST Controller
├── service/                          # 核心业务逻辑与领域服务
├── dal/                              # DataObject（继承 Core BaseDO/TenantBaseDO）与 MyBatis Mapper
├── framework/                        # 模块专属框架扩展或配置（按需）
├── db/changelog/                     # 模块独立的 Liquibase MySQL 迁移（changelog.yaml + SQL）
├── resources/                        # Mapper XML、流程定义或国际化资源
└── ui/
    ├── api/                          # 前端 TypeScript API 封装（复用 yuheng-ui runtime）
    └── views/                        # Vue 3 管理端页面组件
```

---

## 🤝 贡献新模板

欢迎贡献或完善业务领域模板！提交 PR 前请确保满足以下规范：

1. **真实边界声明**：在模板 `README.md` 中清晰列出对 `yuheng-core` 与其他业务模块的直接依赖（Maven/npm），不隐藏跨模块耦合。
2. **独立数据库迁移**：提供可重复执行的 Liquibase 迁移与来源说明，**不得重复创建** `yuheng-core` 拥有的平台表或插入平台账号/凭据。
3. **严格契约兼容**：前端页面与 API 需兼容 `yuheng-ui` 的 `strict: true` 消费端类型检查，避免使用宽松全局垫片。
4. **验证回归**：运行本仓库契约测试集：
   ```bash
   python3 -m pytest tests/
   ```

---

## 🔗 相关生态与致谢

* **平台内核与 AI SDD 治理**：[`huhua1990/yuheng-core`](https://github.com/huhua1990/yuheng-core)
* **消费端标准脚手架**：[`huhua1990/yuheng-demo`](https://github.com/huhua1990/yuheng-demo)
* **源码重构来源致敬**：[`ruoyi-vue-pro`](https://gitee.com/zhijiantianya/ruoyi-vue-pro)（芋道源码）
