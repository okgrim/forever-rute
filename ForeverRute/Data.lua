-- Data.lua: henter posisjon, quester i loggen og ledige quester fra spillets API.
local ADDON, ns = ...
local D = {}
ns.Data = D

local MAPTYPE_CONTINENT = 2
local MAPTYPE_ZONE = 3

-- Kaller en API-funksjon uten at en feil stopper addonet.
local function safe(f, ...)
	if type(f) ~= "function" then return end
	local ok, a, b, c, d = pcall(f, ...)
	if ok then return a, b, c, d end
end
D.safe = safe

local function dist(ax, ay, bx, by)
	local dx, dy = ax - bx, ay - by
	return math.sqrt(dx * dx + dy * dy)
end
D.dist = dist

-- Klatrer opp fra hule/by til sonekartet.
function D.ZoneMap(mapID)
	local guard = 0
	while mapID and guard < 8 do
		local info = safe(C_Map.GetMapInfo, mapID)
		if not info then return mapID end
		if info.mapType <= MAPTYPE_ZONE or not info.parentMapID or info.parentMapID == 0 then
			return mapID, info
		end
		mapID = info.parentMapID
		guard = guard + 1
	end
	return mapID
end

-- Kartkoordinat -> verdensposisjon (yards) og kontinent.
function D.World(mapID, x, y)
	if not mapID or not x or not y then return end
	local cont, pos = safe(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x, y))
	if not cont or not pos then return end
	local wx, wy = pos:GetXY()
	if not wx or not wy then return end
	return cont, wx, wy
end

function D.Player()
	local mapID = safe(C_Map.GetBestMapForUnit, "player")
	if not mapID then return end
	local p = safe(C_Map.GetPlayerMapPosition, mapID, "player")
	if not p then return end
	local x, y = p:GetXY()
	if not x or not y then return end
	local cont, wx, wy = D.World(mapID, x, y)
	if not cont then return end
	return { mapID = mapID, x = x, y = y, cont = cont, wx = wx, wy = wy }
end

-- Enhetsvektorer for nord og øst i verdenskoordinater, målt på kartet selv.
-- Da trenger vi ikke anta noe om aksene i verdenskoordinatene.
local axesCache = {}
function D.Axes(mapID)
	local a = axesCache[mapID]
	if a ~= nil then return a or nil end
	local c0, x0, y0 = D.World(mapID, 0.5, 0.5)
	local c1, xn, yn = D.World(mapID, 0.5, 0.4)
	local c2, xe, ye = D.World(mapID, 0.6, 0.5)
	if not (c0 and c1 and c2) then
		axesCache[mapID] = false
		return
	end
	local nx, ny = xn - x0, yn - y0
	local ex, ey = xe - x0, ye - y0
	local nl, el = math.sqrt(nx * nx + ny * ny), math.sqrt(ex * ex + ey * ey)
	if nl == 0 or el == 0 then
		axesCache[mapID] = false
		return
	end
	a = { nx = nx / nl, ny = ny / nl, ex = ex / el, ey = ey / el }
	axesCache[mapID] = a
	return a
end

local function place(s, mapID, x, y)
	local cont, wx, wy = D.World(mapID, x, y)
	if cont then
		s.mapID, s.x, s.y, s.cont, s.wx, s.wy = mapID, x, y, cont, wx, wy
	end
end

-- Samler alle mulige stopp: levering, mål og ledige quester.
function D.Collect(player, opts)
	local zoneMap = D.ZoneMap(player.mapID)
	local stops, inLog = {}, {}

	local pois = {}
	for _, p in ipairs(safe(C_QuestLog.GetQuestsOnMap, zoneMap) or {}) do
		if p.questID and p.x and p.y then pois[p.questID] = p end
	end

	local logCount = 0
	local n = safe(C_QuestLog.GetNumQuestLogEntries) or 0
	for i = 1, n do
		local q = safe(C_QuestLog.GetInfo, i)
		if q and not q.isHeader and q.questID and q.questID > 0 then
			inLog[q.questID] = true
			if not q.isHidden and not q.isTask and not q.isBounty then
				logCount = logCount + 1
				local id = q.questID
				local done = safe(C_QuestLog.IsComplete, id) or safe(C_QuestLog.ReadyForTurnIn, id)
				local s = {
					kind = done and "turnin" or "objective",
					questID = id,
					title = q.title or ("Quest " .. id),
					level = q.difficultyLevel or q.level or 0,
					group = ((q.suggestedGroup or 0) > 1) or (safe(C_QuestLog.IsEliteQuest, id) and true) or false,
					trivial = safe(C_QuestLog.IsQuestTrivial, id) and true or false,
					xp = safe(GetQuestLogRewardXP, id) or 0,
				}
				local p = pois[id]
				if p then
					place(s, zoneMap, p.x, p.y)
				else
					local m, x, y = safe(C_QuestLog.GetNextWaypoint, id)
					if m and x and y then place(s, m, x, y) end
				end
				stops[#stops + 1] = s
			end
		end
	end

	local seen = {}
	local function offer(li)
		if type(li) ~= "table" then return end
		local id = li.questID
		if not id or id <= 0 or seen[id] or inLog[id] then return end
		if li.inProgress or not li.x or not li.y then return end
		if li.x <= 0 and li.y <= 0 then return end
		if li.isHidden and not opts.trivial then return end
		if safe(C_QuestLog.IsQuestFlaggedCompleted, id) then return end
		if li.startMapID and li.startMapID ~= zoneMap then
			local child = MapUtil and safe(MapUtil.IsChildMapCached, li.startMapID, zoneMap)
			if not child then return end
		end
		seen[id] = true
		local s = {
			kind = "pickup",
			questID = id,
			title = li.questName or safe(C_QuestLog.GetTitleForQuestID, id) or ("Quest " .. id),
			level = safe(C_QuestLog.GetQuestDifficultyLevel, id) or 0,
			group = safe(C_QuestLog.IsEliteQuest, id) and true or false,
			trivial = li.isHidden and true or false,
			daily = li.isDaily and true or false,
			xp = 0,
		}
		place(s, zoneMap, li.x, li.y)
		stops[#stops + 1] = s
	end

	if C_QuestLine then
		for _, li in ipairs(safe(C_QuestLine.GetAvailableQuestLines, zoneMap) or {}) do
			offer(li)
		end
		for _, id in ipairs(safe(C_QuestLine.GetForceVisibleQuests, zoneMap) or {}) do
			offer(safe(C_QuestLine.GetQuestLineInfo, id, zoneMap))
		end
	end

	local maxLog = safe(C_QuestLog.GetMaxNumQuestsCanAccept)
	return stops, {
		zoneMap = zoneMap,
		logCount = logCount,
		logFull = (maxLog and maxLog > 0 and logCount >= maxLog) or false,
	}
end

-- Ber serveren om ledige quester for sonen. Svaret kommer som QUESTLINE_UPDATE.
function D.RequestOffers(zoneMap)
	if C_QuestLine and zoneMap then
		safe(C_QuestLine.RequestQuestLinesForMap, zoneMap)
	end
end

function D.ZoneLabel(zoneMap)
	local info = safe(C_Map.GetMapInfo, zoneMap)
	local name = info and info.name or "?"
	local lo, hi = safe(C_Map.GetMapLevels, zoneMap)
	if lo and hi and lo > 0 and hi > 0 then
		return name .. " (" .. lo .. "-" .. hi .. ")", lo, hi
	end
	return name
end

-- Foreslår soner som passer nivået, nærmeste først.
-- Soner der bare den andre fraksjonen har flygepunkt, tas ikke med.
function D.ZoneAdvice(player, zoneMap, level)
	local root, guard = zoneMap, 0
	while root and guard < 8 do
		local info = safe(C_Map.GetMapInfo, root)
		if not info or not info.parentMapID or info.parentMapID == 0 or info.mapType < MAPTYPE_CONTINENT then break end
		root = info.parentMapID
		guard = guard + 1
	end
	local zones = safe(C_Map.GetMapChildrenInfo, root, MAPTYPE_ZONE, true) or {}
	local faction = UnitFactionGroup("player")
	local want = Enum and Enum.FlightPathFaction and faction and Enum.FlightPathFaction[faction]
	local neutral = Enum and Enum.FlightPathFaction and Enum.FlightPathFaction.Neutral or 0
	local out = {}
	for _, z in ipairs(zones) do
		if z.mapID ~= zoneMap then
			local lo, hi = safe(C_Map.GetMapLevels, z.mapID)
			if lo and hi and lo > 0 and level >= lo and level <= hi then
				local ok = true
				if want and C_TaxiMap then
					local nodes = safe(C_TaxiMap.GetTaxiNodesForMap, z.mapID)
					if nodes and #nodes > 0 then
						ok = false
						for _, nd in ipairs(nodes) do
							if nd.faction == want or nd.faction == neutral then ok = true break end
						end
					end
				end
				if ok then
					local cont, wx, wy = D.World(z.mapID, 0.5, 0.5)
					local d = (cont and cont == player.cont) and dist(player.wx, player.wy, wx, wy) or 1e9
					out[#out + 1] = { name = z.name, lo = lo, hi = hi, d = d }
				end
			end
		end
	end
	table.sort(out, function(a, b) return a.d < b.d end)
	return out
end
