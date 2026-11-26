# FMS P2 Consumer Plan

`workId`: `YH-20261125-FMS-P2`

Specification: [`docs/specs/2026-11-25-fms-p2-consumer.md`](../specs/2026-11-25-fms-p2-consumer.md), frozen under the user's full P2 authorization.
Consumer `cb9f770c0aeea9411382ceb047ceff6a40e00338`; template `64ea8b92c482833ee89363cee4256c61e01210e5`; Core `c3c6d648239171e5c4db65a41d7bc611d4fe73f9`; governance `0.2.0`; knowledge `0.1.0`.

| Task | AC | Action and verification | State |
|---|---|---|---|
| T-1 | AC-1 | Initialize clean consumer using `template_update.py`; inspect mapping, dependencies, routes/changelog, conflicts and SHA-256 parity. | Complete: 376 mapped files, no missing files or transformed hash mismatches. |
| T-2 | AC-2 | Use the actual local Core archive with consumer shims/remaps/exclusions removed; run strict typecheck, Vite build and Maven bootstrap package/tests. | Complete with recorded disposable Member string-key prerequisite: actual local archive, no compat shims/remaps/exclusions; vue-tsc and 3,759-module Vite build passed; Maven BUILD SUCCESS with 40 tests. |
| T-3 | AC-3 | Build final JAR; install and restart on task-owned MySQL/Redis; record FMS changesets, tables, columns and empty-row baseline. | Complete: final JAR SHA-256 `c3e0ef9a257498ee4b107ea3d97ddf765e657cecaa7b9119522f86cff9937823`; final empty schema cold-started 95 total / 36 FMS changesets, 30 tables / 494 columns, all FMS tables empty; same JAR/schema restart 0 run / 95 previous. |
| T-4 | AC-4 | Run authenticated account-set API/SQL and real desktop account-set create/list/detail; attempt initialization without invented subject data and verify rollback if blocked. | BLOCKED for complete initialization: authenticated create/list/detail and desktop list/edit persisted; initialization returned 1052105025 for missing 560107; all 30 table counts and complete row-data hashes unchanged. No complete authoritative subject tree available. Desktop create remains prior-run evidence, not a new clean-consumer action. |
| T-5 | AC-5 | Persist sanitized evidence, update FMS matrix reason without promoting status, validate JSON/docs and remove exact task resources. | Complete: evidence, final-check and cleanup records persisted; 134 template tests, JSON/link checks and diff formatting passed. Only exact task processes/containers removed; shared services and unrelated Java retained. |

The Ministry of Finance 2013 chart is authoritative for 66 numbered accounts only. Product-compatible detail codes/names/parent mapping and permission to package a complete FMS subject dataset are still required for initialization acceptance. If unavailable, report AC-4 `BLOCKED`, preserve all concrete consumer evidence, and leave migration status pending.

## 2026-11-26 Stage Closure Update

The user has explicitly confirmed that `fms.sql.zip` cannot be provided. Accordingly, obtaining that ZIP, logging into Knowledge Planet, or revisiting the same download entry is no longer a next step, and no synthetic or expanded subject data will be added. FMS status is: **basic consumer verification partially passed; complete account-set initialization is blocked by missing authoritative, version-matched, template-authorized subject data.** This blocker is frozen and will only be re-evaluated if new authoritative complete subject data becomes available or the user explicitly approves adjusting the FMS acceptance scope.
