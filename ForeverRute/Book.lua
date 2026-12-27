-- Book.lua: svarboken. Ett vindu med kapitler: yrker, talenter, buffer, quester og hjelp.
local ADDON, ns = ...
local B = {}
ns.Book = B

local D = ns.Data
local safe = D.safe

local GOLD, RED, END = "|cffffd100", "|cffff5040", "|r"
local W, H = 440, 480

local function head(t) return GOLD .. t .. END end

-- ---------------------------------------------------------------------------
-- Yrker. Tallene er fra Classic. Forever kan avvike.
-- ---------------------------------------------------------------------------
local RANKS = { { 75, "Apprentice", 5 }, { 150, "Journeyman", 10 }, { 225, "Expert", 20 }, { 300, "Artisan", 35 } }
local PRIMARY = { [171] = 1, [164] = 1, [333] = 1, [202] = 1, [182] = 1, [165] = 1, [186] = 1, [393] = 1, [197] = 1 }
local CRAFT = { [171] = 1, [164] = 1, [333] = 1, [202] = 1, [165] = 1, [197] = 1, [185] = 1 }

-- {krav, navn}
local MINING = {
	{ 1, "Copper" }, { 65, "Tin" }, { 75, "Silver" }, { 125, "Iron" }, { 155, "Gold" },
	{ 175, "Mithril" }, { 230, "Truesilver" }, { 245, "Small Thorium" }, { 275, "Rich Thorium" },
}
local MINING_ZONES = {
	{ 1, "Elwynn, Dun Morogh, Darkshore, Durotar, Mulgore, Tirisfal, Westfall, The Barrens" },
	{ 65, "Redridge, Hillsbrad, Wetlands, Stonetalon, Ashenvale, Thousand Needles" },
	{ 125, "Arathi, Desolace, Stranglethorn, Alterac, Thousand Needles" },
	{ 175, "Badlands, Tanaris, The Hinterlands, Searing Gorge, Feralas" },
	{ 245, "Un'Goro, Burning Steppes, Winterspring, Plaguelands, Silithus" },
}
local HERBS = {
	{ 1, "Peacebloom" }, { 1, "Silverleaf" }, { 15, "Earthroot" }, { 50, "Mageroyal" }, { 70, "Briarthorn" },
	{ 85, "Stranglekelp" }, { 100, "Bruiseweed" }, { 115, "Wild Steelbloom" }, { 120, "Grave Moss" },
	{ 125, "Kingsblood" }, { 150, "Liferoot" }, { 160, "Fadeleaf" }, { 170, "Goldthorn" },
	{ 185, "Khadgar's Whisker" }, { 195, "Wintersbite" }, { 205, "Firebloom" }, { 210, "Purple Lotus" },
	{ 220, "Arthas' Tears" }, { 230, "Sungrass" }, { 235, "Blindweed" }, { 245, "Ghost Mushroom" },
	{ 250, "Gromsblood" }, { 260, "Golden Sansam" }, { 270, "Dreamfoil" }, { 280, "Mountain Silversage" },
	{ 285, "Plaguebloom" }, { 290, "Icecap" }, { 300, "Black Lotus" },
}
local HERB_ZONES = {
	{ 1, "startsonene: Elwynn, Dun Morogh, Teldrassil, Durotar, Mulgore, Tirisfal" },
	{ 50, "Westfall, Loch Modan, Darkshore, The Barrens, Silverpine" },
	{ 115, "Hillsbrad, Wetlands, Ashenvale, Stonetalon, Arathi" },
	{ 160, "Stranglethorn, Arathi, Swamp of Sorrows, Desolace" },
	{ 205, "Tanaris, The Hinterlands, Feralas, Searing Gorge" },
	{ 260, "Felwood, Un'Goro, Winterspring, Plaguelands" },
}
local BANDAGES = {
	{ 1, "Linen Bandage" }, { 40, "Heavy Linen Bandage" }, { 80, "Wool Bandage" }, { 115, "Heavy Wool Bandage" },
	{ 150, "Silk Bandage" }, { 180, "Heavy Silk Bandage" }, { 210, "Mageweave Bandage" },
	{ 240, "Heavy Mageweave Bandage" }, { 260, "Runecloth Bandage" }, { 290, "Heavy Runecloth Bandage" },
}

local function pick(list, lvl)
	local cur
	for _, e in ipairs(list) do
		if e[1] <= lvl then cur = e end
	end
	return cur
end

-- Hva du kan sanke nå, hva som gir poeng, og hva som kommer.
local function gather(lvl, list, zones, out)
	local gives, nextUp = {}, nil
	for _, e in ipairs(list) do
		if e[1] <= lvl then
			-- Classic: en forekomst slutter å gi poeng ca. 100 over kravet.
			if lvl < e[1] + 100 then gives[#gives + 1] = e[2] .. " (" .. e[1] .. ")" end
		elseif not nextUp then
			nextUp = e
		end
	end
	if #gives > 0 then out[#out + 1] = "Gir poeng nå: " .. table.concat(gives, ", ") end
	if nextUp then out[#out + 1] = "Neste: " .. nextUp[2] .. " på " .. nextUp[1] end
	local z = pick(zones, lvl)
	if z then out[#out + 1] = "Soner: " .. z[2] end
end

-- Oppskrifter du kan, som fortsatt gir poeng. Leses fra spillet når yrkesvinduet har vært åpent.
local function recipes(line, out)
	local T = C_TradeSkillUI
	local getIDs = T and (T.GetAllRecipeIDs or T.GetFilteredRecipeIDs)
	if not (getIDs and T.GetRecipeInfo) then return end
	local base = T.GetBaseProfessionInfo and safe(T.GetBaseProfessionInfo)
	local child = T.GetChildProfessionInfo and safe(T.GetChildProfessionInfo)
	local open = (type(base) == "table" and base.professionID == line)
		or (type(child) == "table" and (child.parentProfessionID == line or child.professionID == line))
	if not open then
		out[#out + 1] = "Åpne yrkesvinduet og denne boken, så viser den hvilke oppskrifter som gir poeng."
		return
	end
	local ids = safe(getIDs)
	if type(ids) ~= "table" then return end
	local best = { {}, {} }   -- oransje, gul
	for _, id in ipairs(ids) do
		local r = safe(T.GetRecipeInfo, id)
		if type(r) == "table" and r.learned and r.name and not r.isDummyRecipe then
			local d = r.relativeDifficulty
			if d == 0 or d == 1 then
				local l = best[d + 1]
				if #l < 6 then l[#l + 1] = r.name end
			end
		end
	end
	if #best[1] > 0 then out[#out + 1] = "Gir alltid poeng (oransje): " .. table.concat(best[1], ", ") end
	if #best[2] > 0 then out[#out + 1] = "Gir ofte poeng (gul): " .. table.concat(best[2], ", ") end
	if #best[1] == 0 and #best[2] == 0 then
		out[#out + 1] = RED .. "Ingen oppskrifter gir sikre poeng." .. END .. " Lær nye hos treneren."
	end
end

local function professions()
	local out = {}
	D.RefreshProfessions()
	local profs, names, capped = D.Professions()
	local level = UnitLevel("player") or 1
	local lines, primary = {}, 0
	for line in pairs(profs or {}) do
		lines[#lines + 1] = line
		if PRIMARY[line] then primary = primary + 1 end
	end
	table.sort(lines, function(a, b) return (names[a] or "") < (names[b] or "") end)

	if #lines == 0 then
		out[#out + 1] = "Addonet finner ingen yrker på figuren."
	end
	for _, line in ipairs(lines) do
		local lvl = profs[line]
		out[#out + 1] = head((names[line] or ("Yrke " .. line)) .. "  " .. lvl)
		-- Rang og trener.
		local cap
		for _, r in ipairs(RANKS) do
			if lvl <= r[1] then cap = r break end
		end
		if capped[line] and capped[line] < 300 then
			local nxt
			for _, r in ipairs(RANKS) do
				if r[1] > capped[line] then nxt = r break end
			end
			if nxt and level >= nxt[3] then
				out[#out + 1] = RED .. "Du står i taket (" .. capped[line] .. ")." .. END
					.. " Gå til en trener og lær " .. nxt[2] .. "."
			elseif nxt then
				out[#out + 1] = "Du står i taket (" .. capped[line] .. "). " .. nxt[2] .. " krever nivå " .. nxt[3] .. "."
			end
		elseif cap and cap[1] - lvl <= 15 and cap[1] < 300 then
			out[#out + 1] = "Taket på " .. cap[1] .. " er nær. Besøk treneren før du når det."
		end

		if line == 186 then
			gather(lvl, MINING, MINING_ZONES, out)
			out[#out + 1] = "Smelting gir også poeng de første nivåene."
		elseif line == 182 then
			gather(lvl, HERBS, HERB_ZONES, out)
		elseif line == 393 then
			local maxMob = lvl < 100 and (10 + math.floor(lvl / 10)) or math.floor(lvl / 5)
			out[#out + 1] = "Du kan flå dyr til og med nivå " .. maxMob .. "."
			if maxMob < level then
				out[#out + 1] = RED .. "Du ligger bak nivået ditt." .. END .. " Flå dyr rundt nivå " .. maxMob .. " for å ta det igjen."
			end
		elseif line == 129 then
			local b = pick(BANDAGES, lvl)
			if b then out[#out + 1] = "Lag: " .. b[2] end
			for _, e in ipairs(BANDAGES) do
				if e[1] > lvl then out[#out + 1] = "Neste: " .. e[2] .. " på " .. e[1] break end
			end
		elseif line == 356 then
			out[#out + 1] = "Fisk i soner på ditt eget nivå. Hvert kast som gir fisk, kan gi poeng."
		end
		if ns.Travel and ns.Travel.Service then
			local pl = D.Player()
			local nm = (names[line] or ""):lower()
			local okS, sv = pcall(ns.Travel.Service, nm, pl or {})
			if pl and okS and sv then
				out[#out + 1] = "Nærmeste trener: " .. sv.name .. ". Skriv /fr dit " .. nm
			end
		end
		if CRAFT[line] then
			out[#out + 1] = "Lag det som er oransje eller gult i yrkesvinduet. Grønt gir sjelden poeng."
			recipes(line, out)
		end
		out[#out + 1] = ""
	end

	if primary < 2 then
		out[#out + 1] = head("Ledig yrkesplass")
		out[#out + 1] = "Du har " .. (2 - primary) .. " ledig plass. For levling er to sankeyrker tryggest: "
			.. "Mining, Herbalism eller Skinning gir gull uten å koste tid."
		out[#out + 1] = ""
	end
	if not (profs and profs[129]) then
		out[#out + 1] = head("First Aid")
		out[#out + 1] = "Du har ikke First Aid. Lær det hos en trener. Bandasjer sparer drikkepauser."
		out[#out + 1] = ""
	end
	out[#out + 1] = "Krav og soner er Classic-tall. De er ikke bekreftet for Forever."
	return out
end

-- ---------------------------------------------------------------------------
-- De andre kapitlene.
-- ---------------------------------------------------------------------------
local function talents()
	local out = {}
	local T = ns.Talents
	local st = T and T.Status()
	if not st then
		return { "Ingen talentbygg for klassen din ennå." }
	end
	local line = T.Line()
	if line then out[#out + 1] = line out[#out + 1] = "" end
	out[#out + 1] = head(st.build.name) .. " - " .. st.build.use
	if not st.known then out[#out + 1] = "Addonet leser ikke talentene dine og går etter nivået." end
	for _, l in ipairs(T.Lines(st.build, st)) do out[#out + 1] = l end
	local builds = T.ClassBuilds()
	if builds and #builds > 1 then
		out[#out + 1] = ""
		out[#out + 1] = head("Andre bygg")
		for _, b in ipairs(builds) do
			if b ~= st.build then out[#out + 1] = "/fr talent " .. b.key .. " - " .. b.name .. ", " .. b.use end
		end
	end
	out[#out + 1] = ""
	out[#out + 1] = "Byggene kommer fra ett nettsted. Sammenlign med talentvinduet."
	return out
end

local function buffs()
	local out = {}
	local lines = ns.Buffs and ns.Buffs.Lines()
	if lines == nil then
		out[#out + 1] = "Buffene kan ikke leses akkurat nå (kamp)."
	elseif #lines == 0 then
		out[#out + 1] = "Ingen buffer mangler."
	else
		for _, l in ipairs(lines) do out[#out + 1] = l end
	end
	out[#out + 1] = ""
	out[#out + 1] = head("Regler for klassen din")
	local _, class = UnitClass("player")
	local rules = ns.Buffs and ns.Buffs.Rules[class]
	if not rules then
		out[#out + 1] = "Ingen regler for klassen din."
	else
		local off = ns.DB.buffOff or {}
		for _, r in ipairs(rules) do
			out[#out + 1] = r.label .. (r.party and " (deg og gruppen)" or "") .. ": varsel "
				.. (off[r.key] and "av" or "på") .. " - /fr buff " .. r.key
		end
	end
	return out
end

local function quests()
	local out = {}
	local player = D.Player()
	if not player then return { "Ingen posisjon her." } end
	local list = D.Personal(player, ns.DB, {})
	out[#out + 1] = head("Quester for klassen, yrkene og rasen din")
	if #list == 0 then
		out[#out + 1] = "Ingen akkurat nå."
	end
	local tier = { "S", "A", "B", "C", "I" }
	for i = 1, math.min(25, #list) do
		local s = list[i]
		local zone = D.ZoneNameAt(s.cont, s.wx, s.wy) or "?"
		local w = ns.UI.Who(s)
		out[#out + 1] = string.format("[%s] %s (%s, nivå %d)", tier[s.lib.t] or "?", s.title, s.why or "", s.level or 0)
		out[#out + 1] = "      " .. (w and (w .. ", ") or "") .. zone
			.. (s.d and string.format(", %.1f km", s.d * 0.9144 / 1000) or "")
	end
	out[#out + 1] = ""
	out[#out + 1] = "Dette er forslag fra biblioteket. Spillet har ikke bekreftet dem."
	return out
end

local function help()
	return {
		head("Panelet"),
		"/fr - vis eller skjul panelet",
		"/fr bok - åpne denne boken",
		"/fr lås, /fr skala N, /fr antall N, /fr reset",
		"",
		head("Reisemål"),
		"/fr dit <sted> - søk opp en sone, flight master eller figur og bli vist dit",
		"/fr dit 45 60 - koordinater i sonen. /fr dit av - fjern målet",
		"/fr dit trener - nærmeste klassetrener. /fr dit mining - yrkestrener",
		"/fr dit postkasse, /fr dit fly, /fr dit deadmines",
		"Sett spillets kartnål på kartet, så blir den reisemålet.",
		"",
		head("Ruten"),
		"/fr bibliotek - forslag fra biblioteket: auto, alltid, aldri",
		"/fr kryss - fjern neste steg. /fr kryss angre, liste, nullstill",
		"/fr lav, /fr gruppe, /fr alt - ta med grå quester, gruppequester, klasse C",
		"/fr bakke - pil på bakken av eller på. /fr bakke 1.3, /fr bakke y -90",
		"/fr 3d - merke i spillverdenen av eller på",
		"/fr pin - spillets kartnål på neste steg",
		"",
		head("Figuren"),
		"/fr meg - quester for klasse, yrker og rase",
		"/fr talent - talentbygg. /fr talent <navn>, /fr talent vis <navn>",
		"/fr buff - buff-varsler. /fr buff av, /fr buff <regel>",
		"/fr kamp - kamphjelper av eller på. /fr kamp 1.3, /fr kamp flytt X Y",
		"",
		head("Merker"),
		"Gull «!» = bekreftet quest. Grå «~» = antatt quest.",
		"S, A, B, C, I = verdien i XP per minutt. I er instansquest.",
	}
end

local CHAPTERS = {
	{ "Yrker", professions },
	{ "Talenter", talents },
	{ "Buffer", buffs },
	{ "Kamp", function() return ns.Combat.BookLines() end },
	{ "Quester", quests },
	{ "Hjelp", help },
}

-- ---------------------------------------------------------------------------
-- Vinduet.
-- ---------------------------------------------------------------------------
local f, scroll, child, body, tabs
local current = 1

local function show(i)
	current = i
	for k, t in ipairs(tabs) do
		t.bg:SetShown(k == i)
		if k == i then t.txt:SetTextColor(1, 0.82, 0) else t.txt:SetTextColor(1, 1, 1) end
	end
	local ok, lines = pcall(CHAPTERS[i][2])
	if not ok then lines = { RED .. "Kapittelet feilet:" .. END .. " " .. tostring(lines) } end
	body:SetText(table.concat(lines, "\n"))
	child:SetHeight((body:GetStringHeight() or 100) + 12)
	scroll:SetVerticalScroll(0)
end

local function create()
	f = CreateFrame("Frame", "ForeverRuteBook", UIParent)
	f:SetSize(W, H)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetMovable(true)
	f:EnableMouse(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	ns.UI.Nine(f, "squircle", "BACKGROUND", 16):SetColor(0.06, 0.07, 0.09, 0.95)
	ns.UI.Nine(f, "squircle_edge", "BORDER", 16):SetColor(1, 1, 1, 0.12)
	if UISpecialFrames then tinsert(UISpecialFrames, "ForeverRuteBook") end

	local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 16, -14)
	title:SetText("Svarboken")
	title:SetTextColor(1, 0.82, 0)

	local close = CreateFrame("Button", nil, f)
	close:SetSize(20, 20)
	close:SetPoint("TOPRIGHT", -12, -12)
	local cx = close:CreateTexture(nil, "ARTWORK")
	cx:SetAllPoints()
	cx:SetTexture("Interface\\AddOns\\ForeverRute\\cross")
	cx:SetVertexColor(1, 1, 1, 0.7)
	close:SetScript("OnClick", function() f:Hide() end)

	tabs = {}
	local tw = (W - 32) / #CHAPTERS
	for i, c in ipairs(CHAPTERS) do
		local t = CreateFrame("Button", nil, f)
		t:SetSize(tw - 4, 24)
		t:SetPoint("TOPLEFT", 16 + (i - 1) * tw, -42)
		t.bg = ns.UI.Nine(t, "squircle", "BACKGROUND", 8)
		t.bg:SetColor(1, 1, 1, 0.10)
		t.txt = t:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		t.txt:SetPoint("CENTER")
		t.txt:SetText(c[1])
		t:SetScript("OnClick", function() show(i) end)
		tabs[i] = t
	end

	scroll = CreateFrame("ScrollFrame", nil, f)
	scroll:SetPoint("TOPLEFT", 16, -76)
	scroll:SetPoint("BOTTOMRIGHT", -16, 14)
	scroll:EnableMouseWheel(true)
	scroll:SetScript("OnMouseWheel", function(self, delta)
		local max = math.max(0, child:GetHeight() - self:GetHeight())
		local v = math.min(max, math.max(0, self:GetVerticalScroll() - delta * 40))
		self:SetVerticalScroll(v)
	end)
	child = CreateFrame("Frame", nil, scroll)
	child:SetSize(W - 32, 100)
	scroll:SetScrollChild(child)
	body = child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	body:SetPoint("TOPLEFT", 2, -2)
	body:SetWidth(W - 40)
	body:SetJustifyH("LEFT")
	body:SetJustifyV("TOP")
	body:SetSpacing(3)
	body:SetTextColor(1, 1, 1)

	f:SetScript("OnShow", function() show(current) end)
	f:Hide()
end

-- /fr bok [kapittel]
function B.Toggle(arg)
	if not f then create() end
	local want
	for i, c in ipairs(CHAPTERS) do
		if arg and arg ~= "" and c[1]:lower():sub(1, #arg) == arg then want = i end
	end
	if want then
		current = want
		if f:IsShown() then show(want) else f:Show() end
	else
		f:SetShown(not f:IsShown())
	end
end
