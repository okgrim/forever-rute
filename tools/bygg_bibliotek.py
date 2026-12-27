"""Bygger questbiblioteket (ForeverRute/Library.lua) fra ForeverDB.

Kjor:  python -I tools/bygg_bibliotek.py

Kilde: kilder/raw/foreverdb/ForeverDB*.lua (github.com/foreverfraddons/forever-db, GPL-3.0),
som selv fletter QuestieDB, AllTheThings, VMaNGOS, cMaNGOS, pfQuest og spilleropptak.

Hver quest far en verdi: XP per minutt. Verdien bestemmer klassen:
  S = ta alltid, A = ta, B = ta hvis den ligger i veien, C = kan droppes.
"""
import csv
import glob
import math
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import luadata  # noqa: E402

SRC = sorted(glob.glob(str(ROOT / "kilder/raw/foreverdb/ForeverDB*.lua")))
OUT_LUA = ROOT / "ForeverRute" / "Library.lua"
OUT_CSV = ROOT / "bibliotek" / "quester.csv"

# --- Vekter. Endre her for a justere prioriteringen. ---------------------------------------
RUN_SPEED = 7.0          # yards per sekund til fots
TRAVEL_WEIGHT = 0.6      # reisevei deles ofte med andre quester
CROSS_CONTINENT = 420    # sekunder for a bytte kontinent
T_DIALOG = 30            # snakke, lese, levere
T_KILL = 150             # per drapsmal
T_OBJECT = 75            # per objekt som skal brukes eller plukkes
T_EXPLORE = 45
T_ITEM_BASE = 40
T_ITEM_NOSRC = 90        # gjenstand uten kjent kilde
T_ITEM_DROP = 160        # ganges med hvor sjelden gjenstanden dropper
ELITE_FACTOR = 1.8
SYNERGY_FACTOR = 0.65    # malene deles med en annen quest pa samme niva
CHAIN_WEIGHT = 0.4       # hvor mye XP fra oppfolgerquester teller
CHAIN_DEPTH = 4
TIER_CUTS = (0.80, 0.45, 0.20)   # persentiler for S, A, B. Resten er C.
BAND = 5                 # quester sammenlignes innen niva-band pa 5
T_UNKNOWN = 360          # quester uten kjente mal: anta 6 minutter
T_MIN = 45
NEW_CONTENT_ID = 20000   # questene fra og med denne id-en er nye i Forever
JUNK_TITLE = re.compile(r"<|\[|UNUSED|DEPRECATED|TEST|OLD|REUSE|\(123\)|^zz", re.I)

# zoneOrSort-verdier som ikke horer hjemme i en levlingsrute.
SORT_SKIP = {
    -22: "sesong", -284: "spesial", -366: "sesong", -369: "sesong", -370: "sesong",
    -364: "darkmoon", -365: "krigsinnsats", -367: "rykte", -368: "invasjon",
    -25: "pvp", -344: "legendarisk", -1: "episk",
}
# Yrkesquester: zoneOrSort -> ferdighets-id. Tilbys bare figurer som har yrket.
SORT_SKILL = {-24: 182, -101: 356, -121: 164, -181: 171, -182: 165,
              -201: 202, -264: 197, -304: 185, -324: 129}
# Klassemaske per trenertittel. Brukes nar en ny Forever-quest mangler klassekrav i kilden.
TRAINER_CLASS = {"Warrior Trainer": 1, "Paladin Trainer": 2, "Hunter Trainer": 4, "Rogue Trainer": 8,
                 "Priest Trainer": 16, "Shaman Trainer": 64, "Mage Trainer": 128,
                 "Warlock Trainer": 256, "Druid Trainer": 1024}
FACTION_MASKS = {0, 77, 178, 255}   # rasemasker (de 8 laveste bitene) som gjelder en hel fraksjon

F_DUNGEON, F_ELITE, F_CLASS, F_XP_GUESS, F_TIMED_REAL, F_UNSURE, F_PROF, F_RACE = 1, 2, 4, 8, 16, 32, 64, 128

D = luadata.load(SRC, ["quest", "qg", "qe", "qx", "qrw", "qwk", "qinfo", "spw", "spm",
                       "npc", "ind", "drop", "odrop", "umaa", "qsp", "obj", "start", "item"])
quest, qx_all = D["quest"], D["qx"]

# uiMap -> (kontinent, xmin, ymin, xmax, ymax). x er nord, y er vest (serverkoordinater).
umap = {}
for row in D["umaa"].values():
    if isinstance(row, list) and len(row) >= 12 and row[0] not in umap:
        umap[row[0]] = (row[1], row[7], row[8], row[10], row[11])
OUTDOOR = {v[0] for v in umap.values()}


def map_to_world(ui, mx, my):
    m = umap.get(ui)
    if not m:
        return None
    cont, xmin, ymin, xmax, ymax = m
    return (cont, xmax - my / 1000.0 * (xmax - xmin), ymax - mx / 1000.0 * (ymax - ymin))


def flat_ints(v):
    if v is None:
        return []
    if isinstance(v, int):
        return [v]
    out = []
    for x in (v.values() if isinstance(v, dict) else v):
        out.extend(flat_ints(x))
    return out


def spot_table(tbl):
    """{[uiMap] = {x, y, ...}} -> verdenspunkter."""
    pts = []
    if isinstance(tbl, dict):
        for ui, xy in tbl.items():
            if isinstance(ui, int) and isinstance(xy, list):
                for i in range(0, len(xy) - 1, 2):
                    p = map_to_world(ui, xy[i], xy[i + 1])
                    if p:
                        pts.append(p)
    return pts


def positions(key):
    """Verdenspunkter (kont, x, y) for "c123" / "o45". Tom liste = ukjent eller i instans."""
    pts = []
    for row in D["spw"].get(key) or []:
        if isinstance(row, list) and row and row[0] in OUTDOOR:
            for i in range(1, len(row) - 1, 2):
                pts.append((row[0], row[i], row[i + 1]))
    if not pts:
        pts = spot_table(D["spm"].get(key))
    return pts


def in_dungeon(key):
    if key in D["ind"]:
        return True
    rows = D["spw"].get(key) or []
    return bool(rows) and all(isinstance(r, list) and r and r[0] not in OUTDOOR for r in rows)


def cluster(pts, limit=3, cell=120.0):
    cells = defaultdict(list)
    for c, x, y in pts:
        cells[(c, int(x // cell), int(y // cell))].append((x, y))
    best = sorted(cells.items(), key=lambda kv: -len(kv[1]))[:limit]
    return [(k[0], sum(p[0] for p in v) / len(v), sum(p[1] for p in v) / len(v)) for k, v in best]


def dist(a, b):
    if a is None or b is None:
        return 250.0  # ukjent: anta 250 yards
    if a[0] != b[0]:
        return CROSS_CONTINENT * RUN_SPEED
    return math.hypot(a[1] - b[1], a[2] - b[2])


def first_pos(keys):
    """Forste giver/mottaker med kjent posisjon: (posisjon, nokkel)."""
    for k in keys or []:
        p = positions(k)
        if p:
            return p[0], k
    return None, (keys[0] if keys else None)


def all_spots(keys, limit=8):
    """Alle steder en quest kan hentes eller leveres: hver giver, og hver klynge av
    forekomster. Tom liste nar det bare finnes ett sted."""
    out = []
    for k in keys or []:
        name = entity_name(k)
        for c in cluster(positions(k), limit=4):
            if all(dist(c, o[0]) > 100 for o in out):
                out.append((c, name))
    return out[:limit] if len(out) > 1 else []


def entity_name(key):
    if not isinstance(key, str) or len(key) < 2:
        return None
    try:
        num = int(key[1:])
    except ValueError:
        return None
    row = D["npc"].get(num) if key[0] == "c" else D["obj"].get(num)
    if isinstance(row, list):
        row = row[0] if row else None
    return row if isinstance(row, str) and row else None


def npc_sub(key):
    if isinstance(key, str) and key[:1] == "c":
        row = D["npc"].get(int(key[1:]))
        if isinstance(row, list) and len(row) > 1 and isinstance(row[1], str):
            return row[1]
    return None


# quest -> navnet pa gjenstanden som starter den
start_item = {}
for item, qv in D["start"].items():
    irow = D["item"].get(item)
    iname = irow[0] if isinstance(irow, list) and irow and isinstance(irow[0], str) else None
    for qid in flat_ints(qv):
        if iname:
            start_item.setdefault(qid, iname)


def field(row, n):
    """Felt n (1-basert, som i ForeverDB-dokumentasjonen)."""
    if isinstance(row, dict):
        return row.get(n)
    return row[n - 1] if row and len(row) >= n else None


def xp_guess(level):
    return int(max(40, 55 * level + 2.2 * level * level))


# --- Forste runde: ravarer per quest -------------------------------------------------------
Q = {}
targets_by_key = defaultdict(set)
skipped = defaultdict(int)

for qid, base in quest.items():
    if not isinstance(base, list) or len(base) < 2 or not isinstance(base[1], int):
        continue
    title, level = base[0], base[1]
    if not isinstance(title, str) or JUNK_TITLE.search(title):
        skipped["testquest"] += 1
        continue
    minlvl = base[2] if len(base) > 2 and isinstance(base[2], int) else max(1, level - 5)
    row = qx_all.get(qid)
    if level < 1 or level > 63:
        skipped["niva utenfor 1-63"] += 1
        continue
    sort = field(row, 11)
    special = field(row, 13) or 0
    if isinstance(sort, int) and sort in SORT_SKIP:
        skipped[SORT_SKIP[sort]] += 1
        continue
    if special % 2 == 1:
        skipped["kan gjentas"] += 1
        continue
    skill = None
    req = field(row, 14)
    if isinstance(req, list) and req and isinstance(req[0], int):
        skill = (req[0], req[1] if len(req) > 1 and isinstance(req[1], int) else 1)
    elif isinstance(sort, int) and sort in SORT_SKILL:
        skill = (SORT_SKILL[sort], 1)

    creatures = ["c%d" % i for i in flat_ints(field(row, 8))]
    objects = ["o%d" % i for i in flat_ints(field(row, 9))]
    items = flat_ints(field(row, 10))
    extra = [k for k in (field(row, 23) or []) if isinstance(k, str)]
    flags = 0

    work, obj_pts, tkeys = 0.0, [], set(creatures) | set(objects)
    elite = False
    for k in creatures:
        npc = D["npc"].get(int(k[1:]))
        if isinstance(npc, list) and len(npc) > 4 and (npc[4] or 0) >= 1:
            elite = True
        work += T_KILL
        obj_pts += positions(k)[:60]
    for k in objects:
        work += T_OBJECT
        obj_pts += positions(k)[:60]
    for item in items:
        srcs = []
        for tbl, pre in ((D["drop"], "c"), (D["odrop"], "o")):
            lst = tbl.get(item) or []
            if isinstance(lst, list):
                for i in range(0, len(lst) - 1, 2):
                    if isinstance(lst[i], int) and isinstance(lst[i + 1], (int, float)):
                        srcs.append((lst[i + 1], pre + str(lst[i])))
        if not srcs:
            work += T_ITEM_NOSRC
            continue
        srcs.sort(reverse=True)
        best = srcs[0][0]
        rarity = min(6.0, max(0.4, 3500.0 / best)) if best > 0 else 1.5
        work += T_ITEM_BASE + T_ITEM_DROP * rarity
        for chance, key in srcs[:4]:
            if chance >= best * 0.3:
                tkeys.add(key)
                obj_pts += positions(key)[:40]
    for k in extra:
        obj_pts += positions(k)[:40]
    explore = spot_table(field(row, 16)) + spot_table(field(row, 22))
    if explore:
        work += T_EXPLORE
        obj_pts += explore
    recorded = spot_table(D["qsp"].get(qid))
    if recorded:
        obj_pts = recorded  # der spillere faktisk fikk framgang

    givers, enders = D["qg"].get(qid) or [], D["qe"].get(qid) or []
    if any(in_dungeon(k) for k in list(tkeys) + list(enders)):
        flags |= F_DUNGEON
    if elite:
        flags |= F_ELITE
        work *= ELITE_FACTOR
    classes = field(row, 2) or 0
    gpos, gkey = first_pos(givers)
    epos, ekey = first_pos(enders)
    # Nye Forever-quester mangler ofte klassekrav. En quest fra en klassetrener gjelder klassen.
    if not classes and qid >= NEW_CONTENT_ID:
        classes = TRAINER_CLASS.get(npc_sub(gkey) or "", 0)
    if classes:
        flags |= F_CLASS
    if skill:
        flags |= F_PROF
    races = field(row, 1) or 0
    if races % 256 not in FACTION_MASKS:
        flags |= F_RACE

    timed = D["qwk"].get(qid)
    if isinstance(timed, list) and timed and isinstance(timed[0], (int, float)) and timed[0] > 0:
        work = float(timed[0])
        flags |= F_TIMED_REAL

    xp = None
    info = D["qinfo"].get(qid)
    if isinstance(info, dict) and isinstance(info.get("xb"), int):
        xp = info["xb"]
    if xp is None:
        rw = D["qrw"].get(qid)
        if isinstance(rw, list) and len(rw) > 1 and isinstance(rw[1], int):
            xp = rw[1]
    if xp is None:
        xp = xp_guess(level)
        flags |= F_XP_GUESS

    Q[qid] = dict(
        id=qid, title=title, level=level, min=minlvl, xp=xp, flags=flags, work=work,
        races=races, classes=classes, skill=skill,
        gname=entity_name(gkey), ename=entity_name(ekey), sitem=start_item.get(qid),
        pre=flat_ints(field(row, 3)), pregroup=flat_ints(field(row, 4)),
        excl=flat_ints(field(row, 5)), nxt=field(row, 7) if isinstance(field(row, 7), int) else 0,
        giver=gpos, ender=epos, galts=all_spots(givers), ealts=all_spots(enders), objs=cluster(obj_pts), tkeys=tkeys,
        has_obj=bool(creatures or objects or items or explore or recorded or extra),
    )
    for k in tkeys:
        targets_by_key[k].add(qid)

# Klassequester med samme navn som en kjent klassequest arver klassekravet
# (de nye Forever-variantene av f.eks. "Taming the Beast" mangler det i kilden).
title_class = {}
for q in Q.values():
    if q["classes"]:
        title_class.setdefault(q["title"], q["classes"])
inherited = 0
for q in Q.values():
    if not q["classes"] and q["id"] >= NEW_CONTENT_ID and q["title"] in title_class:
        q["classes"] = title_class[q["title"]]
        q["flags"] |= F_CLASS
        inherited += 1

# --- Andre runde: reise, synergi, kjeder, verdi ----------------------------------------------
children = defaultdict(set)
for q in Q.values():
    for p in q["pre"] + q["pregroup"]:
        if p in Q and p != q["id"]:
            children[p].add(q["id"])
for q in Q.values():
    if q["nxt"] in Q and q["nxt"] != q["id"]:
        children[q["id"]].add(q["nxt"])

for q in Q.values():
    synergy = False
    for k in q["tkeys"]:
        for other in targets_by_key[k]:
            if other != q["id"] and abs(Q[other]["level"] - q["level"]) <= 4:
                synergy = True
                break
        if synergy:
            break
    work = q["work"] * (SYNERGY_FACTOR if synergy and not q["flags"] & F_TIMED_REAL else 1.0)
    g, e = q["giver"], q["ender"]
    if q["objs"]:
        mid = min(q["objs"], key=lambda o: dist(g, o) + dist(o, e))
        travel = dist(g, mid) + dist(mid, e)
    else:
        travel = dist(g, e)
    q["secs"] = T_DIALOG + work + TRAVEL_WEIGHT * min(travel, 12000) / RUN_SPEED
    # Ingen kjente mal og giver = mottaker (eller ukjent): dataene mangler. Anta standardtid.
    if not q["has_obj"] and not q["flags"] & F_TIMED_REAL and (g is None or e is None or dist(g, e) < 40):
        q["secs"] = T_DIALOG + T_UNKNOWN
        q["flags"] |= F_UNSURE
    # Nye Forever-quester (id fra 20000) mangler ofte maldata. Uten kjente mal: minst standardtid.
    elif not q["has_obj"] and not q["flags"] & F_TIMED_REAL and q["id"] >= NEW_CONTENT_ID:
        q["secs"] = max(q["secs"], T_DIALOG + T_UNKNOWN)
        q["flags"] |= F_UNSURE
    q["secs"] = max(T_MIN, q["secs"])
    q["synergy"] = synergy


def chain_value(qid, depth, seen):
    q = Q[qid]
    v = float(q["xp"])
    if depth < CHAIN_DEPTH:
        for c in children.get(qid, ()):
            if c not in seen:
                v += CHAIN_WEIGHT * chain_value(c, depth + 1, seen | {c})
    return v


bands = defaultdict(list)
for q in Q.values():
    q["value"] = chain_value(q["id"], 0, {q["id"]})
    q["xpm"] = q["value"] / (q["secs"] / 60.0)
    if not q["flags"] & F_DUNGEON:
        bands[(q["level"] - 1) // BAND].append(q)

for band in bands.values():
    band.sort(key=lambda q: q["xpm"])
    n = len(band)
    for i, q in enumerate(band):
        pct = (i + 0.5) / n
        q["tier"] = 1 if pct >= TIER_CUTS[0] else 2 if pct >= TIER_CUTS[1] else 3 if pct >= TIER_CUTS[2] else 4
for q in Q.values():
    if q["flags"] & F_DUNGEON:
        q["tier"] = 5

# --- Skriv Lua -----------------------------------------------------------------------------


def lua_list(v):
    return "{" + ",".join(str(x) for x in v) + "}"


def lua_pos(p):
    return "{%d,%d,%d}" % (p[0], round(p[1]), round(p[2]))


def lua_str(v):
    return '"%s"' % v.replace("\\", "\\\\").replace('"', '\\"')


def lua_row(q):
    parts = ["n=" + lua_str(q["title"]), "l=%d" % q["level"], "m=%d" % q["min"], "x=%d" % q["xp"], "t=%d" % q["tier"],
             "v=%d" % round(q["xpm"])]
    if q["races"]:
        parts.append("r=%d" % q["races"])
    if q["classes"]:
        parts.append("c=%d" % q["classes"])
    if q["pre"]:
        parts.append("p=" + lua_list(q["pre"]))
    if q["pregroup"]:
        parts.append("pg=" + lua_list(q["pregroup"]))
    if q["excl"]:
        parts.append("ex=" + lua_list(q["excl"]))
    if q["giver"]:
        parts.append("g=" + lua_pos(q["giver"]))
    if q["ender"]:
        parts.append("e=" + lua_pos(q["ender"]))
    for key, alts in (("ga", q["galts"]), ("ea", q["ealts"])):
        if alts and q["giver" if key == "ga" else "ender"]:
            parts.append(key + "={" + ",".join(
                "{%d,%d,%d%s}" % (p[0], round(p[1]), round(p[2]), ("," + lua_str(n)) if n else "")
                for p, n in alts) + "}")
    if q["objs"]:
        flat = []
        for o in q["objs"]:
            flat += [o[0], round(o[1]), round(o[2])]
        parts.append("o=" + lua_list(flat))
    if q["gname"]:
        parts.append("gn=" + lua_str(q["gname"]))
    if q["ename"] and q["ename"] != q["gname"]:
        parts.append("en=" + lua_str(q["ename"]))
    if q["sitem"] and not q["giver"]:
        parts.append("si=" + lua_str(q["sitem"]))
    if q["skill"]:
        parts.append("sk={%d,%d}" % q["skill"])
    if q["flags"]:
        parts.append("f=%d" % q["flags"])
    return "t[%d]={%s}" % (q["id"], ",".join(parts))


ids = sorted(Q)
lines = [
    "-- Library.lua: questbiblioteket. Generert av tools/bygg_bibliotek.py - ikke rediger for hand.",
    "-- Data fra ForeverDB (github.com/foreverfraddons/forever-db), GPL-3.0. Kildene star i README.md.",
    "-- Felt: n navn, l niva, m minsteniva, x XP, t klasse (1 S, 2 A, 3 B, 4 C, 5 instans), v XP per minutt,",
    "-- r rasemaske, c klassemaske, p ett av disse ma vaere gjort, pg alle disse ma vaere gjort,",
    "-- ex utelukkes av, g giver {kont,x,y}, e mottaker, o malomrader {kont,x,y,...}, f flagg,",
    "-- ga alle steder questen kan hentes {{kont,x,y,navn},...}, ea alle steder den kan leveres,",
    "-- gn giverens navn, en mottakerens navn (nar det er en annen), si gjenstand som starter questen,",
    "-- sk yrkeskrav {ferdighets-id, verdi}. Flagg: 1 instans, 2 elite, 4 klasse, 8 XP anslatt,",
    "-- 16 tid malt, 32 usikker tid, 64 yrke, 128 rase.",
    "local ADDON, ns = ...",
    "ns.Lib = {}",
]
for start in range(0, len(ids), 800):
    lines.append(";(function() local t = ns.Lib")
    lines += [lua_row(Q[i]) for i in ids[start:start + 800]]
    lines.append("end)()")
OUT_LUA.write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")

OUT_CSV.parent.mkdir(exist_ok=True)
with open(OUT_CSV, "w", newline="", encoding="utf-8-sig") as fh:
    w = csv.writer(fh, delimiter=";")
    w.writerow(["id", "tittel", "niva", "minsteniva", "klasse", "xp_per_min", "xp", "kjedeverdi",
                "minutter", "instans", "elite", "klassequest", "xp_anslatt", "tid_malt", "deler_mal", "usikker"])
    for i in sorted(ids, key=lambda i: (Q[i]["level"], -Q[i]["xpm"])):
        q = Q[i]
        f = q["flags"]
        w.writerow([i, q["title"], q["level"], q["min"], "SABCI"[q["tier"] - 1], round(q["xpm"]),
                    q["xp"], round(q["value"]), round(q["secs"] / 60, 1),
                    int(bool(f & F_DUNGEON)), int(bool(f & F_ELITE)), int(bool(f & F_CLASS)),
                    int(bool(f & F_XP_GUESS)), int(bool(f & F_TIMED_REAL)), int(q["synergy"]),
                    int(bool(f & F_UNSURE))])

tiers = defaultdict(int)
for q in Q.values():
    tiers["SABCI"[q["tier"] - 1]] += 1
print("quester i biblioteket:", len(Q), dict(sorted(tiers.items())))
print("utelatt:", dict(skipped))
print("med giverposisjon:", sum(1 for q in Q.values() if q["giver"]),
      "| med malomrade:", sum(1 for q in Q.values() if q["objs"]),
      "| XP anslatt:", sum(1 for q in Q.values() if q["flags"] & F_XP_GUESS),
      "| tid malt i spillet:", sum(1 for q in Q.values() if q["flags"] & F_TIMED_REAL),
      "| usikker tid:", sum(1 for q in Q.values() if q["flags"] & F_UNSURE))
print("klassekrav arvet fra navn:", inherited,
      "| klassequester:", sum(1 for q in Q.values() if q["flags"] & F_CLASS),
      "| yrkesquester:", sum(1 for q in Q.values() if q["flags"] & F_PROF),
      "| rasequester:", sum(1 for q in Q.values() if q["flags"] & F_RACE),
      "| med givernavn:", sum(1 for q in Q.values() if q["gname"]))
print("Library.lua:", OUT_LUA.stat().st_size // 1024, "kB")
