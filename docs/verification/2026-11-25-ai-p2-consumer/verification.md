# AI P2 Isolated Consumer Verification

Date: 2026-11-25 (Asia/Shanghai)

## Scope and disposition

AI is the first module in the remaining P2 batch. This verifies the AI template in a Skill-initialized isolated consumer. It does not change the migration matrix status from `generated-pending-verification`: full production DDL provenance, exact field constraints, complete index coverage, and initialization boundaries still need review. External model calls, vector stores, image/audio providers, and AI workflow execution remain outside this P2 scope.

No shared database or shared service was used. The consumer used a dedicated MySQL 8.0.33 container, a dedicated Redis 7.2.17 container, and loopback ports 14774, 16774, 48082, and 5210. Synthetic API keys were used only as inert test values; no external AI provider was called. Credentials, access tokens, and synthetic key values are not stored here.

## Sources and versions

- Template repository: `yuheng-business-templates`, source revision `64ea8b92c482833ee89363cee4256c61e01210e5`.
- Clean consumer baseline: `yuheng-demo` revision `cb9f770c0aeea9411382ceb047ceff6a40e00338` in `/private/tmp/yuheng-ai-p2-20261124`.
- Mapping preview: 297 files, all source and target hashes equal; four consumer custom API files were excluded from bulk application and retained. The AI changelog and registration were selectively synchronized and compared byte-for-byte.
- Core repository revision: `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`; UI package `0.1.0-SNAPSHOT`, local tarball SHA-256 `0fd6330a13aa1c16ee17c0a74370a80a1f262168a94dbc517bbc40001de6b103`. It was a local package and was **not published to a registry**.
- Governance package version `0.2.0`; AI knowledge package version `0.1.0`.
- Runtime: Java 21.0.11, Maven 3.9.9, Node 22.23.2, npm 10.9.8, Liquibase 4.31.1, MySQL 8.0.33, Redis 7.2.17.
- Final consumer JAR SHA-256: `2568ded7e3de459815822add78c869498f2e123aa16ed817a295cdff71fd2d68`.

## Changes and build verification

The AI source initially had 14 entities extending `BaseDO`, while the AI tables lacked `tenant_id`. Core's tenant interceptor adds tenant filtering to mapped `BaseDO` entities. A forward-only `003-ai-tenant-columns.sql` changeset was therefore added. Its first changeset halts unless all 14 AI tables are empty and no `tenant_id` column or `idx_tenant_id` index exists; each table then receives its own changeset. It does not add a default tenant or backfill rows. Previously applied changesets 001 and 002 were not rewritten.

Commands and results:

```bash
python3 -m unittest tests.test_template_migrations.AiMigrationTests -v
# 4 tests passed

cd /private/tmp/yuheng-ai-p2-20261124/yuheng-demo-ui
npm run typecheck
# exit 0, no diagnostics
npm run build
# exit 0, 4005 modules transformed

cd /private/tmp/yuheng-ai-p2-20261124
TMPDIR=/tmp/yuheng-ai-p2-build-tmp \
  YUHENG_UI_PACKAGE=/private/tmp/yuheng-ai-p2-20261124/yuheng-ui-0.1.0-SNAPSHOT.tgz \
  mvn -o -pl yuheng-demo-server/yuheng-demo-server-bootstrap -am package
# BUILD SUCCESS; 40 backend tests passed
```

Vite reported its existing large-chunk advisory. An initial Vite development-server browser attempt also reported a CommonJS `web-storage-cache` export error, so browser verification used the already-built production assets through the isolated static UI proxy.

## Liquibase and schema evidence

The final JAR was run against the new isolated schema `yuheng_ai_p2_final_20261125`. Cold install recorded 90 total changesets, including 31 by `yuheng-template-ai`. The original log records PID 9256 applying 90 changesets at 00:45:10 +08, followed by PID 9306 reading the same schema and reporting 0 run / 90 previously run at 00:46:42 +08; both starts completed successfully. The retained JAR SHA-256 still matches the final artifact above. The sanitized [same-schema cold/restart excerpt](ai-final-cold-restart-excerpt.txt) was recovered from the original log on 2026-11-25; no runtime was repeated for this evidence repair. A separate second empty-schema run is reproducibility evidence, not proof of restart. `information_schema` inspection found 14 AI tables, all 14 with `tenant_id` and all 14 with `idx_tenant_id`. The cold-install AI tables began empty.

For failure behavior, a disposable schema was copied from the final cold schema, then its 14 tenant columns/indexes and AI tenant changeset history were removed to recreate the pre-003 shape. One synthetic row was inserted into `ai_api_key`. Starting the final consumer against this schema exited during Liquibase precondition evaluation. SQL afterward showed the synthetic row intact, zero AI tenant-column changesets recorded, and zero AI tables with a `tenant_id` column. No partial tenant migration occurred.

The cold schema received a separate smoke CRUD: mock-authenticated page, create, get, update, page, and delete all returned code 0; SQL showed the row assigned to tenant 1 and `deleted=1` after delete.

## Tenant and desktop verification

Two isolated tenant accounts were created through supported platform APIs with a package carrying the existing AI menu permissions. Both logged in through the real authentication endpoint with mock auth disabled. For a synthetic AI API key created by tenant 164:

- Tenant 165 page and simple-list did not contain the row.
- Tenant 165 detail returned `null`.
- Tenant 165 update returned the business error `API 密钥不存在`.
- SQL remained `tenant_id=164`, active, with the original name after the rejected update.

Using tenant 164 on the production-build desktop page, Playwright completed API key create, edit, search/refresh, and delete. The corresponding page/create/get/update/page/delete API responses were HTTP 200; final SQL showed the row under tenant 164 with `deleted=1`. The successful final browser run had zero page errors and zero failed requests. An earlier diagnostic run observed one transient CSS `ERR_CONNECTION_RESET`; it did not reproduce in the successful run.

## Remaining review limits

- No complete traceable production MySQL DDL exists for the current AI source. Consumer execution does not establish production schema equivalence.
- Exact field lengths/defaults and full remaining index coverage need review against complete current-source behavior.
- Initialization and seed-data boundaries need a separate source audit; this verification deliberately adds no production seed data.
- Provider/model calls, vector database integration, image/audio generation, and AI workflow runtime are not exercised and remain P3.
- Keep the AI migration status `generated-pending-verification`.

## Evidence follow-up and temporary-file cleanup

The 2026-11-25 evidence audit corrected the historical second-schema/restart wording and persisted the exact same-schema startup lines. It also confirmed that no AI P2 containers or matching consumer Java/Vite processes were active, then removed seven exact task-owned temporary credential/session files under `/private/tmp` without reading or recording their values. [evidence-followup.json](evidence-followup.json) records the removed filenames, artifact hash and recovered cold/restart summary. No shared service or repository source was changed by that cleanup.
