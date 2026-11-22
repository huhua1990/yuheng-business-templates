# 会员业务模板

## 当前交付状态

本模板包含从 ruoyi-vue-pro 整理的会员业务代码和独立 Liquibase 数据库迁移。迁移已在隔离 MySQL 8.0.33 中完成首次、重复执行和已有同名表保护验证；消费端完整接入和现有业务库兼容性仍需在具体项目中核验。

## 模块说明

### 当前状态

代码位于本目录下的 `api`、`controller`、`service`、`dal` 等目录；`ui` 为前端源码。尚无 Maven 模块描述，部分功能引用其他会员服务和商城功能。复制某个目录前必须核对其传递依赖、数据库表、权限和前端引用，并在消费端完成构建和运行验证。

**后端代码**（185个Java文件）：
- 会员用户管理
- 会员等级系统
- 会员积分系统
- 会员签到功能
- 会员地址管理
- 会员标签系统
- 会员分组管理
- 会员配置管理
- 会员认证功能
- API接口层
- 消息队列集成

**前端代码**（32个Vue文件）：
- 完整的管理后台页面
- 会员列表、详情、编辑
- 等级管理、积分管理
- 签到配置、地址管理
- 标签管理、分组管理

## 使用方式

### 会员页面的可选业务集成

会员列表和详情中的钱包、商品收藏、交易及优惠券入口默认关闭。消费项目在对应业务模块、数据库及权限接入后，可在前端构建环境中分别设置 `VITE_MEMBER_ENABLE_PAY=true`、`VITE_MEMBER_ENABLE_PRODUCT=true`、`VITE_MEMBER_ENABLE_TRADE=true`、`VITE_MEMBER_ENABLE_PROMOTION=true`。变更后需重新构建前端；开关不替代后端权限控制。

会员核心页面只依赖 `member/integration-components.adapter.ts` 提供的契约。消费项目可只复制会员模板并保留空适配器，也可在自己的适配器中注册已经接入的 Pay、Product、Trade、Promotion 组件和请求；未注册的集成不会显示或发起请求。真实 Pay/Mall 联调仍需在消费项目中独立验证。

### 方式 1: 拷贝源码作为开发起点

```bash
# 将后端源码目录拷贝到消费端的 Java 包目录
mkdir -p your-project/src/main/java/com/yourcompany/member
cp -r template-member/{api,controller,convert,dal,enums,framework,mq,service} \
  your-project/src/main/java/com/yourcompany/member/
cp template-member/package-info.java your-project/src/main/java/com/yourcompany/member/

# 批量替换包名
find your-project/src/main/java/com/yourcompany/member -name "*.java" \
  -exec sed -i '' 's/com\.yuheng\.template\.member/com.yourcompany.member/g' {} +

# 将 ui 中的页面和 API 按消费端工程结构单独接入。
# com.yuheng.platform 为 core 的包名，保留平台依赖。
```

### 方式 2: 选择性使用

根据需要选择部分功能模块：
- 只要用户管理：拷贝 service/user, controller/admin/user
- 只要等级系统：拷贝 service/level, controller/admin/level
- 只要积分系统：拷贝 service/point, controller/admin/point

## 目录结构

```
template-member/
├── api/                          # API接口层（供其他模块调用）
│   ├── address/
│   ├── config/
│   ├── level/
│   ├── point/
│   ├── user/
│   └── ...
│
├── controller/                   # 控制器层
│   ├── admin/                    # 管理后台接口
│   │   ├── address/              # 地址管理
│   │   ├── config/               # 配置管理
│   │   ├── group/                # 分组管理
│   │   ├── level/                # 等级管理
│   │   ├── point/                # 积分管理
│   │   ├── signin/               # 签到管理
│   │   ├── tag/                  # 标签管理
│   │   └── user/                 # 用户管理
│   │
│   └── app/                      # 移动端/前台接口
│       ├── auth/                 # 认证接口
│       ├── config/               # 配置接口
│       ├── point/                # 积分接口
│       ├── signin/               # 签到接口
│       ├── social/               # 社交登录
│       └── user/                 # 用户接口
│
├── service/                      # 业务逻辑层
│   ├── address/                  # 地址服务
│   ├── auth/                     # 认证服务
│   ├── config/                   # 配置服务
│   ├── group/                    # 分组服务
│   ├── level/                    # 等级服务
│   ├── point/                    # 积分服务
│   ├── signin/                   # 签到服务
│   ├── tag/                      # 标签服务
│   └── user/                     # 用户服务
│
├── dal/                          # 数据访问层
│   ├── dataobject/               # 数据对象
│   │   ├── address/
│   │   ├── config/
│   │   ├── group/
│   │   ├── level/
│   │   ├── point/
│   │   ├── signin/
│   │   ├── tag/
│   │   └── user/
│   │
│   └── mysql/                    # Mapper接口
│       ├── address/
│       ├── config/
│       ├── group/
│       ├── level/
│       ├── point/
│       ├── signin/
│       ├── tag/
│       └── user/
│
├── convert/                      # 对象转换
│   ├── address/
│   ├── config/
│   ├── group/
│   ├── level/
│   ├── point/
│   ├── signin/
│   ├── tag/
│   └── user/
│
├── enums/                        # 枚举类
│   ├── DictTypeConstants.java
│   ├── ErrorCodeConstants.java
│   └── ...
│
├── mq/                           # 消息队列
│   ├── consumer/                 # 消费者
│   └── producer/                 # 生产者
│
├── framework/                    # 框架配置
│
└── ui/                           # 前端代码
    ├── views/member/             # 32个Vue页面
    └── api/member/               # API封装
```

## 功能清单

### 会员用户管理
- [x] 用户注册
- [x] 用户登录（密码、验证码、社交登录）
- [x] 用户信息管理
- [x] 用户状态管理
- [x] 用户搜索查询

### 会员等级系统
- [x] 等级配置
- [x] 等级经验值
- [x] 自动升级
- [x] 等级权益

### 会员积分系统
- [x] 积分获取
- [x] 积分消费
- [x] 积分记录
- [x] 积分规则配置
- [x] 积分签到

### 会员签到功能
- [x] 每日签到
- [x] 连续签到奖励
- [x] 签到规则配置
- [x] 签到记录

### 会员地址管理
- [x] 收货地址CRUD
- [x] 默认地址设置
- [x] 地址区域选择

### 会员标签系统
- [x] 标签创建管理
- [x] 用户打标签
- [x] 按标签筛选用户

### 会员分组管理
- [x] 分组创建管理
- [x] 用户分组
- [x] 按分组筛选用户

### 会员配置管理
- [x] 系统配置
- [x] 注册配置
- [x] 积分配置

## 依赖说明

### 平台依赖
本模块依赖 yuheng-core 的以下模块：
- `com.yuheng.platform.framework` - 框架层
- `com.yuheng.platform.module.system` - 系统模块（用户、权限）
- `com.yuheng.platform.module.infra` - 基础设施（文件、短信）

### 第三方依赖
- MyBatis Plus - 数据库操作
- Redis - 缓存
- RabbitMQ/Kafka - 消息队列（可选）

## 数据库设计

### 核心表
- `member_user` - 会员用户表
- `member_level` - 会员等级表
- `member_experience_record` - 等级经验记录表
- `member_point_record` - 积分记录表
- `member_point_config` - 积分配置表
- `member_sign_in_record` - 签到记录表
- `member_sign_in_config` - 签到配置表
- `member_address` - 收货地址表
- `member_tag` - 会员标签表
- `member_group` - 会员分组表
- `member_config` - 会员配置表

## API 接口

### 管理后台 API
- `POST /admin-api/member/user/create` - 创建用户
- `PUT /admin-api/member/user/update` - 更新用户
- `GET /admin-api/member/user/page` - 分页查询
- `DELETE /admin-api/member/user/delete` - 删除用户
- ... 100+ 个管理接口

### 移动端/前台 API
- `POST /app-api/member/auth/login` - 用户登录
- `POST /app-api/member/auth/register` - 用户注册
- `POST /app-api/member/auth/sms-login` - 短信登录
- `GET /app-api/member/user/get` - 获取用户信息
- `POST /app-api/member/point/sign-in` - 每日签到
- ... 50+ 个前台接口

## 注意事项

### 包名替换
将模板业务包名替换为你的项目包名，保留 core 平台包名：
- `com.yuheng.template.member` → `com.yourcompany.member`
- `com.yuheng.platform` 保持不变

### 数据库脚本
会员 MySQL 8.0+ 建表迁移位于 `db/changelog/`，入口为 `changelog.yaml`。迁移依据上游历史生产快照，并按当前源码补入邮箱及签到经验字段；不包含样例业务数据。已在隔离 MySQL 8.0.33 验证首次执行和重复执行。复制所选会员代码时一并复制迁移，再将其入口注册到消费端 Liquibase 主 changelog。消费端复制后自行维护；应用到已有数据库前先检查表结构和 Liquibase 历史，不可直接重复建表。该验证不替代消费端现有数据库兼容性及会员业务端到端验收。

### 配置调整
根据实际情况调整：
- Redis配置
- 消息队列配置
- 短信服务配置
- 文件上传配置

## 验收范围

本目录提供源码参考，不代表列出的功能已在消费端完成构建或运行验收。接入时需要核对业务模块间依赖、数据库迁移、菜单权限及前端引用，并在消费端完成编译、启动和业务验证；拷贝后代码由消费端独立维护。

### 模板修复更新

新建消费工程时按所选范围复制会员源码，并把会员 `db/changelog` 注册到消费端的 Liquibase 入口。已接入工程不会自动跟随模板更新；使用者明确要求带入模板修复时，应使用仓库根目录的 `tools/template_update.py` 和 `docs/template-member-mapping.example.json` 先记录基线并预览，再按报告选择性应用。映射覆盖后端、UI、迁移和资源，消费端独有文件保留；出现适配差异或双方同时修改时会被归类为冲突，必须审查后手工合并。更新不会重建、清空或覆盖整个消费工程，已执行的 Liquibase changeset 也不得改写。

## 迁移来源

- **原始项目**: ruoyi-vue-pro
- **模块**: yudao-module-member
- **版本**: 2.3.0
- **迁移日期**: 2026-11-09
- **包名调整**: cn.iocoder.yudao → com.yuheng.template

## 相关资源

- template-member（精简版）: ../template-member/
- yuheng-core平台: https://github.com/your-org/yuheng-core
- 原始项目: https://gitee.com/zhijiantianya/ruoyi-vue-pro

---

**模板版本**: v1.0  
**验证状态**: Liquibase 迁移已完成隔离 MySQL 验证；消费端端到端验证未完成
**适用于**: yuheng-core v0.1.0+  
**最后更新**: 2026-11-09
