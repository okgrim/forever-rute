-- Buffs.lua: sier fra når du eller gruppen mangler en buff du selv kan gi.
local ADDON, ns = ...
local B = {}
ns.Buffs = B

local safe = ns.Data.safe

-- Regler per klasse.
--   know:   du må kunne minst én av disse for at regelen gjelder
--   has:    buffen regnes som på hvis en av disse står på (eksakt navn)
--   prefix: ... eller et navn som starter slik
--   suffix: ... eller et navn som slutter slik
--   skip:   navn som ikke teller selv om de treffer prefix eller suffix
--   party:  true = sjekk også gruppen, ellers bare deg selv
B.Rules = {
	PALADIN = {
		{ key = "fury", label = "Righteous Fury", know = { "Righteous Fury" }, has = { "Righteous Fury" } },
		{
			key = "blessing", label = "Blessing", party = true,
			know = { "Blessing of Might", "Blessing of Wisdom", "Blessing of Kings", "Blessing of Light",
				"Blessing of Salvation", "Blessing of Sanctuary" },
			prefix = { "Blessing of ", "Greater Blessing of " },
			skip = { ["Blessing of Protection"] = true, ["Blessing of Freedom"] = true, ["Blessing of Sacrifice"] = true },
		},
		{
			key = "aura", label = "Aura",
			know = { "Devotion Aura", "Retribution Aura", "Concentration Aura" },
			suffix = { " Aura" },
		},
	},
	PRIEST = {
		{
			key = "fort", label = "Power Word: Fortitude", party = true,
			know = { "Power Word: Fortitude", "Prayer of Fortitude" },
			has = { "Power Word: Fortitude", "Prayer of Fortitude" },
		},
		{ key = "inner", label = "Inner Fire", know = { "Inner Fire" }, has = { "Inner Fire" } },
	},
	MAGE = {
		{
			key = "int", label = "Arcane Intellect", party = true,
			know = { "Arcane Intellect", "Arcane Brilliance" }, has = { "Arcane Intellect", "Arcane Brilliance" },
		},
		{
			key = "armor", label = "Armor",
			know = { "Frost Armor", "Ice Armor", "Mage Armor" }, has = { "Frost Armor", "Ice Armor", "Mage Armor" },
		},
	},
	DRUID = {
		{
			key = "mark", label = "Mark of the Wild", party = true,
			know = { "Mark of the Wild", "Gift of the Wild" }, has = { "Mark of the Wild", "Gift of the Wild" },
		},
	},
	WARLOCK = {
		{ key = "armor", label = "Demon Armor", know = { "Demon Skin", "Demon Armor" }, has = { "Demon Skin", "Demon Armor" } },
	},
	SHAMAN = {
		{ key = "shield", label = "Lightning Shield", know = { "Lightning Shield" }, has = { "Lightning Shield" } },
	},
	HUNTER = {
		{
			key = "aspect", label = "Aspect",
			know = { "Aspect of the Hawk", "Aspect of the Monkey" }, prefix = { "Aspect of " },
		},
	},
}

local function secret(v)
	return type(issecretvalue) == "function" and issecretvalue(v)
end

-- Kan figuren trollformelen? Oppslag på navn finner bare det som står i trolldomsboken.
local function knows(name)
	if C_Spell and C_Spell.GetSpellInfo then
		local info = safe(C_Spell.GetSpellInfo, name)
		if info ~= nil then return true end
	end
	if type(GetSpellInfo) == "function" and safe(GetSpellInfo, name) ~= nil then return true end
	return false
end

-- Navnene på buffene som står på en enhet. nil = spillet lar oss ikke lese dem nå.
local function auraNames(unit)
	if not (C_UnitAuras and C_UnitAuras.GetAuraDataByIndex) then return end
	local names = {}
	for i = 1, 60 do
		local ok, aura = pcall(C_UnitAuras.GetAuraDataByIndex, unit, i, "HELPFUL")
		if not ok then return end
		if aura == nil then break end
		if type(aura) ~= "table" then return end
		local name = aura.name
		if secret(name) or type(name) ~= "string" then return end
		names[name] = true
	end
	return names
end

local function startsWith(s, p) return s:sub(1, #p) == p end
local function endsWith(s, p) return #s >= #p and s:sub(-#p) == p end

local function hasBuff(rule, names)
	for _, n in ipairs(rule.has or {}) do
		if names[n] then return true end
	end
	if rule.prefix or rule.suffix then
		for name in pairs(names) do
			if not (rule.skip and rule.skip[name]) then
				for _, p in ipairs(rule.prefix or {}) do
					if startsWith(name, p) then return true end
				end
				for _, p in ipairs(rule.suffix or {}) do
					if endsWith(name, p) then return true end
				end
			end
		end
	end
	return false
end

-- Gruppemedlemmer som er i nærheten og kan buffes.
local function partyUnits()
	local out = {}
	if type(IsInRaid) == "function" and IsInRaid() then return out end
	for i = 1, 4 do
		local u = "party" .. i
		if UnitExists(u) and UnitIsConnected(u) and not UnitIsDeadOrGhost(u) and UnitIsVisible(u) then
			out[#out + 1] = u
		end
	end
	return out
end

local function activeRules()
	local _, class = UnitClass("player")
	local rules = class and B.Rules[class]
	if not rules then return {}, class end
	local off = ns.DB and ns.DB.buffOff or {}
	local out = {}
	for _, r in ipairs(rules) do
		r.known = false
		for _, n in ipairs(r.know) do
			if knows(n) then r.known = true break end
		end
		if r.known and not off[r.key] then out[#out + 1] = r end
	end
	return out, class
end

-- Linjer til panelet. nil = ikke sjekket nå (behold forrige), {} = alt er på.
function B.Lines()
	if not ns.DB or ns.DB.buffs == false then return {} end
	if UnitIsDeadOrGhost("player") or (type(UnitOnTaxi) == "function" and UnitOnTaxi("player")) then return {} end
	-- I kamp kan buffene være skjult for addons. Vent til kampen er over.
	if type(InCombatLockdown) == "function" and InCombatLockdown() then return end

	local rules = activeRules()
	if #rules == 0 then return {} end
	local mine = auraNames("player")
	if not mine then return end

	local party
	local lines = {}
	for _, r in ipairs(rules) do
		local missing = {}
		if not hasBuff(r, mine) then missing[#missing + 1] = "deg" end
		if r.party then
			party = party or partyUnits()
			for _, u in ipairs(party) do
				local names = auraNames(u)
				if names and not hasBuff(r, names) then
					missing[#missing + 1] = UnitName(u) or u
				end
			end
		end
		if #missing > 0 then
			if r.party then
				lines[#lines + 1] = "|cffff5040Mangler " .. r.label .. ":|r " .. table.concat(missing, ", ")
			else
				lines[#lines + 1] = "|cffff5040Mangler " .. r.label .. "|r"
			end
		end
	end
	return lines
end

-- /fr buff: status, av/på for alt, eller av/på for én regel.
function B.Command(arg, say)
	local db = ns.DB
	db.buffOff = db.buffOff or {}
	local _, class = UnitClass("player")
	local rules = class and B.Rules[class]
	if arg == "av" or arg == "off" then
		db.buffs = false
		say("buff-varsler: av")
		return
	elseif arg == "på" or arg == "pa" or arg == "on" then
		db.buffs = true
		say("buff-varsler: på")
		return
	end
	if not rules then
		say("ingen buff-regler for klassen din")
		return
	end
	for _, r in ipairs(rules) do
		if arg == r.key then
			db.buffOff[r.key] = not db.buffOff[r.key] or nil
			say(r.label .. ": varsel " .. (db.buffOff[r.key] and "av" or "på"))
			return
		end
	end
	activeRules()
	say("buff-varsler er " .. (db.buffs == false and "av" or "på") .. ". Regler for klassen din:")
	for _, r in ipairs(rules) do
		local state = db.buffOff[r.key] and "slått av" or (r.known and "aktiv" or "du kan ikke buffen ennå")
		print("  " .. r.label .. " (" .. state .. ") - /fr buff " .. r.key .. " slår av eller på")
	end
	local names = auraNames("player")
	if not names then
		print("  Spillet lar ikke addonet lese buffene dine akkurat nå.")
	else
		local list = {}
		for n in pairs(names) do list[#list + 1] = n end
		table.sort(list)
		print("  Buffer på deg nå: " .. (#list > 0 and table.concat(list, ", ") or "ingen"))
	end
end
