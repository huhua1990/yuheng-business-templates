# BPM P2 consumer verification

Date: 2026-11-24

The BPM template was initialized in a clean isolated Yuheng consumer. The consumer frontend typecheck and production build passed; the backend clean test and bootstrap JAR packaging passed. No changes were made to the formal `yuheng-demo` checkout for this run.

Liquibase cold-installed 67 changesets in schema `yh_bpm_p2_20261124defghijkl`, including `bpm-schema-001` through `bpm-schema-008`. A restart kept the same 67/8 counts. A separate schema with a pre-existing `bpm_category` halted at the BPM precondition. The isolated MySQL/Redis containers were removed, and all four probe ports were closed.

The API/SQL probe created and updated a process category and user group, deployed and started a process, observed its todo and manager entries, approved its task, and verified the completed history rows with no remaining runtime execution or todo. Desktop checks passed for category filtering/reset, group list, process-instance manager, and the empty todo state after approval. Recorded page requests returned HTTP 200; browser errors and failed requests were empty.

| Check | Result |
| --- | --- |
| Frontend typecheck and build | PASS |
| Backend clean test and bootstrap JAR | PASS |
| Cold install | 67 total changesets, 8 BPM changesets |
| Restart stability | PASS, counts unchanged |
| Existing-table precondition | PASS, startup halted |
| Category and user-group API/SQL | PASS |
| Process deploy/start/todo/approve/done and manager API/SQL | PASS |
| Desktop representative pages | PASS |
| Browser request failures and errors | None |
| Isolated runtime cleanup | PASS |

The migration remains `generated-pending-verification`. Third-party DDL redistribution permission is unresolved and the remaining column constraints have not completed review. This consumer result does not authorize production use of the migration.

The JSON files in this directory contain only the selected evidence fields and omit temporary passwords and private runtime state. Browser screenshots:

- `browser-category.png`
- `browser-group.png`
- `browser-instances.png`
- `browser-todo.png`
