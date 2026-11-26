# HRM P2 strict consumer type gate

Date: 2026-11-24
Work ID: `2026-11-24-hrm-p2-strict-consumer`

## Result

The HRM UI strict consumer type gate passed in the isolated Skill-initialized consumer at `/tmp/yuheng-hrm-strict-20261124`. The full `vue-tsc --noEmit --pretty false` command exited 0 with **0 diagnostics**. The check included all HRM source files, the existing Demo business pages, tests, Vite configuration, and Yuheng UI's published auto-import, global, and component declarations. The consumer used TypeScript strict mode and did not use broad compatibility shims, page exclusions, or filtered diagnostics.

The temporary consumer's platform compatibility shim directory was removed. Its `tsconfig.json` retained only the application `@/*` alias and included the package's own declaration entrypoints. `src/yuheng-compat-env.d.ts` imports the package's auto-import and component declaration files and references its global declaration. The existing Member after-sale page's known `getStrDictOptions` template fix was applied selectively in the temporary consumer, preserving the page in the full project check. HRM pages were registered in the temporary consumer's business view registry and covered by a consumer-entry regression test.

## Reproduced Core package issue and repair

The previous HRM check used registry `yuheng-ui@0.1.0-SNAPSHOT` as recorded in the Demo lockfile. That installed package had SHA-256 `cf59be85270246f68434fcac810d88da2e81e6963ef99e63a6ea91bdf616342d`, and its store and tree source hashes differed from current Core source. The current Core strict-consumer test suite had three passing tests but did not import `compat/components/Icon`; importing `IconSelect` into that consumer contract reproduced 12 strict diagnostics in `IconSelect.vue`.

The minimal Core fix adds Element Plus tab context and callback parameter types, types the icon collection map, gives the update event its `void` return, and guards non-string tab names. The strict consumer regression now imports `Icon` and `IconSelect`. After the test first failed with the 12 diagnostics, the focused test passed.

Core UI was built and packed locally from the fixed source. The tarball was SHA-256 `18d3cbb224d3c9efff9567841465a283ce316fb783c4406ab57f8958fbb1c6e2`. Core UI Vitest passed **38 files / 141 tests**; the package-content parity test, boundary check, Vite production build, and declaration build passed. The disposable consumer installed this local archive; installation refreshed dependencies but pnpm returned `ERR_PNPM_IGNORED_BUILDS` due the host's ignored-build policy. Direct TypeScript, Vitest, and Vite binaries ran successfully using the linked dependencies.

## Consumer verification

| Check | Result |
| --- | --- |
| Full strict `vue-tsc --noEmit --pretty false` | PASS, 0 diagnostics |
| Isolated consumer Vitest | PASS, 4 files / 21 tests |
| Vite production build | PASS, 4062 modules transformed |
| Core UI Vitest | PASS, 38 files / 141 tests |
| Core UI package build and declarations | PASS |
| Core UI tarball/source parity | PASS |
| Core UI import boundary | PASS |
| Templates HRM/BPM mapping and update tests | PASS, 24 tests |

## Limits

This proves the consumer against a locally rebuilt Core package archive. The existing registry artifact/lockfile digest remains the older `cf59…` build and was not published or replaced in the registry. No release action was authorized or performed. Production compatibility with the registry coordinate requires the fixed Core artifact to be distributed through the normal release process.

This closes only HRM's strict UI type gate. The HRM migration matrix remains `generated-pending-verification` because mapper-index coverage, initialization boundaries, and migration source/constraint review remain outstanding. Prior HRM API/SQL, Liquibase, and desktop runtime evidence was retained rather than repeated.

No production Demo files, databases, user credentials, or shared services were modified. The disposable consumer and diagnostics were isolated under `/tmp`.
