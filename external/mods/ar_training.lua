-- Abstract Reordered: training mode damage display (anime fighter style) for player 1's hits on player 2.
-- Damage is measured from player 2's life every frame, so throws, drains and cinematic supers all count.
-- Everything runs inside pcall so a problem here can never stop a match.

local D = {scale = 1, last = 0, combo = 0, max = 0, hits = 0, maxhits = 0, life = nil, inCombo = false, idle = 0}

local function tick()
	local oldid = id()
	if not player(2) then return end
	local lifeNow, lifeTop, hurt = life(), lifeMax(), (moveType() == 'H')
	local count = 0
	local okm, sc = pcall(map, '_ar_scale')
	if player(1) then
		local ok, c = pcall(comboCount)
		if ok and c then count = c end
	end
	playerId(oldid)

	if okm and tonumber(sc) and hurt and sc > 0 then D.scale = sc end
	if D.life ~= nil and lifeNow < D.life then
		local dmg = D.life - lifeNow
		if not D.inCombo then
			D.inCombo, D.combo, D.hits, D.scale = true, 0, 0, 1
		end
		D.last = dmg
		D.combo = D.combo + dmg
		D.hits = D.hits + 1
		if D.combo > D.max then D.max = D.combo end
		D.idle = 0
	end
	D.life = lifeNow
	if D.inCombo then
		if count > D.hits then D.hits = count end
		if D.hits > D.maxhits then D.maxhits = D.hits end
		if hurt then
			D.idle = 0
		else
			D.idle = D.idle + 1
			if D.idle > 2 then D.inCombo = false end
		end
	end

	if menu == nil or (menu.damageinfo or 1) ~= 1 then return end
	local pct = 0
	if lifeTop and lifeTop > 0 then pct = math.floor(D.combo * 1000 / lifeTop + 0.5) / 10 end
	local text = string.format('DAMAGE      %d\nCOMBO       %d  (%.1f%%)\nHITS        %d\nSCALING     %d%%\nMAX DAMAGE  %d\nMAX HITS    %d',
		D.last, D.combo, pct, D.hits, math.floor(D.scale * 100 + 0.5), D.max, D.maxhits)
	local ts = motif.title_info.connecting.TextSpriteData
	textImgReset(ts)
	-- matches run at the stage's own shape (often 4:3), which cuts the sides off the 1280x720 menu space:
	-- start from the edge that is really visible
	local aspect = 4 / 3
	local ok, w, h = pcall(function() return screenWidth(), screenHeight() end)
	if ok and tonumber(w) and tonumber(h) and h > 0 then aspect = w / h end
	local left = math.max(0, (1280 - 720 * aspect) / 2)
	pcall(textImgSetPos, ts, math.floor(left) + 24, 215)
	pcall(textImgSetScale, ts, 1.5, 1.5)
	pcall(textImgSetLayerno, ts, 1)
	textImgSetText(ts, text)
	textImgDraw(ts)
	textImgReset(ts)
	pcall(textImgSetLayerno, ts, 0)
end

local function clear()
	D.last, D.combo, D.max, D.hits, D.maxhits, D.life, D.inCombo, D.idle, D.scale = 0, 0, 0, 0, 0, nil, false, 0, 1
end

if hook and hook.add then
	hook.add('loop#training', 'arTrainingDamage', function()
		pcall(tick)
	end)
	hook.add('start.postMatch', 'arTrainingDamageReset', function()
		pcall(clear)
		return nil
	end)
end
