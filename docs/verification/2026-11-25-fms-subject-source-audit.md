# FMS Standard Subject Source Audit

Date: 2026-11-25 (Asia/Shanghai)

## Disposition

The authoritative 2013 Small Enterprise Accounting Standard source has been found and checked. It defines a 66-code top-level chart, but expressly leaves detailed-subject codes to each enterprise. It therefore does not supply a complete, versioned detail tree compatible with the FMS preset and closing-scheme codes. FMS account-set initialization remains blocked; no subject rows were fabricated or loaded. The migration matrix remains `generated-pending-verification`.

The official vendor's separate `fms.sql.zip` distribution entry has now been located. This narrows the required input to a concrete upstream artifact; it does **not** establish that the unavailable attachment contains the complete compatible tree. The current browser session is redirected to Knowledge Planet login, and access entitlement, attachment content/version and permission to package the data remain unverified.

## Sources and method

- Ministry of Finance Accounting Department notice, *关于印发《小企业会计准则》的通知*, document number 财会[2011]17号, effective 2013-01-01: <http://kjs.mof.gov.cn/zhengcefabu/201111/t20111107_605525.htm>.
- Official attachment *小企业会计准则——会计科目、主要账务处理和财务报表*: <http://kjs.mof.gov.cn/zhengcefabu/201111/P020111118325852734144.pdf>. The downloaded PDF has 85 pages and SHA-256 `5e0b73597f57f3eb4d3a22ffcd5a1043df6ab852e1e852b5fc7212f6dfa17a65`.
- Visually checked pages 1-3 of the attachment, which contain the entire numbered chart (sequence 1-66), and extracted text from all 85 pages for code searches. The introductory chart notes that detailed subjects may be set by each small enterprise and that the listed codes are references; enterprises may determine other subject codes according to their circumstances.
- Upstream repository: `/Users/huhua/study/ai/yuheng/ruoyi-vue-pro`, HEAD `128a0e3bd3847d11b7f2f9e169dd36fce3b0b581`.
- Template repository task baseline: `64ea8b92c482833ee89363cee4256c61e01210e5`; pre-existing working-tree changes were preserved.
- Also searched upstream tracked SQL/JSON/XML/Java, H2 FMS test schema and cleanup, migration history, local original full SQL, subject-template DO/service, all closing JSON presets and `FmsClosingPresetSubjectEnum`.

## Exact compatibility gap

The official chart contains 66 numbered four-digit accounts. It includes top-level `2221 应交税费`, `5601 销售费用`, `5602 管理费用`, and `5603 财务费用`; it does not define the product's detailed descendants or their parent/name mapping.

The 21 closing-template presets use 20 distinct codes; 12 are not exact entries in the official numbered chart: `22210101`, `22210107`, `222102`, `222111`, `222117`, `560101`, `560102`, `560107`, `560110`, `560209`, `560302`, `560303`.

`FmsClosingPresetSubjectEnum` uses 15 distinct codes; 13 are not exact entries: `222101`, `22210104`, `222102`, `222111`, `222113`, `222114`, `222117`, `222121`, `310415`, `540303`, `540310`, `540313`, `6000`.

Across both consumers there are 32 unique codes, of which 22 lack an exact numbered-chart entry. The standard's permission to create detailed accounts does not define the product's required names or hierarchy for those codes. The current template and upstream source also contain no complete `fms_subject_template` dataset; the FMS code enum supplies names for its own codes but is not a complete subject tree, nor does it define all required parent/leaf relationships.

## Runtime impact and provenance

- `FmsSubjectServiceImpl.initializeDefaultSubjects` silently returns when `subjectTemplateMapper.selectList()` is empty.
- Account-set initialization then initializes closing templates and closing schemes, which look up the absent preset accounts and fail. Existing isolated P2 evidence records business code `1052105025` for missing subject `560107`, with all 30 FMS table row counts rolled back to their pre-initialize values.
- Upstream has the subject-template table contract and H2 test DDL, but no seed rows. Git history identifies `0628a46b3c` as FMS consolidation and `152036a7ab` as a report-template seed change; neither provides subject-tree data. The local original full SQL likewise has no subject-template inserts.

## Required next evidence

To pass the FMS condition, obtain a complete product-compatible detail tree with an authoritative owner/source, version, code/name/parent mapping, and clear permission to include the data in the template. Validate all preset references, every closing-scheme enum reference, parent/leaf constraints, and subject-code conversion in a clean isolated consumer and MySQL schema. The Ministry chart is authoritative for the 66 listed top-level accounts but is not sufficient to infer the missing product-specific detail tree. Do not create substitute detail rows or mark FMS initialization passed.

Existing isolated FMS consumer evidence is in `yuheng-demo/docs/verification/2026-11-11-full-source-migration/p2-fms-current-20261124/` and the FMS entry in `docs/migration-matrix.json`.

## Official vendor distribution follow-up (2026-11-25)

- The vendor's *FMS 功能开启* page, <https://doc.iocoder.cn/fms/build/>, links the downloadable label `fms.sql.zip` to <https://t.zsxq.com/57irX> in the current directly fetched HTML. The page restricts SQL use to its member audience. The page's general documentation footer is not treated as permission to redistribute the SQL.
- A cached research response supplied a different short link, which returned 404. The current official page was fetched directly (HTTP 200, SHA-256 `00ac51c9e2c3f30bd36f05e9d23db53b0575d154012d680db6a461778b8298e1`), and the actual attachment anchor was extracted rather than guessing another URL.
- The current short link resolves to Knowledge Planet topic `55522821552524824`. An unauthenticated HTTP request returns an HTML application shell, not a ZIP. The actual browser navigates to `https://wx.zsxq.com/login`; no attachment is visible. No login, member purchase, terms acceptance, ZIP download or access bypass was attempted.
- The vendor's *币别、科目、辅助核算、初始余额* guide, <https://doc.iocoder.cn/fms/config/accounting/>, identifies `fms_subject_template` as the initialization template, but its public text does not provide the full dataset. The current source's `initializeDefaultSubjects` reads the whole template list; `FmsSubjectTemplateDO` has no accounting-standard discriminator. Therefore any obtained SQL must be checked against pinned upstream revision `128a0e3bd3847d11b7f2f9e169dd36fce3b0b581` rather than assuming a current vendor archive matches it.
- A bounded filename search found no matching archive in the accessible Yuheng/study trees. Reading `/Users/huhua/Downloads` was denied by macOS; this does not prove the user has no local copy.
- Request the official archive, its source/release metadata and the applicable permission to use/package its seed data. First audit the complete `fms_subject_template` rows and their enum values/parent relationships against the pinned code, then extract only approved module-owned initialization data; do not import the full vendor SQL over the Liquibase-owned consumer schema.

Machine-readable HTTP hashes, the actual anchor, failed historical probe and observed login boundary are in [official-source-followup.json](2026-11-25-fms-p2-consumer/official-source-followup.json). The new clean-consumer build/cold/restart/API rollback evidence is in [FMS P2 consumer verification](2026-11-25-fms-p2-consumer/verification.md). The concrete blocker is now access to and authorization for a verifiable upstream dataset, followed by completeness/version validation; the required data is still unavailable.

## 2026-11-26 Stage Closure Note

The user has explicitly confirmed that `fms.sql.zip` cannot be provided. Therefore, the earlier 2026-11-25 recommendation above ("Request the official archive...") is superseded as a historical audit step: this file is no longer requested, and logging into Knowledge Planet or revisiting the same download link is no longer a next step. The Ministry of Finance's 66 numbered top-level accounts are not expanded into an unverified product detail tree, and the initialization blocker is frozen unless new authoritative, version-matched, template-authorized complete subject data becomes available or the user explicitly approves adjusting the FMS acceptance scope.
