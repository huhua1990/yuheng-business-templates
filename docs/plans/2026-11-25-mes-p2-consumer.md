# MES P2 Consumer Plan

`workId`: `YH-20261125-MES-P2`

Specification: [MES P2 consumer](../specs/2026-11-25-mes-p2-consumer.md), frozen under the user's full P2 authorization.
Consumer `cb9f770c0aeea9411382ceb047ceff6a40e00338`; template `64ea8b92c482833ee89363cee4256c61e01210e5`; Core `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`; governance `0.2.0`; knowledge `0.1.0`.

| Task | AC | Action and verification | State |
|---|---|---|---|
| T-1 | AC-1 | Inventory full MES backend, UI, XML, dependencies, source lineage and representative flow; add a mapping-contract test, observe failure, then add mapping. Run focused MES mapping/type tests. | Complete |
| T-2 | AC-1, AC-2 | Create a clean consumer at the recorded baseline; preview and apply only reviewed additions; wire module routes and changelog. Compare source/target hashes for all mapped files. | Complete: the tool protected newly copied untracked targets from overwrite, so the reviewed source delta was synchronized manually; all 1,541 mapped file hashes match. |
| T-3 | AC-2 | Run strict UI typecheck, Vite build and Maven package; resolve MES-owned type issues and isolate failures from Core. | Complete: corrected consumer strict typecheck passed against actual archived Core compat declarations with no consumer shims or Core source exclusions; Vite transformed 4,399 modules; Maven bootstrap package passed 40 tests. Core UI suite passed 38 files / 141 tests. |
| T-4 | AC-3 | Run the final JAR with dedicated MySQL/Redis and loopback ports; record cold Liquibase changesets, 133 MES table inventory and empty rows, then restart the same schema and check zero new changesets. | Complete: final strict JAR SHA-256 `0f0752688005ccfe00ebc62fbe62feea5ca2b70891165207f1aa2eef5fc80b31`; cold install 379 total / 320 MES changesets, 133 tables / 2,177 columns; same JAR restart 0 run / 379 previously run. |
| T-5 | AC-4 | Derive one representative workflow from controller/service/mapper and menu source; verify authorization, authenticated API, SQL persistence and logical deletion, and desktop create/edit/search/delete with durable evidence. | Complete: real admin CRUD and SQL soft delete; real query-only role page allowed and create denied with 403 and unchanged SQL; anonymous page 401. The final strict JAR desktop flow completed create/edit/filter/confirmed delete; sanitized server trace and SQL result are persisted in `mes-finalstrict-desktop-runtime.txt`. |
| T-6 | AC-5 | Record command results, hashes, versions, limits and cleanup in `docs/verification/2026-11-25-mes-p2-consumer/verification.md`; update matrix without changing pending status. Run JSON validation, template suites and `git diff --check`. | Complete: evidence includes final local Core archive/JAR hashes, runtime versions, exact cleanup, and remaining production schema review. Template regression and JSON/diff checks passed. Matrix stays `generated-pending-verification`. |

Temporary services, schema and credentials belong only to this run; cleanup occurs after all dependent checks. Failure, missing evidence or incomplete production schema review cannot be marked as passed.
