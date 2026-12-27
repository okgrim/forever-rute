"""Tegner malmerket: en pil som peker ned pa stedet. marker.tga er fylt (bekreftet),
marker_q.tga er hul (antatt). Hvit med mork kant, sa addonet kan farge den."""
import struct
import sys
from pathlib import Path

from PIL import Image, ImageDraw

N, SS = 64, 4
SHAPE = [(23, 5), (41, 5), (41, 30), (55, 30), (32, 59), (9, 30), (23, 30)]


def write(out, hollow):
    img = Image.new("RGBA", (N * SS, N * SS), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    pts = [(x * SS, y * SS) for x, y in SHAPE]
    d.line(pts + [pts[0]], fill=(12, 12, 14, 235), width=SS * 7, joint="curve")
    if hollow:
        d.line(pts + [pts[0]], fill=(255, 255, 255, 255), width=SS * 3, joint="curve")
    else:
        d.polygon(pts, fill=(255, 255, 255, 255))
    img = img.resize((N, N), Image.LANCZOS)
    r, g, b, a = img.split()
    bgra = Image.merge("RGBA", (b, g, r, a)).transpose(Image.FLIP_TOP_BOTTOM).tobytes()
    Path(out).write_bytes(struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, N, N, 32, 0x08) + bgra)
    print("skrev", out)


if __name__ == "__main__":
    folder = Path(sys.argv[1])
    write(folder / "marker.tga", False)
    write(folder / "marker_q.tga", True)
