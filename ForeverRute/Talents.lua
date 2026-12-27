-- Talents.lua: levlingsbygg per klasse, og hvilket talent som er det neste.
-- Kilde for byggene: classicwowforever.com, oppdatert 2026-12-23, klient 1.60.1.71619.
local ADDON, ns = ...
local T = {}
ns.Talents = T

local safe = ns.Data.safe

-- Hver klasse har en liste med bygg. Det første er standard.
-- Hver linje i order er {talent, tre, antall poeng}. Poengene settes i denne rekkefølgen fra nivå 10.
T.Builds = {
	PALADIN = {
		{
			key = "ret", name = "Retribution 12/8/31", use = "levling alene, skade",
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
	},
	PRIEST = {
		{
			key = "shadow", name = "Shadow 13/0/38", use = "levling alene, skade",
			order = {
				{ "Spirit Tap", "Shadow", 5 },
				{ "Improved Shadow Word: Pain", "Shadow", 2 },
				{ "Shadow Reach", "Shadow", 2 },
				{ "Improved Mind Blast", "Shadow", 1 },
				{ "Mind Flay", "Shadow", 1 },
				{ "Improved Mind Flay", "Shadow", 2 },
				{ "Shadow Focus", "Shadow", 2 },
				{ "Vampiric Embrace", "Shadow", 1 },
				{ "Shadow Weaving", "Shadow", 3 },
				{ "Dark Inspiration", "Shadow", 1 },
				{ "Silence", "Shadow", 1 },
				{ "Devouring Contagion", "Shadow", 2 },
				{ "Improved Mind Blast", "Shadow", 2 },
				{ "Darkness", "Shadow", 5 },
				{ "Shadowform", "Shadow", 1 },
				{ "Improved Mind Blast", "Shadow", 2 },
				{ "Shadow Focus", "Shadow", 3 },
				{ "Early Demise", "Shadow", 2 },
				{ "Twin Disciplines", "Discipline", 5 },
				{ "Mental Strength", "Discipline", 5 },
				{ "Meditation", "Discipline", 3 },
			},
		},
		{
			key = "holy", name = "Holy 14/37/0", use = "healing i instanser, Smite mellom",
			order = {
				{ "Twilight Focus", "Holy", 3 },
				{ "Holy Specialization", "Holy", 2 },
				{ "Divine Fury", "Holy", 5 },
				{ "Holy Nova", "Holy", 1 },
				{ "Inspiration", "Holy", 3 },
				{ "Holy Specialization", "Holy", 1 },
				{ "Holy Binding", "Holy", 1 },
				{ "Improved Healing", "Holy", 3 },
				{ "Holy Reach", "Holy", 1 },
				{ "Spiritual Guidance", "Holy", 5 },
				{ "Spiritual Healing", "Holy", 3 },
				{ "Litany of Light", "Holy", 1 },
				{ "Spirit of Redemption", "Holy", 1 },
				{ "Prayer of Mending", "Holy", 1 },
				{ "Litany of Light", "Holy", 1 },
				{ "Holy Specialization", "Holy", 2 },
				{ "Improved Renew", "Holy", 3 },
				{ "Twin Disciplines", "Discipline", 5 },
				{ "Mental Strength", "Discipline", 5 },
				{ "Meditation", "Discipline", 3 },
				{ "Inner Focus", "Discipline", 1 },
			},
		},
		{
			key = "disc", name = "Discipline 38/13/0", use = "skjold og healing i liten gruppe",
			order = {
				{ "Wand Specialization", "Discipline", 2 },
				{ "Power in Light", "Discipline", 3 },
				{ "Mental Strength", "Discipline", 4 },
				{ "Holy Precision", "Discipline", 1 },
				{ "Improved Power Word: Shield", "Discipline", 3 },
				{ "Meditation", "Discipline", 2 },
				{ "Soul Warding", "Discipline", 1 },
				{ "Meditation", "Discipline", 1 },
				{ "Inner Focus", "Discipline", 1 },
				{ "Mental Strength", "Discipline", 1 },
				{ "Silent Resolve", "Discipline", 1 },
				{ "Penance", "Discipline", 1 },
				{ "Renewed Hope", "Discipline", 5 },
				{ "Divine Aegis", "Discipline", 3 },
				{ "Mental Agility", "Discipline", 1 },
				{ "Power Infusion", "Discipline", 1 },
				{ "Mental Agility", "Discipline", 2 },
				{ "Twin Disciplines", "Discipline", 5 },
				{ "Holy Specialization", "Holy", 5 },
				{ "Divine Fury", "Holy", 5 },
				{ "Improved Renew", "Holy", 3 },
			},
		},
	},
}

local FIRST_LEVEL = 10

local function classBuilds()
	local _, class = UnitClass("player")
	return class and T.Builds[class] or nil, class
end

-- Bygget som er valgt for klassen. Standard er det første.
function T.Build()
	local builds, class = classBuilds()
	if not builds then return end
	local want = ns.DB and ns.DB.talentBuild and ns.DB.talentBuild[class]
	for _, b in ipairs(builds) do
		if b.key == want then return b end
	end
	return builds[1]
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

-- Skriver ett bygg i chatten, med status når det er det valgte.
function T.Lines(build, st)
	local out = {}
	local list = points(build)
	local i = 1
	while i <= #list do
		local j = i
		while j < #list and list[j + 1].name == list[i].name and list[j + 1].need == list[j].need + 1 do
			j = j + 1
		end
		local mark = ""
		if st then
			local all, some = true, false
			for k = i, j do
				if st.done[k] then some = true else all = false end
			end
			mark = " - " .. (all and "|cff40c040ferdig|r" or some and "|cffffd100påbegynt|r" or "gjenstår")
		end
		local lv = (i == j) and tostring(list[i].level) or (list[i].level .. "-" .. list[j].level)
		out[#out + 1] = string.format("nivå %s: %s, rang %d (%s)%s", lv, list[i].name, list[j].need, list[i].tree, mark)
		i = j + 1
	end
	return out
end
local function printBuild(build, st)
	for _, l in ipairs(T.Lines(build, st)) do print("  " .. l) end
end
T.ClassBuilds = function() return (classBuilds()) end

-- /fr talent            viser det valgte bygget og hvilke andre som finnes
-- /fr talent <nøkkel>   velger et bygg
-- /fr talent vis <nøkkel>  viser et bygg uten å velge det
function T.Command(arg, say)
	local builds, class = classBuilds()
	if not builds then
		say("ingen talentbygg for klassen din ennå")
		return
	end
	arg = (arg or ""):lower()
	local show = arg:match("^vis%s+(%S+)")
	local key = show or arg:match("^(%S+)")
	if key then
		for _, b in ipairs(builds) do
			if b.key == key then
				if show then
					say(b.name .. " - " .. b.use)
					printBuild(b)
				else
					ns.DB.talentBuild = ns.DB.talentBuild or {}
					ns.DB.talentBuild[class] = b.key
					say("valgt bygg: " .. b.name .. " - " .. b.use)
				end
				return
			end
		end
		say("ukjent bygg: " .. key)
	end
	local st = T.Status()
	say(st.build.name .. " - " .. st.build.use
		.. (st.known and "" or " (leser ikke talentene dine, går etter nivå)"))
	printBuild(st.build, st)
	if #builds > 1 then
		print("  Bygg for klassen din:")
		for _, b in ipairs(builds) do
			print("    /fr talent " .. b.key .. " - " .. b.name .. ", " .. b.use
				.. (b == st.build and " (valgt)" or ""))
		end
		print("  /fr talent vis <navn> viser et bygg uten å velge det.")
	end
end
