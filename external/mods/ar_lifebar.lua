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
		tag = tag,
		dbgSeen = map('ar_dbg_seen') or 0, dbgInfo = map('ar_dbg_info') or 0,
		burst = (map('ar_bhas') or 0) > 0, cd = (map('_ar_burstused') or 0) > 0 and 4500 or map('ar_bcd') or 0,
		label = math.floor(map('ar_mlabel') or 0), meter = map('ar_meter') or 0,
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

local function tick()
	local state = roundState()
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
				if ratio > 0 then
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
