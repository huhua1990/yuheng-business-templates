# IoT P2 Consumer Specification

```yaml
workId: YH-20261125-IOT-P2
stage: delivery
spec: FROZEN
prototype: NOT_REQUIRED
plan: FROZEN
confirmation: The user authorized continuation toward the full P2 goal and explicitly directed us to continue after recording genuine blockers. Scope and P3 boundaries in this spec instantiate that authorization without expanding business behavior.
implementationAllowed: true
```

## Context

The clean consumer is `/private/tmp/yuheng-iot-p2-20261125`, based on `yuheng-demo` commit `cb9f770c0aeea9411382ceb047ceff6a40e00338`. The template source is `yuheng-business-templates` commit `64ea8b92c482833ee89363cee4256c61e01210e5`; upstream IoT Core contracts come from `ruoyi-vue-pro` commit `128a0e3bd3847d11b7f2f9e169dd36fce3b0b581`. Yuheng Core is `0.1.0-SNAPSHOT`, governance is `0.2.0`, and knowledge is `0.1.0`.

The IoT template currently references `com.yuheng.template.iot.core` contracts which are absent from both the template and the published Yuheng Core API. IoT also has no relational implementation for time-series DAOs: TDengine and IoTDB are the supported stores. P2 excludes time-series service validation, so the isolated consumer will use the real IoT Core local message bus and exclude only the fail-fast time-series initialization runner from this P2 mapping. No stub DAO or replacement API will be introduced.

## Requirements and Acceptance Criteria

- REQ-1: Initialize the IoT template into a clean isolated consumer through the migration mapping tool, including backend, required IoT Core contract sources, mapper resources, Liquibase files, frontend APIs/views, consumer dependencies, and route/changelog registration.
- REQ-2: Keep all MySQL, Redis, application ports, and browser traffic isolated. Do not connect TDengine/IoTDB or real devices. Do not add time-series tables to MySQL.
- REQ-3: Preserve the migration matrix status `generated-pending-verification`; a P2 consumer pass is not production schema delivery approval.
- REQ-4: Verify a representative relational IoT workflow end to end, including authenticated API and desktop product-category create, edit, search/refresh, and logical delete, with permission and SQL evidence.
- AC-1: The mapping contract covers the complete IoT template backend, IoT Core contracts it references, mapper resources, all upstream IoT UI/API sources, and declares exact P2 integration points and excluded P3 time-series startup validation.
- AC-2: Mapping preview and application produce source/target hash parity for all mapped files; consumer-owned custom files are retained.
- AC-3: Consumer frontend typecheck and production build, backend tests, and bootstrap packaging pass with IoT enabled.
- AC-4: The final packaged consumer cold-installs and restarts against isolated MySQL 8.0.33 with all expected IoT Liquibase changesets and empty relational business tables; only the expected Core Redis is available.
- AC-5: Authenticated product-category API and SQL operations pass; a real production-build desktop flow completes the same CRUD path and captures a screenshot. Core menu/permission ownership is verified from the isolated database.
- AC-6: Evidence records source revisions, package versions, actual commands/results, cleanup, and precise P3 exclusions. Local Core archives are identified as unpublished when used.

## Boundaries

In scope: template-to-consumer source mapping, missing IoT Core contract source ownership, consumer build/configuration, isolated Liquibase/runtime validation, and product-category desktop/API/SQL checks.

Out of scope (P3): hardware/device connections, TDengine/IoTDB runtime and time-series API calls, MQTT/MQTT brokers and external message brokers, device messaging/OTA, and complex rule execution. These paths remain present in source and compile; they are not represented as verified.

The category entity extends `BaseDO`, not `TenantBaseDO`; category rows are shared dimensions under the existing module contract. API permissions are enforced by the template controller. The verification must not manufacture a tenant column or imply tenant-row isolation for this table.
