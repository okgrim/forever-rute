"""Bygger ForeverRute/TravelData.lua fra ForeverDB: flyruter, passasjer mellom soner,
sonegrenser, bater og zeppelinere, portaler, trenere, postkasser og instansinnganger.

Kilder i ForeverDB: spf (Shortest Path Forever, GPL-3.0), zcross og zbord (klientdata
og opptak fra spillere), spw/npc/nfac.
"""
import glob
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import luadata  # noqa: E402

SRC = sorted(glob.glob(str(ROOT / "kilder/raw/foreverdb/ForeverDB*.lua")))
D = luadata.load(SRC, ["spf", "zcross", "zbord", "spw", "npc", "nfac"])
spf = D["spf"]
CONTS = (0, 1)


def seq(v):
    """Lua-liste som dict {1: a, 2: b} eller liste -> liste."""
    if isinstance(v, dict):
        return [v[k] for k in sorted(k for k in v if isinstance(k, int))]
    return list(v or [])


def s(v):
    return '"%s"' % str(v).replace("\\", "\\\\").replace('"', '\\"')


def npc_name(i):
    row = D["npc"].get(i)
    if isinstance(row, list):
        row = row[0] if row else None
    return row if isinstance(row, str) else None


def npc_pos(i):
    for row in D["spw"].get("c%d" % i) or []:
        if isinstance(row, list) and len(row) >= 3 and row[0] in CONTS:
            return row[0], row[1], row[2]
    return None


def fac(i):
    f = D["nfac"].get(i)
    return {"H": 1, "A": 2}.get(f, 0)


out = ["-- TravelData.lua: reisedata. Generert av tools/bygg_reise.py - ikke rediger for hand.",
       "-- Data fra ForeverDB (GPL-3.0): Shortest Path Forever, sonegrenser fra klienten, passasjer spillere har gatt.",
       "local ADDON, ns = ...", "local T = {}", "ns.TD = T", ""]

# Flight masters: {navn, kont, x, y, fraksjon (1 Horde, 2 Alliance, 0 begge)}
out.append("T.taxi = {")
n_taxi = 0
for i, t in sorted(spf["TaxiNodes"].items()):
    if t.get("map") in CONTS:
        f = {"Horde": 1, "Alliance": 2}.get(t.get("faction"), 0)
        out.append("[%d]={%s,%d,%d,%d,%d}," % (i, s(t["name"]), t["map"], round(t["x"]), round(t["y"]), f))
        n_taxi += 1
out.append("}")

# Flyruter: fra, til, sekunder
flat = []
for p in spf["TaxiPaths"].values():
    if p.get("from") and p.get("to") and p.get("seconds"):
        flat += [p["from"], p["to"], round(p["seconds"])]
out.append("T.tpath = {" + ",".join(map(str, flat)) + "}")

# Passasjer mellom soner: {soneA, soneB, x, y}
out.append("T.cross = {")
n_cross = 0
for c in CONTS:
    rows = []
    for key, pts in sorted((D["zcross"].get(c) or {}).items()):
        a, b = key.split("-")
        pts = seq(pts)
        for k in range(0, min(len(pts), 6) - 1, 2):
            rows.append("{%s,%s,%d,%d}" % (a, b, round(pts[k]), round(pts[k + 1])))
            n_cross += 1
    out.append("[%d]={%s}," % (c, ",".join(rows)))
out.append("}")

# Sonegrenser: [sone] = {kont, uiMap, kartruter, {lokke}, ...}
out.append("T.zone = {")
for z, row in sorted(D["zbord"].items()):
    if isinstance(row, dict) and row.get("c") in CONTS and row.get("w"):
        loops = ",".join("{" + ",".join(str(round(v)) for v in seq(lp)) + "}" for lp in seq(row["w"]))
        out.append("[%d]={%d,%d,%d,%s}," % (z, row["c"], row.get("ui") or 0, row.get("n") or 0, loops))
out.append("}")

# Bater, zeppelinere og portaler: {type, navn, kontA, xA, yA, kontB, xB, yB, sekunder, ventetid}
docks = spf["Docks"]


def dock_pos(i):
    d = docks.get(i)
    if not d:
        return None
    w = d.get("walk") or d
    return w.get("map"), w.get("x"), w.get("y")


links = []
for r in spf["Routes"].values():
    stops = seq(r.get("stops"))
    period = r.get("period") or 0
    for k, a in enumerate(stops):
        b = stops[(k + 1) % len(stops)]
        if len(stops) < 2:
            continue
        pa, pb = dock_pos(a.get("dock")), dock_pos(b.get("dock"))
        if not pa or not pb or pa[0] not in CONTS or pb[0] not in CONTS:
            continue
        ride = ((b["arrive"] - a["depart"]) % period) / 1000 if period else 120
        links.append((r.get("kind") or "boat", "", pa, pb, round(ride), round(period / 2000)))
for p in seq(spf["Portals"]):
    a, b = p.get("from") or {}, p.get("to") or {}
    if a.get("map") in CONTS and b.get("map") in CONTS:
        links.append((p.get("kind") or "portal", p.get("name") or "", (a["map"], a["x"], a["y"]),
                      (b["map"], b["x"], b["y"]), p.get("seconds") or 5, 0))
out.append("T.link = {")
for kind, name, a, b, ride, wait in links:
    out.append("{%s,%s,%d,%d,%d,%d,%d,%d,%d,%d}," % (s(kind), s(name), a[0], round(a[1]), round(a[2]),
                                                    b[0], round(b[1]), round(b[2]), ride, wait))
out.append("}")


# Trenere: [id] = {{kont, x, y, navn, fraksjon, tak}, ...}
def trainers(tbl, caps=None):
    by = {}
    for npc, key in tbl.items():
        p, name = npc_pos(npc), npc_name(npc)
        if p and name:
            by.setdefault(key, []).append((p, name, fac(npc), (caps or {}).get(npc, 60)))
    rows = []
    for key, lst in sorted(by.items()):
        rows.append("[%d]={%s}," % (key, ",".join(
            "{%d,%d,%d,%s,%d,%d}" % (p[0], round(p[1]), round(p[2]), s(name), f, cap) for p, name, f, cap in lst)))
    return rows, sum(len(v) for v in by.values())


rows, n_class = trainers(spf["ClassTrainers"], spf["ClassTrainerCaps"])
out += ["T.classTrainer = {"] + rows + ["}"]
rows, n_prof = trainers(spf["ProfessionTrainers"])
out += ["T.profTrainer = {"] + rows + ["}"]

out.append("T.mail = {" + ",".join("{%d,%d,%d}" % (m["map"], round(m["x"]), round(m["y"]))
                                    for m in seq(spf["Mailboxes"]) if m.get("map") in CONTS) + "}")
out.append("T.dungeon = {" + ",".join("{%s,%d,%d,%d}" % (s(e["name"]), e["map"], round(e["x"]), round(e["y"]))
                                       for e in spf["Entrances"].values() if e.get("map") in CONTS) + "}")
out.append("")

dst = ROOT / "ForeverRute" / "TravelData.lua"
dst.write_text("\n".join(out), encoding="utf-8", newline="\n")
print("TravelData.lua: %d kB | flight masters %d | flyruter %d | passasjer %d | soner %d | bat/zeppelin/portal %d | "
      "klassetrenere %d | yrkestrenere %d" % (dst.stat().st_size // 1024, n_taxi, len(flat) // 3, n_cross,
                                             sum(1 for l in out if l.startswith("[") and l.count("{") > 2), len(links),
                                             n_class, n_prof))
for l in links[:40]:
    print("  ", l[0], l[1], l[2][0], "->", l[3][0], l[4], "s, venter", l[5])
