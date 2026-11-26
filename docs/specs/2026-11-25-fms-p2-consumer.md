# FMS P2 Consumer Specification

```yaml
workId: YH-20261125-FMS-P2
stage: delivery
spec: FROZEN
prototype: NOT_REQUIRED
plan: FROZEN
confirmation: User authorized the complete remaining P2 consumer acceptance in the Yuheng workspace and explicitly requires an authoritative complete FMS subject tree or a recorded blocker.
implementationAllowed: true
codeVersion: 64ea8b92c482833ee89363cee4256c61e01210e5
consumerVersion: cb9f770c0aeea9411382ceb047ceff6a40e00338
coreVersion: c3c6d648239171e5c4db65a41d7bc611d4fe73f9
governanceVersion: 0.2.0
knowledgeVersion: 0.1.0
```

## Scope

Initialize FMS in a clean disposable Yuheng consumer using the business-template migration skill, mapping tool, pinned template and consumer revisions, and the locally built Core UI archive. Validate mapping and dependency declarations, strict frontend typecheck and production build, backend test/package, Liquibase cold install and restart, authenticated account-set API/SQL, and a desktop representative account-set flow.

Use only task-owned MySQL, Redis and application/browser endpoints. Preserve all pre-existing repository changes. Consumer-only fixture wiring stays under `/private/tmp`; do not publish the Core archive or modify shared services. Keep the migration matrix `generated-pending-verification`.

The official Ministry of Finance 2013 Small Enterprise Accounting Standard provides 66 numbered top-level accounts, but does not define the FMS product's detailed subject tree. Do not seed guessed, temporary or synthetic subjects. If an authoritative, versioned and template-authorized complete code/name/parent mapping cannot be verified, record the exact missing evidence and fail the account-set initialization acceptance criterion.

## Requirements and Acceptance Criteria

- REQ-1 / AC-1: Initialize from the FMS mapping; record declared dependencies and consumer integration; compare every mapped source/consumer hash and inspect template differences.
- REQ-2 / AC-2: Exercise real archived Core compat types with no consumer compat shims or Core source exclusions; pass strict typecheck, production UI build, Maven bootstrap package and backend tests.
- REQ-3 / AC-3: Install the final JAR on dedicated MySQL 8.0.33, verify all FMS changesets/tables/columns and row baseline, restart the same JAR/schema and observe zero additional changesets.
- REQ-4 / AC-4: Verify real authentication, FMS account-set create/list/detail and SQL persistence, initialization outcome and transaction rollback; exercise the account-set page through the actual desktop UI and retain sanitized evidence.
- REQ-5 / AC-5: Record revisions, artifact hashes, exact commands/results, runtime versions, limitations, and cleanup. State that the Core archive is local and unpublished. Retain `generated-pending-verification` regardless of consumer outcome.

## Change and Failure Boundaries

Consumer wiring and diagnostic changes remain in the disposable consumer. No subject-template rows may be fabricated or inserted. The CRM include absent from this baseline and FMS placeholder handler may be adjusted only in the disposable consumer when required to reach the actual FMS migration and controller. A missing authoritative subject source blocks AC-4 initialization; it does not authorize replacing the FMS business behavior.
