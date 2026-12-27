-- Combat.lua: kamphjelperen. Viser hva du bør trykke nå, og hva som er i ferd med å løpe ut.
-- Reglene er enkle prioritetslister per klasse. En regel gjelder bare når du kan trolldommen.
local ADDON, ns = ...
local C = {}
ns.Combat = C

-- Regeltyper:
--   buff    en buff på deg mangler eller har under `low` sekunder igjen -> kast `cast` (første du kan)
--   debuff  din debuff på målet mangler eller har under `low` sekunder igjen -> kast `spell`
--   ready   trolldommen er klar og kan brukes -> kast den
--   filler  brukes når ingenting annet gjelder
-- prefix: buffen kjennes igjen på starten av navnet (alle Seals).
-- needPrefix: regelen gjelder bare når du har en buff som starter slik.
C.Rules = {
	PALADIN = {
		{ type = "buff", prefix = "Seal of ", label = "Seal", low = 4,
			cast = { "Seal of Command", "Seal of Righteousness", "Seal of the Crusader" } },
		{ type = "ready", spell = "Hammer of Wrath" },
		{ type = "ready", spell = "Judgement", needPrefix = "Seal of " },
		{ type = "ready", spell = "Exorcism" },
	},
	PRIEST = {
		{ type = "debuff", spell = "Shadow Word: Pain", low = 2.5 },
		{ type = "debuff", spell = "Vampiric Embrace", low = 2 },
		{ type = "ready", spell = "Mind Blast" },
		{ type = "debuff", spell = "Devouring Plague", low = 2 },
		{ type = "filler", spell = "Mind Flay" },
		{ type = "filler", spell = "Smite" },
	},
	WARLOCK = {
		{ type = "debuff", spell = "Corruption", low = 2 },
		{ type = "debuff", spell = "Curse of Agony", low = 2 },
		{ type = "debuff", spell = "Immolate", low = 2 },
		{ type = "filler", spell = "Shadow Bolt" },
	},
	HUNTER = {
		{ type = "debuff", spell = "Hunter's Mark", low = 0 },
		{ type = "debuff", spell = "Serpent Sting", low = 2 },
		{ type = "ready", spell = "Aimed Shot" },
		{ type = "ready", spell = "Multi-Shot" },
		{ type = "ready", spell = "Arcane Shot" },
	},
	WARRIOR = {
		{ type = "buff", spell = "Battle Shout", label = "Battle Shout", low = 3, cast = { "Battle Shout" } },
		{ type = "ready", spell = "Execute" },
		{ type = "ready", spell = "Overpower" },
		{ type = "debuff", spell = "Rend", low = 2 },
		{ type = "ready", spell = "Mortal Strike" },
		{ type = "ready", spell = "Bloodthirst" },
	},
	SHAMAN = {
		{ type = "buff", spell = "Lightning Shield", label = "Lightning Shield", low = 0, cast = { "Lightning Shield" } },
		{ type = "debuff", spell = "Flame Shock", low = 2 },
		{ type = "ready", spell = "Stormstrike" },
		{ type = "ready", spell = "Earth Shock" },
		{ type = "filler", spell = "Lightning Bolt" },
	},
	ROGUE = {
		{ type = "buff", spell = "Slice and Dice", label = "Slice and Dice", low = 2, cast = { "Slice and Dice" } },
		{ type = "ready", spell = "Riposte" },
		{ type = "filler", spell = "Sinister Strike" },
	},
	DRUID = {
		{ type = "debuff", spell = "Moonfire", low = 2 },
		{ type = "debuff", spell = "Insect Swarm", low = 2 },
		{ type = "filler", spell = "Wrath" },
	},
	MAGE = {
		{ type = "ready", spell = "Fire Blast" },
		{ type = "filler", spell = "Frostbolt" },
		{ type = "filler", spell = "Fireball" },
	},
}

local f, icon, top, main, notes
local acc, blocked, blockedSaid = 0, false, false

local function known(name)
	return C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(name) ~= nil
end

-- Finner en aura på navn eller på starten av navnet. Gir sekunder igjen (stort tall = varer evig).
local function auraLeft(unit, filter, name, prefix)
	for i = 1, 60 do
		local a = C_UnitAuras.GetAuraDataByIndex(unit, i, filter)
		if not a then return end
		local n = a.name
		if n == name or (prefix and n:sub(1, #prefix) == prefix) then
			local exp = a.expirationTime
			if not exp or exp == 0 then return 9999, n end
			return exp - GetTime(), n
		end
	end
end

-- Klar: ikke på nedkjøling (bortsett fra den felles korte), og mulig å kaste nå.
local function ready(name)
	local cd = C_Spell.GetSpellCooldown(name)
	if not cd then return false end
	if cd.startTime ~= 0 and cd.duration > 1.6 then return false end
	local usable = C_Spell.IsSpellUsable(name)
	return usable and true or false
end

local function firstKnown(list)
	for _, n in ipairs(list) do
		if known(n) then return n end
	end
end

local function fmt(sec)
	if sec >= 9999 then return "" end
	return string.format("%d s", math.max(0, math.floor(sec + 0.5)))
end

-- Går gjennom reglene. Gir {trolldom, overskrift}, og en liste med tidtakere.
local function evaluate(rules)
	local hasTarget = UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDeadOrGhost("target")
	local pick, pickTop, filler
	local timers = {}
	for _, r in ipairs(rules) do
		if r.type == "buff" then
			local cast = firstKnown(r.cast)
			if cast then
				local left, name = auraLeft("player", "HELPFUL", r.spell, r.prefix)
				if left then
					timers[#timers + 1] = { name or r.label, left, left < (r.low + 3) }
				end
				if not pick and (not left or left < r.low) then
					pick, pickTop = cast, left and "Løper ut, forny" or (r.label .. " mangler")
				end
			end
		elseif r.type == "debuff" then
			if hasTarget and known(r.spell) then
				local left = auraLeft("target", "HARMFUL|PLAYER", r.spell)
				if left then
					timers[#timers + 1] = { r.spell, left, left < (r.low + 3) }
				end
				if not pick and (not left or left < r.low) and ready(r.spell) then
					pick, pickTop = r.spell, left and "Løper ut, forny" or "Legg på"
				end
			end
		elseif r.type == "ready" then
			if not pick and hasTarget and known(r.spell) and ready(r.spell) then
				local ok = true
				if r.needPrefix then ok = auraLeft("player", "HELPFUL", nil, r.needPrefix) ~= nil end
				if ok then pick, pickTop = r.spell, "Trykk nå" end
			end
		elseif r.type == "filler" then
			if not filler and hasTarget and known(r.spell) then filler = r.spell end
		end
	end
	if not pick and filler then pick, pickTop = filler, "Fyll med" end
	return pick, pickTop, timers
end

local function update()
	local db = ns.DB
	if not db or db.combat == false then f:Hide() return end
	local _, class = UnitClass("player")
	local rules = class and C.Rules[class]
	local active = UnitAffectingCombat("player")
		or (UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDeadOrGhost("target"))
	if not rules or not active or UnitIsDeadOrGhost("player") then
		icon:Hide() top:SetText("") main:SetText("") notes:SetText("")
		return
	end
	local ok, pick, pickTop, timers = pcall(evaluate, rules)
	if not ok then
		-- Spillet skjuler kampdata for addons, eller et kall mangler i denne klienten.
		blocked = true
		icon:Hide() top:SetText("") main:SetText("") notes:SetText("")
		if not blockedSaid then
			blockedSaid = true
			print("|cffffd100Forever-rute:|r kamphjelperen får ikke lese kampdata her: " .. tostring(pick))
		end
		return
	end
	blocked = false
	if pick then
		local tex = C_Spell.GetSpellTexture and C_Spell.GetSpellTexture(pick)
		if tex then icon:SetTexture(tex) icon:Show() else icon:Hide() end
		top:SetText(pickTop or "")
		main:SetText(pick)
	else
		icon:Hide()
		top:SetText("")
		main:SetText("")
	end
	local parts = {}
	for _, t in ipairs(timers) do
		local s = t[1] .. " " .. fmt(t[2])
		if t[3] then s = "|cffff5040" .. s .. "|r" end
		if t[2] < 9999 then parts[#parts + 1] = s end
	end
	notes:SetText(table.concat(parts, "   "))
end

function C.Layout()
	if not f then return end
	local db = ns.DB
	f:ClearAllPoints()
	f:SetPoint("CENTER", UIParent, "CENTER", db.combatX or 0, db.combatY or -250)
	f:SetScale(db.combatScale or 1)
	f:SetShown(db.combat ~= false)
end

local function create()
	f = CreateFrame("Frame", "ForeverRuteCombat", UIParent)
	f:SetSize(260, 60)
	f:SetFrameStrata("LOW")
	f:EnableMouse(false)
	icon = f:CreateTexture(nil, "ARTWORK")
	icon:SetSize(40, 40)
	icon:SetPoint("TOPLEFT", 0, 0)
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	icon:Hide()
	top = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	top:SetPoint("TOPLEFT", icon, "TOPRIGHT", 8, -2)
	top:SetTextColor(1, 0.82, 0)
	main = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	main:SetPoint("TOPLEFT", top, "BOTTOMLEFT", 0, -2)
	main:SetTextColor(1, 1, 1)
	notes = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	notes:SetPoint("TOPLEFT", icon, "BOTTOMLEFT", 0, -5)
	notes:SetTextColor(1, 1, 1)
	f:SetScript("OnUpdate", function(_, elapsed)
		acc = acc + elapsed
		if acc < 0.1 then return end
		acc = 0
		update()
	end)
	C.Layout()
end

-- /fr kamp            av eller på
-- /fr kamp flytt X Y  plass på skjermen, fra midten
-- /fr kamp 0.5-2      størrelse
function C.Command(arg, say)
	local db = ns.DB
	if not f then create() end
	local x, y = arg:match("^flytt%s+(-?%d+)%s+(-?%d+)")
	local n = tonumber(arg)
	if x then
		db.combatX, db.combatY = tonumber(x), tonumber(y)
		say("kamphjelperen står på " .. x .. ", " .. y .. " fra midten")
	elseif n and n >= 0.5 and n <= 2 then
		db.combatScale = n
		say("kamphjelperens størrelse: " .. n)
	elseif arg == "" then
		db.combat = db.combat == false
		say("kamphjelper: " .. (db.combat and "på" or "av"))
		if db.combat and blocked then say("spillet lot ikke addonet lese kampdata sist") end
	else
		say("bruk /fr kamp (av/på) | /fr kamp 0.5-2 (størrelse) | /fr kamp flytt X Y")
	end
	C.Layout()
end

-- Tekst til svarboken.
function C.BookLines()
	local out = {}
	local _, class = UnitClass("player")
	local rules = class and C.Rules[class]
	if not rules then return { "Ingen kampregler for klassen din." } end
	out[#out + 1] = "Kamphjelperen viser øverste regel som gjelder. Regler for trolldommer du ikke kan, hoppes over."
	out[#out + 1] = ""
	local label = { buff = "hold oppe", debuff = "hold på målet", ready = "bruk når klar", filler = "fyll med" }
	for i, r in ipairs(rules) do
		local name = r.spell or r.label
		local can = (r.cast and firstKnown(r.cast)) or (r.spell and known(r.spell))
		out[#out + 1] = i .. ". " .. name .. " - " .. label[r.type] .. (can and "" or " (kan ikke ennå)")
	end
	out[#out + 1] = ""
	out[#out + 1] = "Reglene er en enkel grunnrotasjon. De tar ikke hensyn til mana, flere fiender eller hvor lenge målet lever."
	return out
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function()
	if ns.DB and not f then create() end
end)
