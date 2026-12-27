"""Tegner levlingsbygget for Retribution Paladin i WoW Forever (12/8/31).

Kilde for tre og rader: firstpullacademy.com og wowforevertalents.com (klient 1.60.1.71619).
Kilde for bygget: classicwowforever.com (oppdatert 2026-12-23).
Kolonnene er ikke kjent. Talentene star i riktig rad, men plassen i raden er omtrentlig.
"""
import sys
from PIL import Image, ImageDraw, ImageFont

S = 2
W, H = 1860, 1640
BG, CARD, EDGE = (15, 18, 23), (26, 30, 37), (48, 54, 64)
GOLD, WHITE, DIM = (255, 209, 0), (240, 240, 240), (120, 126, 138)

# tre: (navn, [rad -> [(talent, maks, valgt, nivaer)]], forutsetninger)
TREES = [
    ("Holy", (255, 222, 120), [
        [("Spiritual Focus", 5, 0, ""), ("Divine Strength", 5, 5, "41-45")],
        [("Healing Light", 3, 0, ""), ("Reverence", 2, 0, ""), ("Improved Seals", 5, 5, "46-50"), ("Purifying Power", 2, 0, "")],
        [("Divine Favor", 1, 0, ""), ("Illumination", 5, 0, ""), ("Holy Conduit", 2, 2, "51-52")],
        [("Divine Precision", 2, 0, ""), ("Infusion of Light", 2, 0, ""), ("Oath of Light", 1, 0, "")],
        [("Consecrated Ground", 2, 0, ""), ("Holy Shock", 1, 0, ""), ("Boundless Light", 2, 0, "")],
        [("Holy Power", 5, 0, "")],
        [("Light's Vigil", 1, 0, "")],
    ], [("Reverence", "Illumination"), ("Holy Shock", "Light's Vigil")]),
    ("Protection", (150, 190, 255), [
        [("Divine Intellect", 5, 5, "53-57"), ("Redoubt", 5, 0, "")],
        [("Precision", 3, 3, "58-60"), ("Guardian's Favor", 2, 0, ""), ("Sacred Duty", 2, 0, "")],
        [("Templar's Bulwark", 1, 0, ""), ("Improved Hammer of Justice", 3, 0, ""), ("Shield Specialization", 2, 0, ""), ("Toughness", 5, 0, "")],
        [("Swift Judgement", 1, 0, ""), ("Improved Righteous Fury", 3, 0, ""), ("Anticipation", 5, 0, "")],
        [("Stoicism", 2, 0, ""), ("Holy Shield", 1, 0, ""), ("Reckoning", 5, 0, "")],
        [("Iron Creed", 3, 0, "")],
        [("Shieldsworn", 1, 0, "")],
    ], [("Redoubt", "Shield Specialization"), ("Templar's Bulwark", "Swift Judgement"), ("Holy Shield", "Shieldsworn")]),
    ("Retribution", (255, 140, 110), [
        [("Deflection", 5, 0, ""), ("Benediction", 5, 5, "10-14")],
        [("Improved Judgement", 2, 2, "15-16"), ("Conviction", 3, 3, "17-19"), ("Sanctified Judgement", 3, 3, "23-24, 29")],
        [("Vindication", 3, 0, ""), ("Unyielding Faith", 2, 1, "34"), ("Seal of Command", 1, 1, "20"), ("Pursuit of Justice", 2, 2, "21-22")],
        [("Eye for an Eye", 2, 0, ""), ("Sacred Arbiter", 1, 1, "25"), ("Two-Handed Weapon Spec.", 3, 3, "26-28")],
        [("Turn Evil", 2, 0, ""), ("Repentance", 1, 1, "30"), ("Vengeance", 3, 3, "31-33")],
        [("Champion of the Light", 5, 5, "35-39")],
        [("Unsealed Wrath", 1, 1, "40")],
    ], [("Seal of Command", "Vengeance"), ("Repentance", "Unsealed Wrath")]),
]


def font(size, bold=False):
    return ImageFont.truetype("C:/Windows/Fonts/" + ("segoeuib.ttf" if bold else "segoeui.ttf"), size * S)


def wrap(d, text, f, width):
    words, lines, cur = text.split(), [], ""
    for w in words:
        t = (cur + " " + w).strip()
        if d.textlength(t, font=f) <= width or not cur:
            cur = t
        else:
            lines.append(cur)
            cur = w
    return lines + [cur]


def main(out):
    img = Image.new("RGB", (W * S, H * S), BG)
    d = ImageDraw.Draw(img)

    def text(x, y, s, f, fill, anchor="la"):
        d.text((x * S, y * S), s, font=f, fill=fill, anchor=anchor)

    text(40, 30, "Retribution Paladin: levlingsbygg 10-60", font(34, True), WHITE)
    text(40, 78, "WoW Forever 1.60.1.  12 Holy / 8 Protection / 31 Retribution.  Gull = ta talentet. "
         "Tallet under navnet er nivaene du setter poengene pa.".replace("nivaene", "nivåene").replace(" pa.", " på."),
         font(17), WHITE)

    tw, top, rowh, node = 580, 130, 172, 78
    for ti, (name, tint, rows, prereq) in enumerate(TREES):
        x0 = 30 + ti * (tw + 30)
        d.rounded_rectangle([x0 * S, top * S, (x0 + tw) * S, (top + 60 + 7 * rowh + 10) * S],
                            radius=28 * S, fill=CARD, outline=EDGE, width=S)
        spent = sum(t[2] for r in rows for t in r)
        text(x0 + 24, top + 16, name, font(26, True), tint)
        text(x0 + tw - 24, top + 20, "%d poeng" % spent, font(20, True), GOLD, "ra")
        pos = {}
        for ri, row in enumerate(rows):
            n = len(row)
            for ci, t in enumerate(row):
                cx = x0 + tw * (ci + 1) / (n + 1)
                cy = top + 70 + ri * rowh + node / 2 + 6
                pos[t[0]] = (cx, cy, t, ri, tw / (n + 1) - 12)
        needs = {}
        for a, b in prereq:
            (ax, ay, ta, ra, _), (bx, by, tb, rb, _) = pos[a], pos[b]
            on = ta[2] > 0 and tb[2] > 0
            if rb - ra > 1:
                needs[b] = a   # for langt for en strek: skrives som tekst
                continue
            ay = ay + 62       # start under navnet
            d.line([ax * S, (ay + node / 2) * S, bx * S, (by - node / 2) * S],
                   fill=GOLD if on else EDGE, width=(4 if on else 3) * S)
        for cx, cy, (tname, mx, got, lv), _, maxw in pos.values():
            box = [(cx - node / 2) * S, (cy - node / 2) * S, (cx + node / 2) * S, (cy + node / 2) * S]
            if got:
                full = got == mx
                d.rounded_rectangle(box, radius=24 * S, fill=GOLD if full else (150, 124, 10), outline=(255, 240, 170), width=2 * S)
                text(cx, cy, "%d/%d" % (got, mx), font(24, True), (20, 18, 10), "mm")
            else:
                d.rounded_rectangle(box, radius=24 * S, fill=(34, 38, 46), outline=EDGE, width=S)
                text(cx, cy, "0/%d" % mx, font(19), DIM, "mm")
            f = font(15, bool(got))
            ty = cy + node / 2 + 6
            for line in wrap(d, tname, f, maxw * S)[:2]:
                text(cx, ty, line, f, WHITE if got else DIM, "ma")
                ty += 19
            if lv:
                text(cx, ty + 1, "nivå " + lv, font(15, True), GOLD, "ma")
                ty += 20
            if tname in needs:
                text(cx, ty + 1, "krever " + needs[tname], font(13), WHITE if got else DIM, "ma")

    y = top + 60 + 7 * rowh + 30
    text(40, y, "Rekkefølge", font(22, True), GOLD)
    order = ("10-14 Benediction  >  15-16 Improved Judgement  >  17-19 Conviction  >  20 Seal of Command  >  "
             "21-22 Pursuit of Justice  >  23-24 Sanctified Judgement  >  25 Sacred Arbiter  >  26-28 Two-Handed Weapon Spec.  >  "
             "29 Sanctified Judgement  >  30 Repentance  >  31-33 Vengeance  >  34 Unyielding Faith  >  35-39 Champion of the Light  >  "
             "40 Unsealed Wrath  >  41-45 Divine Strength  >  46-50 Improved Seals  >  51-52 Holy Conduit  >  "
             "53-57 Divine Intellect  >  58-60 Precision")
    f = font(17)
    ty = y + 36
    for line in wrap(d, order, f, (W - 80) * S):
        text(40, ty, line, f, WHITE)
        ty += 26
    text(40, H - 34, "Radene er riktige. Plassen i raden er omtrentlig, og ikonene er ikke med. "
         "Kilder: classicwowforever.com (2026-12-23), firstpullacademy.com, wowforevertalents.com.", font(14), DIM)
    img.resize((W, H), Image.LANCZOS).save(out)
    print("skrev", out)


if __name__ == "__main__":
    main(sys.argv[1])
