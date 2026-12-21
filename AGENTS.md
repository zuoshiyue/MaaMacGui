# MaaMacGui 开发红线与 Agent 约定（个人 fork）

本文件适用于 `zuoshiyue/MaaMacGui` 个人 fork 上的全部 Agent 与自动化开发。
上游仓库 `MaaAssistantArknights/MaaMacGui` 没有本文件；本文件只约束本 fork 内的开发行为。

---

## 0. 项目定位

- 本仓库是 MAA 的 macOS GUI（Swift / SwiftUI，Xcode 工程，最低 macOS 14.0，universal）。
- MAA Core（C++/ObjC++）、构建脚本、发布流水线、用户文档都在主仓库 `MaaAssistantArknights/MaaAssistantArknights`（默认分支 `dev-v2`）。
- 本仓库在上游只是主仓库的 submodule；上游 submodule 指针由主仓库 workflow 自动更新，**不要在主仓库提 submodule 指针 PR**。

---

## 1. 绝对禁止（违反会导致 PR 被关闭、账号被处理或数据损失）

### 1.1 提交与 PR 文案

- **禁止**在 commit message、PR 标题/正文、issue 评论中出现明显 AI 生成特征。上游 `docs/zh-cn/develop/development.md` 明确点名：
  - `不是……而是……` 句式
  - 列出不重要的具体数字
  - 连续的极短句子
  - 过于口语化的表述
  - 错误的术语翻译（如用“端口”代替“移植”）
  - `Co-Authored-By`、`Generated with ...` 及类似标记
- **禁止**使用 Merge Commit；提交信息必须符合 Conventional Commits（`feat:` / `fix:` / `docs:` / `refactor:` / `chore:` / `test:` 等）。
- PR 标题中中文与英文/数字之间留一个空格（bot 也会自动修，直接写好）。
- 日常改动**不要**自行修改 `CHANGELOG.md`。
- 未经用户明确确认，**不要**向上游仓库开 PR、发评论、提 issue 或 push 到上游。

### 1.2 许可证、品牌与社区协议

- 代码遵循 AGPL-3.0；修改分发必须开源，网络服务使用同样触发开源义务。
- MAA Logo 不适用 AGPL，版权归画师与 MAA Team；未经明确许可不得商用。
- 禁止宣称与 MAA Team 存在合作关系。
- 禁止在森空岛、明日方舟/鹰角官方账号及官方内容的交互区提及或传播 MAA。
- 禁止传播、讨论游戏未公开/泄露内容。
- 禁止售卖 MAA 本体且不提供 GitHub 仓库地址与售后；软件免费、服务收费。
- 禁止技术干扰 MAA 正常运行、恶意篡改、攻击服务器、工作室刷号、掩盖作弊。
- 反馈只走 GitHub Issue 模板；安全问题走 Security Advisory。

### 1.3 仓库与文件红线

- **禁止**修改签名、Team、Bundle ID、公证相关配置（`DEVELOPMENT_TEAM`、`CODE_SIGN_IDENTITY`、`ExportOptions.plist` 等）；本地调试用自己的签名，不要提交。
- **禁止**提交对 `Version.xcconfig` 的本地版本改动：`MARKETING_VERSION` / `CURRENT_PROJECT_VERSION` 由上游 CI 写入。
- **禁止**提交密钥、token、CDK、证书、`Local.xcconfig`、个人路径；MirrorChyan CDK 只存钥匙串。
- **禁止**提交构建产物：`build/`、`DerivedData/`、`*.xcarchive`、`*.dmg`、`.swiftpm`、`xcuserdata`。
- **禁止**直接修改 `MeoAsstMac.xcodeproj/project.pbxproj` 的签名、Team、依赖版本，除非任务明确要求且用户确认。
- **禁止**编辑上游 `MaaMacGui` 之外的仓库（主仓库 Core 改动属于另一个 fork 与另一套规则）。
- **禁止**在本仓库改动 `AGENTS.md` / `TODO.md` 本身，除非用户明确要求。
- `AGENTS.md` 与 `TODO.md` 只保存在 fork 的 `agents` 分支，并被本地 `.git/info/exclude` 忽略；**禁止**用 `git add -f` 把它们提交到其他分支。本地 `pre-commit` 与 `pre-push` 钩子会拦截包含这两个文件的分支，且禁止直接 push 到 `upstream`。
- 选任务前先读 `TODO.md` 的查重台账（已实现/在途 PR/空白项），避免与上游 open PR 重复。
- **禁止**大范围格式化无关文件、重排 `Localizable.xcstrings` 全部 key、顺手“重构”无关代码；一个 commit/PR 只做一件事。
- **禁止**把个人 fork 的 `AGENTS.md` 提交带进上游 PR：开上游 PR 时从 `upstream/master` 建分支，不要从本 fork 的 `master` 直接开。

### 1.4 查重与协作

- 上游 `MaaMacGui` 长期有 60+ open PR、30+ open issue，同域竞争严重。动手前**必须**按关键词搜索 open PR / issue，确认没有重复实现。
- 已知高冲突簇（先协调再动）：任务生命周期/队列/定时、刷理智、基建排班、Copilot 列表/搜索、肉鸽新字段、`Localizable.xcstrings`、系统集成（通知/热键/托盘/登录启动/公告/窥屏）。
- 在途 PR 覆盖的功能不要重复实现；优先选没有在途 PR 的空白项，或帮现有 PR 做验证。

---

## 2. 代码规范（Swift / SwiftUI）

- 格式化遵循 `.swift-format`：4 空格缩进、行宽 120、条件编译块不缩进。
- 最低部署目标 macOS 14.0；新 API 需用 `if #available` 保护。
- 保持现有架构：`MAAViewModel`（日常任务/工具/连接）与 `NewViewModel`（Copilot 上下文）分离；不要做跨模块大重构（源码中 `TODO: Migrate all bridges` 属于长期工作）。
- 任务配置实现 `MAATaskConfiguration`：`type` / `title` / `subtitle` / `summary` / `projectedTask` / `params`；新增任务需同步 `MAATask`、`MAATaskType`、`defaultTaskConfigurations`、`TasksContent`、`TaskDetail`、`appendTask` 与对应 SettingsView。
- Core 回调集中在 `Core/MaaMessage.swift`；修改前先读已有 `// TODO:` 分类（Localization / Achievement / LogCard / ViewState / Notification / ConnectionState / Screenshot / ExternalNotification 等），不要绕过既有状态机。
- 本地化文案用 `String(localized:)` / `Localizable.xcstrings`（源语言 zh-Hans，现有 en、ko）；新增 key 保持与同界面既有 key 风格一致；禁止硬编码大段中文到非本地化路径。
- 不引入新 Swift Package 依赖，除非用户明确同意；现有依赖仅 Sparkle、ZIPFoundation、JBird。
- 网络请求沿用现有 `URLSession` / `TCPConnection` / `NWConnection` 封装；错误处理与日志沿用 `Logger` / `FileLogger`。
- 平台权限（屏幕录制、辅助功能、通知等）必须检查授权状态并给出可操作提示，禁止静默失败。
- 注释与日志正文使用英文或与同文件保持一致；面向用户的文案必须走本地化。

---

## 3. 文档与文案规范

- 面向用户的 Mac 文档在主仓库：`docs/zh-cn/mac.md`、`docs/zh-cn/manual/device/macos.md`；改任一语言需同步 `zh-cn / zh-tw / en-us / ja-jp / ko-kr` 五语言。
- 文档里的 “UI” 默认指 WPF UI；Mac 说明只放 Mac 专属页面，不要混入 WPF 通用手册。
- 角引号统一用半角 `｢｣`，禁止全角 `「」`（游戏原文、名称自带全角引号除外）。
- 中文/日文文案与 `｢｣` 相邻时空格规则：`｢` 前、`｣` 后各一个空格，相邻短语 `｣ ｢` 之间一个空格；与标点相邻不加；韩文、英文不额外加。
- 新文档必须五语言同名文件，frontmatter 带 `icon` 与 `order`；站内链接用相对路径。

---

## 4. 构建与验证

- 先构建 Core（在主仓库执行，按 workflow 为准；README 的脚本可能滞后）：
  - `brew install ninja`
  - `MAA_DEBUG=1 ./tools/build_macos_universal.zsh`
- 本地调试用 Xcode 打开 `MeoAsstMac.xcodeproj`，Debug 构建；不要用 Release 的“零错误”作为验证依据。
- 无签名环境验证可参考上游 CI：`xcodebuild -skipMacroValidation CODE_SIGNING_ALLOWED=NO -scheme MAA archive -archivePath MAA.xcarchive`。
- 改动后至少确认：能编译、相关界面可打开、任务参数能正确编码进 Core（`appendTask` 路径）、无新增警告/崩溃。
- 本仓库无 PR CI；不要假设“无文本冲突 = 能构建”。

---

## 5. Agent 工作流

1. 开始前：读本文件；`git status` 确认工作区干净；确认当前分支不是直接对着 `upstream/master` 乱推。
2. 选任务：先搜上游 open PR / issue 查重；在 issue 或本地 TODO 中写清范围。
3. 小步修改：只改与任务相关的文件；不顺手格式化、不重命名无关符号。
4. 提交：Conventional Commits；正文写清动机、改动、验证方式；禁止 AI 腔与 `Co-Authored-By`。
5. 推送：只推送到 `origin`（`zuoshiyue/MaaMacGui`）；不要推送到 `upstream`。
6. 收尾：向用户汇报改了什么、怎么验证、还有哪些风险；需要开上游 PR 时先征得用户同意，并从 `upstream/master` 建干净分支。

---

## 6. 当前已知差距（供选任务参考，非强制）

- 任务队列缺：干员培养（OperProgress）、更新数据（UserDataUpdate）、库存保持（DepotMaintain）、自定任务（Custom）。
- 刷理智缺：备选关卡/关卡计划、自定义剿灭、每周排班、活动临期药、库存目标、错误关卡名反馈。
- 基建/公招/信用/奖励/肉鸽均有字段落后于 WPF；`MaaMessage.swift` 仍有约 104 处 `TODO`。
- 设置缺：通知/外部通知、热键、成就、多配置档案、性能/推理设置、远程控制、托盘常驻、登录启动、前后脚本、每日报告、窥屏。
- 工具缺：干员识别 JSON/Markdown/CSV 导出（issue #7822）。
- 基建缺口：本仓库无 PR 构建 CI（上游 issue #182 建议补 `xcodebuild` Debug job）。
- 高价值空白项：干员培养任务（issue #148，无在途 PR）、干员识别导出（#7822）、刷理智错误提示（#4737）。
