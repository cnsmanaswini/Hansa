#!/usr/bin/env python3
"""Generate the temporary Hansa icon set from one geometric definition.

Writes the master SVGs to src/branding/assets/ and the packaged raster icons
to src/images/ (the paths forge.config.ts and the tray code already use).
Requires Pillow. Re-run after changing the colours or geometry below.
"""

from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / "src" / "branding" / "assets"
IMAGES = ROOT / "src" / "images"

PRIMARY = "#F37021"
SECONDARY = "#14213D"

# Geometry in a 24-unit grid, matching src/branding/HansaMark.tsx.
TILE = (1, 1, 23, 23, 5.5)
BARS = [(6, 5.5, 9, 18.5), (15, 5.5, 18, 18.5)]
ARC = ((7.5, 13.2), (12, 10.3), (16.5, 13.2))  # quadratic: start, control, end
ARC_WIDTH = 2.6


def svg(tile: bool, size: int) -> str:
    parts = [
        f'<svg width="{size}" height="{size}" viewBox="0 0 24 24" fill="none" '
        'xmlns="http://www.w3.org/2000/svg">'
    ]
    if tile:
        x0, y0, x1, y1, r = TILE
        parts.append(
            f'<rect x="{x0}" y="{y0}" width="{x1 - x0}" height="{y1 - y0}" rx="{r}" fill="{SECONDARY}"/>'
        )
    for x0, y0, x1, y1 in BARS:
        parts.append(
            f'<rect x="{x0}" y="{y0}" width="{x1 - x0}" height="{y1 - y0}" rx="1.5" fill="{PRIMARY}"/>'
        )
    (sx, sy), (cx, cy), (ex, ey) = ARC
    parts.append(
        f'<path d="M{sx} {sy}Q{cx} {cy} {ex} {ey}" stroke="{PRIMARY}" '
        f'stroke-width="{ARC_WIDTH}" stroke-linecap="round"/>'
    )
    parts.append("</svg>\n")
    return "".join(parts)


def quad(p0, p1, p2, steps=64):
    for i in range(steps + 1):
        t = i / steps
        yield (
            (1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t**2 * p2[0],
            (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t**2 * p2[1],
        )


def render(size: int, tile=True, glyph=PRIMARY, badge=None) -> Image.Image:
    scale = 4
    big = size * scale
    k = big / 24
    img = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    if tile:
        x0, y0, x1, y1, r = TILE
        draw.rounded_rectangle((x0 * k, y0 * k, x1 * k, y1 * k), radius=r * k, fill=SECONDARY)
    for x0, y0, x1, y1 in BARS:
        draw.rounded_rectangle((x0 * k, y0 * k, x1 * k, y1 * k), radius=1.5 * k, fill=glyph)
    w = ARC_WIDTH * k
    for x, y in quad(*ARC):
        draw.ellipse((x * k - w / 2, y * k - w / 2, x * k + w / 2, y * k + w / 2), fill=glyph)
    if badge:
        draw.ellipse((17 * k, 1 * k, 23 * k, 7 * k), fill=badge)
    return img.resize((size, size), Image.LANCZOS)


def main() -> None:
    ASSETS.mkdir(parents=True, exist_ok=True)
    (ASSETS / "hansa-app-icon.svg").write_text(svg(tile=True, size=1024))
    (ASSETS / "hansa-glyph.svg").write_text(svg(tile=False, size=600))
    (IMAGES / "icon.svg").write_text(svg(tile=True, size=1024))
    (IMAGES / "glyph.svg").write_text(svg(tile=False, size=600))

    render(1024).save(IMAGES / "icon.png")
    render(2048).save(IMAGES / "icon@2x.png")
    render(512).save(IMAGES / "icon-512.png")
    render(256).save(IMAGES / "icon.ico", sizes=[(s, s) for s in (16, 24, 32, 48, 64, 128, 256)])
    render(1024).save(IMAGES / "icon.icns")

    # macOS template images must be black with alpha; other platforms show them as-is.
    for suffix, size in (("", 22), ("@2x", 44)):
        render(size, tile=False, glyph="#000000").save(IMAGES / f"iconTemplate{suffix}.png")
        render(size, tile=False, glyph="#000000", badge=PRIMARY).save(
            IMAGES / f"iconTemplateUpdate{suffix}.png"
        )


if __name__ == "__main__":
    main()
