"""Tegner bakkepilen: vinkler som ligger flatt pa bakken og peker ut fra fottene.

To ark med 64 vinkler (8 x 8 ruter a 128 px):
  ground.tga    fylte vinkler  = bekreftet steg
  ground_q.tga  hule vinkler   = antatt steg (ikke bekreftet av spillet)
Rute 0 peker rett fram (inn i skjermen). Vinkelen oker mot venstre.
Gratoner med myk glod. Addonet farger med SetVertexColor og blander med ADD,
sa pilen ser ut som lys pa bakken.
"""
import math
import struct
import sys
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter

FRAMES, GRID, CELL, SS = 64, 8, 128, 4
ELEV = math.radians(30)   # kameraets hoyde over bakken
DIST = 3.6                # perspektiv: mindre tall gir sterkere dybde
# (avstand fra fottene, halv bredde, lysstyrke)
CHEVRONS = [(0.26, 0.17, 0.45), (0.50, 0.21, 0.70), (0.76, 0.26, 1.0)]
RISE, THICK = 0.17, 0.12


def project(x, y):
    up = y * math.sin(ELEV)
    depth = y * math.cos(ELEV)
    s = DIST / (DIST + depth)
    size = CELL * SS
    k = size * 0.50
    return (size / 2 + x * s * k, size / 2 - up * s * k)


def chevron(r, w):
    return [(0, r + RISE), (w, r), (w, r - THICK), (0, r + RISE - THICK), (-w, r - THICK), (-w, r)]


def frame(theta, hollow):
    size = CELL * SS
    img = Image.new("L", (size, size), 0)
    d = ImageDraw.Draw(img)
    c, s = math.cos(theta), math.sin(theta)
    for r, w, lum in CHEVRONS:
        pts = [project(x * c - y * s, x * s + y * c) for x, y in chevron(r, w)]
        g = int(255 * lum)
        if hollow:
            d.line(pts + [pts[0]], fill=g, width=SS * 2, joint="curve")
        else:
            d.polygon(pts, fill=g)
    glow = img.filter(ImageFilter.GaussianBlur(size * 0.022)).point(lambda v: int(v * 0.75))
    out = ImageChops.lighter(img, glow)
    return out.resize((CELL, CELL), Image.LANCZOS)


def write(out, hollow):
    alpha = Image.new("L", (GRID * CELL, GRID * CELL), 0)
    for i in range(FRAMES):
        alpha.paste(frame(i * 2 * math.pi / FRAMES, hollow), ((i % GRID) * CELL, (i // GRID) * CELL))
    wdt, hgt = alpha.size
    white = Image.new("L", alpha.size, 255)
    sheet = Image.merge("RGBA", (white, white, white, alpha))
    bgra = sheet.transpose(Image.FLIP_TOP_BOTTOM).tobytes()   # hvit: BGRA er lik RGBA
    header = struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, wdt, hgt, 32, 0x08)
    Path(out).write_bytes(header + bgra)
    prev = Image.new("RGB", alpha.size, (40, 60, 35))
    prev.paste((255, 210, 60), mask=alpha)
    prev.save(Path(out).with_suffix(".preview.png"))
    print("skrev", out, wdt, hgt)


if __name__ == "__main__":
    folder = Path(sys.argv[1])
    write(folder / "ground.tga", False)
    write(folder / "ground_q.tga", True)
