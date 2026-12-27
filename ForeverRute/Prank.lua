-- Prank.lua: spøk for priester. Med ujevne mellomrom kommer en frekk melding på bosnisk
-- midt på skjermen, med raid warning-lyden. /fr spøk slår den av.
local ADDON, ns = ...
local P = {}
ns.Prank = P

local LINES = {
	"Sisaš k'o usisivač!",
	"Jesi li provjerio jesu li ti djeca budna?",
	"Liječiš k'o da ti je prvi dan.",
	"Moja nana bolje igra od tebe.",
	"Ajde bolan, pritisni nešto!",
	"Djeca ti plaču, a ti igraš WoW.",
	"Opet si zaboravio Fortitude, budalo.",
	"Paladin sve radi sam, ti samo stojiš.",
	"Jesi li ti priest ili ukras?",
	"Mana ti je prazna k'o frižider pred platu.",
	"Šta radiš, bolan? Spavaš?",
	"Pelene se neće same promijeniti.",
	"Žena te zove. Opet.",
	"Kafa ti se ohladila, a i karijera.",
	"Majstore, to se zove heal. Probaj nekad.",
	"Shadow priest? Više k'o sjena od igrača.",
	"Ne brini, paladin će te opet oživjeti.",
	"Tastatura ti je uključena, je li?",
	"Dijete ti bolje igra, a još ne hoda.",
	"Bravo, majstore. Još samo da pogodiš metu.",
}

local MIN_WAIT, MAX_WAIT = 8 * 60, 25 * 60
local nextAt, last

local function isPriest()
	local _, class = UnitClass("player")
	return class == "PRIEST"
end

local function schedule(first)
	local lo, hi = MIN_WAIT, MAX_WAIT
	if first then lo, hi = 3 * 60, 8 * 60 end
	nextAt = GetTime() + math.random(lo, hi)
end

function P.Show()
	local i = math.random(#LINES)
	if i == last then i = i % #LINES + 1 end
	last = i
	local text = LINES[i]
	if RaidNotice_AddMessage and RaidWarningFrame and ChatTypeInfo and ChatTypeInfo["RAID_WARNING"] then
		pcall(RaidNotice_AddMessage, RaidWarningFrame, text, ChatTypeInfo["RAID_WARNING"])
	elseif UIErrorsFrame then
		UIErrorsFrame:AddMessage(text, 1, 0.3, 0.1)
	end
	if PlaySound and SOUNDKIT then
		if SOUNDKIT.RAID_WARNING then pcall(PlaySound, SOUNDKIT.RAID_WARNING, "Master") end
		if SOUNDKIT.READY_CHECK then pcall(PlaySound, SOUNDKIT.READY_CHECK, "Master") end
	end
end

-- /fr spøk       av eller på
-- /fr spøk nå    vis en melding med en gang
function P.Command(arg, say)
	local db = ns.DB
	if arg == "nå" or arg == "na" or arg == "test" then
		P.Show()
		return
	end
	db.prank = db.prank == false
	say("spøkemeldinger for priest: " .. (db.prank and "på" or "av"))
	if db.prank then schedule(true) end
end

local acc = 0
local ev = CreateFrame("Frame")
ev:SetScript("OnUpdate", function(_, elapsed)
	acc = acc + elapsed
	if acc < 5 then return end
	acc = 0
	local db = ns.DB
	if not db or db.prank == false or not isPriest() then return end
	if not nextAt then schedule(true) return end
	if GetTime() < nextAt then return end
	-- Ikke midt i en kamp. Prøv igjen om litt.
	if InCombatLockdown and InCombatLockdown() then
		nextAt = GetTime() + 30
		return
	end
	P.Show()
	schedule(false)
end)
