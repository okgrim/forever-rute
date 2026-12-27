-- UI.lua: overlay-panelet med pil, neste steg og listen videre.
local ADDON, ns = ...
local UI = {}
ns.UI = UI

local D = ns.Data
local safe = D.safe

local WIDTH = 300
local PAD = 8
local ROW_H = 20
local MAX_LINES = 10
local YD_TO_M = 0.9144
local MEDIA = "Interface\\AddOns\\ForeverRute\\"

-- Fargeregler. Tekst har bare tre farger:
--   hvit = det du skal gjøre, gull = overskrift og hvem, rød = advarsel.
-- All annen farge sitter i merkene foran questen.
local GOLD = "|cffffd100"
local RED = "|cffff5040"
local END = "|r"

local VERB = { pickup = "Hent", turnin = "Lever", objective = "Gjør", ["goto"] = "Reisemål" }
local KIND = {
	pickup = { "!", 1.00, 0.82, 0.00, "Hent questen" },
	turnin = { "?", 0.30, 0.85, 0.40, "Lever questen" },
	objective = { ">", 0.75, 0.78, 0.84, "Løs et mål i questen" },
	["goto"] = { "*", 1.00, 0.82, 0.00, "Reisemålet ditt" },
}
-- Forslag fra biblioteket som spillet ikke har bekreftet.
local KIND_ASSUMED = { "~", 0.55, 0.57, 0.62, "Antatt quest: se om den finnes" }
local function assumed(s)
	return s and s.kind == "pickup" and s.fromLib and true or false
end
local function kindDef(s)
	return assumed(s) and KIND_ASSUMED or KIND[s.kind]
end

-- Tekst når kildene oppgir flere mulige steder for steget.
local function spotsText(s)
	local n = s and s.spots or 1
	if n > 1 then return "nærmeste av " .. n .. " mulige steder" end
end

-- Klassen fra biblioteket.
local TIER = {
	{ "S", 1.00, 0.50, 0.00, "Ta alltid" },
	{ "A", 0.30, 0.80, 0.35, "Ta" },
	{ "B", 0.80, 0.82, 0.86, "Ta hvis den ligger i veien" },
	{ "C", 0.45, 0.47, 0.52, "Kan droppes" },
	{ "I", 0.70, 0.35, 0.95, "Instansquest" },
}

-- Hvem du henter questen hos eller leverer den til, fra biblioteket.
local function who(s)
	local q = s.lib
	if not q then return end
	if s.kind == "pickup" then
		local gn = s.gname or q.gn
		if gn then return "hos " .. gn end
		if q.si then return "fra gjenstanden " .. q.si end
	elseif s.kind == "turnin" then
		local name = s.ename or q.en or q.gn
		if name then return "til " .. name end
	end
end
UI.Who = who
UI.Nine = function(...) return UI.nineImpl(...) end

local createGround
local f, hero, arrow, distText, actionText, mainText, objText, xpText, zoneText, footer
local heroCross, heroTier, undo
local lines = {}
local state = { route = {}, later = {} }

local function fmtDist(yards)
	local m = yards * YD_TO_M
	if m >= 1000 then return string.format("%.1f km", m / 1000) end
	return string.format("%d m", m)
end

local function savePos()
	local point, _, rel, x, y = f:GetPoint(1)
	ns.DB.pos = { point, rel, x, y }
end

-- Avrundet flate av ni biter, så hjørnene holder formen i alle størrelser.
local function nine(parent, file, layer, corner, sub)
	local m = 0.375
	local parts = {}
	local function mk(l, r, t, b)
		local x = parent:CreateTexture(nil, layer, nil, sub or 0)
		x:SetTexture(MEDIA .. file)
		x:SetTexCoord(l, r, t, b)
		parts[#parts + 1] = x
		return x
	end
	local tl, tr = mk(0, m, 0, m), mk(1 - m, 1, 0, m)
	local bl, br = mk(0, m, 1 - m, 1), mk(1 - m, 1, 1 - m, 1)
	tl:SetSize(corner, corner) tl:SetPoint("TOPLEFT")
	tr:SetSize(corner, corner) tr:SetPoint("TOPRIGHT")
	bl:SetSize(corner, corner) bl:SetPoint("BOTTOMLEFT")
	br:SetSize(corner, corner) br:SetPoint("BOTTOMRIGHT")
	local top = mk(m, 1 - m, 0, m)
	top:SetPoint("TOPLEFT", tl, "TOPRIGHT") top:SetPoint("BOTTOMRIGHT", tr, "BOTTOMLEFT")
	local bottom = mk(m, 1 - m, 1 - m, 1)
	bottom:SetPoint("TOPLEFT", bl, "TOPRIGHT") bottom:SetPoint("BOTTOMRIGHT", br, "BOTTOMLEFT")
	local left = mk(0, m, m, 1 - m)
	left:SetPoint("TOPLEFT", tl, "BOTTOMLEFT") left:SetPoint("BOTTOMRIGHT", bl, "TOPRIGHT")
	local right = mk(1 - m, 1, m, 1 - m)
	right:SetPoint("TOPLEFT", tr, "BOTTOMLEFT") right:SetPoint("BOTTOMRIGHT", br, "TOPRIGHT")
	local mid = mk(m, 1 - m, m, 1 - m)
	mid:SetPoint("TOPLEFT", tl, "BOTTOMRIGHT") mid:SetPoint("BOTTOMRIGHT", br, "TOPLEFT")
	local o = {}
	function o:SetColor(r, g, b, a)
		for _, x in ipairs(parts) do x:SetVertexColor(r, g, b, a) end
	end
	function o:SetShown(v)
		for _, x in ipairs(parts) do x:SetShown(v) end
	end
	return o
end

UI.nineImpl = nine

-- Lite avrundet merke med ett tegn.
local function makeBadge(parent, size)
	local b = CreateFrame("Frame", nil, parent)
	b:SetSize(size, size)
	b.bg = b:CreateTexture(nil, "ARTWORK")
	b.bg:SetAllPoints()
	b.bg:SetTexture(MEDIA .. "squircle")
	b.txt = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	b.txt:SetPoint("CENTER", 0, 0)
	b.txt:SetTextColor(0.05, 0.05, 0.07)
	b.txt:SetShadowOffset(0, 0)
	function b:Set(def)
		if not def then self:Hide() return end
		self.txt:SetText(def[1])
		self.bg:SetVertexColor(def[2], def[3], def[4], 1)
		self:Show()
	end
	return b
end

local function tierDef(s)
	local t = s.lib and s.lib.t
	return t and TIER[t] or nil
end

-- Forklaring når musen holdes over et steg. Her står alt merkene betyr.
local function showTip(owner, s)
	if not s then return end
	GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
	GameTooltip:SetText(s.title, 1, 1, 1)
	local k = kindDef(s)
	local w = who(s)
	GameTooltip:AddLine(k[5] .. (w and (" " .. w) or "") .. ".", 1, 0.82, 0)
	if (s.level or 0) > 0 then GameTooltip:AddLine("Nivå " .. s.level, 1, 1, 1) end
	local t = tierDef(s)
	if t then GameTooltip:AddLine("Klasse " .. t[1] .. ": " .. t[5] .. ".", 1, 1, 1) end
	local q = s.lib
	if q then
		GameTooltip:AddLine((s.xp or q.x or 0) .. " XP, ca. " .. (q.v or 0) .. " XP per minutt.", 1, 1, 1)
	end
	if s.fromLib then
		GameTooltip:AddLine("Antatt. Biblioteket tror questen finnes her, men spillet har ikke bekreftet at du kan ta den.", 1, 1, 1, true)
	elseif s.kind == "pickup" then
		GameTooltip:AddLine("Bekreftet. Spillet viser at du kan ta questen nå.", 1, 1, 1, true)
	end
	if (s.spots or 1) > 1 then
		GameTooltip:AddLine("Kildene oppgir " .. s.spots .. " mulige steder. Addonet viser det nærmeste. Finner du ikke noe her, kan det stå et annet sted.", 1, 1, 1, true)
	end
	GameTooltip:AddLine("Klikk krysset for å fjerne questen fra listen.", 1, 0.82, 0, true)
	GameTooltip:Show()
end

-- Kryss-knapp. Et klikk fjerner questen fra listen for denne figuren.
local function makeCross(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(18, 18)
	b:SetFrameLevel(parent:GetFrameLevel() + 5)
	local t = b:CreateTexture(nil, "OVERLAY")
	t:SetSize(12, 12)
	t:SetPoint("CENTER")
	t:SetTexture(MEDIA .. "cross")
	t:SetVertexColor(1, 1, 1, 0.45)
	b:SetScript("OnEnter", function(self)
		t:SetVertexColor(1, 0.31, 0.25, 1)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText("Fjern fra listen", 1, 1, 1)
		GameTooltip:AddLine("Questen vises ikke igjen for denne figuren.", 1, 1, 1, true)
		GameTooltip:AddLine("Hent den tilbake med knappen nederst i panelet.", 1, 0.82, 0, true)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function()
		t:SetVertexColor(1, 1, 1, 0.45)
		GameTooltip:Hide()
	end)
	b:SetScript("OnClick", function(self)
		GameTooltip:Hide()
		if self.stop and ns.CrossOut then ns.CrossOut(self.stop) end
	end)
	b:Hide()
	return b
end

local function makeRow(parent)
	local row = CreateFrame("Frame", nil, parent)
	row:SetHeight(ROW_H)
	row:EnableMouse(true)
	row.hl = nine(row, "squircle", "BACKGROUND", 7)
	row.hl:SetColor(1, 1, 1, 0.08)
	row.hl:SetShown(false)
	row.kind = makeBadge(row, 14)
	row.kind:SetPoint("LEFT", 4, 0)
	row.tier = makeBadge(row, 14)
	row.tier:SetPoint("LEFT", 21, 0)
	row.l = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	row.l:SetPoint("LEFT", 40, 0)
	row.l:SetJustifyH("LEFT")
	row.l:SetWordWrap(false)
	row.l:SetTextColor(1, 1, 1)
	row.x = makeCross(row)
	row.x:SetPoint("RIGHT", -1, 0)
	row.x:Show()
	row.r = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	row.r:SetPoint("RIGHT", row.x, "LEFT", -2, 0)
	row.r:SetJustifyH("RIGHT")
	row.r:SetTextColor(1, 1, 1)
	row.l:SetPoint("RIGHT", row.r, "LEFT", -6, 0)
	row:SetScript("OnEnter", function(self)
		self.hl:SetShown(true)
		showTip(self, self.stop)
	end)
	row:SetScript("OnLeave", function(self)
		self.hl:SetShown(false)
		GameTooltip:Hide()
	end)
	row:Hide()
	return row
end

-- Bakkepilen: vinkler som ligger på bakken foran figuren og peker mot neste steg.
-- Addons kan ikke tegne i selve verdenen. Pilen er tegnet med perspektiv på skjermen,
-- og passer når kameraet står bak figuren.
local ground
local groundAcc = 0

local function bearing()
	local first = state.route and state.route[1]
	if not first or not first.wx then return end
	local p = D.Player()
	if not p or p.cont ~= first.cont then return end
	local dx, dy = first.wx - p.wx, first.wy - p.wy
	local d = math.sqrt(dx * dx + dy * dy)
	local facing = safe(GetPlayerFacing)
	local ax = D.Axes(p.mapID)
	if type(facing) ~= "number" or not ax then return first, d end
	local north = dx * ax.nx + dy * ax.ny
	local east = dx * ax.ex + dy * ax.ey
	return first, d, math.atan2(-east, north) - facing
end

-- Spillets egen navigasjonsramme står på målet i spillverdenen. Den gir oss et ekte
-- punkt på skjermen, og den følger kameraet. Gjelder bare når kartnålen vår er sporet.
local function navPoint()
	if ns.DB.world == false or not (C_Navigation and C_Navigation.GetFrame) then return end
	if not (C_SuperTrack and safe(C_SuperTrack.IsSuperTrackingUserWaypoint)) then return end
	local nav = safe(C_Navigation.GetFrame)
	if not nav then return end
	local x, y = nav:GetCenter()
	local cx, cy = UIParent:GetCenter()
	if type(x) ~= "number" or type(y) ~= "number" or type(cx) ~= "number" then return end
	local clamped = safe(C_Navigation.WasClampedToScreen) and true or false
	local valid = safe(C_Navigation.HasValidScreenPosition) and true or false
	if not valid and not clamped then return end
	return nav, x - cx, y - cy, clamped
end

local mark, turn

local function setCell(tex, idx)
	local col, row = idx % 8, math.floor(idx / 8)
	tex:SetTexCoord(col / 8, (col + 1) / 8, row / 8, (row + 1) / 8)
end

local function paint(tex, maybe)
	tex:SetTexture(MEDIA .. (maybe and "ground_q" or "ground"))
	if maybe then
		tex:SetVertexColor(0.85, 0.90, 1.00)
	else
		tex:SetVertexColor(1.00, 0.80, 0.20)
	end
end

-- Merket over målet, eller sving-varselet når målet er utenfor skjermen.
local function updateMark(first, nav, px, py, clamped, maybe)
	if not nav then
		mark:Hide()
		turn:Hide()
		return
	end
	if clamped then
		mark:Hide()
		local behind = py < 0 and math.abs(px) < 160
		local left = px < 0
		local key = (behind and "b" or (left and "l" or "r")) .. (maybe and "1" or "0")
		if turn.key ~= key then
			turn.key = key
			paint(turn.tex, maybe)
			setCell(turn.tex, behind and 32 or (left and 16 or 48))
			turn.txt:SetText(behind and "Snu" or (left and "Sving venstre" or "Sving høyre"))
			turn:ClearAllPoints()
			if behind then
				turn:SetPoint("CENTER", UIParent, "CENTER", 0, -210)
			else
				turn:SetPoint("CENTER", UIParent, "CENTER", left and -280 or 280, 20)
			end
		end
		turn:Show()
		return
	end
	turn:Hide()
	local key = tostring(first.questID) .. first.kind .. (maybe and "1" or "0")
	if mark.key ~= key or mark.nav ~= nav then
		mark.key, mark.nav = key, nav
		mark.tex:SetTexture(MEDIA .. (maybe and "marker_q" or "marker"))
		if maybe then
			mark.tex:SetVertexColor(0.85, 0.90, 1.00)
		else
			mark.tex:SetVertexColor(1.00, 0.80, 0.20)
		end
		local w = who(first)
		mark.t1:SetText((maybe and "Antatt quest" or VERB[first.kind]) .. (w and (" " .. w) or ""))
		local sp = spotsText(first)
		mark.t2:SetText((first.title or "") .. (sp and ("\n" .. sp) or ""))
		mark:ClearAllPoints()
		mark:SetPoint("BOTTOM", nav, "CENTER", 0, 30)
	end
	-- Pilen spretter opp og ned over målet.
	mark.tex:SetPoint("BOTTOM", 0, 4 + 10 * math.abs(math.sin(GetTime() * 3.2)))
	mark:Show()
end

local function groundUpdate(self, elapsed)
	groundAcc = groundAcc + elapsed
	if groundAcc < 0.03 then return end
	groundAcc = 0
	local ok, first, d, rel = pcall(bearing)
	if not ok or not first or not d or d < 8 or not f or not f:IsShown() then
		self.tex:Hide()
		self.dist:SetText("")
		mark:Hide()
		turn:Hide()
		return
	end
	local maybe = assumed(first)
	local okN, nav, px, py, clamped = pcall(navPoint)
	if not okN then nav = nil end
	if nav then
		-- Retning etter kameraet: fra føttene til målet på skjermen, rettet opp for perspektivet.
		rel = math.atan2(-px, (py - (ns.DB.groundY or -115)) / 0.5)
	end
	updateMark(first, nav, px, py, clamped, maybe)
	if not rel or ns.DB.ground == false then
		self.tex:Hide()
		self.dist:SetText("")
		return
	end
	if self.maybe ~= maybe then
		self.maybe = maybe
		paint(self.tex, maybe)
	end
	setCell(self.tex, math.floor(rel / (2 * math.pi) * 64 + 0.5) % 64)
	self.tex:SetAlpha(0.75 + 0.25 * math.sin(GetTime() * 3))
	self.tex:Show()
	self.dist:SetText(fmtDist(d) .. (maybe and " - antatt" or "")
		.. ((first.spots or 1) > 1 and (" - 1 av " .. first.spots .. " steder") or ""))
end

-- Plass og størrelse på bakkepilen, og hvor avstanden står i panelet.
function UI.GroundLayout()
	if not ground then return end
	local on = ns.DB.ground ~= false
	local size = 320 * (ns.DB.groundScale or 1)
	ground:SetSize(size, size)
	ground:ClearAllPoints()
	ground:SetPoint("CENTER", UIParent, "CENTER", 0, ns.DB.groundY or -115)
	ground.dist:ClearAllPoints()
	ground.dist:SetPoint("TOP", ground, "CENTER", 0, -size * 0.30)
	ground:Show()
	distText:ClearAllPoints()
	if on then
		arrow:Hide()
		distText:SetPoint("CENTER", arrow, "CENTER", 0, 0)
	else
		distText:SetPoint("TOP", arrow, "BOTTOM", 0, 5)
	end
end

function createGround()
	ground = CreateFrame("Frame", "ForeverRuteGround", UIParent)
	ground:SetFrameStrata("BACKGROUND")
	ground:EnableMouse(false)
	ground.tex = ground:CreateTexture(nil, "ARTWORK")
	ground.tex:SetAllPoints()
	ground.tex:SetBlendMode("ADD")
	ground.tex:Hide()
	ground.dist = ground:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	ground.dist:SetTextColor(1, 1, 1)

	mark = CreateFrame("Frame", nil, UIParent)
	mark:SetFrameStrata("BACKGROUND")
	mark:SetSize(220, 96)
	mark:EnableMouse(false)
	mark.tex = mark:CreateTexture(nil, "ARTWORK")
	mark.tex:SetSize(48, 48)
	mark.tex:SetPoint("BOTTOM", 0, 4)
	mark.t2 = mark:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	mark.t2:SetPoint("BOTTOM", mark, "BOTTOM", 0, 66)
	mark.t2:SetTextColor(1, 1, 1)
	mark.t1 = mark:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	mark.t1:SetPoint("BOTTOM", mark.t2, "TOP", 0, 2)
	mark.t1:SetTextColor(1, 0.82, 0)
	mark:Hide()

	turn = CreateFrame("Frame", nil, UIParent)
	turn:SetFrameStrata("BACKGROUND")
	turn:SetSize(160, 150)
	turn:EnableMouse(false)
	turn.tex = turn:CreateTexture(nil, "ARTWORK")
	turn.tex:SetSize(128, 128)
	turn.tex:SetPoint("TOP")
	turn.tex:SetBlendMode("ADD")
	turn.txt = turn:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	turn.txt:SetPoint("BOTTOM")
	turn.txt:SetTextColor(1, 0.82, 0)
	turn:Hide()

	ground:SetScript("OnUpdate", groundUpdate)
	UI.GroundLayout()
end

function UI.Create()
	f = CreateFrame("Frame", "ForeverRuteFrame", UIParent)
	f:SetSize(WIDTH, 120)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self)
		if not ns.DB.locked then self:StartMoving() end
	end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		savePos()
	end)
	nine(f, "squircle", "BACKGROUND", 14):SetColor(0.06, 0.07, 0.09, 0.90)
	nine(f, "squircle_edge", "BORDER", 14):SetColor(1, 1, 1, 0.10)

	local pos = ns.DB.pos
	f:ClearAllPoints()
	if pos then
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		f:SetPoint("RIGHT", UIParent, "RIGHT", -260, 60)
	end
	f:SetScale(ns.DB.scale or 1)

	zoneText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	zoneText:SetPoint("TOPLEFT", PAD + 6, -10)
	zoneText:SetJustifyH("LEFT")
	zoneText:SetTextColor(1, 0.82, 0)

	xpText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	xpText:SetPoint("TOPRIGHT", -(PAD + 6), -10)
	xpText:SetJustifyH("RIGHT")
	xpText:SetTextColor(1, 1, 1)

	-- Kortet for neste steg.
	hero = CreateFrame("Frame", nil, f)
	hero:SetPoint("TOPLEFT", PAD, -28)
	hero:SetPoint("TOPRIGHT", -PAD, -28)
	hero:SetHeight(76)
	hero:EnableMouse(true)
	hero:RegisterForDrag("LeftButton")
	hero:SetScript("OnDragStart", function()
		if not ns.DB.locked then f:StartMoving() end
	end)
	hero:SetScript("OnDragStop", function()
		f:StopMovingOrSizing()
		savePos()
	end)
	hero:SetScript("OnEnter", function(self) showTip(self, self.stop) end)
	hero:SetScript("OnLeave", function() GameTooltip:Hide() end)
	nine(hero, "squircle", "BACKGROUND", 11):SetColor(1, 1, 1, 0.07)

	arrow = hero:CreateTexture(nil, "ARTWORK")
	arrow:SetSize(56, 56)
	arrow:SetPoint("TOPLEFT", 2, -2)
	arrow:SetTexture(MEDIA .. "arrow3d")
	arrow:SetTexCoord(0, 1 / 8, 0, 1 / 8)

	distText = hero:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	distText:SetPoint("TOP", arrow, "BOTTOM", 0, 5)
	distText:SetTextColor(1, 1, 1)

	local textW = WIDTH - 2 * PAD - 62 - 44
	actionText = hero:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	actionText:SetPoint("TOPLEFT", 62, -9)
	actionText:SetWidth(textW)
	actionText:SetJustifyH("LEFT")
	actionText:SetWordWrap(true)
	actionText:SetTextColor(1, 0.82, 0)

	mainText = hero:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	mainText:SetPoint("TOPLEFT", actionText, "BOTTOMLEFT", 0, -3)
	mainText:SetWidth(textW + 40)
	mainText:SetJustifyH("LEFT")
	mainText:SetWordWrap(true)
	mainText:SetTextColor(1, 1, 1)

	objText = hero:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	objText:SetPoint("TOPLEFT", mainText, "BOTTOMLEFT", 0, -4)
	objText:SetWidth(textW + 40)
	objText:SetJustifyH("LEFT")
	objText:SetWordWrap(true)
	objText:SetTextColor(1, 1, 1)

	heroCross = makeCross(hero)
	heroCross:SetPoint("TOPRIGHT", -3, -4)
	heroTier = makeBadge(hero, 16)
	heroTier:SetPoint("RIGHT", heroCross, "LEFT", -2, 0)

	for i = 1, MAX_LINES do
		lines[i] = makeRow(f)
	end

	footer = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	footer:SetWidth(WIDTH - 2 * PAD - 12)
	footer:SetJustifyH("LEFT")
	footer:SetWordWrap(true)
	footer:SetTextColor(1, 1, 1)
	footer:SetSpacing(2)

	-- Knapp som henter tilbake den siste questen du fjernet.
	undo = CreateFrame("Button", nil, f)
	undo:SetHeight(20)
	undo.bg = nine(undo, "squircle", "BACKGROUND", 7)
	undo.bg:SetColor(1, 1, 1, 0.07)
	undo.txt = undo:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	undo.txt:SetPoint("CENTER")
	undo.txt:SetTextColor(1, 0.82, 0)
	undo:SetScript("OnEnter", function(self)
		self.bg:SetColor(1, 1, 1, 0.14)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText("Hent tilbake", 1, 1, 1)
		GameTooltip:AddLine("Henter tilbake den siste questen du fjernet.", 1, 1, 1, true)
		GameTooltip:AddLine("/fr kryss viser alle, /fr kryss nullstill henter alle tilbake.", 1, 0.82, 0, true)
		GameTooltip:Show()
	end)
	undo:SetScript("OnLeave", function(self)
		self.bg:SetColor(1, 1, 1, 0.07)
		GameTooltip:Hide()
	end)
	undo:SetScript("OnClick", function()
		GameTooltip:Hide()
		if ns.UndoCross then ns.UndoCross() end
	end)
	undo:Hide()

	local acc = 0
	f:SetScript("OnUpdate", function(_, elapsed)
		acc = acc + elapsed
		if acc < 0.05 then return end
		acc = 0
		UI.Tick()
	end)

	f:SetShown(ns.DB.shown ~= false)
	createGround()
end

function UI.Toggle()
	ns.DB.shown = not f:IsShown()
	f:SetShown(ns.DB.shown)
end

function UI.SetScale(s)
	ns.DB.scale = s
	f:SetScale(s)
end

function UI.ResetPos()
	ns.DB.pos = nil
	f:ClearAllPoints()
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	savePos()
end

function UI.SetXP(text)
	if xpText then xpText:SetText(text or "") end
end

local function objectiveLines(s)
	if s.kind == "goto" then return s.note or "" end
	if s.kind ~= "objective" then return "" end
	local out = {}
	for _, o in ipairs(safe(C_QuestLog.GetQuestObjectives, s.questID) or {}) do
		if o.text and o.text ~= "" and not o.finished then
			out[#out + 1] = o.text
		end
	end
	return table.concat(out, "\n")
end

-- Tegner panelet på nytt etter en ny plan.
function UI.SetRoute(route, later, info)
	state.route, state.later, state.info = route, later, info or {}
	if not f then return end

	zoneText:SetText(state.info.zoneLabel or "Forever-rute")

	local first = route[1]
	hero.stop = first
	if first then
		local w = who(first)
		local verb, note = VERB[first.kind], nil
		if assumed(first) then
			verb = "Antatt quest"
			note = "Ikke bekreftet. Biblioteket tror questen finnes her."
		elseif first.kind == "pickup" then
			note = "Bekreftet. Spillet viser at du kan ta questen nå."
		end
		actionText:SetText(verb .. (w and (" " .. w) or ""))
		local lvl = (first.level or 0) > 0 and ("  (nivå " .. first.level .. ")") or ""
		mainText:SetText(first.title .. lvl)
		local obj = objectiveLines(first) or ""
		if note then obj = (obj ~= "" and (obj .. "\n") or "") .. note end
		local sp = spotsText(first)
		if sp then
			obj = (obj ~= "" and (obj .. "\n") or "") .. GOLD .. "Flere steder:|r dette er " .. sp .. "."
		end
		objText:SetText(obj)
		heroTier:Set(tierDef(first))
		heroCross.stop = first
		heroCross:Show()
	else
		actionText:SetText("")
		mainText:SetText(state.info.message or "Ingen flere quester her.")
		objText:SetText("")
		heroTier:Hide()
		heroCross:Hide()
		arrow:Hide()
		distText:SetText("")
	end
	local textH = 9 + (actionText:GetStringHeight() or 0) + 3 + (mainText:GetStringHeight() or 14)
	local objH = objText:GetStringHeight() or 0
	if objH > 0 then textH = textH + 4 + objH end
	local heroH = math.max(76, textH + 10)
	hero:SetHeight(heroH)

	local y = -28 - heroH - 6
	local maxLines = math.min(ns.DB.lines or 6, MAX_LINES)
	for i = 1, MAX_LINES do
		local s = route[i + 1]
		local row = lines[i]
		if s and i <= maxLines then
			row.stop = s
			row.x.stop = s
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
			row:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, y)
			row.kind:Set(kindDef(s))
			row.tier:Set(tierDef(s))
			row.l:SetText(s.title .. ((s.spots or 1) > 1 and ("  (" .. s.spots .. " steder)") or ""))
			row:Show()
			y = y - ROW_H
		else
			row.stop = nil
			row.r:SetText("")
			row:Hide()
		end
	end

	-- Bunnteksten: gull overskrift, hvit tekst.
	local foot = {}
	for _, line in ipairs(state.buffs or {}) do
		foot[#foot + 1] = line
	end
	local rest = #route - 1 - maxLines
	if #route > 1 and state.info.total then
		foot[#foot + 1] = GOLD .. "Ruten:|r " .. #route .. " steg, " .. fmtDist(state.info.total)
			.. (rest > 0 and (" (" .. rest .. " vises ikke)") or "")
	end
	local reasons, order = {}, {}
	for _, s in ipairs(later) do
		local r = s.reason or "annet"
		if r:find("^nivå") then r = "for høyt nivå" end
		if r ~= "fjernet" then
			if not reasons[r] then reasons[r] = 0 order[#order + 1] = r end
			reasons[r] = reasons[r] + 1
		end
	end
	if #order > 0 then
		local parts = {}
		for _, r in ipairs(order) do parts[#parts + 1] = reasons[r] .. " " .. r end
		foot[#foot + 1] = GOLD .. "Ikke med i ruten:|r " .. table.concat(parts, ", ")
	end
	-- Quester i loggen som biblioteket mener kan droppes.
	local drop = {}
	for _, list in ipairs({ route, later }) do
		for _, s in ipairs(list) do
			if s.kind == "objective" and s.lib and s.lib.t == 4 and #drop < 4 then
				drop[#drop + 1] = s.title
			end
		end
	end
	if #drop > 0 then
		foot[#foot + 1] = GOLD .. "Kan droppes fra loggen:|r " .. table.concat(drop, ", ")
	end
	-- Quester for nettopp denne figuren: klasse, yrke og rase.
	for _, line in ipairs(state.info.personal or {}) do
		foot[#foot + 1] = line
	end
	if state.info.talent then foot[#foot + 1] = state.info.talent end
	if state.info.logFull then foot[#foot + 1] = RED .. "Questloggen er full." .. END end
	if state.info.advice then foot[#foot + 1] = state.info.advice end

	local fh = 0
	footer:ClearAllPoints()
	footer:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + 6, y - 6)
	footer:SetText(table.concat(foot, "\n"))
	if #foot > 0 then fh = (footer:GetStringHeight() or 0) + 10 end

	local removed = ns.CrossCount and ns.CrossCount() or 0
	if removed > 0 then
		undo.txt:SetText(removed .. " fjernet. Hent tilbake siste")
		undo:ClearAllPoints()
		undo:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y - fh - 6)
		undo:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, y - fh - 6)
		undo:Show()
		fh = fh + 26
	else
		undo:Hide()
	end
	f:SetHeight(-y + fh + PAD + 2)

	UI.Tick()
end

-- Buff-varsler. Tegner panelet på nytt bare når teksten er endret.
function UI.SetBuffs(lines)
	if not lines then return end
	local key = table.concat(lines, "\n")
	if key == state.buffKey then return end
	state.buffKey, state.buffs = key, lines
	if f then UI.SetRoute(state.route, state.later, state.info) end
end

-- Oppdaterer pil og avstander. Kjøres ofte, så den gjør lite.
function UI.Tick()
	if not f or not f:IsShown() then return end
	local route = state.route
	local first = route[1]
	if not first then return end
	local p = D.Player()
	if not p or p.cont ~= first.cont then
		arrow:Hide()
		distText:SetText("")
		return
	end

	local dx, dy = first.wx - p.wx, first.wy - p.wy
	local d = math.sqrt(dx * dx + dy * dy)
	distText:SetText(fmtDist(d))

	local facing = safe(GetPlayerFacing)
	local ax = D.Axes(p.mapID)
	if d < 8 then
		arrow:Hide()
		distText:SetText("Framme")
	elseif type(facing) == "number" and ax then
		local north = dx * ax.nx + dy * ax.ny
		local east = dx * ax.ex + dy * ax.ey
		-- Vinkel mot urviseren fra nord, samme konvensjon som GetPlayerFacing.
		local rel = math.atan2(-east, north) - facing
		-- 3D-pil: arket har 64 vinkler i 8 x 8 ruter. Rute 0 peker rett fram.
		local idx = math.floor(rel / (2 * math.pi) * 64 + 0.5) % 64
		local col, row = idx % 8, math.floor(idx / 8)
		arrow:SetTexCoord(col / 8, (col + 1) / 8, row / 8, (row + 1) / 8)
		local off = math.abs(((rel + math.pi) % (2 * math.pi)) - math.pi)
		if off < 0.45 then
			arrow:SetVertexColor(0.3, 1, 0.3)
		elseif off < 1.4 then
			arrow:SetVertexColor(1, 0.85, 0.2)
		else
			arrow:SetVertexColor(1, 0.3, 0.2)
		end
		arrow:SetShown(ns.DB.ground == false)
	else
		arrow:Hide()
	end

	local px, py = first.wx, first.wy
	local sum = d
	for i = 1, MAX_LINES do
		local s = route[i + 1]
		local row = lines[i]
		if s and row:IsShown() then
			sum = sum + D.dist(px, py, s.wx, s.wy)
			px, py = s.wx, s.wy
			row.r:SetText(fmtDist(sum))
		end
	end
end
