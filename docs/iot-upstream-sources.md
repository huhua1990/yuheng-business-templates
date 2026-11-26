# IoT Upstream Source Snapshots

The IoT consumer mapping includes source files that are absent from the base template but required to compile and exercise the existing IoT module.

| Snapshot | Source repository and revision | Source path | Included scope | License |
|---|---|---|---|---|
| IoT Core contracts | `ruoyi-vue-pro`, `128a0e3bd3847d11b7f2f9e169dd36fce3b0b581` | `yudao-module-iot/yudao-module-iot-core/src/main/java/cn/iocoder/yudao/module/iot/core` | 51 Java files, including message bus, DTOs, enums, topics and utility classes | MIT; exact upstream `LICENSE` is retained as `template-iot/UPSTREAM-CORE-LICENSE.txt` |
| IoT UI/API | `yudao-ui-admin-vue3`, `050bac1eccfbe7393a1568d614151cc99501b949` | `src/api/iot`, `src/views/iot`, `src/assets/imgs/iot`, `src/assets/svgs/iot` | 16 API files, 96 view files, and 3 image/SVG assets | MIT; exact upstream `LICENSE` is retained as `template-iot/UPSTREAM-UI-LICENSE.txt` |

The UI source worktree had existing changes in `.env.local` and `vite.config.ts`; neither path is in the snapshot scope, and those changes were left untouched. IoT UI files and the two upstream `LICENSE` files were clean at the pinned source revision. No Core IoT artifact is published in the Yuheng release registry; the Core source is mapped as template-owned source and is not claimed as a released dependency.

The isolated P2 mapping excludes only `IotStorageInitRunner.java`, whose `ApplicationRunner` invokes the selected TDengine/IoTDB DAO initializers and exits the process if that time-series data source is absent. All other IoT template source, including both supported time-series DAO implementations and mapper resources, remains mapped and compile-covered. Runtime time-series initialization and API operations remain P3.
