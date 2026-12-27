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

-- Plasserer et stopp fra bibliotekets verdenskoordinater {kont, x, y}.
local function placeWorld(s, cont, wx, wy)
	s.cont, s.wx, s.wy = cont, wx, wy
	s.fromLibPos = true
	-- Kartkoordinater trengs bare for kartnålen.
	local mapID, pos = safe(C_Map.GetMapPosFromWorldPos, cont, CreateVector2D(wx, wy))
	if mapID and pos then
		local x, y = pos:GetXY()
		if x and y and x > 0 and x < 1 and y > 0 and y < 1 then
			s.mapID, s.x, s.y = mapID, x, y
		end
	end
end

-- Nærmeste målområde i biblioteket på spillerens kontinent.
local function nearestArea(o, player)
	local best, bd
	for i = 1, #o - 2, 3 do
		if o[i] == player.cont then
			local d = dist(player.wx, player.wy, o[i + 1], o[i + 2])
			if not bd or d < bd then best, bd = i, d end
		end
	end
	if best then return o[best], o[best + 1], o[best + 2] end
end

local function hasBit(mask, n)
	return math.floor(mask / 2 ^ (n - 1)) % 2 == 1
end

-- Fullførte quester. Hentes samlet, fordi biblioteket sjekker mange forutsetninger.
local completed
function D.RefreshCompleted()
	local list = safe(C_QuestLog.GetAllCompletedQuestIDs)
	if type(list) == "table" then
		completed = {}
		for _, id in ipairs(list) do completed[id] = true end
	end
end
function D.MarkCompleted(id)
	if completed and id then completed[id] = true end
end
local function isDone(id)
	if completed then return completed[id] or false end
	return safe(C_QuestLog.IsQuestFlaggedCompleted, id) and true or false
end

local LIB_RANGE = 2500 -- yards. Biblioteket foreslår bare quester i nærheten.

-- Yrkene til figuren: {[ferdighets-id] = nivå}.
local SKILL_LINES = { 129, 164, 165, 171, 182, 185, 186, 197, 202, 333, 356, 393 }
local profs, profNames, profCapped
function D.RefreshProfessions()
	profs, profNames, profCapped = {}, {}, {}
	local function add(line, name, lvl, max)
		if type(line) ~= "number" or type(lvl) ~= "number" or lvl <= 0 then return end
		profs[line] = lvl
		profNames[line] = name or ("Yrke " .. line)
		if type(max) == "number" and max > 0 and lvl >= max then profCapped[line] = max end
	end
	if type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
		local idx = { pcall(GetProfessions) }
		for i = 2, 7 do
			if idx[1] and idx[i] then
				local ok, name, _, lvl, max, _, _, line = pcall(GetProfessionInfo, idx[i])
				if ok then add(line, name, lvl, max) end
			end
		end
	end
	if C_TradeSkillUI and C_TradeSkillUI.GetProfessionInfoBySkillLineID then
		for _, line in ipairs(SKILL_LINES) do
			if not profs[line] then
				local info = safe(C_TradeSkillUI.GetProfessionInfoBySkillLineID, line)
				if type(info) == "table" then
					add(line, info.professionName, info.skillLevel, info.maxSkillLevel)
				end
			end
		end
	end
end
function D.Professions()
	if not profs then D.RefreshProfessions() end
	return profs, profNames, profCapped
end

-- Kan figuren ta questen nå? Sjekker nivå, rase, klasse, yrke og forutsetninger.
local function eligible(id, q, ctx)
	if q.m > ctx.level or q.l > ctx.level + ctx.maxOver then return false end
	if not ctx.trivial and q.l <= ctx.level - ctx.grey then return false end
	if q.r and ctx.raceID and not hasBit(q.r, ctx.raceID) then return false end
	if q.c and ctx.classID and not hasBit(q.c, ctx.classID) then return false end
	if q.sk and (ctx.profs[q.sk[1]] or 0) < q.sk[2] then return false end
	if ctx.inLog[id] or isDone(id) or safe(C_QuestLog.IsOnQuest, id) then return false end
	if q.p then
		local any = false
		for _, pre in ipairs(q.p) do
			if isDone(pre) then any = true break end
		end
		if not any then return false end
	end
	if q.pg then
		for _, pre in ipairs(q.pg) do
			if not isDone(pre) then return false end
		end
	end
	if q.ex then
		for _, ex in ipairs(q.ex) do
			if isDone(ex) or ctx.inLog[ex] then return false end
		end
	end
	return true
end

local function context(opts, inLog)
	local level = UnitLevel("player") or 1
	local _, _, raceID = UnitRace("player")
	local _, _, classID = UnitClass("player")
	local grey = safe(C_QuestLog.GetTrivialRange)
	if type(grey) ~= "number" or grey <= 0 then grey = 6 end
	return {
		level = level, raceID = raceID, classID = classID, grey = grey,
		maxOver = opts.maxOver or 3, trivial = opts.trivial, inLog = inLog or {},
		profs = (D.Professions()),
	}
end

D.PlaceWorld = function(...) return placeWorld(...) end

-- Velger det nærmeste av flere mulige steder. Gir kont, x, y, navn og antall steder.
local function nearest(main, alts, player)
	local c, x, y, name = main[1], main[2], main[3], nil
	if not alts or not player then return c, x, y, nil, 1 end
	local best = (c == player.cont) and dist(player.wx, player.wy, x, y) or math.huge
	for _, a in ipairs(alts) do
		if a[1] == player.cont then
			local d = dist(player.wx, player.wy, a[2], a[3])
			if d < best then best, c, x, y, name = d, a[1], a[2], a[3], a[4] end
		end
	end
	return c, x, y, name, #alts
end

local function libStop(id, q, ctx, player)
	local s = {
		kind = "pickup",
		questID = id,
		title = safe(C_QuestLog.GetTitleForQuestID, id) or q.n or ("Quest " .. id),
		level = q.l,
		group = false,
		trivial = q.l <= ctx.level - ctx.grey,
		xp = q.x or 0,
		lib = q,
		fromLib = true,
	}
	local c, x, y, name, n = nearest(q.g, q.ga, player)
	placeWorld(s, c, x, y)
	s.gname, s.spots = name, n
	return s
end

-- Quester fra biblioteket som figuren kan ta nå, i nærheten.
local function libraryOffers(player, opts, inLog, seen, stops)
	local lib = ns.Lib
	if not lib then return end
	local ctx = context(opts, inLog)
	for id, q in pairs(lib) do
		if q.g and not seen[id] then
			local c, x, y = nearest(q.g, q.ga, player)
			if c == player.cont and dist(player.wx, player.wy, x, y) <= LIB_RANGE
				and eligible(id, q, ctx) then
				seen[id] = true
				stops[#stops + 1] = libStop(id, q, ctx, player)
			end
		end
	end
end

-- Quester som gjelder nettopp denne figuren: klasse, yrke og rase. Uten avstandsgrense.
-- Flagg i biblioteket: 4 klasse, 64 yrke, 128 rase.
function D.Personal(player, opts, inLog)
	local lib = ns.Lib
	local out = {}
	if not lib then return out end
	local ctx = context(opts, inLog)
	for id, q in pairs(lib) do
		local f = q.f or 0
		local isClass = math.floor(f / 4) % 2 == 1
		local isProf = math.floor(f / 64) % 2 == 1
		local isRace = math.floor(f / 128) % 2 == 1
		if (isClass or isProf or isRace) and q.g and eligible(id, q, ctx) then
			local s = libStop(id, q, ctx, player)
			s.why = isClass and "klasse" or isProf and "yrke" or "rase"
			s.d = (s.cont == player.cont) and dist(player.wx, player.wy, s.wx, s.wy) or nil
			out[#out + 1] = s
		end
	end
	table.sort(out, function(a, b)
		if a.d and b.d then return a.d < b.d end
		if a.d or b.d then return a.d ~= nil end
		return a.questID < b.questID
	end)
	return out
end

-- Sonenavn for en verdensposisjon, til lister i chatten.
function D.ZoneNameAt(cont, wx, wy)
	local mapID = safe(C_Map.GetMapPosFromWorldPos, cont, CreateVector2D(wx, wy))
	local info = mapID and safe(C_Map.GetMapInfo, mapID)
	return info and info.name or nil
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
				local lib = ns.Lib and ns.Lib[id]
				s.lib = lib
				if s.xp == 0 and lib then s.xp = lib.x or 0 end
				local p = pois[id]
				if p then
					place(s, zoneMap, p.x, p.y)
				else
					local m, x, y = safe(C_QuestLog.GetNextWaypoint, id)
					if m and x and y then place(s, m, x, y) end
				end
				-- Spillet ga ingen posisjon: bruk biblioteket.
				if not s.wx and lib then
					if done and lib.e then
						local c, x, y, name, n = nearest(lib.e, lib.ea, player)
						placeWorld(s, c, x, y)
						s.ename, s.spots = name, n
					elseif not done and lib.o then
						local c, wx, wy = nearestArea(lib.o, player)
						if c then
							placeWorld(s, c, wx, wy)
							s.spots = math.floor(#lib.o / 3)
						end
					end
				end
				stops[#stops + 1] = s
			end
		end
	end

	local seen = {}
	local apiOffers = 0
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
		s.lib = ns.Lib and ns.Lib[id]
		if s.lib then
			s.xp = s.lib.x or 0
			if s.level == 0 then s.level = s.lib.l or 0 end
		end
		place(s, zoneMap, li.x, li.y)
		stops[#stops + 1] = s
		apiOffers = apiOffers + 1
	end

	if C_QuestLine then
		for _, li in ipairs(safe(C_QuestLine.GetAvailableQuestLines, zoneMap) or {}) do
			offer(li)
		end
		for _, id in ipairs(safe(C_QuestLine.GetForceVisibleQuests, zoneMap) or {}) do
			offer(safe(C_QuestLine.GetQuestLineInfo, id, zoneMap))
		end
	end

	-- Biblioteket foreslår quester når spillet selv ikke viser noen ("auto"), eller alltid ("on").
	local usedLib = false
	if opts.libMode == "on" or (opts.libMode ~= "off" and apiOffers == 0) then
		local before = #stops
		libraryOffers(player, opts, inLog, seen, stops)
		usedLib = #stops > before
	end

	local maxLog = safe(C_QuestLog.GetMaxNumQuestsCanAccept)
	return stops, {
		zoneMap = zoneMap,
		apiOffers = apiOffers,
		usedLib = usedLib,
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
