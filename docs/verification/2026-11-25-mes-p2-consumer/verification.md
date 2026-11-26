# MES P2 Consumer Verification

**Disposition:** P2 consumer loop passed in a Skill-initialized isolated consumer using a local, unpublished Core UI archive. A corrected full strict consumer gate uses the actual archived Core compat declarations with no consumer shim include and no Core source exclusion. Strict UI typecheck, Vite production build, Maven bootstrap package with 40 backend tests, MySQL cold install/restart, authenticated API/SQL CRUD, limited-role permission denial, and desktop CRUD are verified. Keep migration status `generated-pending-verification`: the consumer pass does not close production DDL provenance, constraints, and full index/source review.

## Baselines and artifacts

- Template repository: `/Users/huhua/study/ai/yuheng/yuheng-business-templates`, baseline `64ea8b92c482833ee89363cee4256c61e01210e5`; pre-existing working-tree changes were preserved.
- Clean consumer baseline: `cb9f770c0aeea9411382ceb047ceff6a40e00338` at `/private/tmp/yuheng-mes-p2-20261125`.
- Final consumer used for strict build/runtime: `/private/tmp/yuheng-mes-p2-final-consumer.TuMH1K`.
- Core source revision: `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`. Final UI archive version `0.1.0-SNAPSHOT`, SHA-256 `e3d54b2b85497e6b319b7e92f316469c2731eac2d5b138fc33a0e3d3402d6dd0`; **built locally and not published to a registry**.
- Final strict consumer JAR SHA-256: `0f0752688005ccfe00ebc62fbe62feea5ca2b70891165207f1aa2eef5fc80b31`.
- Final strict runtime: `codex-yuheng-mes-p2-20261125-final-mysql` loopback `14825`, `codex-yuheng-mes-p2-20261125-final-redis` loopback `16825` / Redis DB 1, schema `yuheng_demo_mes_p2_finalstrict`, app `48228`. The first launch attempt used the default shared Redis port because an unsupported environment variable was supplied; Redis rejected authentication (`WRONGPASS`), no shared Redis key was written, the process exited, and the schema was recreated before retrying with explicit Spring Redis CLI properties. Final cold install/restart evidence uses only the dedicated service and finalstrict schema.
- Runtime versions: Java 21.0.11, Maven 3.9.9, Node 22.23.2, pnpm 11.25.0, MySQL 8.0.33, Redis 7.2.17, Liquibase 4.31.1.
- The earlier `finalverify` runtime used the same dedicated container names and loopback ports 14825/16825, schema `yuheng_demo_mes_p2_finalverify`, and application port 48227. It is historical; the final strict runtime above uses `finalstrict` / 48228. Shared services were not used for the successful isolated verification.

## Mapping and dependency wiring

The consumer was initialized using `tools/template_update.py` and `docs/template-mes-mapping.example.json`. It maps 1,541 MES files. The reviewed wiring registers the MES changelog, `../views/mes/**/*.{vue,tsx}` dynamic components and removes the isolated demo's `/admin-api/mes/**` placeholder. Mapped source/consumer files were compared by SHA-256: 1,541 present, no mismatches.

Focused contract tests covered the mapping declaration, MES safe string title keys, and barcode key types (3 passed). The initial final-consumer tsconfig still loaded synthetic `src/shims/yuheng-compat-*.d.ts` declarations and excluded archived Core compat files; that earlier typecheck is superseded and is not evidence for this disposition. The corrected final consumer removes those shim files and exclusions, has no Core compat path remaps, and includes `node_modules/yuheng-ui/compat/types/{global,auto-imports,components}.d.ts`. It explicitly declares `axios@1.16.0` and `vue-types@6.0.0`, both imported directly by archived Core compat source. The local Core archive was supplied using the pnpm workspace override while retaining the fixed manifest version.

## Build verification

Commands and results in the final isolated consumer:

```text
pnpm typecheck
exit 0; strict vue-tsc over MES, all consumer pages, and the actual Core compat source/declarations; no synthetic consumer shim or Core source exclusion

pnpm build
exit 0; Vite transformed 4,399 modules

YUHENG_UI_PACKAGE=/Users/huhua/study/ai/yuheng/yuheng-core/yuheng-ui/vendor/yuheng-ui-0.1.0-SNAPSHOT.tgz \\
  mvn -o -pl yuheng-demo-server/yuheng-demo-server-bootstrap -am package
BUILD SUCCESS; 40 tests, 0 failures, 0 errors, 0 skipped; final JAR SHA-256 `0f0752688005ccfe00ebc62fbe62feea5ca2b70891165207f1aa2eef5fc80b31`
```

The large-chunk advisory remains from the existing Vite bundle. The final consumer copy installed the final tarball and directly declared the dependencies imported by its compat source. Isolated consumer package/workspace edits were not copied into the templates repository. The Core UI full test suite passed 38 files / 141 tests, including the expanded real consumer strict test; Core `pnpm typecheck` is not claimed.

## Liquibase cold install and restart

The final strict JAR command was:

```text
YUHENG_DB_HOST=127.0.0.1 YUHENG_DB_PORT=14825 YUHENG_DB_NAME=yuheng_demo_mes_p2_finalstrict \
YUHENG_DB_USERNAME=<task-local-user> YUHENG_DB_PASSWORD=<omitted> \
YUHENG_REDIS_PASSWORD=<task-local-password> java -jar yuheng-demo.jar \
  --server.port=48228 --spring.profiles.active=local \
  --spring.data.redis.host=127.0.0.1 --spring.data.redis.port=16825 \
  --spring.data.redis.database=1 --spring.quartz.auto-startup=false \
  --yudao.captcha.enable=false --yudao.security.mock-enable=false
```

Cold install into the freshly created schema completed successfully: 379 total changesets, 320 by `yuheng-template-mes`, 133 MES tables, 2,177 MES columns, and initially zero unit-measure rows. The same final JAR was stopped and restarted against that same schema. Restart log reported `Run: 0`, `Previously run: 379`; `/v3/api-docs` returned HTTP 200. SQL after restart retained 379 / 320 / 133 / 2,177.

The older schema `yuheng_demo_mes_p2_final` was rechecked at 379 total / 320 MES changesets, 133 tables and zero active units. It had been started before the mock-auth property was corrected, so its earlier API result is not used as real-auth evidence. The final strict runtime documented here is `finalstrict` on port 48228 and uses the correct `yudao.security.mock-enable=false` property.

## API, authorization, SQL, and desktop flow

Representative page: MES unit measures at `/mes/md/unit-measure`, controller route `/mes/md/unit-measure`, permissions `mes:md-unit-measure:{query,create,update,delete}`. A fresh admin login on the final runtime succeeded with business code 0; access tokens are not retained.

Sanitized final API trace:

```text
POST /admin-api/system/auth/login                              HTTP 200, code 0
POST /admin-api/mes/md/unit-measure/create                     HTTP 200, code 0
GET  /admin-api/mes/md/unit-measure/get                        HTTP 200, code 0
PUT  /admin-api/mes/md/unit-measure/update                     HTTP 200, code 0
GET  /admin-api/mes/md/unit-measure/page (name filter)          HTTP 200, code 0
DELETE /admin-api/mes/md/unit-measure/delete                   HTTP 200, code 0
GET  /admin-api/mes/md/unit-measure/get (after delete)          HTTP 200, code 0, data null
GET  /admin-api/mes/md/unit-measure/page (anonymous)            HTTP 200, business code 401
```

On the final strict JAR, an authenticated real account completed API create/get/update/filtered page/delete/get-after-delete; every business code was 0, post-delete detail was null, and SQL recorded `deleted=1` with zero active probe rows. A separate disposable real account was assigned only the unit-measure page and `mes:md-unit-measure:query` menu IDs through supported system APIs. Its role was an ordinary role, not `super_admin`; query succeeded. A valid complete create request returned business code 403; before/after SQL both showed zero active probe rows. Anonymous access returned business code 401. Credentials and access tokens were not retained. Sanitized event and SQL evidence is committed in `mes-finalstrict-api-permission-sql.txt`.

After the same final JAR restarted, the authenticated desktop workflow was repeated from the home page: open MES unit measures, create, edit, search by the edited name, confirm delete. The UI showed “新增成功”, “修改成功”, “删除成功” and then “暂无数据”. SQL confirms `MES-P2-STRICT-DESKTOP-20261125` has one row with `deleted=1`, zero active rows, and Liquibase remains 379 total / 320 MES changesets. The browser screenshot was observed in-session but was not exported; durable desktop action/result and SQL evidence is committed in `mes-finalstrict-desktop-runtime.txt`. The older `mes-unit-measure-desktop.jpg` is historical local evidence and is not represented as a screenshot of this final strict JAR.

## Remaining limits

- The upstream MES test SQL covers only 33 of 133 current MES entities. Exact production field lengths/defaults, remaining index coverage, initialization data, cross-module dependencies, and production MySQL source/provenance review remain incomplete. This record does not approve production migrations.
- The representative API/UI workflow is bounded to unit measures; no broad MES production-order workflow is claimed. Complex manufacturing processes remain P3.
- The corrected full-consumer strict `pnpm typecheck`, Vite build, and Maven bootstrap package passed for the isolated final consumer; this does not change the template migration matrix status.
- Local Core archive was not published to a registry.

## Cleanup

After final verification, stopped only task-owned Java processes on ports 48228, 48227, and 48225 (PIDs 59343, 52822, and 49750) and removed only `codex-yuheng-mes-p2-20261125-final-mysql` / `codex-yuheng-mes-p2-20261125-final-redis`. Final `docker ps` showed only the pre-existing shared `mysql8` (`127.0.0.1:3306`), `redis` (`127.0.0.1:6379`), and `codex-qc-schema-mysql` (`127.0.0.1:51045`) containers. Ports 48225, 48227, and 48228 had no task-owned listeners. The disposable schema and Redis database were contained in the removed task containers. Sanitized final cold/restart log excerpts and desktop/SQL evidence are committed in `mes-finalstrict-runtime-excerpt.txt` and `mes-finalstrict-desktop-runtime.txt`.
