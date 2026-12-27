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
	combat = true,   -- kamphjelperen
	world = true,    -- merke i spillverdenen og sving-varsel
	ground = true,   -- pil på bakken foran figuren
	groundScale = 1,
	groundY = -115,   -- pilens høyde på skjermen, fra midten
	libMode = "auto", -- bibliotekets forslag: auto (når spillet ikke viser noen), on, off
}

local dirty, lastPlan, lastRequest = true, 0, 0
local lastZone, lastKey, lastPinKey
local adviceCache = {}

local accepted = {}
local lastBuffs = 0
local autoSkip = {} -- quester NPC-en ikke tilbod. Gjelder til neste innlogging.
local xp = { start = nil, gained = 0, last = nil, lastMax = nil }

local function say(msg)
	print("|cffffd100Forever-rute:|r " .. msg)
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
	ns.lastPin = { first.mapID, first.x, first.y }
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

-- Linjer til panelet: quester for klassen, yrkene og rasen din, og yrker som star pa maks.
local function personalLines(player, opts, route)
	local lines = {}
	local inRoute, inLog = {}, {}
	for _, s in ipairs(route) do
		if s.kind == "pickup" then inRoute[s.questID] = true else inLog[s.questID] = true end
	end
	local n = 0
	for _, s in ipairs(D.Personal(player, opts, inLog)) do
		if not inRoute[s.questID] and not opts.skip[s.questID] and not autoSkip[s.questID] and n < 3 then
			n = n + 1
			local where = s.d and string.format("%.1f km", s.d * 0.9144 / 1000) or "annet kontinent"
			local w = UI.Who(s)
			lines[#lines + 1] = "|cffffd100For deg (" .. s.why .. "):|r " .. s.title
				.. (w and (" " .. w) or "") .. ", " .. where
		end
	end
	local _, names, capped = D.Professions()
	for line, max in pairs(capped or {}) do
		lines[#lines + 1] = "|cffffd100" .. (names[line] or "Yrke") .. " er på maks (" .. max
			.. "):|r tren neste trinn hos yrkestreneren"
	end
	return lines
end

-- Skriver hele listen for figuren i chatten: /fr meg
local function printPersonal()
	local player = D.Player()
	if not player then say("ingen posisjon her") return end
	local class = UnitClass("player")
	local race = UnitRace("player")
	local profs, names = D.Professions()
	local plist = {}
	for line, lvl in pairs(profs or {}) do plist[#plist + 1] = (names[line] or line) .. " " .. lvl end
	say((race or "?") .. ", " .. (class or "?") .. ", nivå " .. (UnitLevel("player") or "?")
		.. ". Yrker: " .. (#plist > 0 and table.concat(plist, ", ") or "ingen funnet"))
	local list = D.Personal(player, ns.DB, {})
	if #list == 0 then say("ingen klasse-, yrkes- eller rasequester for deg akkurat nå") return end
	local tierName = { "S", "A", "B", "C", "I" }
	for i = 1, math.min(15, #list) do
		local s = list[i]
		local zone = D.ZoneNameAt(s.cont, s.wx, s.wy) or "?"
		local w = UI.Who(s)
		print(string.format("  [%s] %s (%s, nivå %d) %s, %s%s", tierName[s.lib.t] or "?", s.title, s.why,
			s.level, w or "", zone, s.d and string.format(", %.1f km", s.d * 0.9144 / 1000) or ""))
	end
	if #list > 15 then print("  ... og " .. (#list - 15) .. " til") end
end

-- Kontroll mot NPC-en: tilbyr han ikke questen biblioteket foreslo, hoppes den over.
local function checkGiver(titlesOnly)
	local name = UnitName("npc")
	if type(name) ~= "string" or not ns.route then return end
	local byId, byTitle = {}, {}
	if titlesOnly then
		for i = 1, (GetNumAvailableQuests() or 0) do
			local t = GetAvailableTitle(i)
			if t then byTitle[t] = true end
		end
	else
		local avail = C_GossipInfo and C_GossipInfo.GetAvailableQuests and C_GossipInfo.GetAvailableQuests()
		if type(avail) ~= "table" then return end
		for _, q in ipairs(avail) do
			if q.questID then byId[q.questID] = true end
			if q.title then byTitle[q.title] = true end
		end
	end
	for _, s in ipairs(ns.route) do
		if s.fromLib and s.kind == "pickup" and s.lib and (s.gname or s.lib.gn) == name
			and not byId[s.questID] and not byTitle[s.title] then
			autoSkip[s.questID] = true
			say(name .. " tilbyr ikke '" .. s.title .. "'. Hoppet over til du logger inn på nytt.")
		end
	end
end

-- Krysser ut en quest: den foreslås ikke igjen for denne figuren.
function ns.Replan()
	dirty = true
	lastPlan = 0
end

function ns.CrossOut(stop)
	if not stop or not ns.DB then return end
	if stop.kind == "goto" then
		ns.Travel.Clear()
		return
	end
	ns.DB.skip[stop.questID] = { n = stop.title, t = time() }
	say("fjernet fra listen: " .. stop.title)
	dirty = true
	lastPlan = 0
end

function ns.CrossCount()
	local n = 0
	for _ in pairs(ns.DB and ns.DB.skip or {}) do n = n + 1 end
	return n
end

local function crossedList()
	local list = {}
	for id, v in pairs(ns.DB.skip) do
		local e = type(v) == "table" and v or {}
		list[#list + 1] = { id = id, n = e.n or ("Quest " .. id), t = e.t or 0 }
	end
	table.sort(list, function(a, b) return a.t > b.t end)
	return list
end

-- Henter tilbake den siste questen som ble fjernet.
function ns.UndoCross()
	local list = crossedList()
	if not list[1] then return end
	ns.DB.skip[list[1].id] = nil
	say("hentet tilbake: " .. list[1].n)
	dirty = true
	lastPlan = 0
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
		autoSkip = autoSkip,
		logFull = meta.logFull,
	}, lastKey)
	-- Ditt eget reisemål går foran questene.
	local trip = ns.Travel and ns.Travel.Stops(player)
	if trip then
		for i = #trip, 1, -1 do table.insert(route, 1, trip[i]) end
	end
	ns.first = route[1]
	ns.route = route

	lastKey = route[1] and P.Key(route[1]) or nil
	local level = UnitLevel("player") or 1
	local label, _, hi = D.ZoneLabel(zoneMap)
	UI.SetRoute(route, later, {
		zoneLabel = label,
		total = total,
		logFull = meta.logFull,
		usedLib = meta.usedLib,
		personal = personalLines(player, opts, route),
		talent = ns.Talents and safe(ns.Talents.Line),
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
	"QUESTLINE_UPDATE", "PLAYER_XP_UPDATE", "GOSSIP_SHOW", "QUEST_GREETING",
	"SKILL_LINES_CHANGED", "TRADE_SKILL_LIST_UPDATE",
	"TRAIT_CONFIG_UPDATED", "TRAIT_TREE_CURRENCY_INFO_UPDATED", "PLAYER_TALENT_UPDATE",
	"TRAIT_CONFIG_LIST_UPDATED",
}

ev:RegisterEvent("ADDON_LOADED")
ev:SetScript("OnEvent", function(self, event, arg1, arg2)
	if event == "ADDON_LOADED" then
		if arg1 ~= ADDON then return end
		ForeverRuteDB = ForeverRuteDB or {}
		-- 0.11.0: bakkepilen sto for høyt. Flytt den som ikke er justert selv.
		if ForeverRuteDB and ForeverRuteDB.groundY == -60 then ForeverRuteDB.groundY = nil end
		for k, v in pairs(DEFAULTS) do
			if ForeverRuteDB[k] == nil then ForeverRuteDB[k] = v end
		end
		ns.DB = ForeverRuteDB
		-- Quester du har krysset ut. Én liste per figur.
		local who = (UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")
		ns.DB.skipBy = ns.DB.skipBy or {}
		ns.DB.skipBy[who] = ns.DB.skipBy[who] or {}
		ns.DB.skip = ns.DB.skipBy[who]
		ns.DB.learned = ns.DB.learned or {} -- målt XP og tid per quest du har levert
		UI.Create()
		for _, e in ipairs(EVENTS) do pcall(self.RegisterEvent, self, e) end
		self:UnregisterEvent("ADDON_LOADED")
		return
	end
	if not ns.DB then return end

	if event == "GOSSIP_SHOW" or event == "QUEST_GREETING" then
		pcall(checkGiver, event == "QUEST_GREETING")
	elseif event == "SKILL_LINES_CHANGED" or event == "TRADE_SKILL_LIST_UPDATE" then
		D.RefreshProfessions()
	end

	if event == "PLAYER_ENTERING_WORLD" then
		D.RefreshCompleted()
		D.RefreshProfessions()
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
	if ns.Buffs and now - lastBuffs >= 1 then
		lastBuffs = now
		local ok, lines = pcall(ns.Buffs.Lines)
		if ok then UI.SetBuffs(lines) end
	end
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
	elseif cmd == "bok" or cmd == "svarbok" or cmd == "book" then
		ns.Book.Toggle(arg)
	elseif cmd == "dit" or cmd == "til" or cmd == "goto" then
		ns.Travel.Command(arg, say)
	elseif cmd == "spøk" or cmd == "spok" then
		ns.Prank.Command(arg, say)
	elseif cmd == "kamp" or cmd == "combat" then
		ns.Combat.Command(arg, say)
	elseif cmd == "3d" then
		db.world = db.world == false
		say("merke i spillverdenen: " .. onOff(db.world))
		if db.world then
			if not (C_Navigation and C_Navigation.GetFrame) then
				say("spillet har ikke navigasjon i verdenen her")
			elseif GetCVar and GetCVar("showInGameNavigation") ~= "1" then
				-- Du ba om merket med denne kommandoen, så addonet slår på spillets innstilling.
				pcall(SetCVar, "showInGameNavigation", "1")
				say("slo på spillets «In-Game Navigation» (Options > Interface)")
			end
			if not db.pin then
				db.pin = true
				lastPinKey = nil
				say("slo på kartnål på neste steg, merket trenger den")
			end
		end
	elseif cmd == "bakke" or cmd == "bakkepil" then
		local n = tonumber(arg)
		local y = tonumber(arg:match("^y%s+(-?[%d%.]+)") or "")
		if y and y >= -400 and y <= 400 then
			db.groundY = y
			say("bakkepilens høyde: " .. y)
		elseif n and n >= 0.5 and n <= 2 then
			db.groundScale = n
			say("bakkepilens størrelse: " .. n)
		elseif arg == "" then
			db.ground = db.ground == false
			say("bakkepil: " .. onOff(db.ground))
		else
			say("bruk /fr bakke (av/på) | /fr bakke 0.5-2 (størrelse) | /fr bakke y -60 (høyde)")
		end
		UI.GroundLayout()
	elseif cmd == "alt" then
		db.all = not db.all
		say("quester som kan droppes (klasse C): " .. onOff(db.all))
	elseif cmd == "bibliotek" or cmd == "bibl" then
		local nextMode = { auto = "on", on = "off", off = "auto" }
		db.libMode = nextMode[db.libMode] or "auto"
		local label = { auto = "bare når spillet ikke viser quester", on = "alltid", off = "aldri" }
		say("forslag fra biblioteket: " .. label[db.libMode])
	elseif cmd == "hopp" or cmd == "kryss" then
		if arg == "nullstill" then
			for k in pairs(db.skip) do db.skip[k] = nil end
			for k in pairs(autoSkip) do autoSkip[k] = nil end
			say("ingen quester er krysset ut lenger")
		elseif arg == "angre" then
			local list = crossedList()
			if list[1] then
				db.skip[list[1].id] = nil
				say("hentet tilbake: " .. list[1].n)
			else
				say("ingen quester er krysset ut")
			end
		elseif arg == "liste" or (cmd == "kryss" and arg == "") then
			local list = crossedList()
			if #list == 0 then
				say("ingen quester er krysset ut")
			else
				say(#list .. " krysset ut (nyeste først):")
				for i = 1, math.min(20, #list) do print("  " .. list[i].n .. " (" .. list[i].id .. ")") end
				if #list > 20 then print("  ... og " .. (#list - 20) .. " til") end
			end
		elseif tonumber(arg) and db.skip[tonumber(arg)] then
			db.skip[tonumber(arg)] = nil
			say("hentet tilbake quest " .. arg)
		elseif ns.first then
			ns.CrossOut(ns.first)
		end
	elseif cmd == "talent" or cmd == "talenter" then
		ns.Talents.Command(arg, say)
		replan()
	elseif cmd == "buff" or cmd == "buffer" then
		ns.Buffs.Command(arg, say)
		lastBuffs = 0
	elseif cmd == "meg" then
		D.RefreshProfessions()
		printPersonal()
	elseif cmd == "reset" then
		UI.ResetPos()
	else
		say("/fr (vis/skjul) | dit <sted> | bok | kamp | 3d | lås | skala N | antall N | lav | gruppe | alt | bibliotek | bakke | hopp | kryss | meg | talent | buff | nivå N | pin | reset")
	end
	dirty = true
end
