"""Kjorer reiserutingen i en Lua-tolk med ekte reisedata og et lite liksom-WoW rundt."""
import sys
from lupa import LuaRuntime

L = LuaRuntime(unpack_returned_tuples=True)
L.execute(r'''
ns = { DB = {} }
local function dist(ax, ay, bx, by) local dx, dy = ax - bx, ay - by return math.sqrt(dx*dx + dy*dy) end
ns.Data = {
  safe = function(f, ...) if type(f) ~= "function" then return end local ok, a, b, c = pcall(f, ...) if ok then return a, b, c end end,
  dist = dist,
  PlaceWorld = function(s, c, x, y) s.cont, s.wx, s.wy, s.mapID, s.x, s.y = c, x, y, 1, 0.5, 0.5 end,
  World = function() end, Player = function() return PLAYER end,
}
FACTION = "Alliance"
function UnitFactionGroup() return FACTION end
function UnitName() return "Test" end
function GetRealmName() return "Rike" end
function UnitLevel() return 22 end
function UnitClass() return "Paladin", "PALADIN", 2 end
function GetTime() return 0 end
C_Map = { GetMapInfo = function() return nil end }
function CreateFrame() return { RegisterEvent = function() end, SetScript = function() end } end
OUT = {}
print = function(...) OUT[#OUT + 1] = table.concat({...}, " ") end
function loadfileAs(path, src) local f, e = load(src, "@" .. path) if not f then error(e) end f("ForeverRute", ns) end
''')
for f in ("TravelData.lua", "Travel.lua"):
    L.globals().loadfileAs(f, open("ForeverRute/" + f, encoding="utf-8").read())
T = L.eval("ns.Travel")
fails = 0
def check(name, got, want):
    global fails
    ok = got == want
    fails += not ok
    print(("ok   " if ok else "FEIL ") + name, "->", got, "" if ok else "(ventet %s)" % (want,))

for name, c, x, y, want in (("Northshire", 0, -8903, -163, 12), ("Sentinel Hill", 0, -10629, 1037, 40),
                            ("Lakeshire", 0, -9429, -2231, 44), ("Menethil", 0, -3792, -783, 11),
                            ("Crossroads", 1, -440, -2600, 17), ("Orgrimmar", 1, 1600, -4400, 1637),
                            ("Stormwind", 0, -8833, 479, 1519)):
    check("sone " + name, T._zoneAt(c, x, y), want)

def walk(c, ax, ay, bx, by):
    vias, length, known = L.eval("function(c,a,b,x,y) local v, l, k = ns.Travel._walkRoute(c,a,b,x,y) local s = {} for i, p in ipairs(v) do s[i] = p[3] .. '-' .. p[4] end return table.concat(s, ' '), l, k end")(c, ax, ay, bx, by)
    return vias, round(length), known
v = walk(0, -8903, -163, -10629, 1037); check("Northshire -> Sentinel Hill", v[0], "12-40"); print("     lengde", v[1], "kjent", v[2])
v = walk(0, -8903, -163, -9429, -2231); check("Northshire -> Lakeshire", v[0], "12-44"); print("     lengde", v[1])
v = walk(0, -8903, -163, -3792, -783); print("     Northshire -> Menethil:", v)
check("Northshire -> Menethil kjent", v[2], True)
v = walk(1, -440, -2600, 1600, -4400); print("     Crossroads -> Orgrimmar:", v)
check("Crossroads -> Orgrimmar", v[0], "14-17 14-1637")
v = walk(0, -8903, -163, -8950, -100); check("samme sone", v[0], "")

# Flyruter: figuren har alle Alliance-ruter.
L.execute("KN = {} for id, t in pairs(ns.TD.taxi) do if t[5] ~= 1 then KN[id] = t[1] end end ns.DB.taxiBy = { ['Test-Rike'] = KN }")
f = L.eval("function() local f = ns.Travel._bestFlight(KN, 0, -8903, -163, -3792, -783) return f and (ns.TD.taxi[f.a][1] .. ' > ' .. table.concat(f.hops, ' > ') .. ' > ' .. ns.TD.taxi[f.b][1]), f and f.fly end")()
print("     fly Northshire -> Menethil:", f)
check("flytur finnes", f[0] is not None, True)

def stops(c, x, y, name, dc, dx, dy):
    L.globals().PLAYER = L.table_from({"cont": c, "wx": x, "wy": y, "mapID": 1})
    T.Set(name, dc, dx, dy)
    s = T.Stops(L.globals().PLAYER)
    return [(st.title, st.note) for st in s.values()] if s else None
for title, note in stops(0, -8903, -163, "Menethil Harbor", 0, -3792, -783): print("     STEG:", title, "|", note)
for title, note in stops(0, -8903, -163, "Sentinel Hill", 0, -10629, 1037): print("     STEG:", title, "|", note)
for title, note in stops(0, -3792, -783, "Theramore", 1, -3680, -4400): print("     STEG:", title, "|", note)
L.execute("FACTION = 'Horde' ns.DB.taxiBy = nil")
for title, note in stops(1, -440, -2600, "Undercity", 0, 1568, 268): print("     STEG (Horde):", title, "|", note)
s = stops(0, -8903, -163, "nær", 0, -8905, -160); check("framme fjerner malet", s, None)
print("chat:", list(L.globals().OUT.values())[-3:])
print("FEIL: %d" % fails)
sys.exit(1 if fails else 0)
