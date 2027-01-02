-- Abstract Reordered: super KO finish. When a super wins the match, the winner's eyes cut across the screen.
-- ar_wakeup_loop.zss decides (map _ar_sko on the loser) and does the zoom and the dark stage; this only draws.
-- Art: data/AbstractReordered/superko/<n>.sff (n = number in ar_lifebar.lua's FACE table) and band.sff.
-- Built by superko_2026-12-30/build_strips.py. Never call math.random here: it would desync online play.

local DIR = 'data/AbstractReordered/superko/'
local WAIT, SLIDE, HOLD, OUT = 14, 12, 74, 12      -- drawn frames: the KO lands, slide in, stay, slide out
local anims = {}
local t, winner, face = 0, nil, nil
local reported = false

local function load(file, g, i)
	local k = file .. ',' .. g .. ',' .. i
	if anims[k] == nil then
		anims[k] = false
		local f = io.open(DIR .. file .. '.sff', 'rb')
		if f then
			f:close()
			local a = animNew(sffNew(DIR .. file .. '.sff'), g .. ',' .. i .. ', 0,0, -1')
			animSetLocalcoord(a, 1280, 720)
			animSetLayerno(a, 1)
			animUpdate(a)
			anims[k] = a
		end
	end
	return anims[k]
end

local function draw(a, x, y, s, facing)
	if not a then return end
	animSetScale(a, s, s)
	animSetFacing(a, facing)
	animReset(a, {'pos'})
	animAddPos(a, x, y)
	animDraw(a)
	animUpdate(a)
end

local function tick()
	local state = roundState()
	local old = id()
	if state < 2 or t == 0 then
		-- load the art of everyone in the match early, so nothing hitches at the KO
		local loser = nil
		for pn = 1, 4 do
			if player(pn) then
				if state < 2 and arFace and arFace[name()] then load(tostring(arFace[name()]), 0, 0) end
				if state >= 3 and (map('_ar_sko') or 0) > 0 then loser = teamSide() end
			end
		end
		if state < 2 then load('band', 0, 0) load('band', 0, 1) load('band', 1, 0) end
		if loser == 1 or loser == 2 then
			winner, face = 3 - loser, nil
			for _, pn in ipairs({winner, winner + 2}) do
				if not face and player(pn) and alive() and not standby() then
					face = arFace and arFace[name()] or nil
				end
			end
			t = 1
		end
	end
	playerId(old)
	if state < 3 then
		t = 0
		return
	end
	if t == 0 then return end
	t = t + 1
	local f = t - WAIT
	if f < 0 or f > SLIDE + HOLD + OUT then return end
	-- comes in from the winner's side, drifts, leaves on the other side
	local dir = winner == 1 and 1 or -1
	local off
	if f < SLIDE then
		off = -1500 * (1 - f / SLIDE) ^ 2 - 30
	elseif f < SLIDE + HOLD then
		off = -30 + 60 * (f - SLIDE) / HOLD
	else
		off = 30 + 1500 * ((f - SLIDE - HOLD) / OUT) ^ 2
	end
	local x, y = 640 + dir * off, 330 - off * 0.0875       -- the strip is tilted by 5 degrees, so it slides along its own slope
	draw(load('band', 0, winner - 1), x, y, 1, dir)
	if face then draw(load(tostring(face), 0, 0), x + dir * off * 0.5, y - off * 0.5 * 0.0875, 1, dir) end
	if f >= SLIDE and f < SLIDE + HOLD then
		local z = f - SLIDE < 6 and 1.6 - 0.1 * (f - SLIDE) or 1
		draw(load('band', 1, 0), 640, 500, z, 1)
	end
end

if hook and hook.add then
	hook.add('loop', 'arSuperKO', function()
		local ok, err = pcall(tick)
		if not ok and not reported then
			reported = true
			local f = io.open('save/ar_superko_error.txt', 'w')
			if f then
				f:write(tostring(err))
				f:close()
			end
		end
	end)
end
