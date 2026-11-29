"""Tegner 3D-pilen som et ark med 64 vinkler (8 x 8 ruter a 128 px) til arrow3d.tga.

Pilen ligger flatt i terrenget og ses bakfra og ovenfra, slik kameraet ser figuren.
Rute 0 peker rett fram (inn i skjermen). Vinkelen oker mot venstre, som i spillet.
Fargen er gratoner, sa addonet kan farge pilen med SetVertexColor.
"""
import math
import struct
import sys
from pathlib import Path

from PIL import Image, ImageDraw

FRAMES, GRID, CELL, SS = 64, 8, 128, 4
ELEV = math.radians(34)   # kameraets hoyde over bakken
DIST = 4.2                # perspektiv: mindre tall gir sterkere dybde
THICK = 0.24
SHAPE = [(0, 1.0), (0.64, 0.08), (0.27, 0.08), (0.27, -0.92),
         (-0.27, -0.92), (-0.27, 0.08), (-0.64, 0.08)]  # med klokka, y = fram
LIGHT = (-0.45, -0.55, 0.70)


def project(x, y, z):
    up = y * math.sin(ELEV) + z * math.cos(ELEV)
    depth = y * math.cos(ELEV) - z * math.sin(ELEV)
    s = DIST / (DIST + depth)
    size = CELL * SS
    k = size * 0.40
    return (size / 2 + x * s * k, size * 0.56 - up * s * k), depth


def frame(theta):
    size = CELL * SS
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    c, s = math.cos(theta), math.sin(theta)
    pts = [(x * c - y * s, x * s + y * c) for x, y in SHAPE]

    # Skygge pa bakken.
    shadow = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).polygon(
        [project(x + 0.10, y - 0.06, -0.10)[0] for x, y in pts], fill=(0, 0, 0, 95))
    img = Image.alpha_composite(img, shadow)
    d = ImageDraw.Draw(img)
    edge = (18, 18, 18, 235)
    w = SS * 2

    # Sideflater som vender mot kameraet, fjerneste forst.
    sides = []
    n = len(pts)
    for i in range(n):
        (x1, y1), (x2, y2) = pts[i], pts[(i + 1) % n]
        nx, ny = -(y2 - y1), (x2 - x1)
        ln = math.hypot(nx, ny)
        nx, ny = nx / ln, ny / ln
        if ny >= -0.02:
            continue
        quad, depth = [], 0
        for x, y, z in ((x1, y1, THICK), (x2, y2, THICK), (x2, y2, 0), (x1, y1, 0)):
            p, dp = project(x, y, z)
            quad.append(p)
            depth += dp
        lum = 0.38 + 0.34 * max(0.0, nx * LIGHT[0] + ny * LIGHT[1])
        sides.append((depth, quad, int(255 * lum)))
    for _, quad, g in sorted(sides, key=lambda t: -t[0]):
        d.polygon(quad, fill=(g, g, g, 255))
        d.line(quad + [quad[0]], fill=edge, width=w, joint="curve")

    # Toppflaten, med litt lysere tupp for dybde.
    top = [project(x, y, THICK)[0] for x, y in pts]
    d.polygon(top, fill=(255, 255, 255, 255))
    d.line(top + [top[0]], fill=edge, width=w, joint="curve")
    return img.resize((CELL, CELL), Image.LANCZOS)


def main(out):
    sheet = Image.new("RGBA", (GRID * CELL, GRID * CELL), (0, 0, 0, 0))
    for i in range(FRAMES):
        sheet.paste(frame(i * 2 * math.pi / FRAMES), ((i % GRID) * CELL, (i // GRID) * CELL))
    wdt, hgt = sheet.size
    r, g, b, a = sheet.split()
    bgra = Image.merge("RGBA", (b, g, r, a)).transpose(Image.FLIP_TOP_BOTTOM).tobytes()
    header = struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, wdt, hgt, 32, 0x08)
    Path(out).write_bytes(header + bgra)
    sheet.save(Path(out).with_suffix(".preview.png"))
    print("skrev", out, wdt, hgt)


if __name__ == "__main__":
    main(sys.argv[1])
