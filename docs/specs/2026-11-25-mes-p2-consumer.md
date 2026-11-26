# MES P2 Consumer Specification

```yaml
workId: YH-20261125-MES-P2
stage: delivery
spec: FROZEN
prototype: NOT_REQUIRED
plan: FROZEN
confirmation: User authorized the complete remaining P2 consumer acceptance and an isolated consumer; this scope instantiates that authorization.
implementationAllowed: true
codeVersion: 64ea8b92c482833ee89363cee4256c61e01210e5
consumerVersion: cb9f770c0aeea9411382ceb047ceff6a40e00338
coreVersion: c3c6d648239171e5c4db65a41d7bc611d4fe73f9
governanceVersion: 0.2.0
knowledgeVersion: 0.1.0
```

## Scope

Initialize MES in a clean isolated consumer using the business-template migration skill and mapping tool. Include all current MES backend, frontend, MyBatis XML and Liquibase sources, and declare direct dependencies and integration points. Use versioned Core artifacts, never the Core source tree as a runtime dependency. The existing module UI is the accepted design; no new interface is designed.

Use task-specific MySQL, Redis, application and browser endpoints. Do not write any shared database or cache. Preserve existing working-tree changes and consumer customizations. Complex manufacturing workflows and external equipment remain P3. Keep the migration matrix status `generated-pending-verification`; a consumer pass does not establish production DDL provenance.

## Requirements and Acceptance Criteria

- REQ-1 / AC-1: Inventory MES source, dependencies, resources, menu and permissions; initialize via a reviewed mapping, record preview, conflicts, and mapped source/target hashes.
- REQ-2 / AC-2: Register the MES changelog and frontend routes, remove the disabled MES placeholder in the isolated fixture, and pass frontend strict typecheck and production build, backend tests and bootstrap package.
- REQ-3 / AC-3: Cold-install the final package on dedicated MySQL and restart against the same schema; record changeset counts, table inventory, initial rows and runtime configuration.
- REQ-4 / AC-4: Exercise authenticated, permission-bound representative MES API, SQL and desktop operations using the actual source contract. Document tenant handling and observable mutations and capture reproducible evidence.
- REQ-5 / AC-5: Record source revisions, versions, commands, actual results, limitations and cleanup. Identify any Core local archive as unpublished. Do not claim production schema delivery.

## Change and Failure Boundaries

Only the MES mapping, associated focused tests, evidence/plan/matrix documents, and necessary source or Core compatibility fixes supported by failing tests are in scope. Consumer wiring and fixtures remain in the disposable consumer. No data deletion or mutation outside explicitly created isolated resources is allowed. If source ownership, production DDL, dependencies or a real business contract cannot be established, preserve the failure and continue independent investigation without inventing a replacement.
