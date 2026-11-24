import json
import unittest
from pathlib import Path

from tools.template_update import collect_sources, load_mapping


ROOT = Path(__file__).resolve().parents[1]
MAPPING_PATH = ROOT / "docs/template-im-mapping.example.json"


class ImConsumerContractTests(unittest.TestCase):
    def test_mapping_covers_complete_im_sources_and_rewrites_all_packages(self):
        mapping = load_mapping(MAPPING_PATH)
        rendered = collect_sources(ROOT, mapping)

        self.assertEqual("im", mapping["module"])
        self.assertIn(
            "yuheng-demo-server/yuheng-demo-business/src/main/java/com/yuheng/demo/module/im/package-info.java",
            rendered,
        )
        self.assertTrue(any(path.endswith("/im/controller/admin/manager/rtc/ImRtcCallManagerController.java") for path in rendered))
        self.assertTrue(any(path.endswith("/im/job/rtc/ImRtcCallCleanupJob.java") for path in rendered))
        self.assertTrue(any(path.endswith("/im/mq/consumer/friend/AdminUserProfileUpdateConsumer.java") for path in rendered))
        self.assertIn(
            "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/resources/db/changelog/business/im/changelog.yaml",
            rendered,
        )
        self.assertTrue(any(path.startswith("yuheng-demo-ui/src/api/im/") for path in rendered))
        self.assertTrue(any(path.startswith("yuheng-demo-ui/src/views/im/") for path in rendered))
        self.assertFalse(any(b"com.yuheng.template.im" in content for content in rendered.values()))

    def test_mapping_declares_direct_dependencies_and_consumer_wiring(self):
        mapping = json.loads(MAPPING_PATH.read_text(encoding="utf-8"))
        dependencies = mapping["consumerDependencies"]
        self.assertTrue(any(item["artifactId"] == "yuheng-dependencies" for item in dependencies["mavenBoms"]))
        self.assertIn("yuheng-server", {item["artifactId"] for item in dependencies["maven"]})
        self.assertIn(
            "sensitive-word",
            {item["artifactId"] for item in dependencies["maven"]},
            "IM uses SensitiveWordBs directly and must declare that Maven dependency for consumer builds.",
        )
        self.assertIn("livekit-client", {item["name"] for item in dependencies["npm"]})
        self.assertIn("compat/store", dependencies["yuhengUiSubpaths"])
        self.assertNotIn(
            "compat/assets/audio/im/message-tip.mp3",
            dependencies["yuhengUiSubpaths"],
            "The IM notification sound is consumer-owned static media, not a Core package export.",
        )
        self.assertIn(
            ["@/assets/audio/im/message-tip.mp3", "@/assets/audio/im/message-tip.mp3"],
            mapping["replacements"],
        )
        self.assertEqual(
            "template-im/ui/assets/audio/im/message-tip.mp3 -> yuheng-demo-ui/src/assets/audio/im/message-tip.mp3",
            mapping["consumerIntegration"]["staticAssets"]["messageTipAudio"],
        )
        self.assertIn(
            "yuheng-demo-ui/src/assets/audio/im/message-tip.mp3",
            collect_sources(ROOT, mapping),
        )

    def test_im_types_match_core_user_and_element_plus_contracts(self):
        friend_dialog = (ROOT / "template-im/ui/im/home/components/friend/FriendAddDialog.vue").read_text(encoding="utf-8")
        user_info = (ROOT / "template-im/ui/im/home/components/user/UserInfo.vue").read_text(encoding="utf-8")
        self.assertIn("toUserId: targetUserId", friend_dialog)
        self.assertIn("'onUpdate:modelValue': (value: CheckboxValueType)", user_info)
        for relative in (
            "template-im/ui/api/im/message/channel/index.ts",
            "template-im/ui/api/im/message/group/index.ts",
            "template-im/ui/api/im/message/private/index.ts",
        ):
            self.assertNotRegex((ROOT / relative).read_text(encoding="utf-8"), r"\bparams,?\s*signal\b|\bsignal\s*$")

    def test_mapping_declares_vueuse_for_direct_im_imports(self):
        mapping = json.loads(MAPPING_PATH.read_text(encoding="utf-8"))
        self.assertIn("@vueuse/core", {item["name"] for item in mapping["consumerDependencies"]["npm"]})

        integration = mapping["consumerIntegration"]
        self.assertEqual(
            "db/changelog/business/im/changelog.yaml",
            integration["liquibase"]["include"],
        )
        self.assertIn("import.meta.glob('../views/im/**/*.{vue,tsx}')", integration["uiRoutes"]["componentRegistry"])
        self.assertIn("...imViewComponents", integration["uiRoutes"]["registration"])
        self.assertEqual(
            [{
                "file": "yuheng-demo-server/yuheng-demo-server-bootstrap/src/main/java/com/yuheng/demo/server/controller/DefaultController.java",
                "mapping": "/admin-api/im/**",
                "handler": "im404",
            }],
            integration["disabledRoutesToRemove"],
        )

    def test_im_unread_title_uses_current_document_title_without_private_store_getter(self):
        source = (ROOT / "template-im/ui/im/home/index.vue").read_text(encoding="utf-8")
        self.assertRegex(source, r"document\.title\.replace\(/\^\(\?:\\\(\\d\+\(\?:\\\+\)\?条未读\\\)\)\+/")
        self.assertNotIn("appStore.getTitle", source)


if __name__ == "__main__":
    unittest.main()
