-- Talents.lua: levlingsbygg per klasse, og hvilket talent som er det neste.
-- Bygget for Paladin er 12 Holy / 8 Protection / 31 Retribution
-- (classicwowforever.com, oppdatert 2026-12-23, klient 1.60.1.71619).
local ADDON, ns = ...
local T = {}
ns.Talents = T

local safe = ns.Data.safe

-- Hver linje er {talent, tre, antall poeng}. Poengene settes i denne rekkefølgen fra nivå 10.
T.Builds = {
	PALADIN = {
		name = "Retribution 12/8/31",
		order = {
			{ "Benediction", "Retribution", 5 },
			{ "Improved Judgement", "Retribution", 2 },
			{ "Conviction", "Retribution", 3 },
			{ "Seal of Command", "Retribution", 1 },
			{ "Pursuit of Justice", "Retribution", 2 },
			{ "Sanctified Judgement", "Retribution", 2 },
			{ "Sacred Arbiter", "Retribution", 1 },
			{ "Two-Handed Weapon Specialization", "Retribution", 3 },
			{ "Sanctified Judgement", "Retribution", 1 },
			{ "Repentance", "Retribution", 1 },
			{ "Vengeance", "Retribution", 3 },
			{ "Unyielding Faith", "Retribution", 1 },
			{ "Champion of the Light", "Retribution", 5 },
			{ "Unsealed Wrath", "Retribution", 1 },
			{ "Divine Strength", "Holy", 5 },
			{ "Improved Seals", "Holy", 5 },
			{ "Holy Conduit", "Holy", 2 },
			{ "Divine Intellect", "Protection", 5 },
			{ "Precision", "Protection", 3 },
		},
	},
}

local FIRST_LEVEL = 10

function T.Build()
	local _, class = UnitClass("player")
	return class and T.Builds[class] or nil
end

-- Bygget som ett poeng per linje: {name, tree, level, need}. need = rangen poenget gir.
local function points(build)
	if build.points then return build.points end
	local list, count = {}, {}
	for _, o in ipairs(build.order) do
		for _ = 1, o[3] do
			count[o[1]] = (count[o[1]] or 0) + 1
			list[#list + 1] = { name = o[1], tree = o[2], level = FIRST_LEVEL + #list, need = count[o[1]] }
		end
	end
	build.points = list
	return list
end

-- Leser talentene fra spillet: {[navn med små bokstaver] = rang}, og antall ledige poeng.
-- Gir nil når spillet ikke svarer. Forever bruker C_Traits, som retail.
local function read()
	if not (C_Traits and C_Traits.GetConfigInfo and C_Traits.GetTreeNodes and C_Traits.GetNodeInfo) then return end
	local configID = C_ClassTalents and safe(C_ClassTalents.GetActiveConfigID)
	if not configID and C_SpecializationInfo and C_SpecializationInfo.GetCombatConfigIDForSpecGroup then
		local group = safe(C_SpecializationInfo.GetActiveSpecGroup)
		configID = group and safe(C_SpecializationInfo.GetCombatConfigIDForSpecGroup, group)
	end
	if not configID then return end
	local config = safe(C_Traits.GetConfigInfo, configID)
	local treeID = type(config) == "table" and type(config.treeIDs) == "table" and config.treeIDs[1]
	if not treeID then return end
	local nodes = safe(C_Traits.GetTreeNodes, treeID)
	if type(nodes) ~= "table" then return end

	local ranks, found = {}, 0
	for _, nodeID in ipairs(nodes) do
		local node = safe(C_Traits.GetNodeInfo, configID, nodeID)
		if type(node) == "table" and type(node.entryIDs) == "table" then
			local entryID = (type(node.activeEntry) == "table" and node.activeEntry.entryID) or node.entryIDs[1]
			local entry = entryID and safe(C_Traits.GetEntryInfo, configID, entryID)
			local def = type(entry) == "table" and entry.definitionID and safe(C_Traits.GetDefinitionInfo, entry.definitionID)
			if type(def) == "table" then
				local name = def.overrideName
				if (type(name) ~= "string" or name == "") and def.spellID and C_Spell then
					name = safe(C_Spell.GetSpellName, def.spellID)
				end
				local rank = node.ranksPurchased
				if type(name) == "string" and name ~= "" and type(rank) == "number" then
					ranks[name:lower()] = rank
					found = found + 1
				end
			end
		end
	end
	if found == 0 then return end

	local unspent
	local cur = safe(C_Traits.GetTreeCurrencyInfo, configID, treeID, false)
	if type(cur) == "table" and type(cur[1]) == "table" and type(cur[1].quantity) == "number" then
		unspent = cur[1].quantity
	end
	return ranks, unspent
end

-- Status for bygget: neste poeng, ledige poeng, og hvilke poeng som er satt.
function T.Status()
	local build = T.Build()
	if not build then return end
	local list = points(build)
	local level = UnitLevel("player") or 1
	local ranks, unspent = read()
	local st = { build = build, list = list, level = level, unspent = unspent, known = ranks ~= nil, done = {} }

	if ranks then
		-- Poeng brukt i alt, til talenter som spillet kaller noe annet enn bygget.
		local earned = math.max(0, math.min(#list, level - FIRST_LEVEL + 1) - (unspent or 0))
		for i, p in ipairs(list) do
			local have = ranks[p.name:lower()]
			if have ~= nil then
				st.done[i] = have >= p.need
			else
				st.done[i] = i <= earned
			end
			if not st.done[i] and not st.next then st.next = p end
		end
	else
		-- Spillet svarer ikke: gå etter nivået.
		local idx = level - FIRST_LEVEL + 1
		for i = 1, #list do st.done[i] = i < idx end
		st.next = list[idx]
	end
	return st
end

-- Linje til panelet. Tom når klassen ikke har bygg eller alt er satt.
function T.Line()
	local st = T.Status()
	if not st or not st.next then return end
	local p = st.next
	local what = p.name .. " (" .. p.tree .. ")"
	if st.level < FIRST_LEVEL then
		return "|cffffd100Første talent på nivå 10:|r " .. what
	end
	if not st.known then
		return "|cffffd100Talent på nivå " .. st.level .. ":|r " .. what
	end
	if st.unspent and st.unspent > 0 then
		return "|cffff5040Ledig talentpoeng:|r sett det på " .. what
	end
	if p.level <= st.level then
		-- Poenget skulle vært satt, men er brukt på noe annet.
		return "|cffffd100Avvik fra bygget:|r " .. what .. " mangler"
	end
	return "|cffffd100Neste talent (nivå " .. p.level .. "):|r " .. what
end

-- Skriver hele bygget i chatten: /fr talent
function T.Print(say)
	local st = T.Status()
	if not st then
		say("ingen talentbygg for klassen din ennå")
		return
	end
	say(st.build.name .. (st.known and "" or " (leser ikke talentene dine, går etter nivå)"))
	local i = 1
	local list = st.list
	while i <= #list do
		local j = i
		while j < #list and list[j + 1].name == list[i].name and list[j + 1].need == list[j].need + 1 do
			j = j + 1
		end
		local all, some = true, false
		for k = i, j do
			if st.done[k] then some = true else all = false end
		end
		local mark = all and "|cff40c040ferdig|r" or some and "|cffffd100påbegynt|r" or "gjenstår"
		local lv = (i == j) and tostring(list[i].level) or (list[i].level .. "-" .. list[j].level)
		print(string.format("  nivå %s: %s %d/%d (%s) - %s", lv, list[i].name, list[j].need,
			list[j].need, list[i].tree, mark))
		i = j + 1
	end
end
