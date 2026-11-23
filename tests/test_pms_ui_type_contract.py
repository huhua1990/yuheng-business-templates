import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
UI = ROOT / "template-pms/ui/pms"


class PmsUiTypeContractTests(unittest.TestCase):
    def read(self, relative: str) -> str:
        return (UI / relative).read_text(encoding="utf-8")

    def test_tree_ref_uses_element_plus_tree_instance_type(self):
        source = self.read("kb/document/KnowledgeLibrarySidebar.vue")
        self.assertIn("import type { TreeInstance } from 'element-plus'", source)
        self.assertIn("ref<TreeInstance>()", source)
        self.assertNotIn("InstanceType<typeof ElTree>", source)

    def test_pms_callbacks_have_explicit_types(self):
        checks = {
            "kb/document/KnowledgeRecycleDetail.vue": "const parentId: number | undefined =",
            "kb/library/index.vue": "(groupId: number) => handleMoveGroup",
            "pm/project/config/ProjectMemberForm.vue": "(option: DictOption)",
            "pm/workbench/index.vue": "function getWorkItemType(): number | undefined",
        }
        for relative, expected in checks.items():
            with self.subTest(relative=relative):
                self.assertIn(expected, self.read(relative))

    def test_template_sorting_uses_a_checked_sortable_contract(self):
        readme = (ROOT / "template-pms/README.md").read_text(encoding="utf-8")
        self.assertIn("`sortablejs`", readme)
        self.assertIn("`@types/sortablejs`", readme)
        self.assertEqual(
            2,
            self.read("pm/project/template/ProjectTemplateForm.vue").count(
                "if (!(tableBody instanceof HTMLElement)) return"
            ),
        )
        for relative in (
            "kb/library/KnowledgeGroupManageDialog.vue",
            "pm/project/list/components/group/ProjectGroupList.vue",
            "pm/project/template/ProjectTemplateForm.vue",
        ):
            with self.subTest(relative=relative):
                self.assertNotIn("declare module 'sortablejs'", self.read(relative))

    def test_template_form_reuses_business_vo_types(self):
        source = self.read("pm/project/template/ProjectTemplateForm.vue")
        self.assertIn("ProjectTemplateApi.PmsProjectTemplateStatusVO", source)
        self.assertIn("ProjectTemplateApi.PmsProjectTemplateBoardVO", source)
        self.assertIn("(board: ProjectTemplateApi.PmsProjectTemplateBoardVO)", source)
        self.assertIn("(status: ProjectTemplateApi.PmsProjectTemplateStatusVO)", source)

    def test_readme_declares_consumer_shared_ui_contract(self):
        readme = (ROOT / "template-pms/README.md").read_text(encoding="utf-8")
        for contract in (
            "@/utils/auth",
            "@/utils/page",
            "@/utils/file",
            "@/utils/dict",
            "@/utils/formatTime",
            "yuheng-ui/compat/store/modules/user",
            "@/components/Echart/src/Echart.vue",
        ):
            with self.subTest(contract=contract):
                self.assertIn(contract, readme)


if __name__ == "__main__":
    unittest.main()
