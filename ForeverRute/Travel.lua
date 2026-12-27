-- Travel.lua: ditt eget reisemål. Søk opp et sted, eller sett spillets kartnål, og bli vist dit.
-- Ruten bygges på to måter:
--   1. Er addonet Shortest Path Forever installert, spør vi det om en ekte gangvei.
--   2. Ellers bruker vi egne data: passasjene mellom soner, flyruter med tider, båter og zeppelinere.
local ADDON, ns = ...
local T = {}
ns.Travel = T

local D = ns.Data
local TD = ns.TD or {}
local safe, dist = D.safe, D.dist

local RUN = 7            -- yards per sekund til fots
local dest               -- { name, cont, wx, wy }
local results = {}       -- siste søk

local function say(msg)
	print("|cffffd100Forever-rute:|r " .. msg)
end

local function replan()
	if ns.Replan then ns.Replan() end
end

local function myFaction()
	local f = UnitFactionGroup("player")
	return f == "Horde" and 1 or f == "Alliance" and 2 or 0
end

local function factionOk(f)
	return not f or f == 0 or f == myFaction()
end

local function meters(yards)
	local m = yards * 0.9144
	if m >= 1000 then return string.format("%.1f km", m / 1000) end
	return string.format("%d m", math.floor(m + 0.5))
end

local function minutes(sec)
	if sec < 90 then return string.format("%d s", math.floor(sec + 0.5)) end
	return string.format("%d min", math.floor(sec / 60 + 0.5))
end

-- ---------------------------------------------------------------------------
-- Soner og passasjer.
-- ---------------------------------------------------------------------------

-- Ligger punktet i sonen? Partallsregelen over alle løkkene (omriss og hull).
local function inZone(z, x, y)
	local inside = false
	for li = 4, #z do
		local lp = z[li]
		local n = #lp
		local jx, jy = lp[n - 1], lp[n]
		for i = 1, n, 2 do
			local ix, iy = lp[i], lp[i + 1]
			if ((iy > y) ~= (jy > y)) and (x < (jx - ix) * (y - iy) / (jy - iy) + ix) then
				inside = not inside
			end
			jx, jy = ix, iy
		end
	end
	return inside
end

-- Sonen punktet ligger i. Ligger det i flere (by inni sone), gjelder den minste.
local function zoneAt(cont, x, y)
	local best, bestN
	for id, z in pairs(TD.zone or {}) do
		if z[1] == cont and inZone(z, x, y) and (not bestN or z[3] < bestN) then
			best, bestN = id, z[3]
		end
	end
	return best
end

local function zoneName(id)
	local z = TD.zone and TD.zone[id]
	local info = z and z[2] and z[2] > 0 and safe(C_Map.GetMapInfo, z[2])
	return info and info.name or nil
end

-- Korteste gangvei via kjente passasjer. Gir {{x, y, fraSone, tilSone}, ...}, lengde, og om veien er kjent.
local function walkRoute(cont, ax, ay, bx, by)
	local straight = dist(ax, ay, bx, by)
	local za, zb = zoneAt(cont, ax, ay), zoneAt(cont, bx, by)
	if not za or not zb or za == zb then return {}, straight, za ~= nil and za == zb end
	local cs = TD.cross and TD.cross[cont] or {}
	local n = #cs
	local best, prev, done = {}, {}, {}
	for i = 1, n do
		local c = cs[i]
		if c[1] == za or c[2] == za then best[i], prev[i] = dist(ax, ay, c[3], c[4]), 0 end
	end
	local goal, goalPrev
	while true do
		local u, ud
		for i = 1, n do
			if best[i] and not done[i] and (not ud or best[i] < ud) then u, ud = i, best[i] end
		end
		if not u or (goal and ud >= goal) then break end
		done[u] = true
		local c = cs[u]
		if c[1] == zb or c[2] == zb then
			local g = ud + dist(c[3], c[4], bx, by)
			if not goal or g < goal then goal, goalPrev = g, u end
		end
		for i = 1, n do
			if not done[i] then
				local o = cs[i]
				if o[1] == c[1] or o[1] == c[2] or o[2] == c[1] or o[2] == c[2] then
					local nd = ud + dist(c[3], c[4], o[3], o[4])
					if not best[i] or nd < best[i] then best[i], prev[i] = nd, u end
				end
			end
		end
	end
	if not goal then return {}, straight, false end
	local vias, u = {}, goalPrev
	while u and u ~= 0 do
		local c = cs[u]
		table.insert(vias, 1, { c[3], c[4], c[1], c[2] })
		u = prev[u]
	end
	return vias, goal, true
end

-- ---------------------------------------------------------------------------
-- Flyruter.
-- ---------------------------------------------------------------------------
local function charKey()
	return (UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")
end

-- Flyruter figuren har. Læres når flykartet åpnes hos en flight master.
local function knownNodes()
	local db = ns.DB
	db.taxiBy = db.taxiBy or {}
	local k = charKey()
	db.taxiBy[k] = db.taxiBy[k] or {}
	return db.taxiBy[k]
end

local function isKnown(id, known)
	local t = TD.taxi[id]
	return known[id] ~= nil or (t and known[t[1]] ~= nil)
end

-- De nærmeste flight masterne du har, på kontinentet.
local function nearNodes(known, cont, x, y, count)
	local list = {}
	for id, t in pairs(TD.taxi or {}) do
		if t[2] == cont and factionOk(t[5]) and isKnown(id, known) then
			list[#list + 1] = { id = id, d = dist(x, y, t[3], t[4]) }
		end
	end
	table.sort(list, function(a, b) return a.d < b.d end)
	for i = #list, count + 1, -1 do list[i] = nil end
	return list
end

-- Raskeste flytid fra én flight master til alle du kan nå. Gir tider og forrige stopp.
local function flightTimes(from, known)
	local adj = {}
	local p = TD.tpath or {}
	for i = 1, #p, 3 do
		local a, b, s = p[i], p[i + 1], p[i + 2]
		if isKnown(a, known) and isKnown(b, known) then
			adj[a] = adj[a] or {}
			adj[a][#adj[a] + 1] = { b, s }
		end
	end
	local best, prev, done = { [from] = 0 }, {}, {}
	while true do
		local u, ud
		for id, d in pairs(best) do
			if not done[id] and (not ud or d < ud) then u, ud = id, d end
		end
		if not u then break end
		done[u] = true
		for _, e in ipairs(adj[u] or {}) do
			local nd = ud + e[2]
			if not best[e[1]] or nd < best[e[1]] then best[e[1]], prev[e[1]] = nd, u end
		end
	end
	return best, prev
end

-- Beste flytur fra spilleren til målet. Gir {a, b, sekunder, mellomstopp} eller nil.
local function bestFlight(known, cont, px, py, bx, by)
	local from = nearNodes(known, cont, px, py, 3)
	local to = nearNodes(known, cont, bx, by, 3)
	local pick
	for _, a in ipairs(from) do
		local times, prev = flightTimes(a.id, known)
		for _, b in ipairs(to) do
			local fly = times[b.id]
			if fly and a.id ~= b.id then
				local total = a.d / RUN + fly + b.d / RUN + 15
				if not pick or total < pick.total then
					local hops, u = {}, prev[b.id]
					while u and u ~= a.id do
						table.insert(hops, 1, TD.taxi[u][1])
						u = prev[u]
					end
					pick = { a = a.id, b = b.id, total = total, fly = fly, hops = hops, db = b.d }
				end
			end
		end
	end
	return pick
end

-- ---------------------------------------------------------------------------
-- Stegene i ruten.
-- ---------------------------------------------------------------------------
local function makeStop(name, cont, wx, wy, note)
	local s = { kind = "goto", questID = "sted:" .. name, title = name, level = 0, xp = 0, note = note }
	D.PlaceWorld(s, cont, wx, wy)
	return s
end

-- Båt, zeppeliner eller portal til målets kontinent.
local function crossing(player)
	local pick
	for _, l in ipairs(TD.link or {}) do
		local kind = l[1]
		local ok = l[3] == player.cont and l[6] == dest.cont
			and (kind == "boat" or (kind == "zeppelin" and myFaction() ~= 2))
		if ok then
			local t = dist(player.wx, player.wy, l[4], l[5]) / RUN + l[10] + l[9] + dist(l[7], l[8], dest.wx, dest.wy) / RUN
			if not pick or t < pick.t then pick = { l = l, t = t } end
		end
	end
	return pick
end

-- Gangsteg fram til et punkt: første passasje, hvis veien går via en annen sone.
local function addWalk(stops, player, tx, ty)
	local vias, len, known = walkRoute(player.cont, player.wx, player.wy, tx, ty)
	local v = vias[1]
	if v and dist(player.wx, player.wy, v[1], v[2]) < 25 then v = vias[2] end
	if v then
		local here = zoneAt(player.cont, player.wx, player.wy)
		local nextZone = (v[3] == here) and v[4] or v[3]
		stops[#stops + 1] = makeStop("Passasje til " .. (zoneName(nextZone) or "neste sone"), player.cont, v[1], v[2],
			"Her går veien over sonegrensen. " .. #vias .. " passasje" .. (#vias > 1 and "r" or "") .. " på veien, "
			.. meters(len) .. " i alt.")
	end
	return len, known
end

-- Egen ruting uten andre addons.
local function builtinStops(player)
	local stops = {}
	if dest.cont ~= player.cont then
		local c = crossing(player)
		if not c then
			return { makeStop(dest.name, dest.cont, dest.wx, dest.wy,
				"Målet er på et annet kontinent. Addonet fant ingen båt eller zeppeliner dit.") }
		end
		local l = c.l
		addWalk(stops, player, l[4], l[5])
		local what = l[1] == "zeppelin" and "zeppelineren" or "båten"
		stops[#stops + 1] = makeStop("Ta " .. what, l[3], l[4], l[5],
			"Den går til målets kontinent. Turen tar ca. " .. minutes(l[9]) .. ", og den går hvert "
			.. minutes(l[10] * 2) .. ". Hele reisen: ca. " .. minutes(c.t) .. ".")
		stops[#stops + 1] = makeStop(dest.name, dest.cont, dest.wx, dest.wy, "")
		return stops
	end

	local _, walkLen, known = walkRoute(player.cont, player.wx, player.wy, dest.wx, dest.wy)
	local walkTime = walkLen / RUN
	local knownTaxi = knownNodes()
	local note = "Til fots: " .. meters(walkLen) .. ", ca. " .. minutes(walkTime) .. "."
	if not known then note = note .. " Addonet kjenner ingen passasje hit og peker rett mot målet." end

	if walkLen > 500 then
		local f = bestFlight(knownTaxi, player.cont, player.wx, player.wy, dest.wx, dest.wy)
		if f and f.total < walkTime * 0.75 then
			local a, b = TD.taxi[f.a], TD.taxi[f.b]
			local via = #f.hops > 0 and (" via " .. table.concat(f.hops, ", ")) or ""
			local tail = "Flytid ca. " .. minutes(f.fly) .. ". Derfra " .. meters(f.db) .. " til " .. dest.name
				.. ". Hele reisen: ca. " .. minutes(f.total) .. " (til fots: " .. minutes(walkTime) .. ")."
			if dist(player.wx, player.wy, a[3], a[4]) < 25 then
				stops[#stops + 1] = makeStop("Fly til " .. b[1], a[2], a[3], a[4],
					"Snakk med flight master og velg " .. b[1] .. via .. ". " .. tail)
			else
				addWalk(stops, player, a[3], a[4])
				stops[#stops + 1] = makeStop("Flight master: " .. a[1], a[2], a[3], a[4],
					"Fly derfra til " .. b[1] .. via .. ". " .. tail)
			end
			stops[#stops + 1] = makeStop(dest.name, dest.cont, dest.wx, dest.wy, note)
			return stops
		elseif not next(knownTaxi) then
			note = note .. " Åpne flykartet hos en flight master én gang, så lærer addonet flyrutene dine."
		end
	end
	addWalk(stops, player, dest.wx, dest.wy)
	stops[#stops + 1] = makeStop(dest.name, dest.cont, dest.wx, dest.wy, note)
	return stops
end

-- ---------------------------------------------------------------------------
-- Shortest Path Forever: ekte gangveier, når addonet er installert.
-- ---------------------------------------------------------------------------
local spf = { at = 0 }

local function spfAPI()
	local s = _G.ShortestPathForever
	local a = type(s) == "table" and s.API
	if type(a) == "table" and type(a.PlanRoute) == "function" and (tonumber(a.version) or 0) <= 2 then return a end
end
T.HasRoads = function() return spfAPI() ~= nil end

local function destKey()
	return dest and (dest.name .. ":" .. math.floor(dest.wx) .. ":" .. math.floor(dest.wy)) or nil
end

local function spfRequest(final)
	local api = spfAPI()
	if not api or not final.mapID then return end
	if InCombatLockdown and InCombatLockdown() then return end
	local now, key = GetTime(), destKey()
	if spf.asked == key and now - spf.at < 6 then return end
	spf.at, spf.asked = now, key
	pcall(api.PlanRoute, "ForeverRute", "player", { map = final.mapID, x = final.x, y = final.y }, function(route)
		if destKey() ~= key then return end
		spf.route, spf.key = route, key
		replan()
	end)
end

local function pointOf(p)
	if type(p) ~= "table" then return end
	local map = p.map or p.uiMap
	if not map or not p.x or not p.y then return end
	return D.World(map, p.x, p.y)
end

-- Gjør Shortest Path-ruten om til steg. nil når den ikke kan brukes.
local function spfStops(player)
	if not spf.route or spf.key ~= destKey() or type(spf.route.legs) ~= "table" then return end
	local stops = {}
	local firstWalk = true
	for _, leg in ipairs(spf.route.legs) do
		if type(leg.waypoints) == "table" and firstWalk then
			firstWalk = false
			local bends = #leg.waypoints
			for i = 2, bends do
				local cont, wx, wy = pointOf(leg.waypoints[i])
				if cont == player.cont and (dist(player.wx, player.wy, wx, wy) > 18 or i == bends) then
					if i < bends then
						stops[#stops + 1] = makeStop("Følg veien", cont, wx, wy,
							(leg.text or "Gangvei") .. ". " .. (bends - i) .. " svinger igjen på denne etappen.")
					end
					break
				end
			end
		elseif type(leg.waypoints) ~= "table" and leg.text and leg.from then
			local cont, wx, wy = pointOf(leg.from)
			if cont and #stops < 4 then
				stops[#stops + 1] = makeStop(leg.text, cont, wx, wy,
					leg.seconds and ("Ca. " .. minutes(leg.seconds) .. ".") or "")
			end
		end
	end
	local secs = tonumber(spf.route.seconds)
	stops[#stops + 1] = makeStop(dest.name, dest.cont, dest.wx, dest.wy,
		"Rute fra Shortest Path Forever" .. (secs and (", ca. " .. minutes(secs)) or "") .. ".")
	return stops
end

-- Stegene som legges først i ruten.
function T.Stops(player)
	if not dest or not player then return end
	if dest.cont == player.cont and dist(player.wx, player.wy, dest.wx, dest.wy) < 15 then
		say("framme: " .. dest.name)
		dest = nil
		return
	end
	if spfAPI() then
		local final = makeStop(dest.name, dest.cont, dest.wx, dest.wy, "")
		spfRequest(final)
		local ok, stops = pcall(spfStops, player)
		if ok and stops then return stops end
	end
	local ok, stops = pcall(builtinStops, player)
	if ok then return stops end
	return { makeStop(dest.name, dest.cont, dest.wx, dest.wy, "Rett linje. Rutingen feilet: " .. tostring(stops)) }
end

function T.Clear(quiet)
	if dest and not quiet then say("reisemålet er fjernet: " .. dest.name) end
	dest = nil
	spf.route = nil
	replan()
end

function T.Set(name, cont, wx, wy)
	dest = { name = name, cont = cont, wx = wx, wy = wy }
	spf.route, spf.asked = nil, nil
	say("reisemål: " .. name)
	replan()
end

function T.Dest() return dest end

-- ---------------------------------------------------------------------------
-- Søk.
-- ---------------------------------------------------------------------------
local PROF = {
	[129] = { "first aid", "førstehjelp" }, [164] = { "blacksmithing", "smed" }, [165] = { "leatherworking", "lær" },
	[171] = { "alchemy", "alkymi" }, [182] = { "herbalism", "urter" }, [185] = { "cooking", "matlaging" },
	[186] = { "mining", "gruve" }, [197] = { "tailoring", "skredder" }, [202] = { "engineering", "ingeniør" },
	[333] = { "enchanting", "fortrylling" }, [356] = { "fishing", "fiske" }, [393] = { "skinning", "flåing" },
}

local function nearestOf(list, player, level)
	local best, bd
	for _, e in ipairs(list or {}) do
		if e[1] == player.cont and factionOk(e[5]) and (not level or not e[6] or e[6] >= level) then
			local d = dist(player.wx, player.wy, e[2], e[3])
			if not bd or d < bd then best, bd = e, d end
		end
	end
	return best, bd
end

-- Tjenester: trener, yrkestrener, postkasse, flight master.
local function service(text, player)
	if text == "trener" or text == "trainer" or text == "klassetrener" then
		local _, _, classID = UnitClass("player")
		local e = nearestOf(TD.classTrainer and TD.classTrainer[classID], player, UnitLevel("player") or 1)
		if e then return { name = e[4] .. " (klassetrener)", cont = e[1], wx = e[2], wy = e[3] } end
	end
	if text == "postkasse" or text == "mailbox" or text == "post" then
		local e = nearestOf(TD.mail, player)
		if e then return { name = "Postkasse", cont = e[1], wx = e[2], wy = e[3] } end
	end
	if text == "fly" or text == "flight" or text == "flight master" then
		local best, bd
		for _, t in pairs(TD.taxi or {}) do
			if t[2] == player.cont and factionOk(t[5]) then
				local d = dist(player.wx, player.wy, t[3], t[4])
				if not bd or d < bd then best, bd = t, d end
			end
		end
		if best then return { name = "Flight master: " .. best[1], cont = best[2], wx = best[3], wy = best[4] } end
	end
	for skill, names in pairs(PROF) do
		for _, n in ipairs(names) do
			if text == n or text == n .. " trener" or text == n .. " trainer" then
				local e = nearestOf(TD.profTrainer and TD.profTrainer[skill], player)
				if e then return { name = e[4] .. " (" .. names[1] .. ")", cont = e[1], wx = e[2], wy = e[3] } end
			end
		end
	end
end
T.Service = service

local function continentOf(mapID)
	local guard = 0
	while mapID and guard < 8 do
		local info = safe(C_Map.GetMapInfo, mapID)
		if not info then return end
		if info.mapType == 2 then return mapID end
		mapID = info.parentMapID
		guard = guard + 1
	end
end

-- Søk etter soner, flight masters, instanser og navngitte figurer.
local function search(text, player)
	local out = {}
	local function add(name, kind, order, cont, wx, wy)
		local l = name:lower()
		local at = l:find(text, 1, true)
		if not at or not cont then return end
		local score = (l == text) and 0 or (at == 1 and 1 or 2)
		local d = (cont == player.cont) and dist(player.wx, player.wy, wx, wy) or 1e9
		out[#out + 1] = { name = name, kind = kind, cont = cont, wx = wx, wy = wy, score = score, order = order, d = d }
	end
	local cm = continentOf(player.mapID)
	if cm and C_Map.GetMapChildrenInfo then
		for _, info in ipairs(safe(C_Map.GetMapChildrenInfo, cm, 3, true) or {}) do
			if info.name and info.name:lower():find(text, 1, true) then
				add(info.name, "sone", 1, D.World(info.mapID, 0.5, 0.5))
			end
		end
	end
	for _, t in pairs(TD.taxi or {}) do
		if factionOk(t[5]) then add(t[1], "flight master", 2, t[2], t[3], t[4]) end
	end
	for _, e in ipairs(TD.dungeon or {}) do
		add(e[1], "instans", 2, e[2], e[3], e[4])
	end
	local seen = {}
	local function npc(name, p)
		if name and p and not seen[name] and name:lower():find(text, 1, true) then
			seen[name] = true
			add(name, "figur", 3, p[1], p[2], p[3])
		end
	end
	for _, q in pairs(ns.Lib or {}) do
		npc(q.gn, q.g)
		npc(q.en or q.gn, q.e)
		if q.ga then
			for _, a in ipairs(q.ga) do npc(a[4], a) end
		end
	end
	table.sort(out, function(a, b)
		if a.score ~= b.score then return a.score < b.score end
		if a.order ~= b.order then return a.order < b.order end
		return a.d < b.d
	end)
	return out
end

-- /fr dit <sted> | /fr dit trener | /fr dit 45 60 | /fr dit 2 | /fr dit av
function T.Command(arg)
	local player = D.Player()
	if arg == "av" or arg == "stopp" or arg == "off" then
		if dest then T.Clear() else say("ingen reisemål er satt") end
		return
	end
	if arg == "" then
		if dest then say("reisemål: " .. dest.name .. ". /fr dit av fjerner det.") end
		say("bruk /fr dit <sone, flight master, instans eller figur> | /fr dit 45 60 | /fr dit av")
		say("tjenester: /fr dit trener | /fr dit mining (eller et annet yrke) | /fr dit postkasse | /fr dit fly")
		say("du kan også sette spillets egen kartnål på kartet. Addonet tar den som reisemål.")
		say(spfAPI() and "veier: Shortest Path Forever er installert, ruten følger ekte gangveier"
			or "veier: ruten går via kjente passasjer mellom soner. Installer Shortest Path Forever for ekte gangveier")
		return
	end
	if not player then say("ingen posisjon her") return end
	local x, y = arg:match("^(%d+%.?%d*)[%s,]+(%d+%.?%d*)$")
	if x then
		x, y = tonumber(x), tonumber(y)
		local cont, wx, wy = D.World(player.mapID, x / 100, y / 100)
		if not cont then say("kan ikke regne om koordinatene her") return end
		T.Set(math.floor(x) .. ", " .. math.floor(y), cont, wx, wy)
		return
	end
	local n = tonumber(arg)
	if n and results[n] then
		local r = results[n]
		T.Set(r.name, r.cont, r.wx, r.wy)
		return
	end
	local s = service(arg, player)
	if s then
		T.Set(s.name, s.cont, s.wx, s.wy)
		return
	end
	results = search(arg, player)
	if #results == 0 then
		say("fant ingen steder som heter «" .. arg .. "»")
		return
	end
	local r = results[1]
	T.Set(r.name, r.cont, r.wx, r.wy)
	if #results > 1 then
		say("flere treff. Bytt med /fr dit <nummer>:")
		for i = 1, math.min(6, #results) do
			local e = results[i]
			print(string.format("  %d. %s (%s%s)", i, e.name, e.kind, e.d < 1e9 and (", " .. meters(e.d)) or ""))
		end
	end
end

-- Spillets kartnål: når du setter den selv, blir den reisemålet.
local function onWaypoint()
	if not ns.DB or ns.DB.pinDest == false then return end
	if not (C_Map.HasUserWaypoint and C_Map.GetUserWaypoint) then return end
	if not safe(C_Map.HasUserWaypoint) then return end
	local p = safe(C_Map.GetUserWaypoint)
	if type(p) ~= "table" or not p.uiMapID or not p.position then return end
	local x, y = p.position:GetXY()
	local own = ns.lastPin
	if own and own[1] == p.uiMapID and math.abs(own[2] - x) < 0.004 and math.abs(own[3] - y) < 0.004 then
		return   -- nålen addonet selv satte
	end
	local cont, wx, wy = D.World(p.uiMapID, x, y)
	if not cont then return end
	local info = safe(C_Map.GetMapInfo, p.uiMapID)
	T.Set("Kartnålen din" .. (info and info.name and (" i " .. info.name) or ""), cont, wx, wy)
end

-- Flykartet er åpent: lær hvilke ruter figuren har.
local function onTaxiMap()
	if not (C_TaxiMap and C_TaxiMap.GetAllTaxiNodes) then return end
	local known = knownNodes()
	local maps = {}
	if type(GetTaxiMapID) == "function" then maps[#maps + 1] = safe(GetTaxiMapID) end
	local player = D.Player()
	if player then
		maps[#maps + 1] = continentOf(player.mapID)
		maps[#maps + 1] = player.mapID
	end
	local count = 0
	for _, m in ipairs(maps) do
		for _, n in ipairs(safe(C_TaxiMap.GetAllTaxiNodes, m) or {}) do
			-- state: 0 her du står, 1 kan nås, 2 kan ikke nås
			if n.nodeID and n.name and n.state ~= 2 and not known[n.nodeID] then
				known[n.nodeID] = n.name
				known[n.name] = true
				count = count + 1
			end
		end
	end
	if count > 0 then
		say("lærte " .. count .. " flyruter for denne figuren")
		replan()
	end
end

-- Til testing og til svarboken.
T._zoneAt, T._walkRoute, T._bestFlight, T._flightTimes = zoneAt, walkRoute, bestFlight, flightTimes

local acc = 0
local ev = CreateFrame("Frame")
ev:RegisterEvent("USER_WAYPOINT_UPDATED")
ev:RegisterEvent("TAXIMAP_OPENED")
ev:SetScript("OnEvent", function(_, event)
	if not ns.DB then return end
	if event == "USER_WAYPOINT_UPDATED" then
		pcall(onWaypoint)
	else
		pcall(onTaxiMap)
	end
end)
-- Med et reisemål planlegges ruten oftere, så passasjene byttes i tide.
ev:SetScript("OnUpdate", function(_, elapsed)
	acc = acc + elapsed
	if acc < 2.5 then return end
	acc = 0
	if dest then replan() end
end)
