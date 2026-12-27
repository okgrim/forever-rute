"""Tegner flatene til panelet: squircle (fylt), squircle_edge (kant) og cross (kryss).

Alle er hvite med alfakanal, sa addonet farger dem med SetVertexColor.
Squirclene er 64 x 64 med hjorner pa 24 px, og deles i ni biter i spillet.
"""
import struct
import sys
from pathlib import Path

from PIL import Image

N, R, SS, POW = 64, 24, 4, 3.6   # POW > 2 gir squircle i stedet for sirkelbue


def inside(x, y, inset=0.0):
    """Er punktet inne i den avrundede flaten, krympet med inset?"""
    lo, hi = inset, N - inset
    if not (lo <= x <= hi and lo <= y <= hi):
        return False
    r = R - inset
    cx = lo + r if x < lo + r else hi - r if x > hi - r else None
    cy = lo + r if y < lo + r else hi - r if y > hi - r else None
    if cx is None or cy is None:
        return True
    return (abs(x - cx) / r) ** POW + (abs(y - cy) / r) ** POW <= 1.0


def render(test):
    img = Image.new("RGBA", (N, N))
    px = img.load()
    for y in range(N):
        for x in range(N):
            hit = sum(test(x + (i + .5) / SS, y + (j + .5) / SS) for i in range(SS) for j in range(SS))
            px[x, y] = (255, 255, 255, round(255 * hit / (SS * SS)))
    return img


def cross(x, y):
    # To streker pa skra, 32 x 32.
    u, v = x - 16, y - 16
    return (abs(u - v) < 2.6 or abs(u + v) < 2.6) and abs(u) < 9.5 and abs(v) < 9.5


def save_tga(img, path):
    w, h = img.size
    r, g, b, a = img.split()
    data = Image.merge("RGBA", (b, g, r, a)).transpose(Image.FLIP_TOP_BOTTOM).tobytes()
    Path(path).write_bytes(struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, w, h, 32, 0x08) + data)


if __name__ == "__main__":
    out = Path(sys.argv[1])
    save_tga(render(lambda x, y: inside(x, y)), out / "squircle.tga")
    save_tga(render(lambda x, y: inside(x, y) and not inside(x, y, 2.0)), out / "squircle_edge.tga")
    N = 32
    save_tga(render(cross), out / "cross.tga")
    print("skrev squircle.tga, squircle_edge.tga, cross.tga")
