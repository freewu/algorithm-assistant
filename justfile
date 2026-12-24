# 算法助手项目任务入口：统一使用 just 管理开发、构建与发布。

# Windows 下统一使用 PowerShell，避免 Git Bash / Cygwin / WSL 的 flutter 路径问题。
set windows-shell := ["powershell.exe", "-NoProfile", "-Command"]

default:
    @just --list

# 拉取依赖
deps:
    flutter pub get

# 格式化代码
fmt:
    dart format lib test tool

# 静态检查
analyze: deps
    flutter analyze

# 运行测试
test: deps
    flutter test

# 完整校验（静态检查 + 测试）
check: analyze test

# 运行前自检增量编译缓存：最新源码比缓存新时清理过期缓存，避免最新提交没有被编译
_dev_cache:
    dart tool/prepare_dev_build.dart

# 本地开发运行：默认编译并运行当前系统平台应用（Windows/macOS/Linux），
# 也可指定设备（如：just dev chrome / just dev emulator-5554），移动端自动使用 main_mobile.dart
# 每次运行前同步依赖并清理过期增量编译缓存，确保最新提交一定会被重新编译
dev device="": deps _dev_cache
    dart tool/dev_run.dart {{device}}

# 本地运行（与 dev 等价）
run device="": deps _dev_cache
    dart tool/dev_run.dart {{device}}

# 清理全部 Dart 增量编译缓存（保留原生构建产物），用于强制重新编译最新代码
clean-dev:
    dart tool/prepare_dev_build.dart --all

# 本地预览项目官网（docs/，默认 http://127.0.0.1:8080，可传端口：just website 9000）
website port="8080":
    dart tool/serve_docs.dart {{port}}

# 从根目录 logo.jpg 重新生成全平台应用图标（Android/iOS/macOS/Windows/Linux/Web/托盘）
icons:
    bash tool/generate_icons.sh

# 修改版本号：同步 pubspec.yaml 与 lib/ui/widgets/ui_kit.dart 的 kAppVersion
# 用法：just bump 1.1.0（自动递增 build）或 just bump 1.1.0+2
bump version:
    dart tool/bump_version.dart {{version}}

# 提交并推送当前开发成果：just push "feat: ..."
push message:
    git add -A
    git commit -m "{{message}}"
    git push

# 发布版本：提交/推送主分支、创建带版本汇总说明的标签并推送以触发 GitHub Actions
# 用法：just release 1.1.0 "本版本开发内容汇总"
release version notes: check
    git push
    git tag -a "v{{version}}" -m "{{notes}}"
    git push origin "v{{version}}"

# 构建 Web
build-web: deps
    flutter build web

# 构建 Windows 桌面版
build-windows: deps
    flutter build windows --release

# 构建 Linux 桌面版
build-linux: deps
    flutter build linux --release

# 构建 macOS 桌面版
build-macos: deps
    flutter build macos --release

# 构建 iOS（未签名；正式签名需在 CI 配置证书）
build-ios: deps
    flutter build ios --release --no-codesign --target lib/main_mobile.dart

# 构建 Android APK
build-android: deps
    flutter build apk --release --target lib/main_mobile.dart

# 打包 Release APK 并安装到已连接设备（可传设备，如：just apk emulator-5554）
apk device="": deps
    flutter build apk --release --target lib/main_mobile.dart
    flutter install --use-application-binary=build/app/outputs/flutter-apk/app-release.apk {{if device == "" { "" } else { "-d " + device }}}

# 清理构建产物
clean:
    flutter clean
