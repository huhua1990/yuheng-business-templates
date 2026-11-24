import json
import subprocess
import tempfile
import unittest
from pathlib import Path

import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from template_update import collect_sources, load_mapping  # noqa: E402


ROOT = Path(__file__).resolve().parents[1]


class TemplateMappingContractTests(unittest.TestCase):
    CASES = {
        "member": {
            "mapping": ROOT / "docs/template-member-mapping.example.json",
            "sources": {
                "template-member/controller",
                "template-member/convert",
                "template-member/dal",
                "template-member/enums",
                "template-member/framework",
                "template-member/service",
                "template-member/db/changelog",
                "template-member/mq",
                "template-member/api",
                "template-member/package-info.java",
                "template-member/ui/api",
                "template-member/ui/member",
            },
            "package": "com.yuheng.template.member",
        },
        "pay": {
            "mapping": ROOT / "docs/template-pay-mapping.example.json",
            "sources": {
                "template-pay/api",
                "template-pay/controller",
                "template-pay/convert",
                "template-pay/dal",
                "template-pay/enums",
                "template-pay/framework",
                "template-pay/job",
                "template-pay/service",
                "template-pay/db/changelog",
                "template-pay/ui/api/pay",
                "template-pay/ui/pay",
            },
            "package": "com.yuheng.template.pay",
        },
        "pms": {
            "mapping": ROOT / "docs/template-pms-mapping.example.json",
            "sources": {
                "template-pms/controller",
                "template-pms/dal",
                "template-pms/enums",
                "template-pms/framework",
                "template-pms/job",
                "template-pms/service",
                "template-pms/db/changelog",
                "template-pms/ui/api/pms",
                "template-pms/ui/pms",
            },
            "package": "com.yuheng.template.pms",
        },
        "crm": {
            "mapping": ROOT / "docs/template-crm-mapping.example.json",
            "sources": {
                "template-crm/controller",
                "template-crm/convert",
                "template-crm/dal",
                "template-crm/enums",
                "template-crm/framework",
                "template-crm/job",
                "template-crm/resources",
                "template-crm/service",
                "template-crm/util",
                "template-crm/db/changelog",
                "template-crm/package-info.java",
                "template-crm/ui/api/crm",
                "template-crm/ui/crm",
            },
            "package": "com.yuheng.template.crm",
        },
        "bpm": {
            "mapping": ROOT / "docs/template-bpm-mapping.example.json",
            "sources": {
                "template-bpm/api",
                "template-bpm/controller",
                "template-bpm/convert",
                "template-bpm/dal",
                "template-bpm/enums",
                "template-bpm/framework",
                "template-bpm/service",
                "template-bpm/package-info.java",
                "template-bpm/db/changelog",
                "template-bpm/ui/api/bpm",
                "template-bpm/ui/bpm",
            },
            "package": "com.yuheng.template.bpm",
        },
        "wms": {
            "mapping": ROOT / "docs/template-wms-mapping.example.json",
            "sources": {
                "template-wms/controller", "template-wms/dal", "template-wms/enums",
                "template-wms/framework", "template-wms/service", "template-wms/package-info.java",
                "template-wms/db/changelog", "template-wms/ui/api/wms", "template-wms/ui/wms",
            },
            "package": "com.yuheng.template.wms",
        },
        "fms": {
            "mapping": ROOT / "docs/template-fms-mapping.example.json",
            "sources": {
                "template-fms/controller", "template-fms/dal", "template-fms/enums",
                "template-fms/framework", "template-fms/service", "template-fms/util",
                "template-fms/resources", "template-fms/package-info.java",
                "template-fms/db/changelog", "template-fms/ui/api/fms", "template-fms/ui/fms",
            },
            "package": "com.yuheng.template.fms",
        },
        "hrm": {
            "mapping": ROOT / "docs/template-hrm-mapping.example.json",
            "sources": {
                "template-hrm/controller", "template-hrm/dal", "template-hrm/enums",
                "template-hrm/framework", "template-hrm/job", "template-hrm/service",
                "template-hrm/util", "template-hrm/package-info.java", "template-hrm/db/changelog",
                "template-hrm/ui/api/hrm", "template-hrm/ui/hrm",
            },
            "package": "com.yuheng.template.hrm",
        },
        "oa": {
            "mapping": ROOT / "docs/template-oa-mapping.example.json",
            "sources": {
                "template-oa/controller", "template-oa/dal", "template-oa/enums",
                "template-oa/framework", "template-oa/job", "template-oa/service",
                "template-oa/package-info.java", "template-oa/resources/bpm",
                "template-oa/db/changelog", "template-oa/ui/api/oa", "template-oa/ui/oa",
            },
            "package": "com.yuheng.template.oa",
        },
    }

    def test_module_examples_are_complete_and_renderable(self):
        for module, case in self.CASES.items():
            with self.subTest(module=module):
                mapping = load_mapping(case["mapping"])
                self.assertEqual(module, mapping["module"])
                self.assertEqual(case["sources"], {item["source"] for item in mapping["mappings"]})

                rendered = collect_sources(ROOT, mapping)
                self.assertTrue(rendered)
                self.assertTrue(any(path.endswith("/changelog.yaml") for path in rendered))
                self.assertTrue(any(path.startswith("yuheng-demo-ui/src/") for path in rendered))
                source_package = f"com.yuheng.template.{module}".encode()
                self.assertFalse(
                    any(source_package in content for content in rendered.values()),
                    f"{module} mapping left its original template package reference",
                )
                if module == "crm":
                    self.assertFalse(any(b"cn.iocoder.yudao.module.bpm" in content for content in rendered.values()))
                    self.assertTrue(any(b"com.yuheng.demo.module.bpm" in content for content in rendered.values()))
                if module == "hrm":
                    self.assertFalse(any(b"cn.iocoder.yudao.module.bpm" in content for content in rendered.values()))
                    self.assertTrue(any(b"com.yuheng.demo.module.bpm" in content for content in rendered.values()))
                    self.assertFalse(any(b"from '@/config" in content for content in rendered.values()))
                    for consumer_private_alias in (
                        b"@/api/system/",
                        b"@/utils/",
                        b"@/utils'",
                        b'@/utils"',
                    ):
                        self.assertFalse(
                            any(consumer_private_alias in content for content in rendered.values()),
                            f"HRM mapping left consumer-private import {consumer_private_alias!r}",
                        )
                if module == "oa":
                    self.assertFalse(any(b"cn.iocoder.yudao.module.bpm" in content for content in rendered.values()))
                    self.assertTrue(any(b"com.yuheng.demo.module.bpm" in content for content in rendered.values()))
                if module == "bpm":
                    self.assertIn("mavenBoms", mapping.get("consumerDependencies", {}))

    def test_bpm_and_hrm_mappings_declare_core_bom_for_flowable_versions(self):
        for module in ("bpm", "hrm"):
            with self.subTest(module=module):
                mapping = load_mapping(ROOT / f"docs/template-{module}-mapping.example.json")
                boms = mapping["consumerDependencies"]["mavenBoms"]
                self.assertIn(
                    {
                        "groupId": "com.yuheng",
                        "artifactId": "yuheng-dependencies",
                        "versionSource": "same yuheng-core release manifest as yuheng-server",
                        "reason": "Import this BOM in the consumer root dependencyManagement to resolve Core-managed Flowable versions. The yuheng-server dependency alone does not expose the BOM to consumer dependency management.",
                    },
                    boms,
                )

    def test_oa_mapping_declares_optional_bpm_and_core_consumption(self):
        mapping = load_mapping(ROOT / "docs/template-oa-mapping.example.json")
        dependencies = mapping["consumerDependencies"]
        self.assertIn("yuheng-server", {item["artifactId"] for item in dependencies["maven"]})
        self.assertIn("yuheng-dependencies", {item["artifactId"] for item in dependencies["mavenBoms"]})
        self.assertIn("flowable-spring-boot-starter-process", {item["artifactId"] for item in dependencies["maven"]})
        self.assertEqual("bpm", dependencies["businessTemplates"][0]["module"])
        self.assertIn(
            "@wangeditor-next/editor",
            {item["name"] for item in dependencies["npm"]},
        )
        self.assertIn("compat/api/system/dept", dependencies["yuhengUiSubpaths"])
        self.assertEqual(
            "db/changelog/business/oa/changelog.yaml",
            mapping["consumerIntegration"]["liquibase"]["include"],
        )
        self.assertEqual(
            [{
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/java/com/yuheng/demo/server/controller/DefaultController.java",
                "mapping": "/admin-api/oa/**",
                "handler": "oa404",
            }],
            mapping["consumerIntegration"]["disabledRoutesToRemove"],
        )
        for relative, expected in (
            ("template-oa/ui/oa/task/list/index.vue", "TaskApi.OaTaskReceiverVO"),
            ("template-oa/ui/oa/task/list/OaTaskForm.vue", "TaskApi.OaTaskReceiverVO"),
            ("template-oa/ui/oa/file/index.vue", "command: unknown) => handleCommand(command, row)"),
            ("template-oa/ui/oa/mail/provider/MailProviderForm.vue", "value: boolean | string | number"),
            ("template-oa/ui/oa/file/OaFileNodeForm.vue", "?? false"),
            ("template-oa/ui/oa/file/index.vue", "function handleCommand(command: unknown"),
        ):
            self.assertIn(expected, (ROOT / relative).read_text(encoding="utf-8"))

    def test_hrm_mapping_declares_all_consumer_wiring_points(self):
        mapping = load_mapping(ROOT / "docs/template-hrm-mapping.example.json")
        integration = mapping["consumerIntegration"]
        self.assertEqual(
            {
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/resources/db/changelog/business/changelog.yaml",
                "include": "db/changelog/business/hrm/changelog.yaml",
            },
            integration["liquibase"],
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-ui/src/router/business.ts",
                "componentRegistry": "const hrmViewComponents = import.meta.glob('../views/hrm/**/*.{vue,tsx}')",
                "registration": "...hrmViewComponents",
            },
            integration["uiRoutes"],
        )
        self.assertEqual(
            [{
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/java/com/yuheng/demo/server/controller/DefaultController.java",
                "mapping": "/admin-api/hrm/**",
                "handler": "hrm404",
            }],
            integration["disabledRoutesToRemove"],
        )

    def test_examples_have_consumer_targets_and_only_use_known_replacements(self):
        for module, case in self.CASES.items():
            with self.subTest(module=module):
                payload = json.loads(case["mapping"].read_text(encoding="utf-8"))
                expected_replacements = [[case["package"], f"com.yuheng.demo.module.{module}"]]
                if module == "crm":
                    expected_replacements.extend([
                        ["com.yuheng.template.bpm", "com.yuheng.demo.module.bpm"],
                        ["cn.iocoder.yudao.module.bpm", "com.yuheng.demo.module.bpm"],
                    ])
                if module == "hrm":
                    expected_replacements.extend([
                        ["com.yuheng.template.bpm", "com.yuheng.demo.module.bpm"],
                        ["cn.iocoder.yudao.module.bpm", "com.yuheng.demo.module.bpm"],
                        ["@/config/axios", "yuheng-ui/compat/config/axios"],
                        ["@/components/Map", "yuheng-ui/compat/components/Map"],
                        ["@/hooks/web/useMessage", "yuheng-ui/compat/hooks/web/useMessage"],
                        ["@/store/modules/tagsView", "yuheng-ui/compat/store/modules/tagsView"],
                        ["@/utils/auth", "yuheng-ui/compat/utils/auth"],
                        ["@/utils/constants", "yuheng-ui/compat/utils/constants"],
                        ["@/store/modules/dict", "yuheng-ui/compat/store/modules/dict"],
                        ["@/utils/dict", "yuheng-ui/compat/utils/dict"],
                        ["@/utils/download", "yuheng-ui/compat/utils/download"],
                        ["@/utils/file", "yuheng-ui/compat/utils/file"],
                        ["@/utils/filt", "yuheng-ui/compat/utils/filt"],
                        ["@/utils/formatTime", "yuheng-ui/compat/utils/formatTime"],
                        ["@/utils/permission", "yuheng-ui/compat/utils/permission"],
                        ["@/utils/tree", "yuheng-ui/compat/utils/tree"],
                        ["@/utils/url", "yuheng-ui/compat/utils/url"],
                        ["@/utils", "yuheng-ui/compat/utils"],
                        ["@/api/system/dept", "yuheng-ui/compat/api/system/dept"],
                        ["@/api/system/user", "yuheng-ui/compat/api/system/user"],
                        ["@/api/system/operatelog", "yuheng-ui/compat/api/system/operatelog"],
                        ["@/views/system/area/components/AreaSelect.vue", "yuheng-ui/compat/views/system/area/components/AreaSelect.vue"],
                        ["@/views/system/dept/components/DeptSelect.vue", "yuheng-ui/compat/views/system/dept/components/DeptSelect.vue"],
                        ["@/views/system/user/components/UserSelectV2.vue", "yuheng-ui/compat/views/system/user/components/UserSelectV2.vue"],
                        ["@/views/system/user/components/UserSelect.vue", "yuheng-ui/compat/views/system/user/components/UserSelect.vue"],
                    ])
                if module == "oa":
                    expected_replacements.extend([
                        ["cn.iocoder.yudao.module.bpm", "com.yuheng.demo.module.bpm"],
                        ["@/api/infra/file", "yuheng-ui/compat/api/infra/file"],
                        ["@/api/system/dept", "yuheng-ui/compat/api/system/dept"],
                        ["@/views/system/area/components/AreaSelect.vue", "yuheng-ui/compat/views/system/area/components/AreaSelect.vue"],
                        ["@/views/system/dept/components/DeptTreeSelect.vue", "yuheng-ui/compat/views/system/dept/components/DeptTreeSelect.vue"],
                        ["@/views/system/dept/components/DeptSelect.vue", "yuheng-ui/compat/views/system/dept/components/DeptSelect.vue"],
                        ["@/views/system/user/components/UserSelectV2.vue", "yuheng-ui/compat/views/system/user/components/UserSelectV2.vue"],
                        ["@/views/system/user/components/UserSelect.vue", "yuheng-ui/compat/views/system/user/components/UserSelect.vue"],
                        ["@/components/Echart", "yuheng-ui/compat/components/Echart"],
                        ["@/components/FilePreview", "yuheng-ui/compat/components/FilePreview"],
                        ["@/config/axios", "yuheng-ui/compat/config/axios"],
                        ["@/store/modules/user", "yuheng-ui/compat/store/modules/user"],
                        ["@/utils/constants", "yuheng-ui/compat/utils/constants"],
                        ["@/utils/formatTime", "yuheng-ui/compat/utils/formatTime"],
                        ["@/utils/permission", "yuheng-ui/compat/utils/permission"],
                        ["@/utils/dict", "yuheng-ui/compat/utils/dict"],
                        ["@/utils/file", "yuheng-ui/compat/utils/file"],
                        ["@/utils/filt", "yuheng-ui/compat/utils/filt"],
                        ["@/utils/page", "yuheng-ui/compat/utils/page"],
                        ["@/utils/tree", "yuheng-ui/compat/utils/tree"],
                        ["@/utils/is", "yuheng-ui/compat/utils/is"],
                        ["@/utils", "yuheng-ui/compat/utils"],
                    ])
                if module == "wms":
                    expected_replacements.append(["@/config/axios", "yuheng-ui/compat/config/axios"])
                if module == "fms":
                    expected_replacements.extend([
                        ["@/config/axios", "yuheng-ui/compat/config/axios"],
                        ["@/hooks/web/useCache", "yuheng-ui/compat/hooks/web/useCache"],
                        ["@/store/modules/tagsView", "yuheng-ui/compat/store/modules/tagsView"],
                        ["@/store/modules/user", "yuheng-ui/compat/store/modules/user"],
                        ["@/store", "yuheng-ui/compat/store"],
                        ["@/utils/filt", "yuheng-ui/compat/utils/filt"],
                        ["@/utils", "yuheng-ui/compat/utils"],
                        ["@/views/system/user/components/UserSelectV2.vue", "yuheng-ui/compat/views/system/user/components/UserSelectV2.vue"],
                        ["@/views/system/user/components/UserSelect.vue", "yuheng-ui/compat/views/system/user/components/UserSelect.vue"],
                    ])
                self.assertEqual(expected_replacements, payload["replacements"])
                if module == "hrm":
                    self.assertEqual(
                        ["@element-plus/icons-vue", "@vueuse/core", "dayjs", "tyme4ts"],
                        sorted(item["name"] for item in payload["consumerDependencies"]["npm"]),
                    )
                    self.assertIn("compat/api/system/dept", payload["consumerDependencies"]["yuhengUiSubpaths"])
                    self.assertIn("compat/api/system/user", payload["consumerDependencies"]["yuhengUiSubpaths"])
                    self.assertIn("compat/api/system/operatelog", payload["consumerDependencies"]["yuhengUiSubpaths"])
                    self.assertIn("compat/utils", payload["consumerDependencies"]["yuhengUiSubpaths"])
                targets = [item["target"] for item in payload["mappings"]]
                self.assertTrue(all(target.startswith("yuheng-demo-") for target in targets))
                if module == "crm":
                    rendered = collect_sources(ROOT, load_mapping(case["mapping"]))
                    self.assertTrue(any(b"com.yuheng.demo.module.bpm" in content for content in rendered.values()))
                    self.assertFalse(any(b"com.yuheng.template.bpm" in content for content in rendered.values()))

    def test_fms_mapping_declares_consumer_liquibase_and_desktop_routes(self):
        payload = json.loads((ROOT / "docs/template-fms-mapping.example.json").read_text(encoding="utf-8"))
        expected_fms_replacements = [
            ["com.yuheng.template.fms", "com.yuheng.demo.module.fms"],
            ["@/config/axios", "yuheng-ui/compat/config/axios"],
            ["@/hooks/web/useCache", "yuheng-ui/compat/hooks/web/useCache"],
            ["@/store/modules/tagsView", "yuheng-ui/compat/store/modules/tagsView"],
            ["@/store/modules/user", "yuheng-ui/compat/store/modules/user"],
            ["@/store", "yuheng-ui/compat/store"],
            ["@/utils/filt", "yuheng-ui/compat/utils/filt"],
            ["@/utils", "yuheng-ui/compat/utils"],
            ["@/views/system/user/components/UserSelectV2.vue", "yuheng-ui/compat/views/system/user/components/UserSelectV2.vue"],
            ["@/views/system/user/components/UserSelect.vue", "yuheng-ui/compat/views/system/user/components/UserSelect.vue"],
        ]
        self.assertEqual(expected_fms_replacements, payload["replacements"])
        rendered_sources = collect_sources(ROOT, load_mapping(ROOT / "docs/template-fms-mapping.example.json"))
        self.assertFalse(
            any(b"from '@/config/axios'" in content for content in rendered_sources.values()),
            "FMS API imports must target the published yuheng-ui package",
        )
        self.assertEqual(
            [{
                "groupId": "com.googlecode.aviator",
                "artifactId": "aviator",
                "versionSource": "yuheng-core BOM",
                "reason": "FMS cash-flow formula evaluation uses AviatorEvaluator.",
            }, {
                "file": "lombok.config",
                "setting": "lombok.accessors.chain=true",
                "versionSource": "yuheng-core/lombok.config",
                "reason": "FMS Java DTOs and entities use chained Lombok setters; mirror the Core compiler convention in an isolated consumer.",
            }],
            payload["consumerDependencies"]["maven"],
        )
        self.assertEqual(
            [
                {
                    "name": "dayjs",
                    "versionSource": "yuheng-ui package.json",
                    "reason": "FMS accounting periods, voucher dates, and report formatting use dayjs.",
                },
                {
                    "name": "@element-plus/icons-vue",
                    "versionSource": "yuheng-ui package.json",
                    "reason": "FMS voucher import screen uses the Loading icon.",
                },
            ],
            payload["consumerDependencies"]["npm"],
        )
        self.assertEqual(
            [
                "compat/hooks/web/useCache",
                "compat/store",
                "compat/store/modules/tagsView",
                "compat/store/modules/user",
                "compat/utils",
                "compat/utils/filt",
                "compat/views/system/user/components/UserSelect",
                "compat/views/system/user/components/UserSelectV2",
            ],
            payload["consumerDependencies"]["yuhengUiSubpaths"],
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/resources/db/changelog/business/changelog.yaml",
                "include": "db/changelog/business/fms/changelog.yaml",
            },
            payload["consumerIntegration"]["liquibase"],
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-ui/src/router/business.ts",
                "componentRegistry": "const fmsViewComponents = import.meta.glob('../views/fms/**/*.{vue,tsx}')",
                "registration": "...fmsViewComponents",
            },
            payload["consumerIntegration"]["uiRoutes"],
        )

    def test_fms_account_set_member_form_narrows_optional_user_fields(self):
        source = (
            ROOT
            / "template-fms/ui/fms/config/account-set/FmsAccountSetMemberForm.vue"
        ).read_text(encoding="utf-8")
        self.assertIn("if (user.id === undefined) return", source)
        self.assertIn("deptName: user.deptName ?? ''", source)

    def test_fms_tree_to_list_uses_node_types_not_array_types(self):
        for relative in (
            "ui/fms/config/subject/components/FmsSubjectSelect.vue",
            "ui/fms/ledger/detail/index.vue",
            "ui/fms/ledger/multi-column/index.vue",
            "ui/fms/ledger/quantity-detail/index.vue",
            "ui/fms/ledger/quantity-general/index.vue",
            "ui/fms/voucher/create/index.vue",
        ):
            text = (ROOT / "template-fms" / relative).read_text(encoding="utf-8")
            self.assertNotRegex(text, r"treeToList<Fms(?:Subject|SubjectBalance)VO\[\]>")

    def test_bpm_mapping_declares_optional_flowable_consumer_dependency(self):
        payload = json.loads((ROOT / "docs/template-bpm-mapping.example.json").read_text(encoding="utf-8"))
        self.assertEqual(
            [
                {
                    "groupId": "org.flowable",
                    "artifactId": "flowable-spring-boot-starter-process",
                    "versionSource": "yuheng-core BOM",
                },
                {
                    "groupId": "org.flowable",
                    "artifactId": "flowable-bpmn-layout",
                    "versionSource": "yuheng-core BOM",
                    "reason": "BPM simple model conversion uses BpmnAutoLayout.",
                },
            ],
            payload["consumerDependencies"]["maven"],
        )
        self.assertIn("optional", payload["consumerDependencies"]["reason"].lower())
        self.assertIn("消费端 POM", (ROOT / "template-bpm/README.md").read_text(encoding="utf-8"))
        self.assertEqual(
            {
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/resources/db/changelog/business/changelog.yaml",
                "include": "db/changelog/business/bpm/changelog.yaml",
            },
            payload["consumerIntegration"]["liquibase"],
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-ui/src/router/business.ts",
                "componentRegistry": "const bpmViewComponents = import.meta.glob('../views/bpm/**/*.{vue,tsx}')",
                "registration": "...bpmViewComponents",
            },
            payload["consumerIntegration"]["uiRoutes"],
        )
        core_bom = ROOT.parent / "yuheng-core/yuheng-dependencies/pom.xml"
        core_bom_text = core_bom.read_text(encoding="utf-8")
        self.assertIn("<artifactId>flowable-bpmn-layout</artifactId>", core_bom_text)

    def test_wms_mapping_declares_disabled_consumer_route_to_remove(self):
        payload = json.loads((ROOT / "docs/template-wms-mapping.example.json").read_text(encoding="utf-8"))
        self.assertEqual(
            [
                {
                    "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/java/com/yuheng/demo/server/controller/DefaultController.java",
                    "mapping": "/admin-api/wms/**",
                    "handler": "wms404",
                }
            ],
            payload["consumerIntegration"]["disabledRoutesToRemove"],
        )

    def test_template_update_preview_includes_consumer_dependency_contract(self):
        mapping_path = ROOT / "docs/template-bpm-mapping.example.json"
        with tempfile.TemporaryDirectory() as consumer_dir:
            result = subprocess.run(
                [
                    sys.executable,
                    str(ROOT / "tools/template_update.py"),
                    "--template-root",
                    str(ROOT),
                    "--consumer-root",
                    consumer_dir,
                    "--mapping",
                    str(mapping_path),
                ],
                check=True,
                capture_output=True,
                text=True,
            )
        output, _ = json.JSONDecoder().raw_decode(result.stdout)
        self.assertEqual(
            ["flowable-spring-boot-starter-process", "flowable-bpmn-layout"],
            [item["artifactId"] for item in output["consumerDependencies"]["maven"]],
        )
        self.assertEqual(
            "db/changelog/business/bpm/changelog.yaml",
            output["consumerIntegration"]["liquibase"]["include"],
        )


    def test_crm_ui_uses_core_public_compat_contracts(self):
        crm_files = sorted((ROOT / "template-crm/ui").rglob("*.ts"))
        crm_files.extend(sorted((ROOT / "template-crm/ui").rglob("*.vue")))
        source = b"\n".join(path.read_bytes() for path in crm_files)
        forbidden = (
            b"@/config/axios",
            b"@/api/system/",
            b"@/utils/",
            b"@/utils'",
            b'@/utils"',
            b"@/store/modules/user",
            b"@/components/Echart/",
        )
        for alias in forbidden:
            self.assertNotIn(alias, source, f"CRM UI still depends on consumer-private alias {alias!r}")
        for public_entry in (
            b"yuheng-ui/compat/config/axios",
            b"yuheng-ui/compat/api/system/user",
            b"yuheng-ui/compat/api/system/dept",
            b"yuheng-ui/compat/api/system/area",
            b"yuheng-ui/compat/api/system/operatelog",
            b"yuheng-ui/compat/utils/auth",
            b"yuheng-ui/compat/utils/dict",
            b"yuheng-ui/compat/utils/formatTime",
            b"yuheng-ui/compat/utils/tree",
            b"yuheng-ui/compat/components/Echart/src/Echart.vue",
            b"yuheng-ui/compat/plugins/echarts",
        ):
            self.assertIn(public_entry, source, f"CRM UI does not exercise public Core compat entry {public_entry!r}")

    def test_crm_and_bpm_api_parameters_are_explicitly_typed(self):
        for module in ("crm", "bpm"):
            api_root = ROOT / f"template-{module}/ui/api"
            for path in sorted(api_root.rglob("*.ts")):
                source = path.read_text(encoding="utf-8")
                for line_number, line in enumerate(source.splitlines(), start=1):
                    if "=>" not in line or "async" not in line:
                        continue
                    self.assertNotRegex(
                        line,
                        r"async\s*\(\s*(?:params|data|formData|id)\s*\)",
                        f"{path.relative_to(ROOT)}:{line_number} has an implicit-any API parameter",
                    )

    def test_crm_template_resolves_strict_consumer_callback_and_chart_types(self):
        expected_sources = {
            "template-crm/ui/crm/contract/ContractForm.vue": "formData.value.products = (business.products || []).map((item: NonNullable<BusinessApi.BusinessVO['products']>[number]) => ({",
            "template-crm/ui/crm/customer/limitConfig/CustomerLimitConfigList.vue": "const list = ref<CustomerLimitConfigRow[]>([])",
            "template-crm/ui/crm/receivable/plan/components/ReceivablePlanList.vue": "const list = ref<ReceivablePlanApi.ReceivablePlanVO[]>([])",
            "template-crm/ui/crm/statistics/funnel/components/FunnelBusiness.vue": "type FunnelChartOption = {",
            "template-crm/ui/crm/statistics/portrait/components/PortraitCustomerArea.vue": "type CustomerAreaChartOption = {",
        }
        for relative, expected in expected_sources.items():
            with self.subTest(source=relative):
                self.assertIn(expected, (ROOT / relative).read_text(encoding="utf-8"))

    def test_crm_template_models_response_shapes_and_maps_contract_products(self):
        contract_form = (ROOT / "template-crm/ui/crm/contract/ContractForm.vue").read_text(encoding="utf-8")
        self.assertIn("formData.value.products = (business.products || []).map((item: NonNullable<BusinessApi.BusinessVO['products']>[number]) => ({", contract_form)
        self.assertIn("contractPrice: item.businessPrice", contract_form)
        self.assertNotIn("business.products.forEach", contract_form)

        customer_limit_list = (ROOT / "template-crm/ui/crm/customer/limitConfig/CustomerLimitConfigList.vue").read_text(encoding="utf-8")
        self.assertIn("import type { UserVO } from 'yuheng-ui/compat/api/system/user'", customer_limit_list)
        self.assertIn("import type { DeptVO } from 'yuheng-ui/compat/api/system/dept'", customer_limit_list)
        self.assertIn("type CustomerLimitConfigRow = CustomerLimitConfigApi.CustomerLimitConfigVO & {", customer_limit_list)
        self.assertIn("users?: UserVO[]", customer_limit_list)
        self.assertIn("depts?: DeptVO[]", customer_limit_list)
        self.assertIn(":formatter=\"(row: CustomerLimitConfigRow)", customer_limit_list)

        receivable_plan_list = (ROOT / "template-crm/ui/crm/receivable/plan/components/ReceivablePlanList.vue").read_text(encoding="utf-8")
        self.assertIn("(e: 'createReceivable', v: ReceivablePlanApi.ReceivablePlanVO): void", receivable_plan_list)

        funnel = (ROOT / "template-crm/ui/crm/statistics/funnel/components/FunnelBusiness.vue").read_text(encoding="utf-8")
        self.assertIn("[key: string]: unknown", funnel)
        self.assertIn("name?: string", funnel)
        self.assertIn("type?: string", funnel)

    def test_bpm_process_instance_api_does_not_import_designer_types(self):
        source = (ROOT / "template-bpm/ui/api/bpm/processInstance/index.ts").read_text(encoding="utf-8")
        self.assertNotIn("@/components/SimpleProcessDesignerV2", source)
        self.assertIn("export type NodeType =", source)
        self.assertIn("export type CandidateStrategy =", source)

if __name__ == "__main__":
    unittest.main()
