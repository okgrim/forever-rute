-- UI.lua: overlay-panelet med pil, neste steg og listen videre.
local ADDON, ns = ...
local UI = {}
ns.UI = UI

local D = ns.Data
local safe = D.safe

local WIDTH = 290
local MAX_LINES = 10
local YD_TO_M = 0.9144

local ICON = {
	pickup = "|cffffd100!|r",
	turnin = "|cffffd100?|r",
	objective = "|cff66bbff*|r",
}
local VERB = {
	pickup = "Hent",
	turnin = "Lever",
	objective = "Gjør",
}

-- Klassen fra biblioteket: S ta alltid, A ta, B ta hvis den ligger i veien, C kan droppes, I instans.
local TIER = {
	"|cffff8000S|r", "|cff40c040A|r", "|cffffffffB|r", "|cff808080C|r", "|cffa335eeI|r",
}
local function tierTag(s)
	local t = s.lib and s.lib.t
	if not t or not TIER[t] then return "" end
	return TIER[t] .. " "
end

-- Hvem du henter questen hos eller leverer den til, fra biblioteket.
local function who(s)
	local q = s.lib
	if not q then return end
	if s.kind == "pickup" then
		if q.gn then return "hos " .. q.gn end
		if q.si then return "fra gjenstanden " .. q.si end
	elseif s.kind == "turnin" then
		local name = q.en or q.gn
		if name then return "til " .. name end
	end
end
UI.Who = who

local function stepText(s, withWho)
	local txt = ICON[s.kind] .. " " .. tierTag(s) .. VERB[s.kind] .. ": " .. s.title
	if withWho then
		local w = who(s)
		if w then txt = txt .. " |cffc0c0c0" .. w .. "|r" end
	end
	if s.fromLib then txt = txt .. " |cff808080(bibl.)|r" end
	return txt
end

local mainCross
local f, arrow, distText, mainText, objText, xpText, zoneText, footer
local lines = {}
local state = { route = {}, later = {} }

local function fmtDist(yards)
	local m = yards * YD_TO_M
	if m >= 1000 then return string.format("%.1f km", m / 1000) end
	return string.format("%d m", m)
end

local function levelTag(s)
	local lvl = s.level or 0
	if lvl <= 0 then return "" end
	local c = "|cffffff00"
	local diff = lvl - (UnitLevel("player") or lvl)
	if s.trivial then c = "|cff808080"
	elseif diff >= 3 then c = "|cffff4020"
	elseif diff <= -3 then c = "|cff40c040" end
	return " " .. c .. "[" .. lvl .. "]|r"
end

local function savePos()
	local point, _, rel, x, y = f:GetPoint(1)
	ns.DB.pos = { point, rel, x, y }
end

-- Liten kryss-knapp. Et klikk krysser ut forslaget, så addonet slutter å foreslå questen.
local function makeCross(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(12, 12)
	local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	t:SetPoint("CENTER", 0, 0)
	t:SetText("|cffc04040x|r")
	b:SetScript("OnEnter", function(self)
		t:SetText("|cffff2020x|r")
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText("Kryss ut")
		GameTooltip:AddLine("Slutt å foreslå denne questen.", 1, 1, 1, true)
		GameTooltip:AddLine("/fr kryss viser listen, /fr kryss angre henter den siste tilbake.", 0.7, 0.7, 0.7, true)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function()
		t:SetText("|cffc04040x|r")
		GameTooltip:Hide()
	end)
	b:SetScript("OnClick", function(self)
		GameTooltip:Hide()
		if self.stop and ns.CrossOut then ns.CrossOut(self.stop) end
	end)
	b:Hide()
	return b
end

function UI.Create()
	f = CreateFrame("Frame", "ForeverRuteFrame", UIParent, "BackdropTemplate")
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
	if f.SetBackdrop then
		f:SetBackdrop({
			bgFile = "Interface\\Buttons\\WHITE8x8",
			edgeFile = "Interface\\Buttons\\WHITE8x8",
			edgeSize = 1,
		})
		f:SetBackdropColor(0, 0, 0, 0.62)
		f:SetBackdropBorderColor(0, 0, 0, 0.9)
	end

	local pos = ns.DB.pos
	f:ClearAllPoints()
	if pos then
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		f:SetPoint("RIGHT", UIParent, "RIGHT", -260, 60)
	end
	f:SetScale(ns.DB.scale or 1)

	zoneText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	zoneText:SetPoint("TOPLEFT", 8, -6)
	zoneText:SetJustifyH("LEFT")

	xpText = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	xpText:SetPoint("TOPRIGHT", -8, -6)
	xpText:SetJustifyH("RIGHT")

	arrow = f:CreateTexture(nil, "ARTWORK")
	arrow:SetSize(60, 60)
	arrow:SetPoint("TOPLEFT", 4, -18)
	arrow:SetTexture("Interface\\AddOns\\ForeverRute\\arrow3d")
	arrow:SetTexCoord(0, 1 / 8, 0, 1 / 8)

	distText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	distText:SetPoint("TOP", arrow, "BOTTOM", 0, 6)

	mainText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	mainText:SetPoint("TOPLEFT", 66, -24)
	mainText:SetWidth(WIDTH - 90)
	mainText:SetJustifyH("LEFT")
	mainText:SetWordWrap(true)

	mainCross = makeCross(f)
	mainCross:SetPoint("TOPRIGHT", f, "TOPRIGHT", -6, -24)

	objText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	objText:SetPoint("TOPLEFT", mainText, "BOTTOMLEFT", 0, -3)
	objText:SetWidth(WIDTH - 74)
	objText:SetJustifyH("LEFT")
	objText:SetWordWrap(true)

	for i = 1, MAX_LINES do
		local l = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		l:SetWidth(WIDTH - 76)
		l:SetJustifyH("LEFT")
		l:SetWordWrap(false)
		local r = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		r:SetJustifyH("RIGHT")
		lines[i] = { l = l, r = r, x = makeCross(f) }
	end

	footer = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	footer:SetWidth(WIDTH - 16)
	footer:SetJustifyH("LEFT")
	footer:SetWordWrap(true)

	local acc = 0
	f:SetScript("OnUpdate", function(_, elapsed)
		acc = acc + elapsed
		if acc < 0.05 then return end
		acc = 0
		UI.Tick()
	end)

	f:SetShown(ns.DB.shown ~= false)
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
	if s.kind ~= "objective" then return "" end
	local out = {}
	for _, o in ipairs(safe(C_QuestLog.GetQuestObjectives, s.questID) or {}) do
		if o.text and o.text ~= "" and not o.finished then
			out[#out + 1] = "- " .. o.text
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
	if first then
		mainText:SetText(stepText(first) .. levelTag(first))
		local detail = objectiveLines(first)
		local w = who(first)
		if w then
			w = "|cffffd100" .. w:sub(1, 1):upper() .. w:sub(2) .. "|r"
			detail = (detail ~= "") and (w .. "\n" .. detail) or w
		end
		local lib = first.lib
		if lib then
			local worth = "|cffa0a0a0ca. " .. (lib.v or 0) .. " XP/min | " .. (first.xp or lib.x or 0) .. " XP|r"
			detail = (detail ~= "") and (detail .. "\n" .. worth) or worth
		end
		objText:SetText(detail)
		mainCross.stop = first
		mainCross:SetShown(first.kind == "pickup")
	else
		mainCross:Hide()
		mainText:SetText(state.info.message or "Ingen flere quester her.")
		objText:SetText("")
		arrow:Hide()
		distText:SetText("")
	end

	local topH = math.max(70, (mainText:GetStringHeight() or 14) + (objText:GetStringHeight() or 0) + 6)
	local y = -24 - topH - 4
	local maxLines = math.min(ns.DB.lines or 6, MAX_LINES)
	for i = 1, MAX_LINES do
		local s = route[i + 1]
		local row = lines[i]
		if s and i <= maxLines then
			row.x.stop = s
			row.x:ClearAllPoints()
			row.x:SetPoint("TOPLEFT", f, "TOPLEFT", 6, y)
			row.x:SetShown(s.kind == "pickup")
			row.l:ClearAllPoints()
			row.l:SetPoint("TOPLEFT", f, "TOPLEFT", 22, y)
			row.l:SetText((i + 1) .. ". " .. stepText(s, true))
			row.r:ClearAllPoints()
			row.r:SetPoint("TOPRIGHT", f, "TOPRIGHT", -8, y)
			row.l:Show()
			row.r:Show()
			y = y - 14
		else
			row.l:Hide()
			row.r:Hide()
			row.x:Hide()
			row.r:SetText("")
		end
	end

	local foot = {}
	local rest = #route - 1 - maxLines
	if rest > 0 then foot[#foot + 1] = "+ " .. rest .. " steg til" end
	if state.info.total and #route > 1 then
		foot[#foot + 1] = "Hele ruten: " .. fmtDist(state.info.total)
	end
	local reasons, order = {}, {}
	for _, s in ipairs(later) do
		local r = s.reason or "annet"
		if r:find("^nivå") then r = "for høyt nivå" end
		if not reasons[r] then reasons[r] = 0 order[#order + 1] = r end
		reasons[r] = reasons[r] + 1
	end
	for _, r in ipairs(order) do
		foot[#foot + 1] = "Lagt til side: " .. reasons[r] .. " (" .. r .. ")"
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
		foot[#foot + 1] = "|cff808080Kan droppes fra loggen:|r " .. table.concat(drop, ", ")
	end
	-- Quester for nettopp denne figuren: klasse, yrke og rase.
	for _, line in ipairs(state.info.personal or {}) do
		foot[#foot + 1] = line
	end
	if state.info.usedLib then
		foot[#foot + 1] = "|cff808080(bibl.) = fra biblioteket, ikke bekreftet av spillet. /fr hopp hvis questen ikke finnes.|r"
	end
	if state.info.logFull then foot[#foot + 1] = "|cffff4020Questloggen er full.|r" end
	if state.info.advice then foot[#foot + 1] = state.info.advice end

	footer:ClearAllPoints()
	footer:SetPoint("TOPLEFT", f, "TOPLEFT", 8, y - 4)
	footer:SetText(table.concat(foot, "\n"))
	local fh = (#foot > 0) and ((footer:GetStringHeight() or 0) + 8) or 0
	f:SetHeight(-y + fh + 6)

	UI.Tick()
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
		distText:SetText("|cff40ff40Framme|r")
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
		arrow:Show()
	else
		arrow:Hide()
	end

	local px, py = first.wx, first.wy
	local sum = d
	for i = 1, MAX_LINES do
		local s = route[i + 1]
		local row = lines[i]
		if s and row.l:IsShown() then
			sum = sum + D.dist(px, py, s.wx, s.wy)
			px, py = s.wx, s.wy
			row.r:SetText(fmtDist(sum))
		end
	end
end
