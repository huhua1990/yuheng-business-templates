# IoT P2 Isolated Consumer Verification

Date: 2026-11-25 (Asia/Shanghai)

## Scope and disposition

IoT was verified in a clean Skill-initialized isolated `yuheng-demo` consumer after AI. The migration status remains `generated-pending-verification`: this P2 pass does not establish production DDL provenance or complete source/constraint/index review. Device hardware, MQTT brokers, TDengine/IoTDB, time-series APIs, OTA delivery, and complex rule execution remain P3.

The final run used a dedicated MySQL 8.0.33 container/schema and a dedicated Redis 7.2.17 container, with loopback ports 14775, 16775, and 48082. An unrelated existing consumer was observed using earlier reserved ports; it was left running and no data or service on those ports was used. Product categories follow the current upstream `BaseDO` contract without a tenant column; because Core's tenant interceptor filters registered non-ignored tables by tenant, the disposable consumer launched with `--yudao.tenant.ignore-tables=iot_product_category`, as required by the frozen P2 scope that treats categories as shared dimensions.

## Sources and versions

- Template repository: `yuheng-business-templates`, baseline revision `64ea8b92c482833ee89363cee4256c61e01210e5`; pre-existing working-tree changes were preserved.
- Clean consumer baseline: `yuheng-demo` revision `cb9f770c0aeea9411382ceb047ceff6a40e00338` in `/private/tmp/yuheng-iot-p2-20261125`.
- IoT upstream Core/UI sources: `ruoyi-vue-pro` revision `128a0e3bd3847d11b7f2f9e169dd36fce3b0b581`.
- Yuheng Core: `0.1.0-SNAPSHOT`, revision `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`; governance `0.2.0`; knowledge `0.1.0`.
- Runtime: Java 21.0.11, Maven 3.9.9, Node 22.23.2, pnpm 11.25.0, Liquibase 4.31.1, MySQL 8.0.33, Redis 7.2.17.
- Mapping snapshot: 450 mapped files; all current template and consumer source hashes match. Core UI archive SHA-256 `bd397982158ae2c24ff9d7262aa41698fd36a5f7738d7f20258437855ec90258`; it was **not published to a registry**.
- Final consumer JAR SHA-256 after the disposable changelog repair: `c47ed4c74149346d4a03086530bc46231e2e5923a413d5bfb20d6671ee901945`.

## Consumer setup and build

The consumer was initialized through `tools/template_update.py` using `docs/template-iot-mapping.example.json`. The mapping includes IoT backend sources, required IoT Core contracts, mapper XML, UI/API/pages/assets, and excludes only `IotStorageInitRunner` for P2. Source routes and Liquibase registration were checked. The consumer UI uses the local Core UI archive through a pnpm workspace override.

An initial cold start produced a useful failure before business changesets ran: the clean fixture's master changelog included CRM, but CRM changelog sources were not installed in that consumer. The baseline source file was confirmed absent from both the consumer tree and JAR. A failing regression test was added in the isolated consumer to check that every business changelog include resolves to a file; then only that fixture's stale CRM include was removed. The test passed and Member, ERP, and IoT registrations remained. This consumer-fixture adjustment was not copied into the template repository.

Commands and results:

```bash
python3 -m unittest scripts.tests.test_member_module -v
# 4 tests passed, including included-changelog resolution

cd /private/tmp/yuheng-iot-p2-20261125/yuheng-demo-ui
pnpm typecheck
pnpm build
# strict vue-tsc passed; Vite transformed 3815 modules

cd /private/tmp/yuheng-iot-p2-20261125
YUHENG_UI_PACKAGE=/private/tmp/yuheng-iot-p2-20261125/yuheng-demo-ui/yuheng-ui-iot-p2-20261125.tgz \
  mvn -o -pl yuheng-demo-server/yuheng-demo-server-bootstrap -am package
# BUILD SUCCESS; 40 backend tests passed
```

Vite emitted its existing large-chunk advisory. Maven reported the existing Javassist effective-model warning and test JVM dynamic-agent warnings.

## Liquibase and runtime

The final JAR cold-installed into a freshly recreated schema. Liquibase applied 81 changesets total: 59 Core, 3 installed business module changesets, and 22 IoT changesets (15 schema plus 7 query indexes). The database contained all 15 current IoT relational tables with zero business rows. `iot_device_message` and `iot_device_property` time-series data tables were not created in MySQL. A separate start with the same final JAR reported 0 run / 81 previously applied changesets. Runtime logs confirmed the local IoT message bus initialized and registered consumers.

The mapped consumer build originally had no `tenant_id` on `iot_product_category`, matching its upstream `BaseDO` inheritance and frozen P2 shared-dimension contract. A first authenticated page probe returned SQL error `Unknown column tenant_id`; Core source inspection confirmed its tenant interceptor applies to mapped tables unless configured in `yudao.tenant.ignore-tables`. Restarting the isolated consumer with `--yudao.tenant.ignore-tables=iot_product_category` resolved this without adding an unsupported tenant column or changing template behavior.

## API, permissions, SQL, and desktop flow

The isolated database's Core menu seed contained `iot/product/category/index` and all four permissions: `iot:product-category:{query,create,update,delete}`. An isolated disposable user and role were created through supported system APIs and assigned only the IoT category menu and its permission tree. Real login and `/system/auth/get-permission-info` confirmed the role and exact permissions. The final runtime had mock login disabled.

On the final consumer runtime, authenticated page, create, get, update, filtered page, delete, and post-delete get requests returned business code 0. The anonymous page request returned 401. SQL confirmed the API-created row's updated fields, `deleted=1`, and zero active rows.

The production-build UI embedded in the consumer JAR was exercised in a dedicated local browser tab while authenticated as the disposable real user. The IoT navigation and product-category page rendered. The initial session's direct deep link had landed on an empty error boundary before menu initialization; in the resumed session, navigating from the home page through the initialized menu reached the correct page. Empty-name submission displayed validation and sent no write request. Create, sort update, filtered search, and confirmed delete then succeeded. The screenshot and sanitized browser/network event record are persisted as `iot-product-category-desktop.png` and `iot-desktop-retry-events.json`. A fresh SQL read found the probe row with `deleted=1` and zero active category rows; see `iot-desktop-sql.txt`. The browser console had no errors.

## Cleanup

The continuation verified the live isolated consumer at port 48082 and its dedicated MySQL/Redis ports 14774/16774. The earlier direct deep-link failure was reproduced before the route/menu was initialized; navigating from the home page fixed access and completed the representative desktop flow. The probe row remains as a logical-delete record (`deleted=1`) in the isolated schema, with zero active rows. The original and continuation observations are retained as history; the persisted screenshot, network events, and SQL output provide the final replayable evidence.

At report update time, Java PID 35762 and the two dedicated IoT containers were still active. They were identified by full command line/container names and were scheduled for scoped cleanup after evidence capture; shared `mysql8`, `redis`, and `codex-qc-schema-mysql` are outside this task and must remain untouched.

Final cleanup stopped PID 35762 and removed only `codex-yuheng-iot-p2-20261125-mysql` and `codex-yuheng-iot-p2-20261125-redis`. Ports 48082, 14774 and 16774 no longer have task-owned listeners. The shared `mysql8`, `redis`, and `codex-qc-schema-mysql` containers were confirmed still running.

## Remaining review limits

- The available upstream SQL remains stale/incomplete for current IoT entities. Exact production field constraints, full index review, initialization boundaries, and production schema provenance are not established by this consumer run.
- TDengine/IoTDB startup, APIs and writes, actual devices, external message brokers, OTA delivery and complex scene/data rules are outside P2 and remain P3.
- Product-category rows were verified under shared-dimension semantics; tenant-row isolation was not claimed for that table.
- The migration matrix remains `generated-pending-verification`.
- The desktop request/response summary is persisted in `iot-desktop-retry-events.json`; query parameters are redacted. The screenshot and SQL logical-delete summary are also persisted.
- Product-category tenant-row isolation is not claimed: this P2 category dimension is configured in the isolated consumer's tenant ignore list according to the current DO contract.
