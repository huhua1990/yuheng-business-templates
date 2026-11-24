import assert from 'node:assert/strict'
import { createRequire } from 'node:module'
import { readFileSync, mkdtempSync, writeFileSync, rmSync, existsSync, realpathSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { dirname, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'
import { test } from 'node:test'
import vm from 'node:vm'

// Run with node --test tests/test_hrm_ui_strict_regressions.mjs.
// HRM_NODE_MODULES can select an installed consumer's TypeScript/Element Plus.
const root = resolve(dirname(fileURLToPath(import.meta.url)), '..')
const modules = process.env.HRM_NODE_MODULES || resolve(root, '../yuheng-core/yuheng-ui/node_modules')
assert.ok(existsSync(resolve(modules, 'typescript')), 'Set HRM_NODE_MODULES to installed UI dependencies')
const require = createRequire(resolve(modules, '../package.json'))
const ts = require('typescript')
const source = (path) => readFileSync(resolve(root, 'template-hrm/ui', path), 'utf8')
const script = (path) => source(path).match(/<script[^>]*>([\s\S]*?)<\/script>/)[1]

function declaration(text, name) {
  const file = ts.createSourceFile('source.ts', text, ts.ScriptTarget.Latest, true)
  const node = file.statements.find((item) => item.name?.text === name)
  assert.ok(node, `Missing declaration ${name}`)
  return node.getText(file).replace(/^export\s+/, '')
}

function strictCheck(text) {
  const folder = mkdtempSync(resolve(tmpdir(), 'hrm-strict-'))
  try {
    const filename = resolve(folder, 'regression.ts')
    writeFileSync(filename, `export {};\n${text}`)
    const program = ts.createProgram([filename], {
      strict: true, noEmit: true, skipLibCheck: true,
      target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.ESNext,
      moduleResolution: ts.ModuleResolutionKind.Bundler,
      types: []
    })
    const errors = ts.getPreEmitDiagnostics(program)
    assert.equal(errors.length, 0, ts.formatDiagnosticsWithColorAndContext(errors, {
      getCanonicalFileName: (name) => name,
      getCurrentDirectory: () => folder,
      getNewLine: () => '\n'
    }))
  } finally {
    rmSync(folder, { recursive: true })
  }
}

function run(text, context) {
  const compiled = ts.transpileModule(text, {
    compilerOptions: { target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.None }
  }).outputText
  return vm.runInNewContext(compiled, context)
}

const employeeScript = script('hrm/employee/EmployeeForm.vue')
const submitFunction = declaration(employeeScript, 'buildSubmitData')
const employeeType = declaration(source('api/hrm/employee/index.ts'), 'HrmEmployeeVO')

test('employee visible-field submission typechecks with the actual employee VO', () => {
  strictCheck(`
    namespace EmployeeApi { export ${employeeType} }
    declare const formData: { value: EmployeeApi.HrmEmployeeVO };
    declare const formType: { value: string };
    declare const createFieldVisibleMap: { value: Record<number, Set<string>> };
    declare const HrmEmployeeEntryStatus: { ACTIVE: number };
    ${submitFunction}
  `)
})

test('employee submission preserves visible values and operation identity only', () => {
  const employee = { name: '员工', mobile: '13800000000', id: 7, candidateId: 9, probation: 0 }
  for (const mode of ['create', 'confirm', 'rehire', 'candidate', 'update']) {
    const context = {
      formData: { value: employee }, formType: { value: mode },
      createFieldVisibleMap: { value: { 1: new Set(['name', 'probation', 'invalidField']) } },
      HrmEmployeeEntryStatus: { ACTIVE: 1 }
    }
    const result = run(`${submitFunction}\nbuildSubmitData()`, context)
    const expected = mode === 'update' ? employee : {
      name: '员工', probation: 0,
      ...(['confirm', 'rehire'].includes(mode) ? { id: 7 } : {}),
      ...(mode === 'candidate' ? { candidateId: 9 } : {})
    }
    assert.deepEqual(JSON.parse(JSON.stringify(result)), expected)
  }
  assert.equal(run(`${submitFunction}\nbuildSubmitData()`, {
    formData: { value: employee }, formType: { value: 'create' },
    createFieldVisibleMap: { value: {} }, HrmEmployeeEntryStatus: { ACTIVE: 1 }
  }), employee)
})

{
  const callbacks = [
    ['hrm/employee/index.vue', /@command="(\([^"]+=> handleMoreCommand[^"]+)"/],
    ['hrm/recruit/candidate/index.vue', /@command="(\([^"]+=> handleMoreCommand[^"]+)"/],
    ['hrm/insurance/scheme/InsuranceSchemeForm.vue', /:ref="([^"]+)"/],
    ['hrm/insurance/scheme/InsuranceSchemeForm.vue', /@change="(\([^"]+=> handleProjectChecked[^"]+)"/],
    ['hrm/salary/month-record/SalaryBatchEmployeeRecordForm.vue', /@update:model-value="([^"]+)"/],
    ['hrm/performance/config/result-template/index.vue', /\?\.map\((\(level[\s\S]*?=> level.name)\)/]
  ]
  const resultLevel = declaration(source('api/hrm/performance/config/result-template/index.ts'), 'ResultLevelVO')
  for (const [path, pattern] of callbacks) {
    test(`slot callback typechecks: ${path} ${pattern}`, () => {
      const match = source(path).match(pattern)
      assert.ok(match, `Missing callback in ${path}`)
      strictCheck(`
        import type { ComponentPublicInstance } from '${realpathSync(resolve(modules, 'vue'))}';
        import type { CheckboxValueType } from '${modules}/element-plus/es/index';
        namespace PerformanceResultTemplateApi { export ${resultLevel} }
        declare const row: unknown;
        declare const scope: { row: unknown };
        declare const option: { value: number; code: number };
        declare const section: { key: string };
        declare function handleMoreCommand(command: string, row: unknown): void;
        declare function setProjectDropdownRef(key: string, dropdown: unknown): void;
        declare function handleProjectChecked(checked: CheckboxValueType, value: number): void;
        declare function updateSalaryOptionValue(row: unknown, code: number, value: number | null | undefined): void;
        const callback = ${match[1]};
      `)
    })
  }
}

const appealOpen = declaration(script('hrm/portal/performance/assessment/process/PerformanceAppealForm.vue'), 'open')

test('appeal open accepts the table optional-ID event and ignores an absent ID', async () => {
  strictCheck(`
    ${appealOpen.slice(0, appealOpen.indexOf('{'))} {}
    const listener: (id?: number) => Promise<void> = open;
  `)
  const calls = []
  const context = {
    dialogVisible: { value: false }, formLoading: { value: false },
    formData: { value: {} }, completedReviewStages: { value: [] },
    resetForm() { calls.push('reset') },
    PerformanceAssessmentApi: { async getPerformanceAssessment(id) {
      calls.push(id)
      return { reviewStages: [{ id: 12, status: 2 }, { id: 13, status: 1 }, { id: 14, status: 2 }] }
    } },
    HrmPerformanceAssessmentStageStatus: { PROCESSED: 2 }
  }
  await run(`${appealOpen}\nopen(undefined)`, context)
  assert.deepEqual(calls, [])
  assert.equal(context.dialogVisible.value, false)
  await run(`${appealOpen}\nopen(8)`, context)
  assert.deepEqual(calls, ['reset', 8])
  assert.equal(context.formData.value.assessmentId, 8)
  assert.deepEqual(Array.from(context.formData.value.reviewStageIds), [14])
  assert.equal(context.formLoading.value, false)
})
