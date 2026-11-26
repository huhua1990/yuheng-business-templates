# OA P2 Consumer Verification

`workId`: `YH-20261124-oa-p2-consumer`

## Traceability

- Goal: verify the OA template in a clean isolated Yuheng consumer after the BPM P2 consumer closure.
- Scope: consumer source mapping and dependencies, backend/frontend build, Liquibase cold install and restart, announcement API/SQL, and a desktop representative page.
- Template repository: `64ea8b9` (`/Users/huhua/study/ai/yuheng/yuheng-business-templates`); working tree contained existing BPM changes.
- Consumer baseline: `yuheng-demo` `cb9f770`; worktree `/tmp/yuheng-oa-p2-current-20261124`.
- Framework compatibility: `yuheng-server` and `yuheng-ui` `0.1.0-SNAPSHOT`.
- Consumer governance / knowledge versions: `0.2.0` / `0.1.0`.
- Knowledge metadata: `/Users/huhua/study/ai/yuheng/yuheng-core/ai-knowledge-core/metadata.json`, version `0.1.0`, tracks `server`, `ui`, `data`.
- Authorization: user's P2 sequence message in this task; no business behavior or template runtime changes were made for OA.
- Disposable services only: MySQL 8.0.33 at `127.0.0.1:14773`, Redis at `127.0.0.1:16773`, backend at `127.0.0.1:48081`, Vite at `127.0.0.1:4173`.

## Acceptance Results

| AC | Result | Evidence |
| --- | --- | --- |
| AC-01 Copy OA and BPM into an isolated consumer and register the consumer changelog | PASS | Isolated consumer contains both modules; the temporary master changelog contains Core, BPM and OA. The pre-existing CRM include was removed only in the disposable consumer because CRM sources were not installed. |
| AC-02 Build the backend consumer | PASS | `mvn -pl yuheng-demo-server/yuheng-demo-server-bootstrap -am clean test` passed earlier in this run; 1,057 backend sources compiled and no business test sources were present. Bootstrap JAR packaging passed with `-Dexec.skip=true` after the frontend production build. |
| AC-03 Build the frontend consumer | PASS | `./node_modules/.bin/vite build` in the isolated UI compiled 3,978 modules. Existing large-chunk warnings remain. |
| AC-04 Strict frontend typecheck | PASS in 2026-11-24 follow-up | The initial registry-package check was blocked by Core compat diagnostics. A separate clean copy using local Core archive `98233183…` passed strict `vue-tsc` with 0 diagnostics and no broad compat shim; see “Strict Consumer Follow-up”. The local archive was not published to the registry. |
| AC-05 Cold-install and restart the consumer database | PASS | Liquibase applied 117 changesets on cold install: 8 BPM, 50 OA (48 schema changesets plus 2 query-index changesets), and 59 Core. On restart, 0 changesets ran and 117 were previously run. The schema contained all 48 `oa_%` tables. |
| AC-06 Exercise representative OA API and SQL behavior | PASS | With the framework's temporary mock-login mode and isolated user ID 1, announcement create/get/update/list/delete returned business code 0. SQL confirmed updated fields, logical deletion of the announcement, and removal of receiver rows. The active announcement and receiver counts ended at 0. |
| AC-07 Inspect a desktop representative OA page | PASS | A disposable Vite config added query-aware compat component transforms and optimized the CommonJS compat dependencies used by login and Element Plus (CryptoJS, qrcode and Day.js plugins). With only the isolated backend active, tenant, permission, dictionary, OA announcement page, and announcement API requests returned HTTP 200. A temporary mock token in the browser was accepted by the isolated backend; the OA announcement menu and permission-controlled actions rendered. Desktop create/detail/update/delete completed through the page; SQL confirmed both test announcements were logically deleted and 0 active rows remained. Browser JS errors were 0. Screenshot: `desktop-announcement.png`. This configuration was diagnostic only and was not merged into the formal Demo. |

## API and SQL Detail

- `GET /admin-api/oa/announcement/published-page?pageNo=1&pageSize=10` with the isolated mock token returned `{code:0,total:0,list:[]}` before test data creation.
- An exploratory filtered list request that also supplied `title` returned HTTP 400. The unfiltered page request succeeded; title-filter behavior remains unverified.
- `POST /admin-api/oa/announcement/create` created announcement ID 1 with type 1 and normal priority.
- `GET /admin-api/oa/announcement/get?id=1` returned the created title.
- `PUT /admin-api/oa/announcement/update` changed title, type, priority and top flag; the published-page API returned the updated row.
- MySQL read-back confirmed the updated announcement row. `DELETE /admin-api/oa/announcement/delete?id=1` returned `{code:0,data:true}`; MySQL then showed `deleted=1`, zero active announcement rows and zero receiver rows.
- The test user had no subordinate receivers, so this run did not exercise receiver creation/read/forwarding behavior.

## Limits and Follow-up

- The disposable dev-server experiment confirms the AutoImport and Components transforms must accept Vite's version query on real pnpm compat paths; otherwise `useLogin.ts` retains global `ref`/`computed`/`unref` and login templates retain unresolved components. The test consumer needed `optimizeDeps.include` entries for `yuheng-ui > web-storage-cache`, `yuheng-ui > qs`, `yuheng-ui > crypto-js`, `yuheng-ui > qrcode`, and the Day.js plugins used by Element Plus. These settings were used only to exercise the current published compat package; no consumer or Core source was changed. The full OA desktop announcement workflow is now verified below. The diagnostic config is not a formal Demo fix and should be promoted only through the normal Core/Demo dependency workflow.
- OA schema cold-install evidence does not establish production schema completeness. The changelog remains `generated-pending-verification` pending trusted source/field constraint review and complete index and initialization review.
- The CRM changelog exclusion is a temporary consumer-fixture adjustment; it is not a template or formal Demo change.
- The clean consumer, mock-login setting, services, credentials and browser pages are temporary test state. This turn stopped the additional Vite servers on 4175-4178 and production preview on 4177; port 4174 was also stopped. The original isolation services remain cleaned as recorded below.

## Self Review

- Scope review: only `template-oa/README.md`, the OA entry in `docs/migration-matrix.json`, the business migration plan, and this OA verification record were changed for OA. Existing BPM template changes were already present at task start and were preserved.
- Validation: `python3 -m pytest -q tests/test_template_mapping_contract.py tests/test_template_update.py` exited 0 (24 passed); `jq empty docs/migration-matrix.json docs/verification/2026-11-24-oa-p2-consumer/runtime-summary.json` exited 0; `git diff --check` exited 0.
- Cleanup: the dedicated MySQL/Redis containers and app processes were stopped, the one-time credentials file was removed, and ports 14773, 16773 and 48081 had no listeners at the original cleanup. Additional Vite processes for ports 4173-4178 were stopped after this turn's UI diagnostics; a final port scan is recorded below.
- Historical gate at the time of this run: strict typecheck and authenticated desktop workflow were BLOCKED. Later desktop closure and strict consumer follow-up are recorded below. OA migration status remains `generated-pending-verification`.

## 2026-11-24 Desktop Follow-up

- Isolated consumer config experiment only: AutoImport `include` accepts `.ts/.js` paths with query strings, matching Vite's real `/@fs/...useLogin.ts?v=<hash>` request. `node scripts/check-compat-auto-import.mjs` verified the Vite `transformRequest` output contains imports for `ref`, `computed`, and `unref`; without the query-aware include, it failed.
- With `optimizeDeps.include` for `yuheng-ui > web-storage-cache` and `yuheng-ui > qs`, plus the existing `yuheng-ui` and compat subpath exclusions, Vite dev rendered the Chinese login form at 4178. Console still reported unresolved `Verify`, `Qrcode`, and `InputPassword` components; tenant endpoint calls returned 502 because backend 48081 was no longer running.
- Production preview rendered the Chinese login form at `/login`; its tenant endpoint calls likewise returned 502. Therefore the result proves visible rendering only, not a usable login, authenticated desktop OA page, permission behavior, or OA UI-to-API workflow.
- This was diagnosis in the disposable consumer and did not modify formal Demo or template runtime code. The remaining Vite compat packaging/component-registration issue must be solved in the supported consumer setup, then retested with isolated backend/DB/Redis active.

## 2026-11-24 Desktop Closure

- The isolated consumer used the existing dedicated MySQL/Redis containers, schema `yuheng_oa_p2_20261124`, and a backend on port 48081. No shared service or formal Demo runtime was used. Vite ran on port 4190 with `VITE_BACKEND_ORIGIN=http://127.0.0.1:48081`.
- The temporary consumer Vite config allowed AutoImport/Components to transform `.pnpm/.../yuheng-ui/compat/**/*.vue` sources with Vite query strings and prebundled compat CommonJS imports plus the Day.js plugin subpaths used by Element Plus. Reproduced browser failures before the adjustment were missing CommonJS defaults for `crypto-js`, Day.js plugins and `qrcode`; with the adjustment the login and authenticated OA route rendered without unresolved login components or browser JavaScript errors.
- At 1440x1000, `/oa/announcement/list` rendered the OA navigation, announcement table, create/update/delete controls and permission-protected actions. `get-permission-info`, dictionary, tenant list, announcement page and detail requests returned HTTP 200. Two separate UI runs created and updated announcements; both were deleted through the confirmation dialog. SQL read-back showed rows 1 and 2 with `deleted=1`, 0 active rows and 2 logically deleted rows. A screenshot captured before cleanup is `desktop-announcement.png`.
- One final scripted replay timed out while waiting for its POST response event; it had already created its row, which was removed with the isolated DELETE endpoint and verified by SQL. This runner timeout is not counted as a pass; the earlier create/update/delete browser run and final cleanup are the passing evidence.
- The diagnostic Vite instances, backend, exact-name MySQL/Redis containers, and temporary credential files were stopped or deleted. Ports 4183-4190, 48081, 14773 and 16773 had no listeners afterward.
- This closes the requested OA desktop representative flow together with the prior backend/frontend build, 159-change-set full-baseline cold/restart evidence, 48-table evidence and the 117-change-set BPM+OA consumer run. OA migration publication remains `generated-pending-verification` until source constraints and migration completeness are reviewed.

## 2026-11-24 Strict Consumer Follow-up

- To isolate the remaining Core compatibility diagnostics, the original OA consumer was copied to `/tmp/yuheng-oa-strict-20261124/yuheng-demo-ui`; the original consumer remained unchanged. The copy installed the locally rebuilt Core UI archive with SHA-256 `98233183a721ddf1eed174488df5a295faf507d0eb7c59bc220c1a10c5056150` through a workspace override. This archive was not published to the package registry.
- The consumer retained every OA, BPM, Member, and other page. Strict TypeScript was enabled, broad compatibility shims, type paths, and page exclusions were removed, and the package's actual declarations were used. The existing Member `getStrDictOptions` source correction was applied only to the isolated consumer copy.
- `pnpm exec vue-tsc --noEmit --pretty false` passed with 0 diagnostics; `pnpm test` passed 4 files / 20 tests; `pnpm build` passed after transforming 4,095 modules. Exact outputs: `strict-typecheck.log`, `strict-vitest.log`, `strict-vite-build.log`; exit codes: `strict-checks.json`.
- This closes the OA strict frontend consumer gate for the identified local Core archive and current isolated source. It does not prove that the registry artifact contains the same fix. OA's overall consumer acceptance remains distinct from migration delivery: source/constraint/index/initialization review is open, and the matrix remains `generated-pending-verification`.
