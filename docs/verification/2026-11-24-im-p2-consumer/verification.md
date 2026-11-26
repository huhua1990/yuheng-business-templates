# IM P2 isolated consumer verification

workId: `YH-20261111-full-source-migration`

This continues the user-authorized P2 order (BPM, OA, HRM strict types, IM, AI/IoT/MES/FMS). The scope is a disposable IM consumer, local versioned Core packages, relational MySQL migrations, representative authenticated API/SQL and desktop operations. LiveKit media transport and external push remain P3. No registry publication or shared-service writes are authorized or performed. Migration delivery status remains separate from P2 consumption.

PHASE_GATE: verification; specification and plan are FROZEN under the existing full-source migration plan and the user's explicit P2 execution instruction. UI design is NOT_REQUIRED because existing template interactions are being verified. Only Modify: this evidence directory, related verification/matrix entries, the disposable consumer, and the narrow Core/IM upload callback type repair documented in Core `docs/plans/2026-11-24-im-p2-file-upload-types.md`. Do Not Modify: existing temporary consumers, shared databases, user changes and historical changesets.

Consumer: `/tmp/yuheng-im-p2-20261124`, cloned clean from the current committed Demo baseline. Governance and knowledge snapshots are those committed with that baseline. Core source is consumed only through built package artifacts.

## Acceptance and tasks

- [x] AC-IM-1 / T-IM-1: Skill mapping preview/init, wiring and direct dependencies.
- [x] AC-IM-2 / T-IM-2: full strict UI typecheck without broad shims, UI tests/build, Maven tests/bootstrap artifact.
- [x] AC-IM-3 / T-IM-3: isolated Liquibase cold install/restart, 18 IM changesets, 17 empty business tables, columns/index inventory.
- [x] AC-IM-4 / T-IM-4: relational IM API success/error/authentication and SQL persistence checks.
- [x] AC-IM-5 / T-IM-5: authenticated representative desktop flow, actual network and console checks.
- [x] AC-IM-6 / T-IM-6: cleanup of only newly created resources, evidence review and matrix update.

## Versions

- yuheng-demo: `cb9f770c0aeea9411382ceb047ceff6a40e00338`
- yuheng-core: `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`
- yuheng-business-templates: `64ea8b92c482833ee89363cee4256c61e01210e5`

Status: **PASS for the scoped IM P2 consumer workflow using a locally rebuilt Core archive.** This does not assert registry distribution or production migration delivery.

## Results and evidence

| Acceptance | Actual verification |
| --- | --- |
| AC-IM-1 | `template_update.py` preview/init exited 0. All 450 mapped source files equal the selectively adapted template. BOM, `sensitive-word`, npm dependencies, IM view registry and unified Liquibase include were connected; the disabled IM fallback was removed only in the fixture. |
| AC-IM-2 | Full strict `vue-tsc --noEmit --pretty false` exited 0 with 0 diagnostics; no broad compatibility shims or page exclusions. Consumer Vitest: 4 files / 20 tests passed. Vite: 3877 modules, build exited 0 with the existing chunk-size warning. Platform import boundary passed. Maven offline `clean package` and final package passed with 40 tests; `-Dexec.skip=true` deliberately bypassed the registry-coordinate packaging gate for this local-archive experiment. |
| AC-IM-3 | MySQL 8.0.33 cold/restart counts: 77/77 total changesets, 18 IM changesets. All 17 IM business tables initially empty; 249 columns and actual indexes inventoried. Core retains ownership of `system_users`. |
| AC-IM-4 | 29 HTTP calls including supported account/role fixture APIs. Business checks covered anonymous authentication, denied manager read/write with unchanged IM table counts, self-friend rejection, recipient-only approval, two friendship rows, private message client-ID idempotency, recipient/outsider pulls, read-position persistence, recall, group members/message/update/dissolve. SQL verified the corresponding state. |
| AC-IM-5 | Headless Google Chrome, 1440×1000. Real password login with the scoped manager role, seeded menu navigation, sensitive-word create/edit/delete and route reload passed. 10 recorded IM API responses: HTTP 200 and business code 0. Page errors, console errors and failed requests: 0. Two task fixture rows finally had `deleted=1`. Screenshot: `desktop-sensitive-word.png`. |
| AC-IM-6 | Historical seed-user password snapshot unchanged. Exact temporary schema and task Redis container removed; app, fixture UI and supplemental preview ports released. Existing shared containers and all prior consumer copies retained. |

Machine evidence: `runtime.json`, `browser.json`, `ui-checks.json`, `versions.json`, and `sql-and-preview.json` are committed alongside this report. Detailed schema column/index inventories and menu seed exports remain in the local verification workspace because their tabular NULL fields fail Git's whitespace check. Original command logs and the replay script are also kept locally rather than committed; the summarized outcomes above are the retained evidence. Source hashes and artifact identity are recorded in `versions.json`; these source checkouts include preserved uncommitted changes, so commit IDs alone do not identify the consumed artifact.

## Type repair and package identity

Core's `updateFile` accepted an untyped `Function` while the actual shared request requires an Axios upload callback. Extending the existing strict consumer regression with the real file API reproduced TS2322. Its callback type now derives from `request.upload`. This exposed two genuine IM TS2345 diagnostics at the media uploader and video input callsites, both produced by the same helper returning DOM `ProgressEvent`; the helper's return type now derives from the public `updateFile` API. The full IM consumer reproducer failed with exactly those two diagnostics before the fix and passed after restoration. Original red/green logs remain in the local verification workspace.

Core UI build/declaration output, import boundary and 38 files / 141 tests passed after rebuilding the tracked local archive. New local tarball SHA-256: `98233183a721ddf1eed174488df5a295faf507d0eb7c59bc220c1a10c5056150`. Installed file API bytes were checked against the source. The earlier HRM archive `18d3…` remains its historical verification artifact.

The fixture additionally declares `axios@1.16.0` and `vue-types@6.0.0`, used by its compatibility forwarding surface. The host pnpm ignored a `package.json` override, briefly resolving the older registry artifact; this failed check is retained in `typecheck-dependencies-wired.log`. The final fixture uses an explicit local-archive override in `pnpm-workspace.yaml`, preserving the declared snapshot coordinate and recording the actual archive in the lockfile. No registry artifact was published or replaced.

## Fixture baseline correction

The committed Demo baseline includes a CRM Liquibase entry but no CRM changelog files. The first cold-start attempt halted on the missing CRM include before running migrations. The isolated IM fixture removes only that unresolved CRM include; it retains the existing Member/ERP baseline, all UI pages, and all IM resources. Formal Demo remains unchanged. Failure evidence and verified cleanup are preserved in `failure-cold-missing-baseline-crm/`. This is a fixture baseline issue, not an IM business pass.

The next attempt applied 77 changesets but used an unavailable `/actuator/health` readiness endpoint; it was stopped and cleaned, with evidence in `failure-readiness-actuator-unavailable/`. The final runner waits for the actual application's startup message and listening port. Browser attempts separately exposed an inaccessible named-dialog locator, a form-detail loading race, and intermittent static resource connection resets in the Python fixture server. These failed attempts are preserved in the three `failure-desktop-*` directories. The passing desktop run served the same final `dist` through Vite preview at port 48333; that supplemental process was separately stopped and checked in `sql-and-preview.json`. The reusable runner now uses Vite preview from the outset.

## Limits and self-review

LiveKit media connections, WebSocket delivery, external push, exhaustive permissions/tenants and concurrency remain unverified P3 scope. The representative manager page exercises the relational API; it does not assert a real message transport channel. Source/constraint provenance, all Mapper index coverage and initialization review remain open, so the IM migration stays `generated-pending-verification`. No Liquibase changeset was changed in this batch.

The scoped source diff is limited to callback typing in Core and IM, the strict Core consumer regression, the local archive, plans and evidence. The final source and package contracts were checked without suppressing diagnostics; 126 Templates tests passed. This evidence closes the scoped IM consumer workflow and does not mark the entire P2 goal complete.
