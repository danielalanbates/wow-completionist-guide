#!/usr/bin/env python3
# Completionist's Guide :: tools/make_logo.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""The project logo (own drawing, no game art) -> docs/curseforge/logo.png, 400x400 as CurseForge asks. Needs Pillow."""
import math
from pathlib import Path

from PIL import Image, ImageDraw


def main():
    # Base canvas 1024x1024
    S = 1024
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    
    # Outer dark rounded square with subtle border
    r = 220
    d.rounded_rectangle([(32, 32), (S - 32, S - 32)], radius=r, fill=(24, 28, 36, 255), outline=(50, 60, 80, 255), width=16)
    
    # Inner circular navigation ring
    cx, cy = S // 2, S // 2
    ring_radius = 380
    d.ellipse([(cx - ring_radius, cy - ring_radius), (cx + ring_radius, cy + ring_radius)], outline=(40, 150, 255, 180), width=12)
    
    # Subtle compass ticks
    for angle_deg in range(0, 360, 45):
        rad = math.radians(angle_deg)
        r1 = ring_radius - 24
        r2 = ring_radius + 24
        x1 = cx + r1 * math.cos(rad)
        y1 = cy + r1 * math.sin(rad)
        x2 = cx + r2 * math.cos(rad)
        y2 = cy + r2 * math.sin(rad)
        d.line([(x1, y1), (x2, y2)], fill=(40, 180, 255, 200), width=8)

    # Golden Waypoint Chevron / 3D Arrow pointing up
    w = S
    pts = [
        (w * 0.50, w * 0.18),  # tip
        (w * 0.82, w * 0.68),  # right wing
        (w * 0.64, w * 0.68),  # right inner
        (w * 0.64, w * 0.86),  # right stem
        (w * 0.36, w * 0.86),  # left stem
        (w * 0.36, w * 0.68),  # left inner
        (w * 0.18, w * 0.68),  # left wing
    ]
    # Gold gradient fill approximation: main body + outline
    d.polygon(pts, fill=(255, 204, 0, 255), outline=(180, 130, 0, 255))
    
    # Left half highlight for 3D effect
    pts_left = [
        (w * 0.50, w * 0.18),
        (w * 0.18, w * 0.68),
        (w * 0.36, w * 0.68),
        (w * 0.36, w * 0.86),
        (w * 0.50, w * 0.86),
    ]
    d.polygon(pts_left, fill=(255, 228, 80, 255))
    d.line(pts + [pts[0]], fill=(120, 80, 0, 255), width=10, joint="curve")
    
    # Center node dot
    d.ellipse([(cx - 20, cy - 20), (cx + 20, cy + 20)], fill=(255, 255, 255, 255), outline=(0, 0, 0, 255), width=4)

    out = Path(__file__).resolve().parents[1] / "docs" / "curseforge" / "logo.png"
    out.parent.mkdir(parents=True, exist_ok=True)
    im.resize((400, 400), Image.LANCZOS).save(out)
    print(out)


if __name__ == "__main__":
    main()
