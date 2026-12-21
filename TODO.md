# MaaMacGui TODO 与功能差异台账（个人 fork）

> 仅保存在个人 fork 的 `agents` 分支，本地通过 `.git/info/exclude` 忽略；不进入任何上游 PR。
> 与 `AGENTS.md` 配套使用：选任务前先在本文件查重，再对照上游 open PR / issue 确认。

- 快照时间：2026-12-21
- 对比基线：主仓库 `dev-v2` @ `1876c0e`（WPF / MaaCore），Mac GUI `master` @ `14b6f4d`
- 实时数据：`MaaMacGui` 63 open PR / 33 open issue；主仓库 `client: MacGui` 27 open issue
- 状态图例：
  - ✅ Mac 已实现
  - 🟡 Mac 部分实现（字段/选项/交互不全）
  - 🔴 Mac 未实现
  - 🔵 已有 open PR（在途，不要重复做）
  - 🟣 有 issue 无 PR（可认领）
  - ⚪ Core / 平台 / CI 问题，不属于 GUI 配置项
  - ⚠️ 多 PR 竞争或高冲突簇，先协调顺序

---

## 1. 任务队列

| 功能 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 开始唤醒 | `StartUpTask` | ✅ `StartupConfiguration` | — | 已实现 |
| 关闭游戏 | 后置动作 / `AsstCloseDownTask` | ✅ Mac 队列任务 `ClosedownConfiguration` | — | Mac 独有形态 |
| 刷理智 | `FightTask` | 🟡 基础可用，选项落后 | 见第 2 节 | 多项在途 |
| 基建换班 | `InfrastTask` | 🟡 基础可用，选项落后 | 见第 3 节 | 多项在途 |
| 自动公招 | `RecruitTask` | 🟡 基础可用，选项落后 | 见第 4 节 | 部分在途 |
| 信用及购物 | `MallTask` | 🟡 基础可用，选项落后 | 见第 5 节 | 多项在途 |
| 领取奖励 | `AwardTask` | 🟡 缺签到活动 | #165 | 🔵 在途 |
| 更换主题 | `SwitchThemeTask` | ✅ `SwitchThemeConfiguration` | — | 已实现 |
| 自动肉鸽 | `RoguelikeTask` | 🟡 基础可用，新字段落后 | 见第 7 节 | 多项在途 |
| 生息演算 | WPF 小游戏页 | ✅ Mac 队列任务 `ReclamationConfiguration` | — | Mac 独有形态，选项少于 WPF |
| 干员培养 OperProgress | `OperProgressTask`（6.19 新增） | 🔴 无 | issue #148 | 🟣 空白，可认领 |
| 更新数据 UserDataUpdate | `UserDataUpdateTask` | 🔴 无 | issue #141 / PR #140 | 🔵 在途 |
| 库存保持 DepotMaintain | `DepotMaintainTask` | 🔴 无 | issue #142 #104 / PR #116 | 🔵 在途 |
| 自定任务 Custom | `CustomTask`（仅调试） | 🔴 无 | PR #129 | 🔵 在途 |
| 队列操作：运行一次 / 从此处运行 / 复制 / 重命名 | `TaskQueueView` 右键菜单 | 🔴 仅拖拽排序、添加、删除、启用开关 | 无直接 PR | 🟣 空白，中冲突（改 `TasksContent`/`TaskDetail`） |
| 完成后动作（PostAction） | `PostActionSetting` / `PostActionUserControl` | 🔴 无；`MaaMessage.swift` 有 TODO | 无直接 PR | 🟣 空白 |
| 任务运行时长上限 | — | 🔴 无 | PR #132 | 🔵 在途 |
| 多配置档案管理 | `ConfigFactory` / `ConfigurationMgrUserControl` | 🔴 只有 `DailyTaskProfile` 键，无管理 UI | 无 PR | 🟣 空白 |
| 任务队列日志/状态对齐 WPF | WPF 日志卡片/色板/状态 | 🟡 部分 | issue #108 / PR #107 | 🔵 在途 |

---

## 2. 刷理智（Fight）

| 功能 / 选项 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 基础关卡、理智药、源石、次数、连战、指定材料、临期药天数、博朗台、企鹅 ID | `FightTask` | ✅ | — | 已实现 |
| 关卡名小写导致启动失败 | — | 🟡 待修 | issue #155 / PR #163 | 🔵 在途 |
| 错误关卡名无反馈 / 启动失败只报“连接失败” | — | 🔴 | issue #4737 #194（主仓库 #4737） | 🟣 空白，可认领 |
| 临期理智药「24小时内 / 1天内」表述歧义 | — | 🔴 | issue #193 | 🟣 空白，可认领 |
| 备选关卡 / 关卡计划 | `StagePlan`、`UseOptionalStage` | 🔴 | 主仓库 #11235 / PR #115 #84 | ⚠️ 多个竞争 PR |
| 每周执行日（周计划） | `UseWeeklySchedule` / `WeeklySchedule` | 🔴 | PR #94 | 🔵 在途 |
| 按仓库库存设置目标 | `IsInventoryTarget` | 🔴 | PR #180 | 🔵 在途 |
| 活动结束前使用本周临期药 | `UseExpireMedicineForActivity` | 🔴 | PR #172 | 🔵 在途 |
| 关卡选择器同步当期活动关卡与掉落 | — | 🔴 | PR #196 | 🔵 在途 |
| 今日关卡小提示接入活动数据 | — | 🟡 硬编码 7 个关卡 + 静态提示 | PR #131 #42 #99 | ⚠️ 多个竞争 PR |
| 自定义剿灭关卡 | `UseCustomAnnihilation` / `AnnihilationStage` | 🔴 | 无 PR | 🟣 空白 |
| 隐藏不可用关卡 / 手动输入状态 / 重置模式 | `HideUnavailableStage`、`IsStageManually`、`StageResetMode` | 🔴 | 无 PR | 🟣 空白 |

---

## 3. 基建换班（Infrast）

| 功能 / 选项 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 基础模式、设施、无人机、阈值、补货、宿舍、继续训练、会客室消息板、自定义文件/计划索引 | `InfrastTask` | ✅ | — | 已实现 |
| 回收站、副手换人 | `InfrastTask` 新设施 | ✅ 已合入 | PR #185（2026-12-02） | 已实现 |
| 线索交流 / 赠送线索 | `ReceptionClueExchange`、`SendClue` | 🔴 | 无 PR | 🟣 空白 |
| 菲亚梅塔心情恢复 | `FiammettaTarget1-3`、`FiammettaRecoveryEnabled` | 🔴 | PR #167 | 🔵 在途 |
| 自定义基建排班（顺序选班、换班时间、按时间轮换、预设 UI） | `CustomInfrastConfig` / `PlanSelect` | 🟡 只支持加载 JSON 文件 | PR #98 #124 #128（主仓库 #5640） | ⚠️ 三 PR 重叠，高冲突 |
| 特殊干员/设施策略（松树、感知信息、世间愁、深海猎人） | `UsePinusSylvestris` 等 | 🔴 | 无 PR | 🟣 空白 |
| 加工站无法入驻 | — | 🟡 Bug | issue #158 | 🟣 无 PR，待排查 |

---

## 4. 自动公招（Recruit）

| 功能 / 选项 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 刷新/选择/确认星级、首选标签、额外标签模式、次数、加急、跳过小车、招募时长、企鹅/一图流上报 | `RecruitTask` | ✅ | — | 已实现 |
| 公招首选与保留标签配置 | `PreferTagEnabled`、`PreserveTagEnabled`、`PreserveTagList`、`Level3PreferTags` | 🔴 | PR #166 | 🔵 在途 |
| 三星招募许可保留 | `Level3RecruitmentPermitReserveEnabled` / `Level3RecruitmentPermitReserve` | 🔴 | 无 PR | 🟣 空白 |
| 按客户端设置上报服区、入队失败清理 | — | 🟡 待修 | PR #187 | 🔵 在途 |

---

## 5. 信用及购物（Mall）

| 功能 / 选项 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 购物、优先/黑名单、信用溢出强购、只买折扣、保留信用、访友、信用战、编队 | `MallTask` | ✅ | — | 已实现 |
| 每游戏日只打一次信用战 / 访友达上限后跳过 | `CreditFightOnceADay`、`VisitFriendsOnceADay` | 🔴（源码 TODO 已标） | PR #162 | 🔵 在途 |
| 按当前客户端解析信用商店名单 | — | 🔴 | PR #191 | 🔵 在途 |
| “借助战赚信用”无法勾选 | — | 🟡 Bug | issue #118 | 🟣 空白，可认领 |
| 活动商店误买黑名单商品 | — | ⚪ Core 逻辑 | 主仓库 #19613 | ⚪ 非 GUI |

---

## 6. 领取奖励（Award）

| 功能 / 选项 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 日常、邮件、免费寻访、源石、挖矿、特殊访问 | `AwardTask` | ✅ | — | 已实现 |
| 签到活动奖励 | `SignInEvent` | 🔴 | PR #165 | 🔵 在途 |

---

## 7. 自动肉鸽（Roguelike）

| 功能 / 选项 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 主题（含 BlackFlow）、难度、模式、分队、角色、核心干员、支援、开局次数、投资、精二、密文板、月度/深入调查、开局奖励、黑流培育目标 | `RoguelikeTask` | ✅ 主体已实现 | — | 已实现 |
| 黑流树海结局选择与疾速飞行 | `BlackFlowEnding`、`BlackFlowFastFlight` | 🔴 | PR #169 | 🔵 在途 |
| 黑流开局奖励与开发版实托邦 | `BlackFlowStartRewards`、`BlackFlowStartUtopia` 等 | 🔴 | PR #170 | 🔵 在途 |
| ADB 肉鸽种子开局 | `StartWithSeed` / `Seed` | 🔴 | PR #171 | 🔵 在途 |
| 开局干员列表 / 额外开局干员 | `StartingOpers`、`UseAdditionalStartingOpers` | 🔴 | 无 PR | 🟣 空白 |
| 开局推荐配置说明 | — | 🔴 | issue #137 / PR #138 #139 | ⚠️ 两个竞争 PR |
| 黑流开局奖励优先级 | `BlackFlowStartRewardPriority` | 🔴 | 无 PR（#170 部分相关） | 🟣 待确认 |
| 深入调查卡结算页 | — | ⚪ Core 逻辑 | 主仓库 #19700 | ⚪ 非 GUI |
| 日服水月/萨米不期而遇卡住 | — | ⚪ Core 逻辑 | 主仓库 #10381 | ⚪ 非 GUI |

---

## 8. 生息演算 / 卫戍协议 / 小游戏

| 功能 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 生息演算基础配置 | `ReclamationUserControlModel` / `AsstReclamationTask` | ✅ 基础 | — | 选项少于 WPF |
| 卫戍协议入口与配置 | `AsstStrongholdProtocolTask` | ✅ 在“小游戏”页 | — | 已实现 |
| 卫戍协议刷三连模式（蚀刻章） | — | 🔴 | PR #195 | 🔵 在途 |
| 卫戍协议干员摆放方向优化 | — | ⚪ Core/作业 | 主仓库 #19450 | ⚪ 非 GUI |
| 隐秘战线入口、结局/事件选择、运行日志 | 小游戏页 | 🟡 部分 | issue #130 / PR #173 | 🔵 在途 |
| 小游戏自动提升潜能与缺口材料合成 | — | 🔴 | PR #134 | 🔵 在途 |

---

## 9. 自动战斗（Copilot）

| 功能 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 普通 / 保全 / 悖论作业、内置/外部/列表、拖拽导入、视频识别入口 | `CopilotView` | ✅ 主体已实现 | — | 已实现 |
| 普通/磨难难度选择、关卡名显示 | `CopilotModel` / 难度字段 | 🟡 | issue #123 / PR #154 | 🔵 在途 |
| PRTS.plus 作业搜索与干员筛选 | 作业站 | 🔴 | PR #113 | 🔵 在途 |
| 作业列表 | — | 🔴 | PR #49 | 🔵 在途 |
| 作业集（set）支持 | `CopilotSet` | 🟡 列表模式部分实现 | PR #92（已关闭未合并） | 需确认现状 |
| 忽略干员属性等设置 | — | 🔴 | issue #145 | 🟣 空白，可认领 |
| 作业无法开始且无报错 | — | 🔴 | issue #194 | 🟣 空白，可认领 |
| 活动开场界面导致战斗判定超时 | — | ⚪ Core/作业 | 主仓库 #18310 | ⚪ 非 GUI |
| 借助战抄作业 | — | 🟡 待确认 | 主仓库 #96 | 需确认 |

---

## 10. 工具页

| 功能 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 公招词条识别 | `ToolboxView` 公招识别 | ✅ | — | 已实现 |
| 仓库材料识别 | `Depot` | ✅ 基础；存在“不显示结果”问题 | issue #149 #82 / PR #86 | 🔵 修复在途 |
| 仓库识别结果持久化/同步 | `DataSync` | 🔴 `MaaMessage.swift` TODO | 无 PR | 🟣 空白 |
| 干员列表识别 | `OperBox` | ✅ 基础；结果持久化 TODO | — | 已实现 |
| 干员识别导出 JSON / Markdown / CSV / 剪贴板 | `ExportOperBox*` | 🟡 个人分支已实现 JSON/MD/CSV + 剪贴板，待提上游 PR | 主仓库 #7822 | ✅ 个人分支 `feat/operbox-export` @ `e1ab453`；上游无 open PR |
| 干员寻访（Gacha） | `Gacha` | ✅ | — | 已实现 |
| 窥屏（Peep） | `Gacha.Peep` | 🔴 | PR #174 | 🔵 在途 |
| 小游戏（含像素画） | `MiniGame` | ✅ 主体 | — | 已实现 |
| 视频作业识别 | `VideoRecog` | ✅ 在 `UtilityEntry.video`（列表隐藏） | — | 已实现 |
| 分辨率指南 | — | ✅ Mac 独有 `MaaToolsView` | — | Mac 领先 |
| 复制版本信息 / 显示 Core 版本 | — | 🔴 | PR #90 | 🔵 在途 |

---

## 11. 设置与系统集成

| 功能 | WPF 参考 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- | --- |
| 连接设置（触控模式、地址、截图模式、Gzip、adb-lite） | `ConnectSettingsUserControlModel` | ✅ 含 MacPlayTools / MacSCK | — | 已实现 |
| 游戏设置（客户端类型） | `GameSettingsUserControlModel` | ✅ 客户端类型 | — | 已实现 |
| 系统设置（防睡眠、WebGPU） | `PerformanceUserControlModel` 部分 | ✅ 基础 | — | 部分实现 |
| 性能/推理设置（推理后端、GPU/CPU、OCR 等） | `PerformanceUserControlModel` | 🟡 仅 WebGPU 开关 | 无 PR | 🟣 空白 |
| 更新设置（Sparkle、资源更新源、自动更新） | `VersionUpdateSettingsUserControlModel` | ✅ | — | 已实现 |
| 通知 / 外部通知（Bark、Telegram、Discord、SMTP 等） | `ExternalNotificationService` 等 | 🔴 | PR #63；#146 #147 已关闭未合并 | ⚠️ 需协调 |
| 全局热键 | `HotKeyManager` | 🔴 | PR #177 | 🔵 在途 |
| 成就系统 | `AchievementTrackerHelper` | 🔴 | PR #181 | 🔵 在途 |
| 公告窗口 | `AnnouncementDialogView` | 🔴 | PR #175 | 🔵 在途 |
| 登录时启动 | — | 🔴 | PR #168 | 🔵 在途 |
| 关闭窗口常驻菜单栏 / 后台驻留 | 托盘 `NotifyIcon` | 🔴 | 主仓库 #14140 / PR #150 | 🔵 在途 |
| 退出应用后的后台定时调度 | `TimerSettings` | 🔴 | PR #179 | 🔵 在途 |
| 定时任务强制启动与执行记录 | — | 🔴 | PR #178 | 🔵 在途 |
| 任务前后脚本 | `PostAction` / 脚本设置 | 🔴 | 主仓库 #7010 / PR #176 | 🔵 在途 |
| 远程控制 | `RemoteControlService` | 🔴 | PR #53 | 🔵 在途 |
| Shortcuts 支持（RunMAA / StopMAA） | — | 🔴 | PR #45 | 🔵 在途 |
| 每日报告 | `DailyReport*` | 🔴 | 无 PR | 🟣 空白 |
| 多配置档案 | `ConfigFactory` | 🔴 | 无 PR | 🟣 空白 |
| 问题反馈 / 关于页 | `IssueReportUserControl` / `AboutUserControl` | 🔴 | 无 PR | 🟣 空白（低优先） |
| 设置搜索 | `SettingsView` 搜索框 | 🔴 | 无 PR | 🟣 空白（低优先） |

---

## 12. 任务生命周期 / 定时 / 可靠性

| 问题 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- |
| 任务运行中 ⌘R 界面与 Core 状态不同步 | 🔴 | issue #133 / PR #161 | 🔵 在途 |
| 停止时未等待 Core 真正停止 | 🔴 | issue #189 / PR #190 | 🔵 在途 |
| 定时任务首次连接失败不重试 | 🔴 | PR #186 | 🔵 在途 |
| 游戏掉线/闪退后不停止任务并重试 | 🔴 | 主仓库 #17775 / #10597 / #14575 / #74；PR #77 #186 | 🔵 在途 |
| 自动打开游戏无后续响应 | 🔴 | 主仓库 #19288 | 🟣 空白，待排查 |
| 截图调用无响应时任务无法停止 | 🔴 | 主仓库 #19352 | 🟣 空白（Core） |
| 任务完成后退出崩溃（SIGABRT） | 🔴 | 主仓库 #19464 | 🟣 空白（Core） |

---

## 13. 连接 / 平台 / Core

| 项目 | 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- |
| PlayCover 环境检测 | 🔴 | PR #151 | 🔵 在途 |
| 应用宝 Mac 动态显示器连接 | 🔴 | issue #156 / 主仓库 #18713 / PR #157 | 🔵 在途 |
| Mac App Store 版本支持 | 🔴 | 主仓库 #18345 / PR #143 | 🔵 在途 |
| 连接稳定性（NWConnection 重建） | 🟡 | PR #71 | 🔵 在途 |
| 用户资源不兼容回退 | 🟡 | PR #117 | 🔵 在途 |
| WDA 触控模式 | 🔴 | PR #80（draft） | 🔵 在途 |
| 手动更新资源文件 | 🟡 | 主仓库 #10033 | 🟣 文档/流程类 |
| PlayTools 缩放手势不支持（基建识别失败） | 🔴 | 主仓库 #18909 | 🟣 空白（Core） |
| 设备内截图代理降低截图开销 | 🔴 | 主仓库 #19470 | 🟣 空白（Core） |
| MuMu 生息演算闪退 | 🔴 | 主仓库 #19231 | 🟣 空白（Core） |
| PlayCover 自动战斗失败 / 卡死闪退 | 🔴 | 主仓库 #12352 #102 #100 | 🟣 空白（平台） |
| 更新 minitouch 到 v1.3.2 | 🔴 | 主仓库 #17777 | 🟣 空白（Core） |
| alpha 增加 Linux/macOS 产物 | 🔴 | 主仓库 #17836 | 🟣 空白（CI） |
| 新版本不兼容旧 macOS | 🟡 最低 macOS 14.0 | issue #153 | 产品限制，需说明 |
| 截图黑屏（开发者版） | 🟡 | issue #105 | 🟣 待排查 |
| 连接不上（环境问题） | — | issue #183 | 支持类，非代码 |

---

## 14. 本地化 / UI / 文档

| 项目 | Mac 现状 | 关联 Issue/PR | 查重结论 |
| --- | --- | --- | --- |
| 本地化仅 zh-Hans / en / ko | 🟡 缺 zh-tw / ja-jp | issue #160 / #114 / PR #24 | ⚠️ 在途，勿批量改 xcstrings |
| 刷理智日志英文翻译晦涩 | 🔴 | issue #152 / PR #164 | 🔵 在途 |
| 肉鸽设置开局推荐提示 | 🔴 | issue #137 / PR #138 #139 | ⚠️ 竞争 |
| 侧栏底部图标对齐 | 🟡 | PR #125 | 🔵 在途 |
| 工具提示（悬浮显示文字 / 即时跟随） | 🟡 | 主仓库 #57 / PR #62 | 🔵 在途 |
| `MaaMessage.swift` 约 104 处 TODO（Localization 17、Achievement 16、LogCard 14、ViewState 11、Notification 11 等） | 🔴 | 无集中 PR | 🟣 可按类别小步认领 |
| Mac 用户文档（主仓库） | 🟡 部分过时 | 无 PR | 🟣 可认领，注意五语言同步 |

---

## 15. Mac 独有 / 领先 WPF 的功能

- 关闭游戏作为队列任务；生息演算作为队列任务。
- PlayTools 触控模式与 MacSCK 系统屏幕捕捉；PlayCover 适配。
- 分辨率指南（`MaaToolsView`）。
- Sparkle 应用更新 + 开发版通道；MirrorChyan 资源更新（钥匙串存 CDK）。
- 应用宝 Mac 动态显示器（PR #157 在途）。
- macOS 27.3 截图模式等平台前瞻适配。

---

## 16. 查重汇总

### 16.1 已被 open PR 覆盖（不要重复做）

- 任务：更新数据 #140、库存保持 #116、自定任务 #129、运行时长上限 #132、定时重试 #186、强制启动/执行记录 #178、后台定时 #179、前后脚本 #176、登录启动 #168、热键 #177、成就 #181、公告 #175、后台常驻 #150、通知 #63、远程控制 #53、Shortcuts #45、日志/状态对齐 #107。
- 刷理智：小写关卡名 #163、备选关卡 #115 #84、周计划 #94、库存目标 #180、活动临期药 #172、活动关卡同步 #196、今日关卡提示 #131 #42 #99、英文日志 #164。
- 基建：菲亚梅塔 #167、自定义排班 #98 #124 #128。
- 公招：首选/保留标签 #166、服区上报 #187。
- 信用：每日一次/访友上限 #162、客户端名单 #191。
- 奖励：签到活动 #165。
- 肉鸽：黑流结局/疾速飞行 #169、黑流开局奖励 #170、种子开局 #171、开局提示 #138 #139。
- 自动战斗：难度 #154、作业搜索 #113、作业列表 #49。
- 工具/小游戏：干员寻访窥屏 #174、隐秘战线 #173、小游戏潜能/合成 #134、仓库识别修复 #86。
- 平台：PlayCover 检测 #151、应用宝 #157、App Store #143、连接稳定性 #71、资源回退 #117、WDA #80。
- 其他：版本信息 #90、工具提示 #62、图标对齐 #125、NSLocalizedString #24、肉鸽提示 #138 #139。

### 16.2 有 issue 无 PR / 无人认领（优先可做）

| 优先级 | 事项 | 入口 | 冲突风险 |
| --- | --- | --- | --- |
| P0 | 干员识别导出 JSON/MD/CSV | 主仓库 #7822 | 低（个人分支 `feat/operbox-export` 已做，待提 PR） |
| P0 | 刷理智错误关卡名反馈 | #4737、#194 | 低（#163 只修小写） |
| P0 | 临期理智药表述歧义 | #193 | 低 |
| P0 | 信用战“借助战赚信用”无法勾选 | #118 | 低 |
| P0 | 加工站无法入驻 | #158 | 低（需排查） |
| P0 | 自动战斗忽略干员属性等设置 | #145 | 低 |
| P0 | 自动战斗作业无法开始且无报错 | #194 | 低 |
| P1 | 干员培养 OperProgress 任务 | #148 | 低（需接任务队列） |
| P1 | 性能/推理设置 | WPF `PerformanceUserControlModel` | 低 |
| P1 | 多配置档案管理 | WPF `ConfigFactory` | 中 |
| P1 | 基建线索交流 / 赠送线索 | WPF `ReceptionClueExchange` / `SendClue` | 低 |
| P1 | 公招三星许可保留 | WPF `Level3RecruitmentPermitReserve*` | 低 |
| P1 | 肉鸽开局干员列表 | WPF `StartingOpers` | 中 |
| P1 | 每日报告 | WPF `DailyReport*` | 中 |
| P1 | 完成后动作 | WPF `PostAction*` | 中 |
| P1 | 刷理智自定义剿灭 / 隐藏不可用关卡 | WPF `FightTask` | 低 |
| P1 | 仓库/干员识别结果持久化 | `MaaMessage.swift` TODO | 低 |
| P2 | `MaaMessage.swift` Localization / Tooltip / LogStyle 类 TODO | `MaaMessage.swift` | 低（按类拆分） |
| P2 | Mac 用户文档更新 | 主仓库 `docs/` | 低（五语言同步） |
| P2 | 问题反馈 / 关于页 / 设置搜索 | WPF Settings | 低（低优先） |
| P3 | 自动打开游戏无响应 | 主仓库 #19288 | 中（Core/平台） |

### 16.3 高冲突簇（先协调，不要直接开新 PR）

- 任务生命周期/队列/定时：#161 #162 #163 #176 #178 #179。
- 刷理智：#115 #84 #94 #99 #131 #42 #172 #180 #196。
- 基建排班：#98 #124 #128。
- 肉鸽开局提示：#138 #139（二选一）。
- 通知：#63 与已关闭的 #146 #147。
- 自动战斗：#49 #113 #154。
- 本地化：#24 #164 与所有新增文案 PR。
- 小游戏/成就/窥屏/隐秘战线：#134 #173 #174 #181。

---

## 17. 个人 fork 推荐 TODO（按执行顺序）

### P0：1~3 天可交付，低冲突
1. 干员识别导出（#7822）——个人分支 `feat/operbox-export` 已实现，转去验证与提 PR。
2. 刷理智错误反馈（#4737 / #194）。
3. 临期理智药文案歧义（#193）。
4. 信用战“借助战赚信用”勾选问题（#118）。
5. 自动战斗：忽略干员属性设置（#145）、作业失败提示（#194）。
6. 基建加工站无法入驻排查（#158）。
7. 刷理智自定义剿灭 / 隐藏不可用关卡（无 PR）。
8. `MaaMessage.swift` 中 Localization/Tooltip/LogStyle 类 TODO 小步清理。

### P1：补齐 WPF 已有、Mac 空白的功能
9. 干员培养 OperProgress 任务（#148）。
10. 性能/推理设置页。
11. 多配置档案管理。
12. 基建线索交流 / 赠送线索；公招三星许可保留。
13. 肉鸽开局干员列表；黑流开局奖励优先级确认。
14. 每日报告；完成后动作。
15. 仓库/干员识别结果持久化。

### P2：基础设施与协作
16. 给 `MaaMacGui` 加 `xcodebuild` Debug PR 构建 CI（issue #182 建议；仓库无 `.github`，先与维护者确认）。
17. 帮在途 PR 做组合验证/评审，尤其是任务生命周期与刷理智簇。
18. 更新 Mac 用户文档（主仓库 `docs/`，五语言同步）。

### P3：Core / 平台（需要 C++/ObjC++ 与 Xcode 构建能力）
19. PlayTools 缩放手势（主仓库 #18909）。
20. 截图无响应无法停止（主仓库 #19352）。
21. 任务完成退出崩溃（主仓库 #19464）。
22. 设备内截图代理（主仓库 #19470）。
23. 自动打开游戏无响应（主仓库 #19288）。
24. minitouch 升级（主仓库 #17777）、alpha Linux/macOS 产物（主仓库 #17836）。

---

## 18. 维护约定

- 每次开工前更新本文件：把新发现的 issue/PR 补进对应小节，并在“查重结论”标注状态。
- 上游 PR 状态变化（合并/关闭/新开）后，重新跑一次 GitHub 检索并更新“快照时间”。
- 本文件与 `AGENTS.md` 一样只存在于 `agents` 分支，不提交到 `master` 或上游 PR。
