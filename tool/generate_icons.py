"""从仓库根目录的 logo.jpg 生成各平台应用图标。

用法：python tool/generate_icons.py（或 just icons）
全部配色中的品牌主题色为 #ff7500，与 lib/theme/app_theme.dart 保持一致。
"""

from __future__ import annotations

import io
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "logo.jpg"
BRAND = (0xFF, 0x75, 0x00, 0xFF)

source = Image.open(SOURCE).convert("RGB")
if source.width != source.height:
    raise SystemExit("logo.jpg 需要是正方形图片")

LANCZOS = Image.Resampling.LANCZOS


def resized(size: int) -> Image.Image:
    return source.resize((size, size), LANCZOS)


def rounded_tile(
    size: int,
    *,
    margin_ratio: float = 0.0,
    radius_ratio: float = 0.22,
    border: int = 0,
) -> Image.Image:
    """把 logo 裁成带透明圆角的方形图标，可加外边距或品牌色描边。"""
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    if border > 0:
        outer = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        draw = ImageDraw.Draw(outer)
        draw.rounded_rectangle(
            (0, 0, size - 1, size - 1),
            radius=max(1, round(size * 0.24)),
            fill=BRAND,
        )
        canvas.alpha_composite(outer)

    inset = border + round(size * margin_ratio)
    inner_size = size - inset * 2
    logo = resized(inner_size).convert("RGBA")
    mask = Image.new("L", (inner_size, inner_size), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (0, 0, inner_size - 1, inner_size - 1),
        radius=max(1, round(inner_size * radius_ratio)),
        fill=255,
    )
    logo.putalpha(mask)
    canvas.alpha_composite(logo, (inset, inset))
    return canvas


def save_png(image: Image.Image, rel_path: str) -> None:
    target = ROOT / rel_path
    target.parent.mkdir(parents=True, exist_ok=True)
    image.save(target, format="PNG", optimize=True)
    print(f"icon: {rel_path} ({image.width}x{image.height})")


# ---------- Android ----------
for density, size in {
    "mdpi": 48,
    "hdpi": 72,
    "xhdpi": 96,
    "xxhdpi": 144,
    "xxxhdpi": 192,
}.items():
    save_png(
        resized(size),
        f"android/app/src/main/res/mipmap-{density}/ic_launcher.png",
    )

for density, size in {
    "mdpi": 108,
    "hdpi": 162,
    "xhdpi": 216,
    "xxhdpi": 324,
    "xxxhdpi": 432,
}.items():
    # Android 自适应图标前景：108dp 画布，logo 占中央 72dp 安全区。
    save_png(
        rounded_tile(size, margin_ratio=1 / 6, radius_ratio=0.16),
        f"android/app/src/main/res/mipmap-{density}/ic_launcher_foreground.png",
    )

adaptive_dir = ROOT / "android/app/src/main/res/mipmap-anydpi-v26"
adaptive_dir.mkdir(parents=True, exist_ok=True)
(adaptive_dir / "ic_launcher.xml").write_text(
    """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@mipmap/ic_launcher_foreground" />
</adaptive-icon>
""",
    encoding="utf-8",
)
colors_xml = ROOT / "android/app/src/main/res/values/colors.xml"
colors_xml.write_text(
    """<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#FF7500</color>
    <color name="brand_primary">#FF7500</color>
</resources>
""",
    encoding="utf-8",
)
print("icon: android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml")
print("icon: android/app/src/main/res/values/colors.xml")

# ---------- iOS ----------
ios_dir = ROOT / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
ios_sizes = {
    "Icon-App-20x20@1x.png": 20,
    "Icon-App-20x20@2x.png": 40,
    "Icon-App-20x20@3x.png": 60,
    "Icon-App-29x29@1x.png": 29,
    "Icon-App-29x29@2x.png": 58,
    "Icon-App-29x29@3x.png": 87,
    "Icon-App-40x40@1x.png": 40,
    "Icon-App-40x40@2x.png": 80,
    "Icon-App-40x40@3x.png": 120,
    "Icon-App-60x60@2x.png": 120,
    "Icon-App-60x60@3x.png": 180,
    "Icon-App-76x76@1x.png": 76,
    "Icon-App-76x76@2x.png": 152,
    "Icon-App-83.5x83.5@2x.png": 167,
    "Icon-App-1024x1024@1x.png": 1024,
}
for name, size in ios_sizes.items():
    save_png(resized(size), str((ios_dir / name).relative_to(ROOT)))

# ---------- macOS ----------
mac_dir = ROOT / "macos/Runner/Assets.xcassets/AppIcon.appiconset"
mac_sizes = {
    "app_icon_16.png": 16,
    "app_icon_32.png": 32,
    "app_icon_64.png": 64,
    "app_icon_128.png": 128,
    "app_icon_256.png": 256,
    "app_icon_512.png": 512,
    "app_icon_1024.png": 1024,
}
for name, size in mac_sizes.items():
    save_png(
        rounded_tile(size, margin_ratio=0.088, radius_ratio=0.22),
        str((mac_dir / name).relative_to(ROOT)),
    )

# ---------- Windows ----------
ico_path = ROOT / "windows/runner/resources/app_icon.ico"
ico_path.parent.mkdir(parents=True, exist_ok=True)
win_source = rounded_tile(1024, margin_ratio=0.045, radius_ratio=0.22)
win_source.save(
    ico_path,
    format="ICO",
    sizes=[(16, 16), (20, 20), (24, 24), (32, 32), (40, 40), (48, 48), (64, 64), (128, 128), (256, 256)],
)
print(f"icon: windows/runner/resources/app_icon.ico ({ico_path.stat().st_size} bytes)")

# ---------- Linux ----------
save_png(
    rounded_tile(256, margin_ratio=0.045, radius_ratio=0.22),
    "linux/runner/resources/app_icon.png",
)

# ---------- Web ----------
save_png(
    rounded_tile(64, margin_ratio=0.045, radius_ratio=0.22),
    "web/favicon.png",
)
save_png(resized(192), "web/icons/Icon-192.png")
save_png(resized(512), "web/icons/Icon-512.png")

# Maskable 图标需要完全不透明且关键内容位于中央 80% 安全区。
edge_pixels = [
    source.getpixel((x, 0)) for x in range(0, source.width, 8)
] + [
    source.getpixel((x, source.height - 1)) for x in range(0, source.width, 8)
] + [
    source.getpixel((0, y)) for y in range(0, source.height, 8)
] + [
    source.getpixel((source.width - 1, y)) for y in range(0, source.height, 8)
]
edge_bg = tuple(sum(c) // len(edge_pixels) for c in zip(*edge_pixels)) + (255,)
for size in (192, 512):
    icon = Image.new("RGBA", (size, size), edge_bg)
    inner_size = round(size * 0.8)
    inner = resized(inner_size).convert("RGBA")
    icon.alpha_composite(inner, ((size - inner_size) // 2, (size - inner_size) // 2))
    save_png(icon.convert("RGB"), f"web/icons/Icon-maskable-{size}.png")

# ---------- 桌面托盘 ----------
for name in ("tray_dark.png", "tray_light.png"):
    save_png(
        rounded_tile(64, border=3, radius_ratio=0.2),
        f"assets/tray/{name}",
    )

print("全部应用图标已生成。")
