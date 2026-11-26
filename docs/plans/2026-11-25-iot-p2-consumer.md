# IoT P2 Consumer Plan

`workId`: `YH-20261125-IOT-P2`

Specification: [`docs/specs/2026-11-25-iot-p2-consumer.md`](../specs/2026-11-25-iot-p2-consumer.md) (FROZEN under the user's full P2 authorization)

Consumer baseline: `cb9f770c0aeea9411382ceb047ceff6a40e00338`

Template revision: `64ea8b92c482833ee89363cee4256c61e01210e5`

Core revision: `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`
Governance / knowledge: `0.2.0` / `0.1.0`

## Tasks

| Task | AC | Scope | Verification | State |
|---|---|---|---|---|
| T-1 | AC-1 | Add an IoT consumer mapping and mapping-contract test. Declare only observed IoT dependencies and route/changelog registration. | Focused Python unittest; JSON parse; preview reports no conflicts. | Done |
| T-2 | AC-1, AC-2 | Map the actual upstream IoT Core sources referenced by the template; initialize the consumer using `template_update.py`. | Preview, apply, source/target hash parity and consumer diff inspection. | Done |
| T-3 | AC-3 | Wire the changelog, route glob, disabled IoT handler removal, P2 local message bus setting, and P2 exclusion of the time-series initialization runner. | `vue-tsc`, Vite production build, Maven tests and bootstrap package. | Done |
| T-4 | AC-4 | Run the final consumer against dedicated MySQL 8.0.33 and Redis 7.2.17; verify cold install, restart, 15 IoT relational tables, empty data and no time-series tables. | Liquibase logs, `information_schema`, row counts and final JAR hash. | Done |
| T-5 | AC-5 | Validate permission-bound product-category CRUD through authenticated API and production-build desktop flow; verify SQL persistence/logical deletion. | Authenticated API and desktop create/edit/search/delete passed. The 2026-11-25 continuation persisted a screenshot, sanitized browser/network events, and SQL showing the probe row `deleted=1` with zero active rows. | Done |
| T-6 | AC-6 | Record evidence, versions, residual P3 exclusions, and clean only services started for this run. Preserve migration status as pending. | Evidence and matrix updated; JSON validation, 134 template tests, `git diff --check`, and exact task-resource cleanup passed. Shared services remain running. | Done |

## Isolation

Use only `/private/tmp/yuheng-iot-p2-20261125`, its dedicated MySQL/Redis containers, and previously unused loopback ports. Do not connect to any existing shared schema or service. Do not add an IoT Core release dependency: Core currently has no IoT runtime API artifact. The IoT Core source copied from the pinned upstream revision remains module-owned template-consumption source.

## P2 Runtime Profile

Use the upstream IoT local message bus (no broker). Do not invoke message/device-property endpoints. Exclude the `IotStorageInitRunner` from the consumer mapping for this P2 relational verification because its source contract requires TDengine or IoTDB. Keep both DAO implementations and all device/time-series source files mapped and compiled. No fallback DAO or stub will be created. The 15 MySQL tables are relational entities only; time-series message/property data remains outside Liquibase.

No production schema delivery claim is authorized by this plan. The migration matrix remains `generated-pending-verification` even after a P2 consumer pass.
