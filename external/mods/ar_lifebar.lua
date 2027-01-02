-- Abstract Reordered: Burst and the Magic Circuit gauges drawn as part of the lifebar.
-- Each character publishes maps: ar_bhas / ar_bcd (Burst, 0 = ready), ar_mlabel / ar_meter (gauge 0-1000).
-- Art: data/AbstractReordered/lifebar_gauges.sff. Positions are in the lifebar's own 1280x720 space.

local SFF = 'data/AbstractReordered/lifebar_gauges.sff'
local TAB_X, TAB_Y, TAB_W = 156, 135, 296          -- tab under player 1's name
local LAMP_X, LAMP_Y, LAMP_W = 36, 138, 106        -- lamp under "Burst Lv"
local BAR_X, BAR_W = 26, 196                       -- the gauge inside the tab
local PILL_X, PILL_Y, PILL_W = 36, 174, 140        -- tag mode: the TAG tab (art: group 4)
local ORANGE = 5                                   -- group 20 of the gauge art: 1x1 colour pixels

local sff, anims = nil, {}
local reported = false

-- counter hit / Last Stand art (built by build_art.py): 1,0-2 words; 100+n red cut-outs of the bar portraits, half size.
-- FACE: character name -> n. A character missing here gets the shape all portraits share (n = 0).
local FX = 'data/AbstractReordered/ar_fightfx.sff'
local FACE = {
	["Haruhi Suzumiya"] = 1,
	["Black Z2"] = 2,
	["SSJ Vegeta Z2"] = 3,
	["Broly"] = 4,
	["Jotaro Kujo"] = 5,
	["dio"] = 6,
	["Giorno Giovanna"] = 7,
	["Avdul"] = 8,
	["johnny"] = 9,
	["Diavolo"] = 10,
	["Rohan Kishibe"] = 11,
	["Ichigo Kurosaki"] = 12,
	["Kumagawa Misogi"] = 13,
	["kaname madoka"] = 14,
	["Akemi-Homura"] = 15,
	["miki sayaka"] = 16,
	["Kamijou Touma"] = 17,
	["Index (John's Pen)"] = 18,
	["kuroko_s"] = 19,
	["Shana_K"] = 20,
	["Taiga_K"] = 21,
	["Rentaro_K"] = 22,
	["Kuroyukihime_K"] = 23,
	["Emi_K"] = 24,
	["Kirino_K"] = 25,
	["Atsuko Kagari"] = 26,
	["Angel"] = 27,
	["ZSAoko"] = 28,
	["ZSShiki"] = 29,
	["CURE BLACK"] = 30,
	["Alucard"] = 31,
	["Reimu_RP"] = 32,
	["Youmu_RP"] = 33,
	["Mokou_RP"] = 34,
	["Yuuka_RP"] = 35,
	["Sumireko_THIZ"] = 36,
	["Sanae_RP"] = 37,
	["Remilia_RP"] = 38,
	["Sailor Moon"] = 39,
	["Sailor Mercury"] = 40,
	["Panty Anarchy"] = 41,
	["Stocking Anarchy"] = 42,
	["Ryuko Matoi"] = 43,
	["Satsuki Kiryuin"] = 44,
	["Weiss Schnee"] = 45,
	["Batman"] = 46,
	["Shin Akuma"] = 47,
	["Alex"] = 48,
	["Terry Bogard"] = 49,
	["Iori Yagami"] = 50,
	["Akira Kazama"] = 51,
	["sol"] = 52,
	["Makunouchi Ippo"] = 53,
	["Ragna"] = 54,
	["Hazama"] = 55,
	["Bullet"] = 56,
	["Izayoi"] = 57,
	["Mario"] = 58,
	["Luigi"] = 59,
	["Sonic"] = 60,
	["Shadow"] = 61,
	["Osaka"] = 62,
	["BattlerBeatrice"] = 63,
	["Diana Cavendish"] = 64}
arFace = FACE      -- also read by ar_superko.lua
local NO_TAG_FACE = {}      -- characters without 9000,26 (none now)
local fx, fxAnims = nil, {}
local beat = {0, 0}

local function fxAnim(g, i, key)
	local k = g .. ',' .. i .. ',' .. key
	if fxAnims[k] == nil then
		local a = animNew(fx, g .. ',' .. i .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetLayerno(a, 1)
		animUpdate(a)
		fxAnims[k] = a
	end
	return fxAnims[k]
end

local function anim(g, i, key)
	local k = g .. ',' .. i .. ',' .. key
	if anims[k] == nil then
		sff = sff or sffNew(SFF)
		local a = animNew(sff, g .. ',' .. i .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetLayerno(a, 1)
		animUpdate(a)
		anims[k] = a
	end
	return anims[k]
end

local function draw(a, x, y, s, clip)
	animSetScale(a, s, s)
	if clip then animSetWindow(a, clip[1], clip[2], clip[3], clip[4]) end
	animReset(a, {'pos'})
	animAddPos(a, x, y)
	animDraw(a)
	animUpdate(a)
end

-- what each of the two players publishes
local function read(pn)
	if not player(pn) then return nil end
	if numPartner() > 0 then
		-- tag: show whoever is out for this side; other team modes use other lifebar layouts
		if teamMode() ~= 'tag' then return nil end
		if standby() then
			if not player(pn + 2) or standby() then return nil end
		end
	end
	local tag = nil
	if numPartner() > 0 then
		tag = {assist = map('_ar_assistcd') or 0, assistMax = map('_ar_assistmax') or 0,
			ready = (map('_ar_ready') or 0) > 0, queued = (map('_ar_queued') or 0) > 0}
	end
	return {
		name = name(), alive = life() > 0,
		cntT = map('_ar_cntt') or 0, cntBig = (map('_ar_cntbig') or 0) > 0,
		last = (map('_ar_last') or 0) > 0, lastT = map('_ar_lastt') or 0,
		tag = tag,
		dbgSeen = map('ar_dbg_seen') or 0, dbgInfo = map('ar_dbg_info') or 0,
		burst = (map('ar_bhas') or 0) > 0, cd = (map('_ar_burstused') or 0) > 0 and 4500 or 0,
		label = math.floor(map('ar_mlabel') or 0), meter = map('ar_meter') or 0, meter2 = map('ar_meter2') or 0,
		w = screenWidth(), h = screenHeight(),
	}
end

local boxes = {}
local function box(colour, x, y, w, h, key)
	local a = boxes[colour .. key]
	if not a then
		sff = sff or sffNew(SFF)
		a = animNew(sff, '20,' .. colour .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetLayerno(a, 1)
		animUpdate(a)
		boxes[colour .. key] = a
	end
	animSetScale(a, w, h)
	animReset(a, {'pos'})
	animAddPos(a, x, y)
	animDraw(a)
	animUpdate(a)
end

-- a tab in the Burst lamp's style: lit when usable, with a line filling along the bottom while it recharges
local function pill(base, side, ok, left, total, x, y, s)
	draw(anim(4, base + (side - 1) * 2 + (ok and 0 or 1), side), x, y, s)
	if not ok and left > 0 then
		local fill = math.max(0, 1 - left / math.max(1, total))
		local full = (PILL_W - 36) * s
		local from = x + 18 * s
		if side == 2 then from = from + full * (1 - fill) end
		if fill > 0 then box(ORANGE, from, y + 25 * s, full * fill, 3 * s, side .. 'bar' .. base) end
	end
end

-- the words slam in, hold, then slide out
local function slam(t, total)
	local age = total - t
	if age < 6 then return 1.7 - 0.7 * age / 6 end
	return 1
end

local function tick()
	local state = roundState()
	fx = fx or sffNew(FX)      -- loaded with the first round intro, not in the middle of a fight
	if state < 2 or state > 3 then return end
	local old = id()
	local p = {read(1), read(2)}
	playerId(old)
	for side = 1, 2 do
		local d = p[side]
		if d then
			-- matches run at the stage's shape: the lifebar is shrunk to fit the visible width
			local aspect = (d.h and d.h > 0) and d.w / d.h or 16 / 9
			local s = math.min(1, 720 * aspect / 1280)
			local left = (1280 - 1280 * s) / 2
			local function place(x, w)
				if side == 2 then x = 1280 - x - w end
				return left + x * s
			end
			-- Last Stand: the portrait pulses red, about twice a second
			if d.last and d.alive then
				beat[side] = beat[side] + 1
				local n = FACE[d.name] or 0
				if not (d.tag and NO_TAG_FACE[n]) then
					local a = fxAnim(100 + n, (d.tag and 2 or 0) + side - 1, side)
					local k = math.floor(20 + 150 * (0.5 - 0.5 * math.cos(beat[side] * 2 * math.pi / 32)))
					animSetAlpha(a, k, 256 - k)
					draw(a, side == 1 and left or left + 735 * s, 0, 2 * s)
				end
			else
				beat[side] = 0
			end
			if d.lastT > 0 then
				local z = slam(d.lastT, 110) * s
				draw(fxAnim(1, 2, side), left + (side == 1 and 250 or 1030) * s, 225 * s, z)
			end
			-- counter hit: shown on the side of the player who landed it
			if d.cntT > 0 then
				local z = slam(d.cntT, 55) * (d.cntBig and 1 or 0.7) * s
				draw(fxAnim(1, d.cntBig and 1 or 0, side), left + (side == 1 and 1030 or 250) * s, 330 * s, z)
			end
			if d.tag then
				local tg = d.tag
				local first = place(PILL_X, PILL_W)
				pill(12, side, tg.ready and tg.assist <= 0, tg.assist, tg.assistMax, first, PILL_Y * s, s)
				if tg.queued then
					draw(anim(4, 9 + side, side), first, (PILL_Y + 36) * s, s)
				end
			end
			if d.dbgSeen > 0 then
				-- temporary: why Yang's 5 bar super does or does not come out
				local ts = motif.title_info.textinput.TextSpriteData
				local power, state = math.floor(d.dbgInfo / 100000), math.floor(d.dbgInfo % 100000)
				textImgReset(ts)
				pcall(textImgSetPos, ts, side == 1 and 60 or 700, 260)
				pcall(textImgSetScale, ts, 0.6, 0.6)
				pcall(textImgSetLayerno, ts, 2)
				textImgSetText(ts, 'DRAGON INPUT SEEN  meter ' .. power .. '  move ' .. state)
				textImgDraw(ts)
				textImgReset(ts)
				pcall(textImgSetLayerno, ts, 0)
			end
			if d.burst then
				draw(anim(1, (side - 1) * 2 + (d.cd <= 0 and 0 or 1), side), place(LAMP_X, LAMP_W), LAMP_Y * s, s)
			end
			if d.label > 0 then
				local x, y = place(TAB_X, TAB_W), TAB_Y * s
				local image = (d.label - 1) * 2 + (side - 1)
				draw(anim(2, image, side), x, y, s)
				local ratio = math.max(0, math.min(1, d.meter / 1000))
				if d.label == 44 then
					-- Battler and Beatrice: blue half (his) from the near end, red half (hers) from the middle
					for k, part in ipairs({{0, math.min(0.5, ratio)}, {0.5, math.max(0, math.min(0.5, d.meter2 / 1000))}}) do
						if part[2] > 0 then
							local x1, x2
							if side == 1 then
								x1 = x + (BAR_X + BAR_W * part[1]) * s
								x2 = x1 + BAR_W * part[2] * s
							else
								x2 = x + (TAB_W - BAR_X - BAR_W * part[1]) * s
								x1 = x2 - BAR_W * part[2] * s
							end
							draw(anim(3, image, side .. 'half' .. k), x, y, s, {math.floor(x1), math.floor(y), math.ceil(x2), math.ceil(y + 31 * s)})
						end
					end
				elseif ratio > 0 then
					local x1, x2
					if side == 1 then
						x1 = x + BAR_X * s
						x2 = x1 + BAR_W * ratio * s
					else
						x2 = x + (TAB_W - BAR_X) * s
						x1 = x2 - BAR_W * ratio * s
					end
					draw(anim(3, image, side), x, y, s, {math.floor(x1), math.floor(y), math.ceil(x2), math.ceil(y + 31 * s)})
				end
			end
		end
	end
end

if hook and hook.add then
	hook.add('loop', 'arLifebarGauges', function()
		local ok, err = pcall(tick)
		if not ok and not reported then
			reported = true
			local f = io.open('save/ar_lifebar_error.txt', 'w')
			if f then
				f:write(tostring(err))
				f:close()
			end
		end
	end)
end
