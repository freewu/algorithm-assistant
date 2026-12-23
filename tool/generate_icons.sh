#!/usr/bin/env bash
# 跨平台入口：调用 Python 脚本重新生成应用图标（需要 Python 3 + Pillow）。
set -euo pipefail
cd "$(dirname "$0")/.."

for candidate in python python3; do
  if command -v "$candidate" >/dev/null 2>&1 && "$candidate" -c 'import PIL' >/dev/null 2>&1; then
    exec "$candidate" tool/generate_icons.py
  fi
done

echo "未找到带 Pillow 的 Python 3，请先安装依赖（pip install pillow）。" >&2
exit 1
