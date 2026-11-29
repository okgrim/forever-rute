-- Core.lua: hendelser, planlegging på nytt, XP-måling og kommandoer.
local ADDON, ns = ...
local D, P, UI = ns.Data, ns.Planner, ns.UI
local safe = D.safe

local DEFAULTS = {
	shown = true,
	locked = false,
	scale = 1,
	lines = 6,       -- antall steg i listen under neste steg
	maxOver = 3,     -- quester mer enn så mange nivå over deg legges til side
	trivial = false, -- ta med grå quester
	group = false,   -- ta med gruppe- og elitequester
	pin = true,      -- sett spillets egen kartnål på neste steg
	all = false,     -- ta med quester biblioteket mener kan droppes (klasse C)
	libMode = "auto", -- bibliotekets forslag: auto (når spillet ikke viser noen), on, off
}

local dirty, lastPlan, lastRequest = true, 0, 0
local lastZone, lastKey, lastPinKey
local adviceCache = {}

local accepted = {}
local xp = { start = nil, gained = 0, last = nil, lastMax = nil }

local function say(msg)
	print("|cff66bbffForever-rute:|r " .. msg)
end

local function requestOffers(zoneMap, force)
	local now = GetTime()
	if force or now - lastRequest > 2 then
		lastRequest = now
		D.RequestOffers(zoneMap)
	end
end

local function setPin(first)
	if not ns.DB.pin or not first or not first.mapID then return end
	if InCombatLockdown and InCombatLockdown() then return end
	local k = P.Key(first)
	if k == lastPinKey then return end
	if not (C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return end
	if not safe(C_Map.CanSetUserWaypointOnMap, first.mapID) then return end
	local point = safe(UiMapPoint.CreateFromCoordinates, first.mapID, first.x, first.y)
	if not point then return end
	safe(C_Map.SetUserWaypoint, point)
	if C_SuperTrack then safe(C_SuperTrack.SetSuperTrackedUserWaypoint, true) end
	lastPinKey = k
end

local function advice(player, zoneMap, level, hi, routeEmpty)
	local over = hi and level > hi
	if not over and not routeEmpty then return end
	local ck = zoneMap .. ":" .. level
	local list = adviceCache[ck]
	if not list then
		list = D.ZoneAdvice(player, zoneMap, level)
		adviceCache[ck] = list
	end
	local names = {}
	for i = 1, math.min(3, #list) do
		names[#names + 1] = list[i].name .. " (" .. list[i].lo .. "-" .. list[i].hi .. ")"
	end
	local head = over and "|cffffd100Du er over nivået for sonen.|r" or "|cffffd100Sonen er tom for deg.|r"
	if #names == 0 then return head end
	return head .. " Prøv: " .. table.concat(names, ", ")
end

local function replan()
	dirty = false
	lastPlan = GetTime()
	local player = D.Player()
	if not player then
		UI.SetRoute({}, {}, { message = "Ingen posisjon her (instans?)." })
		return
	end
	local zoneMap = D.ZoneMap(player.mapID)
	if zoneMap ~= lastZone then
		lastZone = zoneMap
		requestOffers(zoneMap, true)
	end

	local opts = ns.DB
	local stops, meta = D.Collect(player, opts)
	local route, later, total = P.Build(player, stops, {
		maxOver = opts.maxOver,
		group = opts.group,
		all = opts.all,
		skip = opts.skip,
		logFull = meta.logFull,
	}, lastKey)
	ns.first = route[1]

	lastKey = route[1] and P.Key(route[1]) or nil
	local level = UnitLevel("player") or 1
	local label, _, hi = D.ZoneLabel(zoneMap)
	UI.SetRoute(route, later, {
		zoneLabel = label,
		total = total,
		logFull = meta.logFull,
		usedLib = meta.usedLib,
		advice = advice(player, zoneMap, level, hi, #route == 0),
	})
	setPin(route[1])
end

local function updateXP()
	local cur, max = UnitXP("player"), UnitXPMax("player")
	if type(cur) ~= "number" or type(max) ~= "number" then return end
	if not xp.start then
		xp.start, xp.last, xp.lastMax = GetTime(), cur, max
	end
	local delta = cur - xp.last
	if delta < 0 then delta = (xp.lastMax - xp.last) + cur end
	xp.gained = xp.gained + delta
	xp.last, xp.lastMax = cur, max
	local elapsed = GetTime() - xp.start
	if elapsed < 60 or xp.gained <= 0 then
		UI.SetXP("")
		return
	end
	local rate = xp.gained / elapsed * 3600
	local mins = (max - cur) / rate * 60
	local eta = mins >= 60 and string.format("%d t %d min", mins / 60, mins % 60) or string.format("%d min", mins)
	UI.SetXP(string.format("%.1fk XP/t | nivå om %s", rate / 1000, eta))
end

local ev = CreateFrame("Frame")
local EVENTS = {
	"PLAYER_ENTERING_WORLD", "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN",
	"QUEST_REMOVED", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED", "PLAYER_LEVEL_UP",
	"QUESTLINE_UPDATE", "PLAYER_XP_UPDATE",
}

ev:RegisterEvent("ADDON_LOADED")
ev:SetScript("OnEvent", function(self, event, arg1, arg2)
	if event == "ADDON_LOADED" then
		if arg1 ~= ADDON then return end
		ForeverRuteDB = ForeverRuteDB or {}
		for k, v in pairs(DEFAULTS) do
			if ForeverRuteDB[k] == nil then ForeverRuteDB[k] = v end
		end
		ns.DB = ForeverRuteDB
		ns.DB.skip = ns.DB.skip or {}       -- steg du har hoppet over med /fr hopp
		ns.DB.learned = ns.DB.learned or {} -- målt XP og tid per quest du har levert
		UI.Create()
		for _, e in ipairs(EVENTS) do pcall(self.RegisterEvent, self, e) end
		self:UnregisterEvent("ADDON_LOADED")
		return
	end
	if not ns.DB then return end

	if event == "PLAYER_ENTERING_WORLD" then
		D.RefreshCompleted()
	elseif event == "QUEST_ACCEPTED" then
		if arg1 then accepted[arg1] = GetTime() end
	elseif event == "QUEST_TURNED_IN" then
		D.MarkCompleted(arg1)
		if arg1 then
			local t0 = accepted[arg1]
			ns.DB.learned[arg1] = { xp = arg2 or 0, secs = t0 and math.floor(GetTime() - t0) or nil }
		end
	end

	if event == "QUESTLINE_UPDATE" then
		if arg1 and lastZone then requestOffers(lastZone) end
	elseif event == "QUEST_TURNED_IN" or event == "PLAYER_LEVEL_UP" or event == "QUEST_ACCEPTED" then
		-- Nye quester kan ha blitt ledige.
		if lastZone then requestOffers(lastZone) end
	elseif event == "PLAYER_XP_UPDATE" or event == "PLAYER_ENTERING_WORLD" then
		updateXP()
	end
	dirty = true
end)

local acc = 0
ev:SetScript("OnUpdate", function(_, elapsed)
	acc = acc + elapsed
	if acc < 0.5 then return end
	acc = 0
	if not ns.DB then return end
	local now = GetTime()
	-- Planlegg ved endring, og ellers hvert 8. sekund fordi du flytter deg.
	if (dirty and now - lastPlan > 0.4) or now - lastPlan > 8 then
		local ok, err = pcall(replan)
		if not ok and not ns.errorShown then
			ns.errorShown = true
			say("feil i planleggingen: " .. tostring(err))
		end
	end
end)

local function onOff(v) return v and "på" or "av" end

SLASH_FOREVERRUTE1 = "/fr"
SLASH_FOREVERRUTE2 = "/rute"
SlashCmdList["FOREVERRUTE"] = function(msg)
	local cmd, arg = (msg or ""):lower():match("^%s*(%S*)%s*(.-)%s*$")
	local db = ns.DB
	if not db then return end
	if cmd == "" then
		UI.Toggle()
	elseif cmd == "lås" or cmd == "las" or cmd == "lock" then
		db.locked = not db.locked
		say("panelet er " .. (db.locked and "låst" or "flyttbart"))
	elseif cmd == "skala" or cmd == "scale" then
		local s = tonumber(arg)
		if s and s >= 0.5 and s <= 2 then UI.SetScale(s) else say("bruk /fr skala 0.5-2") end
	elseif cmd == "antall" or cmd == "lines" then
		local n = tonumber(arg)
		if n and n >= 0 and n <= 10 then db.lines = math.floor(n) else say("bruk /fr antall 0-10") end
	elseif cmd == "lav" then
		db.trivial = not db.trivial
		say("grå quester: " .. onOff(db.trivial))
	elseif cmd == "gruppe" then
		db.group = not db.group
		say("gruppe- og elitequester: " .. onOff(db.group))
	elseif cmd == "nivå" or cmd == "niva" then
		local n = tonumber(arg)
		if n and n >= 0 and n <= 10 then db.maxOver = math.floor(n) else say("bruk /fr nivå 0-10") end
	elseif cmd == "pin" then
		db.pin = not db.pin
		lastPinKey = nil
		say("kartnål på neste steg: " .. onOff(db.pin))
	elseif cmd == "alt" then
		db.all = not db.all
		say("quester som kan droppes (klasse C): " .. onOff(db.all))
	elseif cmd == "bibliotek" or cmd == "bibl" then
		local nextMode = { auto = "on", on = "off", off = "auto" }
		db.libMode = nextMode[db.libMode] or "auto"
		local label = { auto = "bare når spillet ikke viser quester", on = "alltid", off = "aldri" }
		say("forslag fra biblioteket: " .. label[db.libMode])
	elseif cmd == "hopp" then
		if arg == "nullstill" then
			db.skip = {}
			say("ingen steg er hoppet over lenger")
		elseif ns.first then
			db.skip[ns.first.questID] = true
			say("hoppet over: " .. ns.first.title .. " (/fr hopp nullstill angrer alle)")
		end
	elseif cmd == "reset" then
		UI.ResetPos()
	else
		say("/fr (vis/skjul) | lås | skala N | antall N | lav | gruppe | alt | bibliotek | hopp | nivå N | pin | reset")
	end
	dirty = true
end
