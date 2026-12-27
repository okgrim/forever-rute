-- Travel.lua: ditt eget reisemål. Søk opp et sted, eller sett spillets kartnål, og bli vist dit.
-- Addonet har ingen veidata. Det peker rett mot målet, eller via flight master når det lønner seg.
local ADDON, ns = ...
local T = {}
ns.Travel = T

local D = ns.Data
local safe, dist = D.safe, D.dist

local dest            -- { name, cont, wx, wy }
local results = {}    -- siste søk
local nodeCache = {}

local function say(msg)
	print("|cffffd100Forever-rute:|r " .. msg)
end

local function replan()
	if ns.Replan then ns.Replan() end
end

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

-- Alle flight masters på kontinentet som fraksjonen din kan bruke.
local function taxiNodes(player)
	local cm = continentOf(player.mapID)
	if not cm or not (C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap) then return {} end
	if nodeCache[cm] then return nodeCache[cm] end
	local mine = UnitFactionGroup("player")
	local out = {}
	for _, n in ipairs(safe(C_TaxiMap.GetTaxiNodesForMap, cm) or {}) do
		local ok = true
		if type(n.faction) == "number" then
			ok = n.faction == 0 or (n.faction == 1 and mine == "Horde") or (n.faction == 2 and mine == "Alliance")
		end
		if ok and n.position and n.name then
			local x, y = n.position:GetXY()
			local cont, wx, wy = D.World(cm, x, y)
			if cont then
				out[#out + 1] = { id = n.nodeID, name = n.name, cont = cont, wx = wx, wy = wy,
					undiscovered = n.isUndiscovered }
			end
		end
	end
	if #out > 0 then nodeCache[cm] = out end
	return out
end

local function isKnown(node, known)
	if node.undiscovered == false then return true end
	return known[node.id] ~= nil or known[node.name] ~= nil
end

local function nearestKnown(nodes, known, cont, wx, wy)
	local best, bd
	for _, n in ipairs(nodes) do
		if n.cont == cont and isKnown(n, known) then
			local d = dist(wx, wy, n.wx, n.wy)
			if not bd or d < bd then best, bd = n, d end
		end
	end
	return best, bd
end

local function meters(yards)
	local m = yards * 0.9144
	if m >= 1000 then return string.format("%.1f km", m / 1000) end
	return string.format("%d m", m)
end

local function makeStop(name, cont, wx, wy, note)
	local s = { kind = "goto", questID = "sted:" .. name, title = name, level = 0, xp = 0, note = note }
	D.PlaceWorld(s, cont, wx, wy)
	return s
end

-- Stegene som legges først i ruten: flight master (når det lønner seg) og målet.
function T.Stops(player)
	if not dest or not player then return end
	if dest.cont ~= player.cont then
		return { makeStop(dest.name, dest.cont, dest.wx, dest.wy,
			"Målet er på et annet kontinent. Addonet kjenner ikke båter og zeppelinere.") }
	end
	local d0 = dist(player.wx, player.wy, dest.wx, dest.wy)
	if d0 < 15 then
		say("framme: " .. dest.name)
		dest = nil
		return
	end
	local note = "Rett linje, " .. meters(d0) .. ". Addonet kjenner ikke veiene."
	if d0 > 700 then
		local nodes, known = taxiNodes(player), knownNodes()
		local a, da = nearestKnown(nodes, known, player.cont, player.wx, player.wy)
		local b, db = nearestKnown(nodes, known, dest.cont, dest.wx, dest.wy)
		if a and b and a ~= b and da + db < d0 * 0.7 then
			local tail = "Derfra " .. meters(db) .. " til " .. dest.name .. "."
			local first
			if da < 25 then
				first = makeStop("Fly til " .. b.name, a.cont, a.wx, a.wy,
					"Snakk med flight master og velg " .. b.name .. ". " .. tail)
			else
				first = makeStop("Flight master: " .. a.name, a.cont, a.wx, a.wy,
					"Fly derfra til " .. b.name .. ". " .. tail)
			end
			return { first, makeStop(dest.name, dest.cont, dest.wx, dest.wy, note) }
		elseif not a and #nodes > 0 then
			note = note .. " Åpne flykartet hos en flight master én gang, så lærer addonet flyrutene dine."
		end
	end
	return { makeStop(dest.name, dest.cont, dest.wx, dest.wy, note) }
end

function T.Clear(quiet)
	if dest and not quiet then say("reisemålet er fjernet: " .. dest.name) end
	dest = nil
	replan()
end

function T.Set(name, cont, wx, wy)
	dest = { name = name, cont = cont, wx = wx, wy = wy }
	say("reisemål: " .. name)
	replan()
end

function T.Dest() return dest end

-- Søk etter soner, flight masters og navngitte figurer fra biblioteket.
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
	for _, n in ipairs(taxiNodes(player)) do
		add(n.name, "flight master", 2, n.cont, n.wx, n.wy)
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

-- /fr dit <sted> | /fr dit 45 60 | /fr dit 2 | /fr dit av
function T.Command(arg, say2)
	local player = D.Player()
	if arg == "av" or arg == "stopp" or arg == "off" then
		if dest then T.Clear() else say("ingen reisemål er satt") end
		return
	end
	if arg == "" then
		if dest then say("reisemål: " .. dest.name .. ". /fr dit av fjerner det.") end
		say("bruk /fr dit <sone, flight master eller figur> | /fr dit 45 60 (koordinater i sonen) | /fr dit av")
		say("du kan også sette spillets egen kartnål på kartet. Addonet tar den som reisemål.")
		return
	end
	if not player then say("ingen posisjon her") return end
	local x, y = arg:match("^(%d+%.?%d*)[%s,]+(%d+%.?%d*)$")
	if x then
		x, y = tonumber(x), tonumber(y)
		local cont, wx, wy = D.World(player.mapID, x / 100, y / 100)
		if not cont then say("kan ikke regne om koordinatene her") return end
		T.Set(string.format("%d, %d", x, y), cont, wx, wy)
		return
	end
	local n = tonumber(arg)
	if n and results[n] then
		local r = results[n]
		T.Set(r.name, r.cont, r.wx, r.wy)
		return
	end
	results = search(arg, player)
	if #results == 0 then
		say("fant ingen steder som heter «" .. arg .. "» på dette kontinentet")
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
