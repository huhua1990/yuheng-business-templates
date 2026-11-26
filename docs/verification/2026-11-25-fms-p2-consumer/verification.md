# FMS P2 Clean Consumer Verification

Date: 2026-11-25 (Asia/Shanghai)
Work ID: `YH-20261125-FMS-P2`
Specification: [FMS consumer specification](../../specs/2026-11-25-fms-p2-consumer.md)
Plan: [FMS consumer plan](../../plans/2026-11-25-fms-p2-consumer.md)

**Disposition: BLOCKED.** Mapping, actual local Core compat strict typecheck, frontend/backend builds, isolated MySQL cold install/restart, and basic authenticated account-set operations have evidence. Account-set initialization fails because the complete product-compatible subject tree is absent. No substitute subject data was inserted. The migration matrix remains `generated-pending-verification`; neither full FMS consumption nor production migration delivery is approved.

## Sources, versions and artifacts

- Template repository baseline: `64ea8b92c482833ee89363cee4256c61e01210e5`; existing working-tree changes preserved.
- Clean Demo baseline: `cb9f770c0aeea9411382ceb047ceff6a40e00338`; disposable consumer `/private/tmp/yuheng-fms-p2-clean-consumer.ythaWn/consumer`. Initial Git status was empty.
- Core baseline: `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`. Governance `0.2.0`; knowledge `0.1.0`.
- Actual UI archive: `/Users/huhua/study/ai/yuheng/yuheng-core/yuheng-ui/vendor/yuheng-ui-0.1.0-SNAPSHOT.tgz`; version `0.1.0-SNAPSHOT`; SHA-256 `e3d54b2b85497e6b319b7e92f316469c2731eac2d5b138fc33a0e3d3402d6dd0`. **Built locally; not published to a registry.**
- Final JAR SHA-256 `c3e0ef9a257498ee4b107ea3d97ddf765e657cecaa7b9119522f86cff9937823`.
- Java 21.0.11, Maven 3.9.9, Node 22.23.2, pnpm 11.25.0, TypeScript 6.0.3, vue-tsc 3.2.8, Vite 8.1.4, Liquibase 4.31.1, MySQL 8.0.33.
- [Build metadata](versions-build.json) records versions and the strict consumer boundary.

## AC-1 / T-1: Skill initialization and wiring — PASS

Used the business-template migration Skill and actual mapping tool:

```sh
python3 tools/template_update.py \
  --template-root /Users/huhua/study/ai/yuheng/yuheng-business-templates \
  --consumer-root /private/tmp/yuheng-fms-p2-clean-consumer.ythaWn/consumer \
  --mapping docs/template-fms-mapping.example.json \
  --record-state /private/tmp/yuheng-fms-p2-clean-consumer.ythaWn/fms-template-state.json

python3 tools/template_update.py \
  --template-root /Users/huhua/study/ai/yuheng/yuheng-business-templates \
  --consumer-root /private/tmp/yuheng-fms-p2-clean-consumer.ythaWn/consumer \
  --mapping docs/template-fms-mapping.example.json --apply
```

The final independent `build_state` comparison found **376 mapped files, zero missing files, zero transformed SHA-256 mismatches**. Per-file evidence is in [mapping-final-state.json](mapping-final-state.json).

Consumer wiring registers the FMS changelog and `../views/fms/**/*.{vue,tsx}` route components, uses mapped Mapper resources, declares Aviator via the Core BOM (5.4.4) and `lombok.accessors.chain=true`, and declares `dayjs`, `@element-plus/icons-vue`, `axios@1.16.0`, and `vue-types@6.0.0`. Axios and vue-types are direct imports of archived Core compat source.

The disposable Demo contained a dangling CRM changelog include and an FMS disabled placeholder handler. Removed those only in the disposable consumer to execute the real FMS migration/controller. They are fixture differences, not permanent FMS source changes.

## AC-2 / T-2: Actual archive builds — PASS with recorded consumer prerequisite

All five synthetic `src/shims/yuheng-compat-*.d.ts` files were removed. The final tsconfig contains only the `@/*` alias, includes archived Core compat global/auto-import/component declarations, and has no Core compat remaps or source exclusions. The existing `skipLibCheck=true` setting remains. The manifest retains `yuheng-ui: 0.1.0-SNAPSHOT`; the pnpm workspace override resolves the actual local archive.

A pre-existing Member page mapped a general dictionary value union into a string tab key. The disposable consumer changes `value: dict.value` to `value: String(dict.value)` in `UserAftersaleList.vue`. No Member or FMS runtime source fix from this diagnostic was copied into the permanent repositories. The strict whole-consumer pass depends on this recorded consumer prerequisite.

Commands executed in the disposable consumer:

```sh
cd yuheng-demo-ui
pnpm typecheck
pnpm build

cd ..
YUHENG_UI_PACKAGE=/Users/huhua/study/ai/yuheng/yuheng-core/yuheng-ui/vendor/yuheng-ui-0.1.0-SNAPSHOT.tgz \
  mvn -o -pl yuheng-demo-server/yuheng-demo-server-bootstrap -am package
```

Results: strict vue-tsc exit 0; production Vite exit 0 with **3,759 modules**; final Maven UI hook also ran vue-tsc/build and returned **BUILD SUCCESS, 40 tests, 0 failures, 0 errors, 0 skipped** at 12:55:27 +08. These are the existing bootstrap tests; the business module reported no tests, so no FMS-specific automated behavior-suite pass is claimed. See [build-excerpt.txt](build-excerpt.txt).

The zsh wrapper attempted `status=$?` after Maven and returned 1 because `status` is readonly. Maven's completed reactor summary, test result and final JAR were independently checked. Earlier checks using a cached registry package and synthetic shims are superseded by this actual-archive result.

## AC-3 / T-3: Final cold install and restart — PASS

Dedicated resources: `codex-yuheng-fms-p2-20261125-mysql` on `127.0.0.1:14926`, `codex-yuheng-fms-p2-20261125-redis` on `127.0.0.1:16926` (DB 1), application port 48229. No shared database was used.

The initial final-JAR migration applied 95 changesets but application startup then failed because Redis had no password while the client sent AUTH. A later start with a password succeeded and observed 0 run / 95 previous. Those runs are historical; successful empty-schema startup and restart were subsequently verified with the final configuration below.

```sh
YUHENG_DB_HOST=127.0.0.1 YUHENG_DB_PORT=14926 \
YUHENG_DB_NAME=yuheng_demo_fms_p2_finalclean \
YUHENG_DB_USERNAME=<task-user> YUHENG_DB_PASSWORD=<omitted> \
YUHENG_REDIS_PASSWORD=<omitted> \
java -jar yuheng-demo-server/yuheng-demo-server-bootstrap/target/yuheng-demo.jar \
  --server.address=127.0.0.1 --server.port=48229 --spring.profiles.active=local \
  --spring.data.redis.host=127.0.0.1 --spring.data.redis.port=16926 \
  --spring.data.redis.database=1 --spring.quartz.auto-startup=false \
  --yudao.captcha.enable=false --yudao.security.mock-enable=false \
  --logging.file.name=/dev/null
```

The empty `yuheng_demo_fms_p2_finalclean` schema cold-installed **95 total / 36 FMS changesets**, **30 FMS tables / 494 columns**, with every FMS table empty. Application startup completed at 13:20:44 +08; `/v3/api-docs` returned 200 with 705 paths including the actual account-set controller. The process was stopped, and the same JAR/schema restarted successfully at 13:21:04 +08 with **0 run / 95 previously run**. All inventory counts and zero-row baselines were unchanged.

The launch wrapper asserted readiness, schema counts and both Liquibase summaries and exited 0; both Java processes were stopped. See [cold-restart.json](cold-restart.json), [cold excerpt](runtime-cold-excerpt.txt) and [restart excerpt](runtime-restart-excerpt.txt). This fresh schema was separate from the earlier API/desktop schema `yuheng_demo_fms_p2_clean`; both used the same final JAR.

## AC-4 / T-4: Basic account-set API/SQL/desktop — PARTIAL; initialization BLOCKED

Real admin login with mock auth disabled succeeded. Anonymous detail returned business code 401. On `yuheng_demo_fms_p2_clean`, account-set create/list/get succeeded, SQL retained the creator's account-user relation, and the desktop edited company name was read back through the real detail API.

The packaged production UI was used at `/fms/config/account-set` after normal home/menu initialization. The list displayed the API-created account set. The desktop edit form saved the changed name, and the refreshed list displayed it. The initialization form rendered the expected standard, currency, period and subject-code rule; two submissions reached the real controller. Console errors reported the missing subject; no lasting visible error message was observed. Therefore no clean-console or complete initialization UI pass is claimed.

Initialization with a complete valid request returned HTTP 200, business code **1052105025**:

```text
结账模板【daily-travel-reimbursement】所需科目【560107】不存在
```

A separate authenticated initialization probe captured all **30 table row counts and a full FMS row-data dump hash before/after**. Counts matched, and both row-data SHA-256 values were `d3bfb045bdd7e67757c2e0030814d3089371a316a96dd07c0a549734d91fc445`. The account set remained `initialized=false`; subject/template/currency/closing tables remained empty. This verifies rollback without seeding fabricated subjects.

Evidence:

- [API and SQL runtime](api-sql-runtime.json): six independently repeated authenticated/anonymous/init requests, schema inventory and before/after snapshots.
- [Desktop events](desktop-events.json), [desktop state](desktop-state.txt), [sanitized request completion trace](desktop-server-requests.txt).
- [Desktop screenshot](fms-account-set-desktop.jpg): edited account-set list, still uninitialized. Desktop create was not repeated in this clean-consumer session; the historical prior FMS run has separate create/list evidence.

Browser network response capture was not retained for this run; the record uses actual server completion paths, console output, visible desktop state and independent API/SQL verification. Ordinary-role and cross-tenant account-set isolation were not exercised in this run. No seed-password-unchanged comparison is claimed for this new run; that check belongs to the separately recorded historical FMS run.

## Source blocker and scope

The [authoritative-source audit](../2026-11-25-fms-subject-source-audit.md) checked the Ministry of Finance's 66-code numbered chart, upstream/current source and historical SQL. It does not supply the complete product detail tree: 22 of 32 distinct preset subject references are not exact official chart entries. Required next input is a complete versioned code/name/parent dataset with an authoritative owner/source and permission to package it.

The follow-up located the vendor's official `fms.sql.zip` distribution anchor. Its current Knowledge Planet topic requires login in the available browser session; no attachment or member entitlement was obtained, and the archive's contents/version/permission remain unverified. [official-source-followup.json](official-source-followup.json) records the actual current anchor and HTTP hashes. This is a concrete acquisition lead, not proof that the required tree is complete.

The official standard's allowance for enterprise-defined details does not define this product's required detail names/hierarchy. No guessed subject rows were created. Initialization success, voucher/closing business workflows and complete FMS consumption remain unverified. Source/constraint/index completeness remains outside this consumer pass.

## AC-5 / T-5: Evidence, self-review and cleanup

This report separates mapping/build/runtime passes from the blocked initialization criterion, records the consumer-only prerequisite and historical failures, and retains matrix pending status. The final goal is consolidated in [remaining P2 goal](../../plans/2026-11-25-remaining-p2-goal.md).

Final document/JSON/link checks, template regression results and exact task-resource cleanup are recorded in [final-checks.json](final-checks.json) and [cleanup.json](cleanup.json). The raw `template-tests.txt` log referenced by `final-checks.json` is retained locally as an untracked file. The fresh template suite passed 134 tests; this covers repository regression contracts, not a full FMS business test suite. Task Java processes and Vite were stopped, both exact task containers removed, and ports 48229/5191/14926/16926 verified free. Shared `mysql8`, `redis`, `codex-qc-schema-mysql` and unrelated Java PID 5693 were retained.

Self-review checked this work ID's specification, task/AC coverage, current and pre-existing changes, actual package/type boundary, sanitized artifacts, historical-versus-final runtime distinctions and local links. AC-1/2/3/5 have bounded evidence; AC-4 initialization remains BLOCKED. The missing authoritative subject dataset is the material outstanding finding. Desktop create, ordinary-role/cross-tenant account-set checks and browser response capture were not newly proven and are explicitly limited above.

Credentials, access tokens, password hashes and raw login/SQL parameters are not included in this evidence directory. No commit, push, registry publication or shared database write was performed.

## Goal blocked audit

The complete-subject-data blocker persisted through three consecutive observed goal turns. The final recheck found no official archive or new source/use input in the accessible Yuheng workspace; existing task ports remain free and shared containers remain running. Independent evidence repair and consumer checks are complete. The full objective remains unachieved and awaits the dataset described in [blocked-audit.json](blocked-audit.json); repeating builds or fabricating subjects cannot close this requirement.

**2026-11-26 Stage Closure Update:** The user has explicitly confirmed that `fms.sql.zip` cannot be provided. Accordingly, obtaining `fms.sql.zip`, logging into Knowledge Planet, or revisiting that download link is no longer a next step. The accurate FMS status is: **basic consumer verification partially passed; complete account-set initialization is blocked by missing authoritative, version-matched, template-authorized subject data.** This blocker is frozen and will only be re-evaluated when new authoritative complete subject data becomes available or the user explicitly approves adjusting the FMS acceptance scope.
