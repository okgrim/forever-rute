-- Planner.lua: ordner stoppene i en rekkefølge med kortest mulig gangvei.
local ADDON, ns = ...
local P = {}
ns.Planner = P

local dist = ns.Data.dist

-- NPC-stopp (hent/lever) innenfor denne avstanden gjøres før alt annet.
-- Da har du alle questene med deg før du går ut for å løse dem.
local HUB = 200

local function key(s) return s.kind .. ":" .. s.questID end
P.Key = key

-- 2-opt på route[from..#route] med fast startpunkt (ax, ay).
local function twoOpt(route, from, ax, ay)
	local m = #route
	if m - from < 1 then return end
	local function px(i)
		if i < from then return ax, ay end
		return route[i].wx, route[i].wy
	end
	local improved, passes = true, 0
	while improved and passes < 25 do
		improved = false
		passes = passes + 1
		for i = from, m - 1 do
			for j = i + 1, m do
				local ax1, ay1 = px(i - 1)
				local bx, by = px(i)
				local cx, cy = px(j)
				local before = dist(ax1, ay1, bx, by)
				local after = dist(ax1, ay1, cx, cy)
				if j < m then
					local dx, dy = px(j + 1)
					before = before + dist(cx, cy, dx, dy)
					after = after + dist(bx, by, dx, dy)
				end
				if after + 0.5 < before then
					local lo, hi = i, j
					while lo < hi do
						route[lo], route[hi] = route[hi], route[lo]
						lo, hi = lo + 1, hi - 1
					end
					improved = true
				end
			end
		end
	end
end

local function plan(player, list, forced)
	local cand = {}
	for i, s in ipairs(list) do cand[i] = s end
	local route = {}
	local cx, cy = player.wx, player.wy
	local function take(i)
		local s = table.remove(cand, i)
		route[#route + 1] = s
		cx, cy = s.wx, s.wy
	end

	if forced then
		for i, s in ipairs(cand) do
			if s == forced then take(i) break end
		end
	end

	-- Fase 1: hent og lever hos NPC-er i nærheten.
	while true do
		local bi, bd
		for i, s in ipairs(cand) do
			if s.kind ~= "objective" then
				local d = dist(cx, cy, s.wx, s.wy)
				if d <= HUB and (not bd or d < bd) then bi, bd = i, d end
			end
		end
		if not bi then break end
		take(bi)
	end
	local fixed = #route
	local ax, ay = cx, cy

	-- Fase 2: nærmeste nabo, så 2-opt.
	while #cand > 0 do
		local bi, bd
		for i, s in ipairs(cand) do
			local d = dist(cx, cy, s.wx, s.wy)
			if not bd or d < bd then bi, bd = i, d end
		end
		take(bi)
	end
	twoOpt(route, fixed + 1, ax, ay)
	return route
end

-- Returnerer rute (ordnet) og listen over stopp som er lagt til side, med grunn.
function P.Build(player, stops, opts, keepKey)
	local level = UnitLevel("player") or 1
	local cand, later = {}, {}
	for _, s in ipairs(stops) do
		local reason
		if not s.wx then
			reason = "ukjent sted"
		elseif s.cont ~= player.cont then
			reason = "annet kontinent"
		elseif s.kind ~= "turnin" and (s.level or 0) > level + opts.maxOver then
			reason = "nivå " .. s.level
		elseif s.kind ~= "turnin" and s.group and not opts.group then
			reason = "gruppe"
		elseif s.kind == "pickup" and opts.logFull then
			reason = "loggen er full"
		elseif opts.skip and opts.skip[s.questID] then
			reason = "hoppet over"
		elseif s.kind == "pickup" and opts.autoSkip and opts.autoSkip[s.questID] then
			reason = "tilbys ikke"
		elseif s.kind ~= "turnin" and s.lib and s.lib.t == 5 and not opts.group then
			reason = "instans"
		elseif s.kind == "pickup" and s.lib and s.lib.t == 4 and not opts.all then
			reason = "kan droppes"
		end
		s.reason = reason
		if reason then later[#later + 1] = s else cand[#cand + 1] = s end
	end

	local route = plan(player, cand)

	-- Hold på forrige første stopp hvis det ikke er klart dårligere. Hindrer at pilen hopper.
	if keepKey and route[1] and key(route[1]) ~= keepKey then
		for _, s in ipairs(route) do
			if key(s) == keepKey then
				local dKeep = dist(player.wx, player.wy, s.wx, s.wy)
				local dNew = dist(player.wx, player.wy, route[1].wx, route[1].wy)
				if dKeep <= dNew * 1.6 + 40 then
					route = plan(player, cand, s)
				end
				break
			end
		end
	end

	local total, px, py = 0, player.wx, player.wy
	for _, s in ipairs(route) do
		total = total + dist(px, py, s.wx, s.wy)
		px, py = s.wx, s.wy
	end
	return route, later, total
end
