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
        "ai": {
            "mapping": ROOT / "docs/template-ai-mapping.example.json",
            "sources": {
                "template-ai/controller", "template-ai/dal", "template-ai/enums",
                "template-ai/framework", "template-ai/job", "template-ai/service",
                "template-ai/tool", "template-ai/util", "template-ai/db/changelog",
                "template-ai/ui/assets/ai", "template-ai/ui/assets/audio/response.mp3",
                "template-ai/ui/assets/imgs/avatar.gif",
                "template-ai/ui/api/ai", "template-ai/ui/ai",
            },
            "package": "com.yuheng.template.ai",
            "extra_replacements": [
                ["cn.iocoder.yudao.module.system", "com.yuheng.platform.module.system"],
                ["cn.iocoder.yudao.module.infra", "com.yuheng.platform.module.infra"],
                ["@/components/MarkdownView/index.vue", "yuheng-ui/compat/components/MarkdownView/index.vue"],
                ["@/components/Tinyflow/Tinyflow.vue", "yuheng-ui/compat/components/Tinyflow/Tinyflow.vue"],
                ["@/components/UploadFile/src/useUpload", "yuheng-ui/compat/components/UploadFile/src/useUpload"],
                ["@/components/Icon", "yuheng-ui/compat/components/Icon"],
                ["@/api/system/user", "yuheng-ui/compat/api/system/user"],
                ["@/config/axios/config", "yuheng-ui/compat/config/axios/config"],
                ["@/config/axios", "yuheng-ui/compat/config/axios"],
                ["@/hooks/web/useMessage", "yuheng-ui/compat/hooks/web/useMessage"],
                ["@/store/modules/tagsView", "yuheng-ui/compat/store/modules/tagsView"],
                ["@/store/modules/user", "yuheng-ui/compat/store/modules/user"],
                ["@/utils/auth", "yuheng-ui/compat/utils/auth"],
                ["@/utils/constants", "yuheng-ui/compat/utils/constants"],
                ["@/utils/dict", "yuheng-ui/compat/utils/dict"],
                ["@/utils/download", "yuheng-ui/compat/utils/download"],
                ["@/utils/file", "yuheng-ui/compat/utils/file"],
                ["@/utils/formatTime", "yuheng-ui/compat/utils/formatTime"],
                ["@/utils/permission", "yuheng-ui/compat/utils/permission"],
                ["@/utils", "yuheng-ui/compat/utils"],
                ["@/assets/ai/", "@/assets/ai/"]
            ],
        },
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
            "extra_replacements": [
                ["@/utils/formCreate", "yuheng-ui/compat/utils/formCreate"],
                ["@/utils/formatTime", "yuheng-ui/compat/utils/formatTime"],
                ["@/utils/dict", "yuheng-ui/compat/utils/dict"],
                ["@/utils/constants", "yuheng-ui/compat/utils/constants"],
                ["@/utils/is", "yuheng-ui/compat/utils/is"],
                ["@/utils/file", "yuheng-ui/compat/utils/file"],
                ["@/utils/auth", "yuheng-ui/compat/utils/auth"],
                ["@/utils/permission", "yuheng-ui/compat/utils/permission"],
                ["@/utils/download", "yuheng-ui/compat/utils/download"],
                ["@/utils/tree", "yuheng-ui/compat/utils/tree"],
                ["@/utils/propTypes", "yuheng-ui/compat/utils/propTypes"],
                ["@/utils/routerHelper", "yuheng-ui/compat/utils/routerHelper"],
                ["@/utils/index", "yuheng-ui/compat/utils/index"],
                ["@/api/system/user", "yuheng-ui/compat/api/system/user"],
                ["@/api/system/dept", "yuheng-ui/compat/api/system/dept"],
                ["@/api/system/area", "yuheng-ui/compat/api/system/area"],
                ["@/api/infra/file", "yuheng-ui/compat/api/infra/file"],
                ["@/store/modules/tagsView", "yuheng-ui/compat/store/modules/tagsView"],
                ["@/store/modules/user", "yuheng-ui/compat/store/modules/user"],
                ["@/store/modules/app", "yuheng-ui/compat/store/modules/app"],
                ["@/hooks/web/useMessage", "yuheng-ui/compat/hooks/web/useMessage"],
                ["@/hooks/web/useTagsView", "yuheng-ui/compat/hooks/web/useTagsView"],
                ["@/components/UploadFile", "yuheng-ui/compat/components/UploadFile"],
                ["@/config/axios", "yuheng-ui/compat/config/axios"],
            ],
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
        "iot": {
            "mapping": ROOT / "docs/template-iot-mapping.example.json",
            "sources": {
                "template-iot/api", "template-iot/controller", "template-iot/convert",
                "template-iot/core/cn/iocoder/yudao/module/iot/core", "template-iot/dal", "template-iot/enums",
                "template-iot/core/resources/META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports",
                "template-iot/framework", "template-iot/job", "template-iot/mq",
                "template-iot/service", "template-iot/db/changelog",
                "template-iot/resources/mapper", "template-iot/ui/api/iot",
                "template-iot/ui/iot", "template-iot/ui/assets/imgs/iot",
                "template-iot/ui/assets/svgs/iot",
            },
            "package": "com.yuheng.template.iot",
            "extra_replacements": [
                ["cn.iocoder.yudao.module.iot.core", "com.yuheng.demo.module.iot.core"],
                ["cn.iocoder.yudao.framework.common", "com.yuheng.platform.framework.common"],
                ["cn.iocoder.yudao.framework.mq", "com.yuheng.platform.framework.mq"],
                ["cn.iocoder.yudao.module.system", "com.yuheng.platform.module.system"],
                ["@/views/system/mail/template/components/MailTemplateSelect.vue", "yuheng-ui/compat/views/system/mail/template/components/MailTemplateSelect.vue"],
                ["@/views/system/notify/template/components/NotifyTemplateSelect.vue", "yuheng-ui/compat/views/system/notify/template/components/NotifyTemplateSelect.vue"],
                ["@/views/system/sms/template/components/SmsTemplateSelect.vue", "yuheng-ui/compat/views/system/sms/template/components/SmsTemplateSelect.vue"],
                ["@/components/Map/src/utils", "yuheng-ui/compat/components/Map/src/utils"],
                ["@/components/ContentWrap", "yuheng-ui/compat/components/ContentWrap"],
                ["@/components/Pagination/index.vue", "yuheng-ui/compat/components/Pagination/index.vue"],
                ["@/components/Crontab", "yuheng-ui/compat/components/Crontab"],
                ["@/components/Dialog", "yuheng-ui/compat/components/Dialog"],
                ["@/components/UploadFile", "yuheng-ui/compat/components/UploadFile"],
                ["@/components/Echart", "yuheng-ui/compat/components/Echart"],
                ["@/components/Map", "yuheng-ui/compat/components/Map"],
                ["@/api/system/user", "yuheng-ui/compat/api/system/user"],
                ["@/config/axios", "yuheng-ui/compat/config/axios"],
                ["@/hooks/web/useMessage", "yuheng-ui/compat/hooks/web/useMessage"],
                ["@/store/modules/tagsView", "yuheng-ui/compat/store/modules/tagsView"],
                ["@/utils/auth", "yuheng-ui/compat/utils/auth"],
                ["@/utils/constants", "yuheng-ui/compat/utils/constants"],
                ["@/utils/cron", "yuheng-ui/compat/utils/cron"],
                ["@/utils/dict", "yuheng-ui/compat/utils/dict"],
                ["@/utils/download", "yuheng-ui/compat/utils/download"],
                ["@/utils/formatTime", "yuheng-ui/compat/utils/formatTime"],
                ["@/utils/is", "yuheng-ui/compat/utils/is"],
                ["@/utils/propTypes", "yuheng-ui/compat/utils/propTypes"],
                ["@/utils", "yuheng-ui/compat/utils"],
                ["@/assets/imgs/iot/", "@/assets/imgs/iot/"],
                ["@/assets/svgs/iot/", "@/assets/svgs/iot/"]
            ],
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

    def test_ai_mapping_declares_consumer_wiring_and_real_components(self):
        mapping = load_mapping(ROOT / "docs/template-ai-mapping.example.json")
        dependencies = mapping["consumerDependencies"]
        self.assertIn("yuheng-server", {item["artifactId"] for item in dependencies["maven"]})
        self.assertIn("spring-ai-starter-model-openai", {item["artifactId"] for item in dependencies["maven"]})
        self.assertTrue({"@microsoft/fetch-event-source", "markmap-view", "markmap-lib", "markmap-toolbar", "markdown-it"}
                        <= {item["name"] for item in dependencies["npm"]})
        self.assertIn("@types/markdown-it", {item["name"] for item in dependencies["npmDevDependencies"]})
        self.assertTrue({"compat/components/MarkdownView/index.vue", "compat/components/Tinyflow/Tinyflow.vue",
                         "compat/components/UploadFile/src/useUpload", "compat/config/axios",
                         "compat/config/axios/config", "compat/utils", "compat/utils/dict"}
                        <= set(dependencies["yuhengUiSubpaths"]))
        self.assertEqual("db/changelog/business/ai/changelog.yaml", mapping["consumerIntegration"]["liquibase"]["include"])
        self.assertEqual(
            {
                "file": "yuheng-demo-ui/src/router/business.ts",
                "componentRegistry": "const aiViewComponents = import.meta.glob('../views/ai/**/*.{vue,tsx}')",
                "registration": "...aiViewComponents",
            },
            mapping["consumerIntegration"]["uiRoutes"],
        )
        self.assertEqual(
            [
                "template-ai/ui/assets/ai -> yuheng-demo-ui/src/assets/ai",
                "template-ai/ui/assets/audio/response.mp3 -> yuheng-demo-ui/src/assets/audio/response.mp3",
                "template-ai/ui/assets/imgs/avatar.gif -> yuheng-demo-ui/src/assets/imgs/avatar.gif",
            ],
            mapping["consumerIntegration"]["staticAssets"],
        )
        rendered = collect_sources(ROOT, mapping)
        for alias in (b"cn.iocoder.yudao.module.system", b"cn.iocoder.yudao.module.infra",
                      b"@/components/MarkdownView", b"@/components/Tinyflow", b"@/components/UploadFile"):
            self.assertFalse(any(alias in value for value in rendered.values()), f"AI mapping left {alias!r}")
        for alias in (b"@/config/axios", b"@/utils/dict", b"@/utils'"):
            self.assertFalse(any(alias in value for value in rendered.values()), f"AI mapping left {alias!r}")
        workflow_api = rendered[
            "yuheng-demo-ui/src/api/ai/workflow/index.ts"
        ].decode("utf-8")
        self.assertIn("getWorkflowPage = async (params: AiWorkflowPageReqVO)", workflow_api)
        self.assertIn("getWorkflow = async (id: number | string)", workflow_api)
        self.assertIn("deleteWorkflow = async (id: number)", workflow_api)

    def test_iot_mapping_declares_consumer_wiring_and_p2_runtime_boundaries(self):
        mapping = load_mapping(ROOT / "docs/template-iot-mapping.example.json")
        dependencies = mapping["consumerDependencies"]
        self.assertIn("yuheng-server", {item["artifactId"] for item in dependencies["maven"]})
        self.assertIn("yuheng-spring-boot-starter-mq", {item["artifactId"] for item in dependencies["maven"]})
        self.assertTrue(
            {"taos-jdbcdriver", "iotdb-jdbc", "rocketmq-spring-boot-starter", "spring-kafka",
             "spring-rabbit", "org.eclipse.paho.client.mqttv3", "okhttp"}
            <= {item["artifactId"] for item in dependencies["maven"]}
        )
        self.assertTrue(
            {"compat/config/axios", "compat/utils", "compat/utils/dict", "compat/utils/formatTime",
             "compat/components/UploadFile", "compat/components/Map", "compat/components/Echart",
             "compat/api/system/user", "compat/views/system/mail/template/components/MailTemplateSelect.vue",
             "compat/views/system/notify/template/components/NotifyTemplateSelect.vue",
             "compat/views/system/sms/template/components/SmsTemplateSelect.vue"}
            <= set(dependencies["yuhengUiSubpaths"])
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/resources/db/changelog/business/changelog.yaml",
                "include": "db/changelog/business/iot/changelog.yaml",
            },
            mapping["consumerIntegration"]["liquibase"],
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-ui/src/router/business.ts",
                "componentRegistry": "const iotViewComponents = import.meta.glob('../views/iot/**/*.{vue,tsx}')",
                "registration": "...iotViewComponents",
            },
            mapping["consumerIntegration"]["uiRoutes"],
        )
        self.assertEqual("yudao.iot.message-bus.type=local", mapping["consumerIntegration"]["runtimeProperties"][0])
        self.assertEqual(
            {
                "source": "template-iot/framework/storage/config/IotStorageInitRunner.java",
                "reason": "P2 excludes external TDengine/IoTDB startup validation; source remains available for P3 integration.",
            },
            mapping["consumerIntegration"]["runtimeExcludes"][0],
        )
        self.assertEqual(
            [{
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/java/com/yuheng/demo/server/controller/DefaultController.java",
                "mapping": "/admin-api/iot/**",
                "handler": "iot404",
            }],
            mapping["consumerIntegration"]["disabledRoutesToRemove"],
        )
        mappings = {item["source"]: item for item in mapping["mappings"]}
        self.assertIn("template-iot/core/cn/iocoder/yudao/module/iot/core", mappings)
        self.assertEqual(
            ["storage/config/IotStorageInitRunner.java"],
            mappings["template-iot/framework"]["exclude"],
        )
        rendered = collect_sources(ROOT, mapping)
        self.assertIn(
            "yuheng-demo-server/yuheng-demo-business/src/main/java/com/yuheng/demo/module/iot/core/messagebus/core/local/IotLocalMessageBus.java",
            rendered,
        )
        self.assertEqual(
            b"com.yuheng.demo.module.iot.core.messagebus.config.IotMessageBusAutoConfiguration",
            rendered["yuheng-demo-server/yuheng-demo-business/src/main/resources/META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports"].strip(),
        )
        self.assertNotIn(
            "yuheng-demo-server/yuheng-demo-business/src/main/java/com/yuheng/demo/module/iot/framework/storage/config/IotStorageInitRunner.java",
            rendered,
        )
        self.assertIn("yuheng-demo-ui/src/views/iot/product/category/index.vue", rendered)
        self.assertIn("yuheng-demo-ui/src/api/iot/product/category/index.ts", rendered)
        for old, new in mapping["replacements"]:
            if old.startswith("@/"):
                self.assertTrue(new.startswith("yuheng-ui/compat/") or new.startswith("@/assets/"), (old, new))
        for alias in (b"cn.iocoder.yudao.module.iot.core", b"cn.iocoder.yudao.framework.common",
                      b"cn.iocoder.yudao.framework.mq", b"@/components/", b"@/utils/",
                      b"@/api/system/", b"@/views/system/"):
            self.assertFalse(any(alias in value for value in rendered.values()), f"IoT mapping left {alias!r}")
        category_api = rendered["yuheng-demo-ui/src/api/iot/product/category/index.ts"].decode("utf-8")
        self.assertIn("getProductCategoryPage", category_api)
        self.assertIn("createProductCategory", category_api)
        self.assertIn("updateProductCategory", category_api)
        self.assertIn("deleteProductCategory", category_api)
        product_api = rendered["yuheng-demo-ui/src/api/iot/product/product/index.ts"].decode("utf-8")
        self.assertIn("interface IotProductPageReqVO extends PageParam", product_api)
        self.assertIn("getProductPage: async (params: IotProductPageReqVO)", product_api)
        self.assertIn("exportProduct: async (params: IotProductPageReqVO)", product_api)

    def test_iot_mapping_declares_direct_ui_runtime_dependencies(self):
        mapping = load_mapping(ROOT / "docs/template-iot-mapping.example.json")
        npm_dependencies = {item["name"] for item in mapping["consumerDependencies"]["npm"]}
        self.assertTrue(
            {"@element-plus/icons-vue", "@vueuse/core", "axios", "dayjs", "echarts", "highlight.js",
             "lodash-es", "vue-types"}
            <= npm_dependencies
        )

    def test_mes_mapping_declares_full_consumer_wiring(self):
        mapping = load_mapping(ROOT / "docs/template-mes-mapping.example.json")
        self.assertEqual("mes", mapping["module"])
        sources = {item["source"] for item in mapping["mappings"]}
        self.assertEqual(
            {
                "template-mes/controller", "template-mes/dal", "template-mes/enums",
                "template-mes/framework", "template-mes/service", "template-mes/db/changelog",
                "template-mes/resources/mapper", "template-mes/ui/api/mes", "template-mes/ui/mes",
            },
            sources,
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/resources/db/changelog/business/changelog.yaml",
                "include": "db/changelog/business/mes/changelog.yaml",
            },
            mapping["consumerIntegration"]["liquibase"],
        )
        self.assertEqual(
            {
                "file": "yuheng-demo-ui/src/router/business.ts",
                "componentRegistry": "const mesViewComponents = import.meta.glob('../views/mes/**/*.{vue,tsx}')",
                "registration": "...mesViewComponents",
            },
            mapping["consumerIntegration"]["uiRoutes"],
        )
        self.assertTrue(
            {"dhtmlx-gantt", "jsbarcode", "qrcode", "tyme4ts"}
            <= {item["name"] for item in mapping["consumerDependencies"]["npm"]}
        )
        rendered = collect_sources(ROOT, mapping)
        self.assertIn(
            "yuheng-demo-server/yuheng-demo-business/src/main/resources/mapper/mes/qc/pendinginspect/MesQcPendingInspectMapper.xml",
            rendered,
        )
        self.assertIn(
            "yuheng-demo-ui/src/views/mes/md/unitmeasure/index.vue",
            rendered,
        )
        self.assertIn(
            "yuheng-demo-ui/src/api/mes/md/unitmeasure/index.ts",
            rendered,
        )
        for old, _ in mapping["replacements"]:
            if old.startswith("@/"):
                self.assertTrue(any(alias in old for alias in (
                    "@/api/mes/", "@/views/mes/", "@/api/system/", "@/views/system/",
                    "@/components/", "@/utils", "@/config/", "@/hooks/",
                )), old)
        for alias in (b"com.yuheng.template.mes", b"@/config/axios", b"@/utils/"):
            self.assertFalse(any(alias in value for value in rendered.values()), f"MES mapping left {alias!r}")
        type_dependencies = {
            item["name"] for item in mapping["consumerDependencies"]["npmDevDependencies"]
        }
        self.assertIn("@types/qrcode", type_dependencies)
        task_dialog = rendered[
            "yuheng-demo-ui/src/views/mes/pro/task/components/ProTaskSelectDialog.vue"
        ].decode("utf-8")
        self.assertIn("{ DICT_TYPE, getDictLabel } from 'yuheng-ui/compat/utils/dict'", task_dialog)
        barcode_detail = rendered[
            "yuheng-demo-ui/src/views/mes/wm/barcode/components/BarcodeDetail.vue"
        ].decode("utf-8")
        self.assertIn("{ escapeHtml } from 'yuheng-ui/compat/utils'", barcode_detail)

    def test_mes_strict_consumer_imports_and_barcode_key_types(self):
        dict_imports = {
            "template-mes/ui/mes/dv/checkplan/components/DvCheckPlanSelectDialog.vue": "import { DICT_TYPE, getDictLabel } from '@/utils/dict'",
            "template-mes/ui/mes/pro/task/components/ProTaskSelectDialog.vue": "import { DICT_TYPE, getDictLabel } from '@/utils/dict'",
            "template-mes/ui/mes/pro/workorder/components/ProWorkOrderSelectDialog.vue": "import { DICT_TYPE, getDictLabel, getIntDictOptions } from '@/utils/dict'",
            "template-mes/ui/mes/wm/salesnotice/components/WmSalesNoticeSelectDialog.vue": "import { DICT_TYPE, getIntDictOptions, getDictLabel } from '@/utils/dict'",
            "template-mes/ui/mes/wm/stocktaking/plan/components/StockTakingPlanSelect.vue": "import { DICT_TYPE, getDictLabel } from '@/utils/dict'",
        }
        for relative, expected_import in dict_imports.items():
            source = (ROOT / relative).read_text(encoding="utf-8")
            self.assertIn(expected_import, source, relative)
            self.assertNotIn("getDictLabel } from '@/utils/formatTime'", source, relative)
        barcode = (ROOT / "template-mes/ui/mes/wm/barcode/components/Barcode.vue").read_text(encoding="utf-8")
        self.assertIn("props.format as BarcodeFormatEnum", barcode)

    def test_mes_form_titles_use_safe_string_keying(self):
        unsafe = []
        for source in (ROOT / "template-mes/ui/mes").rglob("*.vue"):
            text = source.read_text(encoding="utf-8")
            if "titles[formType.value]" in text and "const titles: Record<string, string> = {" not in text:
                unsafe.append(source.relative_to(ROOT).as_posix())
        self.assertEqual([], unsafe, "MES form titles must support the full string form mode")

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
                if module == "bpm":
                    expected_replacements.extend(case["extra_replacements"])
                if module == "ai":
                    expected_replacements.extend(case["extra_replacements"])
                if module == "iot":
                    expected_replacements.extend(case["extra_replacements"])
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
                if module in ("wms", "pay", "pms", "erp", "member"):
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
        readme = (ROOT / "template-bpm/README.md").read_text(encoding="utf-8")
        self.assertIn("消费端 POM", readme)
        self.assertIn("P3", readme)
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
                "componentRegistry": "const bpmViewComponents = import.meta.glob('../views/bpm/{category,group,processExpression,processListener,processInstance,task}/**/*.{vue,tsx}')",
                "registration": "...bpmViewComponents",
            },
            payload["consumerIntegration"]["uiRoutes"],
        )
        expected_p3_ui = [
            "form/**",
            "model/**",
            "simple/**",
            "oa/leave/**",
            "processInstance/create/**",
            "processInstance/detail/**",
            "processInstance/report/**",
            "task/copy/**",
        ]
        self.assertEqual(expected_p3_ui, payload["consumerDependencies"]["uiP3Excludes"])
        ui_mapping = next(
            item for item in payload["mappings"] if item["source"] == "template-bpm/ui/bpm"
        )
        self.assertEqual(expected_p3_ui, ui_mapping["exclude"])
        self.assertEqual(
            sorted({new.replace("yuheng-ui/", "") for old, new in payload["replacements"] if old.startswith("@/")}),
            sorted(payload["consumerDependencies"]["yuhengUiSubpaths"]),
        )
        for old, new in payload["replacements"]:
            if old.startswith("@/"):
                self.assertTrue(new.startswith("yuheng-ui/compat/"), (old, new))
        rendered = collect_sources(ROOT, payload)
        bpm_ui = {
            path: content
            for path, content in rendered.items()
            if path.startswith("yuheng-demo-ui/src/views/bpm/")
            or path.startswith("yuheng-demo-ui/src/api/bpm/")
        }
        self.assertTrue(bpm_ui)
        self.assertFalse(
            any(
                old.encode() in content
                for old, _ in payload["replacements"]
                for content in bpm_ui.values()
            ),
            "BPM P2 UI mapping must not require consumer-private aliases",
        )
        self.assertEqual(
            {
                "category", "group", "processExpression", "processListener",
                "processInstance", "task", "utils",
            },
            {
                Path(path).relative_to("yuheng-demo-ui/src/views/bpm").parts[0]
                for path in bpm_ui
                if path.startswith("yuheng-demo-ui/src/views/bpm/")
            },
        )
        group_page = (ROOT / "template-bpm/ui/bpm/group/index.vue").read_text(encoding="utf-8")
        self.assertIn("name: undefined as string | undefined", group_page)
        self.assertIn("status: undefined as number | undefined", group_page)
        listener_form = (ROOT / "template-bpm/ui/bpm/processListener/ProcessListenerForm.vue").read_text(encoding="utf-8")
        self.assertIn("from './constants'", listener_form)
        listener_constants = (ROOT / "template-bpm/ui/bpm/processListener/constants.ts").read_text(encoding="utf-8")
        self.assertIn("export const BPM_PROCESS_LISTENER_EXECUTION_EVENT_OPTIONS", listener_constants)
        for relative, marker in (
            ("template-bpm/ui/bpm/processInstance/constants.ts", "export const BpmProcessInstanceStatus"),
            ("template-bpm/ui/bpm/utils/formatPast.ts", "export function formatPast2(ms: number): string"),
        ):
            self.assertIn(marker, (ROOT / relative).read_text(encoding="utf-8"))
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
