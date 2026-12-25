# AGENTS.md

本文件是算法助手项目的协作约定，所有后续开发都必须遵守。

## 项目与工具链

- Flutter 项目：`algorithm_assistant`，支持 Android / iOS / Web / Windows / Linux / macOS。
- **本项目统一使用 `just` 管理**：查看任务 `just --list`，不要绕过 justfile 另写零散命令，除非 just 暂不支持该操作。
- Windows 下 justfile 已通过 `windows-shell` 固定使用 PowerShell 执行任务，避免 Git Bash / Cygwin / WSL 找不到 `flutter` 的问题。
- 常用命令：

| 命令 | 用途 |
| --- | --- |
| `just deps` | `flutter pub get` |
| `just fmt` | 格式化 `lib test tool` |
| `just analyze` | 静态检查 |
| `just test` | 运行测试 |
| `just check` | 静态检查 + 测试 |
| `just dev [device]` | 本地开发运行（`just run [device]` 等价）；不传设备时默认编译运行当前系统平台桌面应用（Windows/macOS/Linux），传 Android/iOS 设备时自动使用 `lib/main_mobile.dart`；运行前同步依赖并清理过期增量编译缓存，确保最新提交被重新编译 |
| `just clean-dev` | 仅清理 Dart 增量编译缓存（保留原生构建产物），强制重新编译最新代码 |
| `just icons` | 从根目录 `logo.jpg` 重新生成全平台应用图标（需 Python 3 + Pillow） |
| `just bump <x.y.z>` | 修改版本号（同步 `pubspec.yaml` 与 `kAppVersion`） |
| `just push "<message>"` | 提交并推送当前开发成果 |
| `just release <x.y.z> "<版本汇总>"` | 校验、推送主分支、打标签并触发发布流程 |
| `just build-web / build-windows / build-linux / build-macos / build-ios / build-android` | 构建对应平台 |
| `just apk [device]` | 打包 Release APK 并安装到已连接设备 |
| `just clean` | 清理构建产物 |

## 强制规则一：每次开发完成必须 git commit 并 push 到远程

每次完成开发任务后必须执行：

1. 运行 `just check`，确保 `flutter analyze` 无问题且测试全部通过。
2. 提交并推送本次开发成果到远程 `origin`：使用 `just push "<简明提交说明>"` 或等价的 `git add -A && git commit -m "..." && git push`；**每次开发完成都必须 git commit 并 push，不能只留在本地**。
3. 确认工作区干净、远端分支已同步；如果因认证、网络或冲突无法推送，必须明确报告阻塞原因，不能静默跳过。

## 强制规则二：收到修改版本号指令时必须 git tag、创建 GitHub Release 并触发五平台编译

每次收到“修改版本号”的指令时，按以下顺序执行：

1. 使用 `just bump <x.y.z>` 更新版本号：
   - 自动更新 `pubspec.yaml` 的 `version: x.y.z+build`（未显式给出 `+build` 时递增 build）。
   - 同步更新 `lib/ui/widgets/ui_kit.dart` 中的 `kAppVersion`。
2. 汇总本版本完成的开发内容，作为 GitHub Release 说明文字。
3. 运行 `just check` 确认校验通过。
4. 使用 `just push "chore(release): v<x.y.z>"` 提交并推送版本修改。
5. 执行 `just release <x.y.z> "<本版本开发内容汇总>"`，必须执行 git tag 并推送标签：
   - 对当前提交创建带版本汇总说明的附注标签 `v<x.y.z>`；
   - 将标签推送到远程，触发 GitHub Actions 发布流程。
6. 核对 GitHub Actions 与 GitHub Release：
   - Workflow：`.github/workflows/release.yml`，在 push `v*` 标签时触发；
   - 版本内容汇总写入 GitHub Release 说明；
   - 触发 GitHub Actions 自动打包编译 **Windows / Linux / macOS / iOS / Android** 五个平台的可独立执行文件或安装包；
   - 自动创建 GitHub Release，Release 标题为标签名，说明正文使用标签附注中的版本内容汇总；
   - 产物清单：
     - Windows：`algorithm-assistant-windows-x64.zip`（可独立运行的绿色免安装目录包）
     - Linux：`algorithm-assistant-linux-x64.tar.gz`（可独立运行的可执行 bundle）
     - macOS：`algorithm-assistant-macos.zip`（可独立运行的 `.app` 应用包）
     - iOS：`algorithm-assistant-ios-unsigned.zip`（未签名 `Runner.app` 应用包；签名 IPA 需额外配置 Apple 证书）
     - Android：`algorithm-assistant-android.apk`（Release APK 安装包）

## 现有功能约定（改动时保持一致）

- 导航四大块：演示 / 模板 / 力扣 / 设置。
- 「演示」Tab 使用内嵌 `Navigator`，列表进入演示详情页时必须保留外层导航（窄屏底部栏、宽屏 `>= 900px` 左侧栏）。
- 演示覆盖 geek.cab 20 款、visualgo 24 款与 algorithm-visualizer 44 款算法（共 88 个演示）；演示 id 使用 kebab-case，例如 `bubble-sort`、`n-queens`、`suffix-array`；深链支持 `?demo=<id>`、`?page=templates|leetcode|settings`、`?theme=dark|light|system`。
- 新增 visualgo 类演示统一复用 `lib/ui/demos/widgets/lab_widgets.dart`（`LabDataStrip`、`LabChoiceBar`、`LabGraphView`、`LabTreeView`）与现有 `demo_kit.dart` 组件，动画帧采用不可变快照 + `StepPlayer`。
- 颜色统一通过 `AppColors` / `AppTheme` 获取，禁止硬编码主题色；品牌主题色固定为 `#ff7500`（`kDarkPalette.primary` 与 `kLightPalette.primary` 保持一致）。
- 应用图标源文件为根目录 `logo.jpg`，通过 `just icons` 生成 Android / iOS / macOS / Windows / Linux / Web / 托盘图标；更新 logo 后必须重新执行并提交产物。
- 设置持久化 key：`theme_mode`、`pinned_demos`、`pinned_templates`、`pinned_leetcode`、`pinned_limit`、`demo_speed`、`demo_size`、`template_language`、`template_show_line_numbers`、`language`。
- 模板语言 key：`cpp` / `python` / `java` / `javascript` / `go` / `php` / `typescript` / `ruby` / `rust` / `kotlin` / `swift`，默认 `go`。
- 界面语言支持中文简体 / 中文繁体 / English / 日本語 / Español，深链支持 `?lang=<code>`；文案入口为 `S.*`，新增文案需同步各语言实现。
- 代码模板与演示伪代码使用 `lib/ui/templates/code_highlighter.dart` 做轻量语法高亮，颜色全部来自 `AppColors` 并随深浅主题刷新。
- 桌面三端（Windows / Linux / macOS）由 `lib/services/tray_service.dart` 提供托盘：菜单随语言与主题设置重建，顶部固定展示应用名与版本号（`assets/tray/app_icon.png` 应用图标，不可点击），托盘图标同样统一使用应用图标；Web 与移动端自动跳过。Android/iOS 使用独立入口 `lib/main_mobile.dart`（不引入 `tray_manager`/`window_manager`/`cnativeapi` 的 FFI 绑定，避免 Android Release AOT 快照崩溃）：`just apk`、`just build-android`、`just build-ios` 均通过 `--target lib/main_mobile.dart` 指定；桌面与 Web 仍使用 `lib/main.dart`。Android Gradle 的 `flutter.target` 也指向该入口作为兜底。
- 「力扣」Tab 导航图标使用 `assets/leetcode.png`。
- 「力扣」Tab 内置 LeetCode Top 100 题解（`lib/ui/leetcode/leetcode_data.dart`，数据来源 `https://github.com/freewu/algorithms`）：每题包含中英文解题注解、中文标题、算法类型与 11 种语言实现；页面支持按标题/题号/注解搜索及按算法类型筛选，卡片底部仅展示算法类型 tag；详情页代码在前、解题注解在后，并展示可打开/复制的 LeetCode 原题地址（简体语言走 `leetcode.cn`，其他语言走 `leetcode.com`）。模板与力扣详情页的代码展示统一复用 `lib/ui/widgets/code_viewer_card.dart`：卡片顶部左侧为紧凑语言下拉、右侧为复制代码按钮，下方为 `CodeHighlighter` 高亮代码块；通过 `lib/ui/widgets/code_comments.dart` 在代码对应语句上方内联注入算法核心点注释，简体 / 繁体界面使用中文注释，其他界面语言统一使用英文注释。
- 模板 / 力扣列表卡片右上角仅保留置顶图钉，不显示右侧箭头。
- 演示、模板与力扣卡片均支持图钉置顶（各自独立列表与数量上限 `pinned_limit`），置顶项分别在对应页面最前面分组展示；设置页显示三类置顶数量。
- 修改代码后保持 `flutter analyze` 无告警；新增演示/模板同步更新 `lib/ui/demos/demo_catalog.dart`、`lib/ui/templates/template_models.dart` 与测试。
