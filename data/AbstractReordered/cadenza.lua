--;===========================================================
--; Abstract Reordered: Melty Blood Act Cadenza style select screen
--; Draws each character's big art (slides in on every cursor move), the bios (P1 ticker on top
--; scrolling left, P2 ticker on the bottom scrolling right) and name plates, swaps the grid
--; portraits for the custom ones, and holds the character sprite back until a character is
--; picked, then slides it in, and plays the picked character's win voice. Art lives in cadenza.sff (generated). Characters not listed below
--; keep their own portraits and simply show no art/bio.
--;===========================================================
local AR = {}
AR.vphdLua = false  -- 2026-11-29: every roster character carries its own bar portrait as sprite 9000,25; true draws cadenza 7470/7471 over it
AR.vphd = true   -- V-HD Bars lifebar (data/AbstractReordered/vphd): characters listed with vphd = true in AR.data get the new portrait


-- character folder name (lower case) -> sprite index in cadenza.sff and sprite widths
AR.data = {
	['haruhi_ar'] = {n = 0, plate_w = 227, bio_w = 2079, q = 7, win = {180, 2, vphd = true}, vphd = true},
	['ichigo_ar'] = {n = 1, plate_w = 197, bio_w = 1849, q = 4, win = {10, 40, vphd = true}, art_y = 700},
	['homura_ar'] = {n = 2, plate_w = 229, bio_w = 1794, q = 3, win = {5, 11}, vphd = true},
	['broly_ar'] = {n = 3, plate_w = 183, bio_w = 1643, q = 16, win = {3, 14}, vphd = true},
	['kuroko_ar'] = {n = 4, plate_w = 184, bio_w = 1797, q = 3, win = {9, 0}, vphd = true},
	['meisaku_ar'] = {n = 5, plate_w = 313, bio_w = 1624, q = 29, win = {181, 1}, vphd = true},
	['homer_ar'] = {n = 6, plate_w = 323, bio_w = 1631, q = 0, win = {0, 9}},
	['stocking_ar'] = {n = 7, plate_w = 281, bio_w = 1604, q = 3, win = {181, 0}, vphd = true},
	['sailor_mercury_ar'] = {n = 8, plate_w = 324, bio_w = 1554, q = 9, win = {181, 10}, vphd = true},
	['cureblack_ar'] = {n = 9, plate_w = 318, bio_w = 1567, q = 3, win = {0, 64}, vphd = true},
	['aoko_ar'] = {n = 10, plate_w = 189, bio_w = 1579, q = 13, win = {181, 0}, vphd = true},
	['jotaro_ar'] = {n = 11, plate_w = 234, bio_w = 1707, q = 3, win = {181, 0}, vphd = true},
	['ippo_ar'] = {n = 12, plate_w = 236, bio_w = 1531, q = 3, win = {0, 5}, vphd = true},
	['saber_ar'] = {n = 13, plate_w = 186, bio_w = 1834, q = 3, win = {3, 0}, vphd = true},
	['kamijo_ar'] = {n = 15, plate_w = 193, bio_w = 2122, q = 3, win = {180, 0}, vphd = true},
	['gokublack_ar'] = {n = 16, plate_w = 317, bio_w = 1889, q = 40, win = {181, 0}, vphd = true},
	['vegeta_ar'] = {n = 17, plate_w = 184, bio_w = 1798, q = 40, win = {181, 0}, vphd = true},
	['madoka_ar'] = {n = 18, plate_w = 236, bio_w = 1992, q = 3, win = {10, 0}, vphd = true},
	['sayaka_ar'] = {n = 19, plate_w = 235, bio_w = 1845, q = 3, win = {10, 0}, vphd = true},
	['sol_ar'] = {n = 20, plate_w = 316, bio_w = 1859, q = 3, win = {181, 0}, vphd = true},
	['panty_ar'] = {n = 21, plate_w = 189, bio_w = 1827, q = 30, win = {181, 0}, vphd = true},
	['shiki_ar'] = {n = 22, plate_w = 189, bio_w = 1841, q = 16, win = {181, 0}, vphd = true},
	['taiga_ar'] = {n = 23, plate_w = 189, bio_w = 1658, q = 8, win = {180, 0}, vphd = true},
	['kumagawa_ar'] = {n = 24, plate_w = 226, bio_w = 1595, q = 3, win = {180, 0}, vphd = true},
	['saitama_ar'] = {n = 25, plate_w = 192, bio_w = 1844, q = 3, win = {190, 0}, vphd = true},
	['gran_ar'] = {n = 26, plate_w = 146, bio_w = 1896, q = 3, win = {181, 0}},
	['dio_ar'] = {n = 27, plate_w = 314, bio_w = 1938, q = 3, win = {181, 0}, vphd = true},
	['ryuko_ar'] = {n = 28, plate_w = 159, bio_w = 1753, q = 3, win = {181, 0}, vphd = true},
	['satsuki_ar'] = {n = 29, plate_w = 238, bio_w = 1876, q = 3, win = {181, 0}, vphd = true},
	['sailor_moon_ar'] = {n = 30, plate_w = 330, bio_w = 1727, q = 3, win = {181, 10}, vphd = true},
	['lilith_ar'] = {n = 31, plate_w = 146, bio_w = 1904, q = 3, win = {181, 0}, vphd = true},
	['yoruichi_ar'] = {n = 32, plate_w = 238, bio_w = 2000, q = 3, win = {181, 0}},
	['nicenature_ar'] = {n = 33, plate_w = 330, bio_w = 1378, q = 3, win = {181, 0}, vphd = true},
	['mitsuru_ar'] = {n = 34, plate_w = 192, bio_w = 2069, q = 3, win = {181, 0}, vphd = true},
	['giorno_ar'] = {n = 35, plate_w = 316, bio_w = 2087, q = 3, win = {181, 0}, vphd = true},
	['weiss_ar'] = {n = 36, plate_w = 328, bio_w = 2211, q = 3, win = {181, 0}, vphd = true},
	['shana_ar'] = {n = 37, plate_w = 146, bio_w = 2031, q = 3, win = {181, 0}, vphd = true},
	['rentaro_ar'] = {n = 38, plate_w = 238, bio_w = 2056, q = 3, win = {181, 0}, vphd = true},
	['batman_ar'] = {n = 39, plate_w = 238, bio_w = 2055, q = 3, win = {181, 0}, vphd = true},
	['yang_ar'] = {n = 40, plate_w = 328, bio_w = 1984, q = 3, win = {181, 0}, vphd = true},
	['johnny_ar'] = {n = 41, plate_w = 316, bio_w = 2280, q = 3, win = {181, 0}, vphd = true},
	['alucard_ar'] = {n = 42, plate_w = 238, bio_w = 1556, q = 3, win = {181, 0}, vphd = true},
	['ryu_ar'] = {n = 43, plate_w = 146, bio_w = 1738, q = 3, win = {181, 0}, vphd = true},
	['akira_ar'] = {n = 44, plate_w = 171, bio_w = 1771, q = 3, win = {181, 0}, vphd = true},
	['angel_ar'] = {n = 45, plate_w = 192, bio_w = 1651, q = 3, win = {181, 0}, vphd = true},
	['terry_ar'] = {n = 46, plate_w = 328, bio_w = 1762, q = 3, win = {181, 0}, vphd = true},
	['alex_ar'] = {n = 47, plate_w = 238, bio_w = 1814, q = 3, win = {181, 0}, vphd = true},
	['ash_ar'] = {n = 48, plate_w = 328, bio_w = 1717, q = 3, win = {181, 0}, vphd = true},
	['youmu_ar'] = {n = 49, plate_w = 202, bio_w = 2007, q = 3, win = {181, 0}, vphd = true},
	['iori_ar'] = {n = 50, plate_w = 146, bio_w = 1920, q = 3, win = {181, 0}, vphd = true},
	['rose_ar'] = {n = 51, plate_w = 146, bio_w = 1567, q = 3, win = {181, 0}, vphd = true},
	['kuroyukihime_ar'] = {n = 52, plate_w = 174, bio_w = 2048, q = 3, win = {181, 0}, vphd = true},
	['mokou_ar'] = {n = 53, plate_w = 247, bio_w = 1530, q = 3, vphd = true},
	['yuuka_ar'] = {n = 54, plate_w = 192, bio_w = 1685, q = 3, vphd = true},
	['reimu_ar'] = {n = 14, plate_w = 192, bio_w = 1741, q = 40, vphd = true},
	['eri_ar'] = {n = 55, plate_w = 192, bio_w = 1325, q = 3, vphd = true},
	['avdol_ar'] = {n = 56, plate_w = 328, bio_w = 1655, q = 3, vphd = true},
	['gohan_ar'] = {n = 57, plate_w = 146, bio_w = 1829, q = 3, vphd = true},
	['piccolo_ar'] = {n = 58, plate_w = 192, bio_w = 1659, q = 3, vphd = true},
	['akuma_ar'] = {n = 59, plate_w = 147, bio_w = 1513, q = 3, vphd = true},
	['goku_ar'] = {n = 60, plate_w = 146, bio_w = 1674, q = 3, vphd = true},
	['index_ar'] = {n = 61, plate_w = 284, bio_w = 2157, q = 3, vphd = true},
	['sumireko_ar'] = {n = 62, plate_w = 238, bio_w = 1753, q = 3, vphd = true},
	['sanae_ar'] = {n = 63, plate_w = 238, bio_w = 1841, q = 3, vphd = true},
	['remilia_ar'] = {n = 64, plate_w = 316, bio_w = 1727, q = 3, vphd = true},
	['ragna_ar'] = {n = 65, plate_w = 268, bio_w = 1344, q = 3, vphd = true},
	['hazama_ar'] = {n = 66, plate_w = 103, bio_w = 1251, q = 3, vphd = true},
	['bullet_ar'] = {n = 67, plate_w = 192, bio_w = 1264, q = 3, vphd = true},
	['izayoi_ar'] = {n = 68, plate_w = 192, bio_w = 1358, q = 3, vphd = true},
	['diavolo_ar'] = {n = 70, plate_w = 238, bio_w = 1217, q = 3, vphd = true},
	['rohan_ar'] = {n = 71, plate_w = 192, bio_w = 1324, q = 3, vphd = true},
	['mario_ar'] = {n = 72, plate_w = 146, bio_w = 1302, q = 3, vphd = true},
	['osaka_ar'] = {n = 73, plate_w = 276, bio_w = 1464, q = 3, vphd = true},
	['luigi_ar'] = {n = 74, plate_w = 192, bio_w = 1420, q = 3, vphd = true},
	['sonic_ar'] = {n = 75, plate_w = 192, bio_w = 1105, q = 3, vphd = true},
	['shadow_ar'] = {n = 76, plate_w = 192, bio_w = 1074, q = 3, vphd = true},
	['emi_ar'] = {n = 77, plate_w = 192, bio_w = 1381, q = 3, vphd = true},
	['kirino_ar'] = {n = 78, plate_w = 192, bio_w = 1473, q = 3, vphd = true},
	['akko_ar'] = {n = 79, plate_w = 330, bio_w = 1439, q = 3, vphd = true},
	['battlerbeatrice_ar'] = {n = 80, plate_w = 328, bio_w = 1657, q = 3, vphd = true},
	['diana_ar'] = {n = 81, plate_w = 316, bio_w = 1713, q = 3, vphd = true},
}
AR.random = {n = 99, plate_w = 185, bio_w = 758}
AR.timeW = 169

AR.sffPath = 'data/AbstractReordered/cadenza.sff'
AR.artX = {330, 950}         -- big art bottom-centre, P1 / P2
AR.artY = 610
AR.artSlide = 380            -- how far the big art slides in from (pixels)
AR.artTime = 14              -- frames
AR.bioY = {16, 703}          -- P1 ticker (top), P2 ticker (bottom)
AR.bioDir = {-1, 1}          -- P1 scrolls left, P2 scrolls right
AR.bioSpeed = 2.5
AR.bioGap = 160
AR.plateY = 598
AR.spriteSlide = 460         -- the sprite slides in from off-screen once the character is picked
AR.spriteTime = 16
AR.timedModes = {'arcade', 'teamarcade', 'versus', 'teamversus', 'versuscoop'}   -- modes with a select time limit

local sff = nil
local anims = {}
local portraitAnims = {}
local wrapped = false
local st = {}                -- per side: ref, artT, bioX, picked, spriteT
for side = 1, 2 do
	st[side] = {ref = nil, artT = 0, bioX = 0, picked = false, spriteT = 0}
end
local facePos = {}           -- face positions as written in system.def
local defaultSnd = {}        -- select.snd as written in system.def (for characters without a win voice)

local function active()
	return motif ~= nil and motif.def ~= nil and motif.def:lower():find('abstractreordered') ~= nil
end

local function easeOut(t)
	t = math.min(1, math.max(0, t))
	return 1 - (1 - t) ^ 3
end

local function anim(g, i, layerno)
	local k = g .. ',' .. i .. ',' .. (layerno or 0)
	if anims[k] == nil then
		if sff == nil then
			sff = sffNew(AR.sffPath)
		end
		local a = animNew(sff, g .. ',' .. i .. ', 0,0, -1')
		animSetLocalcoord(a, motif.info.localcoord[1], motif.info.localcoord[2])
		animSetScale(a, 1, 1)
		animSetLayerno(a, layerno or 0)
		animUpdate(a)
		anims[k] = a
	end
	return anims[k]
end

local function keyOf(ch)
	if ch == nil or ch.char == nil then
		return nil
	end
	if ch.char == 'randomselect' then
		return 'randomselect'
	end
	local s = tostring(ch.char):gsub('\\', '/'):match('^[^/]+') or ''
	return (s:gsub('%.def$', '')):lower()
end

local function entryOf(ref)
	if ref == nil then
		return nil
	end
	local k = keyOf(main.t_selChars[ref + 1])
	if k == 'randomselect' then
		return AR.random, true
	end
	return AR.data[k], false
end

-- coming-soon slots: a 'skipslot' line in select.def is drawn as a framed black silhouette (cadenza.sff 7400,98)
function AR.addComingSoon(list)
	local bgItem, porItem
	for _, item in ipairs(list) do
		if bgItem == nil and item.anim == motif.select_info.cell.bg.AnimData then bgItem = item end
		if porItem == nil and portraitAnims[item.anim] then porItem = item end
	end
	if bgItem == nil or porItem == nil then
		return
	end
	local cols = motif.select_info.columns
	for row = 1, motif.select_info.rows do
		for col = 1, cols do
			local g = main.t_selGrid[(row - 1) * cols + col]
			local ch = g and g.chars and g.chars[1] and main.t_selChars[g.chars[1]]
			local cfg = motif.select_info.cell[(col - 1) .. '-' .. (row - 1)]
			if ch and ch.skip == 1 and not (cfg ~= nil and cfg.skip) then   -- not the stagger gaps (cell.6-1 / 6-3 skip)
				local t = start.t_grid[row][col]
				local bg, por = {}, {}
				for k, v in pairs(bgItem) do bg[k] = v end
				for k, v in pairs(porItem) do por[k] = v end
				bg.x = motif.select_info.pos[1] + t.x
				bg.y = motif.select_info.pos[2] + t.y
				por.anim = AR.comingSoonAnim or anim(7400, 98)
				AR.comingSoonAnim = por.anim
				por.scale = {0.735, 0.787}
				por.x = bg.x + motif.select_info.portrait.offset[1]
				por.y = bg.y + motif.select_info.portrait.offset[2]
				table.insert(list, bg)
				table.insert(list, por)
			end
		end
	end
end

AR.silhouette = {}   -- characters that have no select art yet
-- swap grid portraits for the custom ones (drawn at their own size)
local function swapPortraits()
	if not wrapped then
		local orig = start.updateDrawList
		start.updateDrawList = function(...)
			local list = orig(...)
			for _, item in ipairs(list) do
				if portraitAnims[item.anim] then
					item.scale = {0.735, 0.787}   -- same as cell.bg, so the white frame shows on all four sides
				end
			end
			pcall(AR.addComingSoon, list)
			return list
		end
		wrapped = true
	end
	local changed = false
	for _, ch in ipairs(main.t_selChars) do
		if not ch.ar_portrait and ch.char ~= nil then
			local d = AR.data[keyOf(ch)]
			if d == nil and AR.silhouette[keyOf(ch)] then
				local a = anim(7400, 98)
				ch.cell_data = a
				ch.cell_data_ready = true
				ch.ar_portrait = true
				portraitAnims[a] = true
				changed = true
			end
			if d ~= nil then
				local a = anim(7400, d.n)
				ch.cell_data = a
				ch.cell_data_ready = true
				ch.ar_portrait = true
				portraitAnims[a] = true
				changed = true
			end
		end
	end
	if changed then
		start.needUpdateDrawList = true
	end
end

local function sides()
	local t = {1}
	if main.selectMenu ~= nil and main.selectMenu[2] and start.c[2] ~= nil then
		table.insert(t, 2)
	end
	return t
end

-- true once this side has picked a character (palette menu open or selection done)
local function picked(side)
	local p = start.p[side]
	if p == nil then
		return false
	end
	if p.selEnd then
		return true
	end
	for _, v in ipairs(p.t_selCmd or {}) do
		if (v.selectState or 0) > 0 then
			return true
		end
	end
	return false
end

-- the engine draws the sprite at face.pos + face.offset: hide it until picked, then slide it in
local function placeSprite(side)
	local f = motif.select_info['p' .. side].face
	if f == nil or f.pos == nil then
		return
	end
	if facePos[side] == nil then
		facePos[side] = {f.pos[1], f.pos[2]}
	end
	local s = st[side]
	local now = picked(side)
	if now and not s.picked then
		s.spriteT = 0
	end
	s.picked = now
	if not now then
		f.pos[1], f.pos[2] = facePos[side][1], facePos[side][2] + 3000
		return
	end
	s.spriteT = s.spriteT + 1
	local dir = side == 1 and -1 or 1
	f.pos[1] = facePos[side][1] + dir * AR.spriteSlide * (1 - easeOut(s.spriteT / AR.spriteTime))
	f.pos[2] = facePos[side][2]
end

local function drawBio(side, d)
	local s = st[side]
	local a = anim(7800, d.n)
	local span = d.bio_w + AR.bioGap
	s.bioX = s.bioX + AR.bioDir[side] * AR.bioSpeed
	if s.bioX < -span then
		s.bioX = s.bioX + span
	elseif s.bioX > 0 then
		s.bioX = s.bioX - span
	end
	-- tile the strip across the screen so the ticker never runs dry
	local x = s.bioX
	while x < 1280 do
		main.f_animPosDraw(a, x, AR.bioY[side], 1)
		x = x + span
	end
end

-- rare select screen music: 1 in 10 visits play this instead of the normal select track
AR.rareSelectBgm = 'sound/SevenRingsInHand_Vocals.mp3'
AR.rareSelectChance = 10
AR.selFrames = 0
-- own dice, not math.random: that one is the engine's synced generator, and both PCs must use it equally often online
AR.dice = 0
pcall(function() AR.dice = os.time() end)

local function rollSelectMusic()
	AR.dice = (AR.dice * 16807 + 11) % 2147483647
	if AR.dice % AR.rareSelectChance == 0 then
		pcall(playBgm, {bgm = AR.rareSelectBgm, loop = 1, interrupt = true})
	end
end

hook.add('main.menu.loop', 'abstractReorderedSelectMusic', function()
	AR.selFrames = 0
end)

local function scaled(g, i, s)
	local a = anim(g, i, 0)
	animSetScale(a, s, s)
	animUpdate(a)
	return a
end

-- Persona-style main menu: static, stripe panel, a pair of characters per mode, baked labels (p4_select_art.make_menu)
AR.menuLabels = {['1P VS 2P'] = 0, ['ARCADE'] = 1, ['Audio Settings'] = 2, ['BACK'] = 3, ['BOSS RUSH'] = 36, ['Back'] = 4, ['Button Config'] = 5, ['CHALLENGE'] = 6, ['CPU MATCH'] = 7, ['Character Change'] = 8, ['Command List'] = 9, ['Continue'] = 10, ['Default Values'] = 11, ['EXIT'] = 12, ['Engine Settings'] = 13, ['Exit'] = 14, ['Game Settings'] = 15, ['Input Settings'] = 16, ['Netplay Settings'] = 17, ['ONLINE LOBBY'] = 18, ['PATCH NOTES'] = 37, ['OPTIONS'] = 19, ['QUICK MATCH'] = 20, ['REPLAYS'] = 21, ['Return Without Saving'] = 22, ['SINGLE MODE'] = 23, ['SURVIVAL'] = 24, ['SURVIVAL CO-OP'] = 25, ['Save and Return'] = 26, ['TEAM ARCADE'] = 27, ['TEAM CO-OP'] = 28, ['TEAM VERSUS'] = 29, ['TIME ATTACK'] = 30, ['TRAINING'] = 31, ['Training Menu'] = 32, ['VERSUS'] = 33, ['VERSUS CO-OP'] = 34, ['Video Settings'] = 35}
AR.menuPairs = {['arlobby'] = 0, ['menuarcade'] = 1, ['menuversus'] = 2, ['training'] = 3, ['menumission'] = 4, ['replay'] = 5, ['options'] = 6, ['exit'] = 7}
AR.menuTick = 0
AR.menuPair = 0
AR.menuPairT = 0

if main ~= nil and main.f_menuCommonDraw ~= nil and not AR.menuWrapped then
	AR.menuWrapped = true
	local drawOrig = main.f_menuCommonDraw
	main.f_menuCommonDraw = function(t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts)
		if not active() or sec ~= motif.title_info or skipClear then
			return drawOrig(t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts)
		end
		AR.menuTick = AR.menuTick + 1
		clearColor(10, 4, 20)
		main.f_animPosDraw(scaled(7300, math.floor(AR.menuTick / 2) % 4, 3), 0, 0, 1)
		local by = (AR.menuTick * 1.2) % 720
		main.f_animPosDraw(anim(7301, 0), 0, by, 1)
		main.f_animPosDraw(anim(7301, 0), 0, by - 720, 1)
		local cur = t[item]
		local p = cur and AR.menuPairs[cur.itemname]
		if p ~= nil and p ~= AR.menuPair then
			AR.menuPair = p
			AR.menuPairT = 0
		end
		AR.menuPairT = AR.menuPairT + 1
		local e = 1 - easeOut(AR.menuPairT / 12)
		main.f_animPosDraw(anim(7570, AR.menuPair), 360 * e, 0, 1)
		main.f_animPosDraw(anim(7560, 0), 0, 0, 1)
		local t2 = {}
		local shown = {}
		for i, v in ipairs(t) do
			local c = {}
			for k, val in pairs(v) do c[k] = val end
			local id = AR.menuLabels[v.displayname]
			if id ~= nil then
				c.displayname = ''
				shown[i] = id
			end
			t2[i] = c
		end
		local o = {}
		for k, v in pairs(opts or {}) do o[k] = v end
		o.skipBG0, o.skipBG1 = true, true
		drawOrig(t2, item, cursorPosY, moveTxt, sec, bg, true, o)
		local y = 166
		for i = 1, #t do
			local x = 48 - (i - 1) * 5
			if i == item then
				main.f_animPosDraw(anim(7563, math.min(i - 1, 11)), 0, y, 1)
				if shown[i] ~= nil then
					main.f_animPosDraw(anim(7562, shown[i]), x + 18, y + 8, 1)
				end
				y = y + 76
			else
				if shown[i] ~= nil then
					main.f_animPosDraw(anim(7561, shown[i]), x + 10, y + 2, 1)
				end
				y = y + 56
			end
		end
		refresh()
	end
end

-- Persona-style select: TV static, close-ups and names above / below a curved portrait ribbon, then the color select.
-- All art is baked into cadenza.sff by p4_select_art.py and positioned by its own axis, so most of it is drawn at 0,0.
AR.p4Tick = 0

-- behind the grid: big art + bio tickers (runs right after the layer 0 background)
function AR.drawBack()
	AR.selFrames = AR.selFrames + 1
	if AR.selFrames == 1 then
		rollSelectMusic()
	end
	swapPortraits()
	-- Act Cadenza style time limit in arcade and versus (the select timer picks for you when it runs out)
	local timed = false
	for _, m in ipairs(AR.timedModes) do
		timed = timed or gameMode(m)
	end
	if timed then
		motif.select_info.timer.count = 99
	else
		motif.select_info.timer.count = -1
	end
	for side = 1, 2 do
		placeSprite(side)
	end
	for _, side in ipairs(sides()) do
		local s = st[side]
		local c = start.c[side]
		local ref = c and c.selRef
		if ref ~= s.ref then
			s.ref = ref
			s.artT = 0
			s.bioX = 0
		end
		s.artT = s.artT + 1
		local d, isRandom = entryOf(ref)
		-- the voice played when this side picks: the hovered character's own win voice
		local snd = motif.select_info['p' .. side].select.snd
		if defaultSnd[side] == nil then
			defaultSnd[side] = {snd[1], snd[2]}
		end
		local w = (d ~= nil and not isRandom and d.win) or defaultSnd[side]
		snd[1], snd[2] = w[1], w[2]
		if d ~= nil then
			if not isRandom then
				local dir = side == 1 and -1 or 1
				local x = AR.artX[side] + dir * AR.artSlide * (1 - easeOut(s.artT / AR.artTime))
				main.f_animPosDraw(anim(7700, d.n), x, d.art_y or AR.artY, side == 1 and 1 or -1)
			end
			drawBio(side, d)
		end
	end
end

-- in front of everything: name plates and the time limit label
function AR.drawFront()
	for _, side in ipairs(sides()) do
		local d = entryOf(st[side].ref)
		if d ~= nil then
			local x = side == 1 and 16 or (1264 - d.plate_w)
			main.f_animPosDraw(anim(7900, d.n, 2), x, AR.plateY, 1)  -- layer 2: in front of the character sprites
		end
	end
	if motif.select_info.timer.count ~= -1 then
		main.f_animPosDraw(anim(7950, 0, 2), 640 - AR.timeW / 2, 92, 1)
	end
end

local bgDrawOrig = bgDraw
function bgDraw(bg, layer, ...)
	bgDrawOrig(bg, layer, ...)
	if layer == 0 and active() and motif.selectbgdef ~= nil and bg == motif.selectbgdef.BGDef then
		AR.drawBack()
	end
end

hook.add('start.f_selectScreen', 'abstractReorderedCadenza', function()
	if active() then
		AR.drawFront()
		pcall(AR.drawMusic)
	end
end)

-- stage-select music picker: tracks from the game's Music folder (names baked into cadenza.sff 7970/7971 by
-- cadenza_build.py, so rebuild after adding songs). Up/Down switches between the stage row and the music row,
-- Left/Right changes the highlighted one; the chosen track replaces the stage's music for the match.
AR.music = {
	{path = '*', w = 149, wh = 183},
	{path = '', w = 183, wh = 217},
	{path = 'Music/Aozaki Aoko.mp3', w = 173, wh = 206},
	{path = 'Music/Bleach - Instant War Cry.mp3', w = 267, wh = 299},
	{path = 'Music/Bleach - Stinger.mp3', w = 200, wh = 233},
	{path = 'Music/Blue Exorcist -Wired Life.mp3', w = 270, wh = 303},
	{path = 'Music/Broly - Day After Day.mp3', w = 246, wh = 278},
	{path = 'Music/Butter Building - Super Smash Bros. Brawl.mp3', w = 412, wh = 446},
	{path = 'Music/Children of the City (E-102 Gamma Mix).mp3', w = 394, wh = 428},
	{path = 'Music/Futari wa Pretty Cure.mp3', w = 243, wh = 276},
	{path = 'Music/Goku Black\'s Theme - FighterZ.mp3', w = 318, wh = 351},
	{path = 'Music/Haruhi - Parallel Days.mp3', w = 246, wh = 278},
	{path = 'Music/Homura - Absolute configuration.mp3', w = 339, wh = 372},
	{path = 'Music/Ichigo - Glimmering Getsuga.mp3', w = 304, wh = 337},
	{path = 'Music/Ippo - inner light.mp3', w = 210, wh = 243},
	{path = 'Music/Jotaro Kujo Theme.mp3', w = 223, wh = 256},
	{path = 'Music/Kouchou Kouchou.mp3', w = 215, wh = 248},
	{path = 'Music/Kuroko - Judgement desu no!.mp3', w = 310, wh = 344},
	{path = 'Music/La Soldier.mp3', w = 152, wh = 185},
	{path = 'Music/Looping the rooms.mp3', w = 225, wh = 257},
	{path = 'Music/Madoka - Connect.mp3', w = 219, wh = 252},
	{path = 'Music/Megaman X4 - Makenai Ai Ga Kitto Aru Opening.mp3', w = 463, wh = 497},
	{path = 'Music/Meiling - Chinese Maiden! ~ Shanghai Teahouse.mp3', w = 457, wh = 490},
	{path = 'Music/Onslaught.mp3', w = 154, wh = 187},
	{path = 'Music/Panty&Stocking - New Fly Away.mp3', w = 333, wh = 365},
	{path = 'Music/Reimu - Sealing Charm, Blessed Light.mp3', w = 373, wh = 406},
	{path = 'Music/Saber - The Sword Of Promised Victory.mp3', w = 389, wh = 421},
	{path = 'Music/Sakuya - The Elegant Flower which Blooms at Night.mp3', w = 487, wh = 520},
	{path = 'Music/Sayaka - Decretum & Conturbatio.mp3', w = 345, wh = 378},
	{path = 'Music/Shadow the Hedgehog - Space Gadget.mp3', w = 384, wh = 417},
	{path = 'Music/Sol Badguy - Keep Yourself Alive 2.mp3', w = 349, wh = 383},
	{path = 'Music/Sonic Adventure - Welcome to Station Square (Lo-Fi Remix).mp3', w = 552, wh = 586},
	{path = 'Music/Taiga -Tiger VS Dragon.mp3', w = 261, wh = 294},
	{path = 'Music/Touma - Saijaku VS Saikyou.mp3', w = 296, wh = 329},
	{path = 'Music/Vegeta\'s Theme - FighterZ.mp3', w = 284, wh = 317},
	{path = 'Music/Gran - Such a Blue Sky.mp3', w = 255, wh = 286},
	{path = 'Music/Daytona USA - Sky High.mp3', w = 269, wh = 301},
	{path = 'Music/Granblue Fantasy - Dark Silver Wings.mp3', w = 373, wh = 404},
	{path = 'Music/RWBY - Crossing Fate.mp3', w = 246, wh = 278},
	{path = 'Music/Conciliation.mp3', w = 168, wh = 200},
	{path = 'Music/Johnny - SPIN.mp3', w = 185, wh = 217},
	{path = 'Music/Touma - Bite the bullet!!.mp3', w = 269, wh = 301},
	{path = 'Music/Index.mp3', w = 115, wh = 147},
}
AR.musicSel = 1          -- index into AR.music: 1 = random Music track (default), 2 = the stage's own music
AR.randomPick = nil      -- the track RANDOM resolved to for this match
AR.musicFocus = false    -- true while Left/Right changes the music instead of the stage
AR.musicY = 241

local function stagePhase()
	return main.stageMenu and start.p ~= nil and start.p[1] ~= nil and start.p[2] ~= nil
		and start.p[1].selEnd and start.p[2].selEnd and start.p[1].teamEnd and start.p[2].teamEnd
end

local function moveSnd()
	pcall(sndPlay, motif.Snd, motif.select_info.stage.move.snd[1], motif.select_info.stage.move.snd[2])
end

-- the path to use for the match: RANDOM picks one Music track once per character select
function AR.musicPath()
	local m = AR.music[AR.musicSel]
	if m == nil or m.path == '' then
		return ''
	end
	if m.path ~= '*' then
		return m.path
	end
	if AR.randomPick == nil then
		local n = #AR.music - 2
		AR.randomPick = n > 0 and AR.music[math.random(n) + 2].path or ''
	end
	return AR.randomPick
end

function AR.musicPreview()
	local m = AR.music[AR.musicSel]
	if m == nil or m.path == '' or m.path == '*' then
		pcall(playBgm, {source = 'motif.select', interrupt = true})
	else
		pcall(playBgm, {bgm = m.path, loop = 1, interrupt = true})
	end
end

-- characters whose SFF keeps effect palettes in group 1 (Broly: 1,13+ are transformation/flash palettes):
-- with Config.PaletteMax = 100 the select screen offered all of them, so only keep the real colours
AR.palLimit = {['broly_ar'] = 12, ['giorno_ar'] = 13, ['aoko_ar'] = 14, ['shiki_ar'] = 14, ['mitsuru_ar'] = 13, ['rohan_ar'] = 10}   -- palette overhaul: v2 sffs still hold old extra palettes above the new last slot

-- boss rush reward colour (external/mods/ar_bossrush.lua): it is each character's highest colour slot, and it
-- stays off the colour menu until that character has cleared boss rush
local function palLimitOf(key)
	local lim = AR.palLimit[key]
	local br = rawget(_G, 'AR_BR')
	if br ~= nil and br.bossPal ~= nil and br.bossPal[key] ~= nil and type(br.unlocked) == 'function' then
		local ok, open = pcall(br.unlocked, key)
		if not (ok and open) then
			local l2 = br.bossPal[key] - 1
			if lim == nil or l2 < lim then
				lim = l2
			end
		end
	end
	return lim
end

local function trimPals(ch)
	if ch == nil or ch.pal == nil or ch.char == nil then
		return
	end
	local lim = palLimitOf(tostring(ch.char):lower():gsub('[/\\].*$', ''))
	if lim == nil or #ch.pal <= lim then
		return
	end
	local keep = {}
	for _, p in ipairs(ch.pal) do
		if p <= lim then
			keep[#keep + 1] = p
		end
	end
	ch.pal = keep
end

-- the engine re-syncs palette lists while preloading (main.f_syncCharPaletteData, from getCharInfo); if only our
-- copy were trimmed, every sync would see a different count and reset the colour menu, so trim at the source too
if type(getCharInfo) == 'function' and not AR.charInfoWrapped then
	AR.charInfoWrapped = true
	local infoOrig = getCharInfo
	getCharInfo = function(ref, ...)
		local info = infoOrig(ref, ...)
		pcall(function()
			if info ~= nil and info.pal ~= nil and main ~= nil and main.t_selChars ~= nil then
				for _, ch in ipairs(main.t_selChars) do
					if ch.char_ref == ref and ch.char ~= nil then
						local lim = palLimitOf(tostring(ch.char):lower():gsub('[/\\].*$', ''))
						if lim ~= nil and #info.pal > lim then
							local keep = {}
							for _, p in ipairs(info.pal) do
								if p <= lim then
									keep[#keep + 1] = p
								end
							end
							info.pal = keep
						end
						break
					end
				end
			end
		end)
		return info
	end
end

-- the colour menu asks the engine (validatePal) for the next palette; past the limit, send it back to 1 so the list ends
if type(validatePal) == 'function' and not AR.validatePalWrapped then
	AR.validatePalWrapped = true
	local validOrig = validatePal
	validatePal = function(pal, ref, ...)
		local ok, lim = pcall(function()
			local ch = main.t_selChars[ref + 1]
			return ch ~= nil and ch.char ~= nil and palLimitOf(tostring(ch.char):lower():gsub('[/\\].*$', '')) or nil
		end)
		if ok and lim ~= nil and type(pal) == 'number' and pal > lim then
			pal = 1
		end
		return validOrig(pal, ref, ...)
	end
end

if start ~= nil and start.f_getCharData ~= nil and not AR.charDataWrapped then
	AR.charDataWrapped = true
	local getOrig = start.f_getCharData
	start.f_getCharData = function(...)
		local ch = getOrig(...)
		pcall(trimPals, ch)
		return ch
	end
end

if start ~= nil and start.f_stageMenu ~= nil and not AR.stageMenuWrapped then
	AR.stageMenuWrapped = true
	local stageMenuOrig = start.f_stageMenu
	start.f_stageMenu = function(...)
		if #AR.music > 1 then
			local keys = motif.select_info.cell
			if getInput(-1, keys.up.key) or getInput(-1, keys.down.key) then
				AR.musicFocus = not AR.musicFocus
				moveSnd()
				return
			end
			if AR.musicFocus then
				local d = 0
				if getInput(-1, keys.left.key) then
					d = -1
				elseif getInput(-1, keys.right.key) then
					d = 1
				end
				if d ~= 0 then
					AR.musicSel = (AR.musicSel - 1 + d) % #AR.music + 1
					moveSnd()
					AR.musicPreview()
				end
				return
			end
		end
		return stageMenuOrig(...)
	end
end

if start ~= nil and start.f_buildLoadStartParams ~= nil and not AR.loadParamsWrapped then
	AR.loadParamsWrapped = true
	local buildOrig = start.f_buildLoadStartParams
	start.f_buildLoadStartParams = function(...)
		local s = buildOrig(...)
		local path = AR.musicPath()
		if path ~= '' and type(s) == 'string' then
			local parts = {'music=' .. path}
			for p in (s .. ','):gmatch('%s*(.-)%s*,') do
				if p ~= '' and not p:match('^music') then
					parts[#parts + 1] = p
				end
			end
			s = table.concat(parts, ', ')
		end
		return s
	end
end

hook.add('start.f_selectReset', 'abstractReorderedMusicReset', function()
	AR.musicSel = 1
	AR.randomPick = nil
	AR.musicFocus = false
end)

function AR.drawMusic()
	if #AR.music <= 1 or not stagePhase() then
		return
	end
	local m = AR.music[AR.musicSel]
	if AR.musicFocus then
		main.f_animPosDraw(anim(7971, AR.musicSel - 1, 2), 640 - m.wh / 2, AR.musicY, 1)
	else
		main.f_animPosDraw(anim(7970, AR.musicSel - 1, 2), 640 - m.w / 2, AR.musicY, 1)
	end
end

-- Under Night In-Birth style VS screen: both arts slide in on slanted colour bands, names, big VS
AR.vsT = 0

-- during a fight start.p[side].t_selected is already empty: find the fighter's select slot by its name instead
local nameRef = nil
local function fighterRef(side)
	if type(player) ~= 'function' or type(id) ~= 'function' then
		return nil
	end
	if nameRef == nil then
		nameRef = {}
		for k, ch in ipairs(main.t_selChars) do
			if ch.char ~= nil and type(getCharName) == 'function' then
				local ok, n = pcall(getCharName, k - 1)
				if ok and n ~= nil and nameRef[tostring(n):lower()] == nil then
					nameRef[tostring(n):lower()] = k - 1
				end
			end
		end
	end
	local oldid = id()
	local ref = nil
	if player(side) then
		for _, fn in ipairs({name, displayName}) do
			if ref == nil and type(fn) == 'function' then
				local ok, n = pcall(fn)
				if ok and n ~= nil then
					ref = nameRef[tostring(n):lower()]
				end
			end
		end
	end
	playerId(oldid)
	return ref
end

local function selectedEntry(side)
	local p = start.p ~= nil and start.p[side] or nil
	local ref = p ~= nil and p.t_selected ~= nil and p.t_selected[1] ~= nil and p.t_selected[1].ref or nil
	if ref == nil then
		ref = fighterRef(side)
	end
	if ref == nil then
		return nil
	end
	local d, isRandom = entryOf(ref)
	if isRandom then
		return nil
	end
	return d
end

function AR.drawVersus()
	AR.vsT = AR.vsT + 1
	local t = AR.vsT
	main.f_animPosDraw(anim(7660, 0, 2), 0, 0, 1)
	for side = 1, 2 do
		local dir = side == 1 and -1 or 1
		local eb = easeOut(t / 14)
		local bx = (side == 1 and 0 or 520) + dir * 760 * (1 - eb)
		main.f_animPosDraw(anim(7661, side - 1, 2), bx, 0, 1)
		local d = selectedEntry(side)
		if d ~= nil then
			local ea = easeOut((t - 6) / 18)
			local x = (side == 1 and 330 or 950) + dir * 520 * (1 - ea)
			main.f_animPosDraw(anim(7700, d.n, 2), x, d.art_y or 690, side == 1 and 1 or -1)
			local ep = easeOut((t - 16) / 14)
			local px = (side == 1 and 40 or (1240 - d.plate_w)) + dir * 560 * (1 - ep)
			main.f_animPosDraw(anim(7900, d.n, 2), px, 610, 1)
		end
	end
	if t >= 22 then
		local s = math.max(1, 2.4 - (t - 22) * 0.14)
		local a = anim(7662, 0, 2)
		animSetScale(a, s, s)
		main.f_animPosDraw(a, 640, 330, 1)
	end
end

hook.add('start.f_selectVersus', 'abstractReorderedVersus', function()
	AR.selFrames = 0
	if active() then
		AR.drawVersus()
	end
end)

-- In-stage victory (Under Night In-Birth II style): the stage dims, the winner's art slides in
-- and their win quote shows in a box. The engine's separate victory screen is turned off in system.def.
AR.vic = {t = 0, quote = 0}

-- this Ikemen build has no winnerTeam() for Lua: ask each side's player if they won, else compare life
local function winnerSide()
	for side = 1, 2 do
		if player(side) then
			local ok, v = pcall(win)
			if ok and (v == true or v == 1) then
				return side
			end
		end
	end
	local l = {}
	for side = 1, 2 do
		if player(side) then
			local ok, v = pcall(life)
			l[side] = ok and tonumber(v) or nil
		end
	end
	if l[1] ~= nil and l[2] ~= nil and l[1] ~= l[2] then
		return l[1] > l[2] and 1 or 2
	end
	return nil
end

local function fightInfo()
	local oldid = id()
	if not player(1) then
		return nil
	end
	local rs, over = roundState(), matchOver()
	local w = (over == true or over == 1) and winnerSide() or nil
	playerId(oldid)
	return rs, over, w
end

-- the visible part of the 1280x720 motif space during a fight: a 4:3 stage shows only the middle 960, and the 640x480
-- lifebar is scaled to that width. Returns the left edge, the width and the portrait scale (art is 2x of 640 space).
local function fightView()
	local W, H = motif.info.localcoord[1], motif.info.localcoord[2]
	local aspect = W / H
	local oldid = id()
	if player(1) then
		local okw, gw = pcall(gameWidth)
		local okh, gh = pcall(gameHeight)
		if okw and okh and tonumber(gw) and tonumber(gh) and tonumber(gh) > 0 then
			aspect = tonumber(gw) / tonumber(gh)
		end
	end
	playerId(oldid)
	local vw = math.min(W, H * aspect)
	return (W - vw) / 2, vw, vw / W
end



-- ==== AR rank system ====
-- Match grade + character rank ladder (build_rank.py). Stats are tracked every fight frame by AR.rankTrack();
-- AR.rankFinish() grades the winner once per match and saves rank points (save/ar_ranks.txt, human sides only).
AR.rank = {gw = {108, 93, 95, 103, 85, 158}, gh = {103, 107, 103, 103, 107, 107}, tw = {126, 105, 87, 163, 157, 128}, sw = {23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 27, 18, 52, 32}, lw = {130, 91, 90, 84, 85, 99, 132, 28, 28, 71, 45}}
AR.rank.tiers = {0, 200, 500, 900, 1400, 2000}
AR.rank.bonus = {0, 4, 8, 13, 20, 30}
AR.rank.modes = {'versus', 'teamversus', 'freebattle', 'arcade', 'netplayversus'}
AR.rank.file = 'save/ar_ranks.txt'
-- RANKED (online, one rating per player): arRanked is set by external/mods/ar_lobby.lua for a ranked match
AR.ranked = {file = 'save/ar_ranked.txt', tagFile = 'save/ar_ranked_tag.txt', start = 1000, k = 32, tiers = {0, 1100, 1250, 1400, 1550, 1700},
	bonus = {0, 0, 0, 2, 4, 6}}

local function rcall(names)
	for _, n in ipairs(names) do
		local f = _G[n]
		if type(f) == 'function' then
			local ok, v = pcall(f)
			if ok and v ~= nil then
				return tonumber(v) or v
			end
		end
	end
	return nil
end

local function rankReset()
	local r = AR.rank
	r.st = {}
	for s = 1, 2 do
		r.st[s] = {dealt = 0, taken = 0, roundTaken = 0, combo = 0, parries = 0, perfect = 0, lost = 0,
			human = false, life = nil, lmax = 1000, state = -1}
	end
	r.frames, r.rounds, r.prevRs, r.done, r.result = 0, 0, -1, false, nil
end

function AR.rankTrack()
	local r = AR.rank
	local oldid = id()
	if not player(1) then
		return
	end
	local rs = tonumber(roundState()) or -1
	local over = matchOver()
	over = (over == true or over == 1)
	if r.st == nil or (r.wasOver and not over) then   -- a new match started
		rankReset()
	end
	r.wasOver = over
	for s = 1, 2 do
		if player(s) then
			local st = r.st[s]
			local l = rcall({'life'})
			st.lmax = rcall({'lifeMax', 'lifemax'}) or st.lmax
			if l ~= nil and st.life ~= nil and l < st.life and rs == 2 then
				local d = st.life - l
				st.taken, st.roundTaken = st.taken + d, st.roundTaken + d
				r.st[3 - s].dealt = r.st[3 - s].dealt + d
			end
			st.life = l
			local c = rcall({'comboCount', 'combocount'}) or 0
			if c > st.combo then
				st.combo = c
			end
			local sn = rcall({'stateNo', 'stateno'}) or -1
			if sn == 7741 and st.state ~= 7741 then
				st.parries = st.parries + 1
			end
			st.state = sn
			local ai = rcall({'ailevel', 'aiLevel'})
			if ai ~= nil and ai == 0 and rs == 2 then
				st.human = true
			end
		end
	end
	if rs == 2 then
		r.frames = r.frames + 1
	end
	if rs >= 3 and r.prevRs == 2 then                 -- a round just ended
		r.rounds = r.rounds + 1
		local a, b = r.st[1], r.st[2]
		if a.life ~= nil and b.life ~= nil and a.life ~= b.life then
			local w = a.life > b.life and 1 or 2
			r.st[3 - w].lost = r.st[3 - w].lost + 1
			if r.st[w].roundTaken == 0 then
				r.st[w].perfect = r.st[w].perfect + 1
			end
		end
	end
	if rs < 2 then
		r.st[1].roundTaken, r.st[2].roundTaken = 0, 0
	end
	r.prevRs = rs
	-- RANKED: settle the rating at the KO, not when the overlay shows (a disconnect after the KO keeps it)
	if over and not r.done and arRanked ~= nil and arRanked.active then
		local w = winnerSide()
		if w == 1 or w == 2 then
			AR.rankFinish(w)
		end
	end
	playerId(oldid)
end

local function rankKey(side)
	local d = selectedEntry(side)
	if d == nil then
		return nil
	end
	for k, v in pairs(AR.data) do
		if v == d then
			return k
		end
	end
	return nil
end

local function rankLoad()
	local t = {}
	local f = io.open(AR.rank.file, 'r')
	if f then
		for line in f:lines() do
			local k, v = line:match('^([%w_]+)=(%-?%d+)')
			if k then
				t[k] = tonumber(v)
			end
		end
		f:close()
	end
	return t
end

local function rankSave(t)
	local f = io.open(AR.rank.file, 'w')
	if f then
		local keys = {}
		for k in pairs(t) do
			table.insert(keys, k)
		end
		table.sort(keys)
		for _, k in ipairs(keys) do
			f:write(k .. '=' .. t[k] .. '\n')
		end
		f:close()
	end
end

function AR.rankTier(p)
	local tier = 1
	for k, v in ipairs(AR.rank.tiers) do
		if p >= v then
			tier = k
		end
	end
	return tier
end

function AR.rankedTier(p)
	local tier = 1
	for k, v in ipairs(AR.ranked.tiers) do
		if p >= v then
			tier = k
		end
	end
	return tier
end

local function rankedLoad(file)
	local c = AR.ranked
	local t = {rating = c.start, wins = 0, losses = 0, peak = c.start}
	local f = io.open(file or c.file, 'r')
	if f then
		for line in f:lines() do
			local k, v = line:match('^([%w_]+)=(%-?%d+)')
			if k then
				t[k] = tonumber(v)
			end
		end
		f:close()
	end
	return t
end

local function rankedSave(t, file)
	file = file or AR.ranked.file
	pcall(os.remove, file)          -- io.open 'w' may not truncate in Ikemen
	local f = io.open(file, 'w')
	if f then
		for _, k in ipairs({'rating', 'wins', 'losses', 'peak'}) do
			f:write(k .. '=' .. math.floor(t[k] or 0) .. '\n')
		end
		f:close()
	end
end

-- Elo + the winner's grade bonus for both sides (same numbers on both PCs); saves only our own side
function AR.rankedFinish(w, g, rk)
	local c = AR.ranked
	local function delta(mine, theirs, won)
		local e = 1 / (1 + 10 ^ ((theirs - mine) / 400))
		local d = math.floor(c.k * ((won and 1 or 0) - e) + 0.5)
		if won then
			d = d + c.bonus[g]
		end
		return d
	end
	local out = {w = w, grade = g, me = rk.side, sides = {}}
	for s = 1, 2 do
		local old = rk.ratings[s] or c.start
		local new = math.max(0, old + delta(old, rk.ratings[3 - s] or c.start, s == w))
		out.sides[s] = {old = old, new = new, delta = new - old, tierOld = AR.rankedTier(old), tier = AR.rankedTier(new)}
	end
	local file = rk.tag and c.tagFile or c.file   -- 2v2 tag has its own rating
	local t = rankedLoad(file)
	local me = out.sides[rk.side]
	t.rating = me.new
	if rk.side == w then
		t.wins = (t.wins or 0) + 1
	else
		t.losses = (t.losses or 0) + 1
	end
	t.peak = math.max(t.peak or 0, me.new)
	if not rk.playback then   -- watching a replay must not change the rating
		rankedSave(t, file)
	end
	rk.result = out
	return out
end

-- grade 1..6 = D, C, B, A, S, SS
function AR.rankGrade(w)
	local r = AR.rank
	local me, op = r.st[w], r.st[3 - w]
	local score = 30 * math.max(0, (me.life or 0)) / math.max(1, me.lmax)
	score = score + (me.lost == 0 and 10 or 0) + math.min(20, 10 * me.perfect)
	score = score + 1.2 * math.min(25, me.combo) + math.min(9, 3 * me.parries)
	score = score + math.min(10, 3 * me.dealt / math.max(1, me.taken))
	if r.rounds > 0 and r.frames / r.rounds < 40 * 60 then
		score = score + 5
	end
	local g = 1
	for k, v in ipairs({0, 30, 45, 60, 75, 88}) do
		if score >= v then
			g = k
		end
	end
	return g, score
end

function AR.rankFinish(w)
	local r = AR.rank
	if r.done or r.st == nil then
		return r.result
	end
	r.done = true
	local on = false
	for _, m in ipairs(r.modes) do
		on = on or gameMode(m)
	end
	local g = AR.rankGrade(w)
	local res = {grade = g, w = w, sides = {}}
	local rk = arRanked
	if rk ~= nil and rk.active and (rk.side == 1 or rk.side == 2) then
		res.ranked = AR.rankedFinish(w, g, rk)   -- ranked: the player rating instead of character points
	elseif on then
		local t = rankLoad()
		for s = 1, 2 do
			local k = rankKey(s)
			if k ~= nil and r.st[s].human then
				local old = t[k] or 0
				local delta = s == w and (20 + r.bonus[g]) or -15
				local new = math.max(0, old + delta)
				t[k] = new
				res.sides[s] = {old = old, new = new, delta = new - old,
					tierOld = AR.rankTier(old), tier = AR.rankTier(new)}
			end
		end
		rankSave(t)
	end
	r.result = res
	return res
end

-- draws a number with the 7722 digit sprites; returns the width drawn
local function rankNum(n, x, y, s, sign)
	local str = (sign and n > 0 and '+' or '') .. tostring(math.floor(n + 0.5))
	local cx = x
	for ch in str:gmatch('.') do
		local k = ch == '+' and 10 or ch == '-' and 11 or tonumber(ch)
		if k ~= nil then
			local a = anim(7722, k, 2)
			animSetScale(a, s, s)
			main.f_animPosDraw(a, cx, y, 1)
			animSetScale(a, 1, 1)
			cx = cx + AR.rank.sw[k + 1] * s
		end
	end
	return cx - x
end

local function rankSprite(g, i, x, y, s, wtab)
	local a = anim(g, i, 2)
	animSetScale(a, s, s)
	main.f_animPosDraw(a, x, y, 1)
	animSetScale(a, 1, 1)
	return wtab[i + 1] * s
end

-- the rank panel (in place of the win quote): stats, grade letter beside the name plate, rank lines
function AR.drawRank(w, d, t, tx, k)
	local res = AR.rankFinish(w)
	if res == nil then
		return
	end
	local r = AR.rank
	local me = r.st[w]
	local fade = math.min(1, (t - 20) / 10)
	if fade <= 0 then
		return
	end
	-- grade letter: big, middle of the screen on the side away from the winner's art; pops in
	local x0, vw = fightView()
	local g = res.grade
	local gs = 2.2 * k * (1 + 0.5 * (1 - easeOut((t - 20) / 12)))
	local gx = x0 + (w == 1 and 0.76 or 0.24) * vw
	rankSprite(7720, g - 1, gx - r.gw[g] * gs / 2, 320 - r.gh[g] * gs / 2, gs, r.gw)
	-- stats line
	local y, x, s = 530 + 82 * k, tx, 0.8 * k
	x = x + rankSprite(7723, 0, x, y + 4 * k, k, r.lw) + 8 * k
	x = x + rankNum(me.combo, x, y, s) + 26 * k
	x = x + rankSprite(7723, 1, x, y + 4 * k, k, r.lw) + 8 * k
	x = x + rankNum(100 * me.dealt / math.max(1, r.st[3 - w].lmax), x, y, s)
	x = x + rankSprite(7722, 13, x, y, s, r.sw) + 26 * k
	x = x + rankSprite(7723, 2, x, y + 4 * k, k, r.lw) + 8 * k
	x = x + rankNum(100 * math.max(0, me.life or 0) / math.max(1, me.lmax), x, y, s)
	x = x + rankSprite(7722, 13, x, y, s, r.sw) + 26 * k
	if me.perfect > 0 then
		rankSprite(7723, 4, x, y + 4 * k, k, r.lw)
	end
	-- rank lines (human sides only): winner first. Ranked: tier, new rating, change, YOU on our own line
	y = 530 + 122 * k
	local lines = res.ranked and res.ranked.sides or res.sides
	for _, s2 in ipairs({w, 3 - w}) do
		local e = lines[s2]
		if e ~= nil and t >= 34 then
			x = tx
			x = x + rankSprite(7723, s2 + 6, x, y + 6 * k, k, r.lw) + 10 * k
			x = x + rankSprite(7721, e.tier - 1, x, y, k, r.tw) + 12 * k
			if res.ranked then
				x = x + rankNum(e.new, x, y, 0.8 * k) + 14 * k
			end
			x = x + rankNum(e.delta, x, y, 0.8 * k, true)
			x = x + rankSprite(7722, 12, x, y, 0.8 * k, r.sw) + 16 * k
			if e.tier > e.tierOld then
				x = x + rankSprite(7723, 5, x, y + 6 * k, k, r.lw) + 14 * k
			elseif e.tier < e.tierOld then
				x = x + rankSprite(7723, 6, x, y + 6 * k, k, r.lw) + 14 * k
			end
			if res.ranked and res.ranked.me == s2 then
				rankSprite(7723, 10, x, y + 6 * k, k, r.lw)
			end
			y = y + 40 * k
		end
	end
end
-- ==== AR rank system end ====

function AR.drawVictory()
	local rs, over, w = fightInfo()
	over = (over == true or over == 1)       -- the engine may return a bool or 0/1 (0 is true in Lua)
	if rs == nil or not over or rs < 3 or (w ~= 1 and w ~= 2) then
		AR.vic.t = 0
		return
	end
	local d = selectedEntry(w)
	if d == nil then
		return
	end
	AR.vic.t = AR.vic.t + 1
	local t = AR.vic.t - 50                  -- a moment for the KO to land first
	if t < 1 then
		return
	end
	-- never call math.random in here: it is the engine's synced generator, and using it while drawing a fight desyncs online play
	local dim = anim(7670, 0, 2)
	animSetAlpha(dim, math.floor(256 * math.min(1, t / 12)), 0)
	main.f_animPosDraw(dim, 0, 0, 1)
	-- laid out inside the visible area (a 4:3 stage shows only the middle 960 of 1280); name and quote shrink with it
	local x0, vw, k = fightView()
	local dir = w == 1 and -1 or 1
	local eb = easeOut((t - 8) / 16)
	main.f_animPosDraw(anim(7671, 0, 2), -dir * 1280 * (1 - eb), 520, 1)
	local ea = easeOut(t / 18)
	main.f_animPosDraw(anim(7700, d.n, 2), x0 + (w == 1 and 0.26 or 0.74) * vw + dir * 520 * k * (1 - ea), 700, w == 1 and 1 or -1)
	local tx = x0 + (w == 1 and 0.36 or 0.04) * vw
	local plate = anim(7900, d.n, 2)              -- shared with the VS screen: scale back to 1 after drawing
	animSetScale(plate, k, k)
	main.f_animPosDraw(plate, tx - dir * 300 * k * (1 - eb), 530, 1)
	animSetScale(plate, 1, 1)
	if t >= 20 then                          -- rank panel instead of the win quote (AR.drawRank, build_rank.py)
		pcall(AR.drawRank, w, d, t, tx, k)
	end
end

-- Fight HUD for the purple Melty Blood AA lifebars (mbaa/AR_MBAA.def): AR corner portraits, and at the start of
-- every round both characters' art rises from the bottom, slowly grows, then splits apart as ROUND N shows
-- (AR_MBAA.def starts the round call at round.time = 10; its "Round N" text appears ~40 ticks later, at AR.introGrow).
AR.hud = {rs = -1, t = 0}
AR.introRise = 20            -- ticks: rise from the bottom
AR.introGrow = 50            -- ...slowly grow until here (ROUND N appears)
AR.introSplit = 72           -- ...then split apart and fade out by here
AR.introGap = 230            -- each art's distance from the centre before the split
local hudAnims = {}

local function mbaaHud()
	return motif.files ~= nil and type(motif.files.fight) == 'string' and (motif.files.fight:lower():find('mbaa') ~= nil or motif.files.fight:lower():find('vphd') ~= nil)
end

-- corner portraits: same set-up as the victory overlay (motif space, layer 2). The 640x480 lifebar is shown at 2x
-- across the 1280 wide screen, and the art is made at 2x, so it is drawn at scale 1 from the top corners.
local function hudAnim(g, i, layerno)
	local k = g .. ',' .. i .. ',' .. layerno
	if hudAnims[k] == nil then
		if sff == nil then
			sff = sffNew(AR.sffPath)
		end
		local a = animNew(sff, g .. ',' .. i .. ', 0,0, -1')
		animSetLocalcoord(a, motif.info.localcoord[1], motif.info.localcoord[2])
		animSetScale(a, 1, 1)
		animSetLayerno(a, layerno)
		animUpdate(a)
		hudAnims[k] = a
	end
	return hudAnims[k]
end

local function barsHidden()
	local oldid = id()
	local hidden = false
	if player(1) then
		local ok, v = pcall(isAsserted, 'nobardisplay')
		hidden = ok and (v == true or v == 1)
	end
	playerId(oldid)
	return hidden
end

-- own copies of the big art (scale / alpha change every frame; the VS screen and victory overlay share anim())
local introAnims = {}
local function introAnim(n)
	if introAnims[n] == nil then
		if sff == nil then
			sff = sffNew(AR.sffPath)
		end
		local a = animNew(sff, '7700,' .. n .. ', 0,0, -1')
		animSetLocalcoord(a, motif.info.localcoord[1], motif.info.localcoord[2])
		animSetLayerno(a, 2)               -- above the round call's dark magic-circle bands
		animUpdate(a)
		introAnims[n] = a
	end
	return introAnims[n]
end

local function drawIntro(side, d, t)
	local a = introAnim(d.n)
	local rise = easeOut(t / AR.introRise)
	local grow = math.min(1, math.max(0, (t - AR.introRise) / (AR.introGrow - AR.introRise)))
	local split = math.min(1, math.max(0, (t - AR.introGrow) / (AR.introSplit - AR.introGrow))) ^ 2
	local s = 0.95 + 0.2 * grow
	local dir = side == 1 and -1 or 1
	animSetScale(a, s, s)
	animSetAlpha(a, math.floor(256 * (1 - split)), 0)
	main.f_animPosDraw(a, 640 + dir * (AR.introGap + 900 * split), 720 + 620 * (1 - rise), side == 1 and 1 or -1)
end

function AR.drawHud()
	local rs = fightInfo()
	if rs == nil then
		AR.hud.rs = -1
		return
	end
	if rs ~= AR.hud.rs then
		AR.hud.rs = rs
		AR.hud.t = 0
	end
	if not barsHidden() then
		local x0, vw, k = fightView()
		if not AR.hudLogged and rs == 2 then      -- once per launch, for diagnosing the HUD
			AR.hudLogged = true
			local f = io.open('save/ar_hud_debug.txt', 'w')
			if f then
				local d1, d2 = selectedEntry(1), selectedEntry(2)
				f:write(string.format('view x0=%s w=%s scale=%s\np1 entry=%s p2 entry=%s\n', tostring(x0), tostring(vw),
					tostring(k), tostring(d1 and d1.n), tostring(d2 and d2.n)))
				f:close()
			end
		end
		for side = 1, 2 do
			local d = selectedEntry(side)
			if d ~= nil and AR.vphd and d.vphd and AR.vphdLua then
				-- V-HD Bars portrait (Port_Temp1 layout): one 1130 x 135 sprite with both faces, drawn at the lifebar's own coordinates
				local a = hudAnim(side == 1 and 7470 or 7471, d.n, 2)   -- 7470 = P1 art (axis 0,0), 7471 = P2 art mirrored (axis at its right edge)
				animSetScale(a, k, k)
				main.f_animPosDraw(a, side == 1 and x0 or x0 + vw, 0, 1)
			elseif d ~= nil and not AR.vphd then
				local a = hudAnim(7460, d.n, 2)
				animSetScale(a, k, k)
				main.f_animPosDraw(a, side == 1 and x0 or x0 + vw, 0, side == 1 and 1 or -1)
			end
		end
	end
	if rs == 2 and AR.hud.t < AR.introSplit then
		AR.hud.t = AR.hud.t + 1
		for side = 1, 2 do
			local d = selectedEntry(side)
			if d ~= nil then
				drawIntro(side, d, AR.hud.t)
			end
		end
	end
end

hook.add('loop', 'abstractReorderedVictory', function()
	AR.selFrames = 0
	if active() then
		AR.vsT = 0
		if mbaaHud() then
			local ok, err = pcall(AR.drawHud)
			if not ok and not AR.hudErr then
				AR.hudErr = true                 -- first error only, so a broken HUD can be diagnosed
				local f = io.open('save/ar_hud_error.txt', 'w')
				if f then
					f:write(tostring(err) .. '\n')
					f:close()
				end
			end
		end
		local rid = id()
		pcall(AR.rankTrack)
		pcall(playerId, rid)
		local ok = pcall(AR.drawVictory)
		if not ok then
			AR.vic.t = 0
		end
	end
end)

-- After a match (versus / free battle): REMATCH, CHARACTER SELECT or MAIN MENU.
-- start.lua runs hook 'start.postMatch' right after the fight and acts on the returned choice.
AR.postModes = {'versus', 'teamversus', 'versuscoop', 'freebattle'}
AR.postChoices = {'rematch', 'select', 'menu'}

local function postSound(which)
	pcall(function()
		local c = motif.title_info.cursor[which].snd
		sndPlay(motif.Snd, c[1], c[2])
	end)
end

function AR.postMatch()
	local on = false
	for _, m in ipairs(AR.postModes) do
		on = on or gameMode(m)
	end
	if not on then
		return nil
	end
	local m = motif.title_info.menu
	local w = getWinnerTeam()
	local d = (w == 1 or w == 2) and selectedEntry(w) or nil
	local sel, t = 1, 0
	while true do
		t = t + 1
		clearColor(16, 4, 30)
		main.f_animPosDraw(anim(7660, 0, 2), 0, 0, 1)
		if d ~= nil then
			local ea = easeOut(t / 18)
			main.f_animPosDraw(anim(7700, d.n, 2), 330 - 400 * (1 - ea), 700, 1)
		end
		main.f_animPosDraw(anim(7693, 0, 2), 640 + 640 * (1 - easeOut(t / 14)), 0, 1)
		main.f_animPosDraw(anim(7692, 0, 2), 700, 170, 1)
		for k = 1, #AR.postChoices do
			main.f_animPosDraw(anim(k == sel and 7691 or 7690, k - 1, 2), 680, 300 + (k - 1) * 90, 1)
		end
		if t > 20 then                       -- ignore buttons still held from the fight
			if getInput(-1, m.next.key) then
				sel = sel % #AR.postChoices + 1
				postSound('move')
			elseif getInput(-1, m.previous.key) then
				sel = (sel - 2) % #AR.postChoices + 1
				postSound('move')
			elseif getInput(-1, m.done.key) then
				postSound('done')
				return AR.postChoices[sel]
			elseif esc() then
				return 'select'
			end
		end
		refresh()
	end
end

hook.add('start.postMatch', 'abstractReorderedPostMatch', function()
	if active() then
		local ok, choice = pcall(AR.postMatch)
		if ok then
			return choice
		end
	end
	return nil
end)

-- pause menu Command List: the character's art on the left, beside their movelist
AR.movelistChars = {['remilia_ar'] = true, ['sanae_ar'] = true, ['sumireko_ar'] = true, ['akuma_ar'] = true, ['piccolo_ar'] = true, ['saber_ar'] = true, ['reimu_ar'] = true, ['haruhi_ar'] = true, ['ichigo_ar'] = true, ['homura_ar'] = true, ['broly_ar'] = true, ['kuroko_ar'] = true,
	['meisaku_ar'] = true, ['stocking_ar'] = true, ['sailor_mercury_ar'] = true, ['cureblack_ar'] = true, ['aoko_ar'] = true,
	['jotaro_ar'] = true, ['ippo_ar'] = true, ['kamijo_ar'] = true, ['gokublack_ar'] = true, ['vegeta_ar'] = true,
	['madoka_ar'] = true, ['sayaka_ar'] = true, ['sol_ar'] = true, ['kumagawa_ar'] = true, ['shiki_ar'] = true, ['taiga_ar'] = true, ['panty_ar'] = true,
	['saitama_ar'] = true, ['dio_ar'] = true, ['ryuko_ar'] = true, ['satsuki_ar'] = true, ['sailor_moon_ar'] = true, ['lilith_ar'] = true, ['mitsuru_ar'] = true, ['giorno_ar'] = true, ['weiss_ar'] = true, ['shana_ar'] = true, ['rentaro_ar'] = true, ['batman_ar'] = true, ['yang_ar'] = true, ['johnny_ar'] = true, ['alucard_ar'] = true, ['youmu_ar'] = true, ['iori_ar'] = true, ['rose_ar'] = true, ['kuroyukihime_ar'] = true, ['mokou_ar'] = true, ['yuuka_ar'] = true, ['eri_ar'] = true, ['avdol_ar'] = true, ['gohan_ar'] = true, ['goku_ar'] = true, ['index_ar'] = true, ['ragna_ar'] = true, ['hazama_ar'] = true, ['bullet_ar'] = true, ['izayoi_ar'] = true, ['celica_ar'] = true, ['diavolo_ar'] = true, ['rohan_ar'] = true, ['mario_ar'] = true, ['osaka_ar'] = true, ['luigi_ar'] = true, ['sonic_ar'] = true, ['shadow_ar'] = true, ['emi_ar'] = true, ['kirino_ar'] = true, ['akko_ar'] = true, ['battlerbeatrice_ar'] = true, ['diana_ar'] = true}
AR.movelistArtX = 1040
AR.movelistArtY = 712
AR.movelistArtScale = 1.0

function AR.drawMovelistArt(ref)
	if ref == nil or main.t_selChars[ref + 1] == nil then
		return
	end
	local key = keyOf(main.t_selChars[ref + 1])
	local d = AR.data[key]
	if d == nil or not AR.movelistChars[key] then
		return
	end
	local a = anim(7700, d.n, 2)
	animSetScale(a, AR.movelistArtScale, AR.movelistArtScale)
	main.f_animPosDraw(a, AR.movelistArtX, AR.movelistArtY, 1)
end

-- AR replay screen art: Homura (the time looper) stands at the right of the REPLAYS list
if main ~= nil and main.f_menuCommonDraw ~= nil and not AR.replayArtWrapped then
	AR.replayArtWrapped = true
	local drawNext = main.f_menuCommonDraw
	main.f_menuCommonDraw = function(t, item, cursorPosY, moveTxt, sec, ...)
		if active() and sec == motif.replay_info then
			pcall(function()
				for _, d in pairs({AR.data['homura_ar']}) do
					local a = anim(7700, d.n, 1)   -- layer 1: over the background
					animSetScale(a, 1, 1)
					main.f_animPosDraw(a, 1100, 712, 1)
				end
			end)
		end
		return drawNext(t, item, cursorPosY, moveTxt, sec, ...)
	end
end

if menu ~= nil and menu.f_commandlistRender ~= nil then
	local commandlistRenderOrig = menu.f_commandlistRender
	menu.f_commandlistRender = function(sec, t, ...)
		-- drawn first, so the list (and its dark overlay, right side only) sits on top:
		-- the pause menu's purple gradient (the Command List screen doesn't draw it), then the art
		if active() then
			-- static behind everything, the character on the right, then the panel the list is printed on
			AR.p4Tick = AR.p4Tick + 1
			main.f_animPosDraw(AR.scaledL(7300, math.floor(AR.p4Tick / 2) % 4, 3, 2), 0, 0, 1)
			if t ~= nil and t.tbl ~= nil then
				AR.drawMovelistArt(t.tbl.ref)
			end
			main.f_animPosDraw(anim(7584, 0, 2), 0, 0, 1)
		end
		return commandlistRenderOrig(sec, t, ...)
	end
end

-- Options and pause: striped banner list when every row is a plain known entry, dark panel + normal text for rows with values
function AR.scaledL(g, i, s, l)
	local a = anim(g, i, l)
	animSetScale(a, s, s)
	animUpdate(a)
	return a
end

local function pausedRef()
	if menu == nil or menu.t_movelists == nil then
		return nil
	end
	local m = menu.t_movelists[menu.movelistChar or 1]
	return m ~= nil and m.tbl ~= nil and m.tbl.ref or nil
end

local function bannerRows(t)
	local ids = {}
	for i, v in ipairs(t) do
		if tostring(v.itemname):match('^spacer') then
			ids[i] = false                -- blank gap row
		else
			local id = AR.menuLabels[v.displayname]
			if id == nil or (v.vardisplay ~= nil and v.vardisplay ~= '') or (v.infodisplay ~= nil and v.infodisplay ~= '') then
				return nil
			end
			ids[i] = id
		end
	end
	return ids
end

function AR.panelMenu(orig, t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts, cfg)
	local L = cfg.layer
	if cfg.clear then
		AR.menuTick = AR.menuTick + 1
		clearColor(10, 4, 20)
		main.f_animPosDraw(AR.scaledL(7300, math.floor(AR.menuTick / 2) % 4, 3, L), 0, 0, 1)
		local by = (AR.menuTick * 1.2) % 720
		main.f_animPosDraw(anim(7301, 0, L), 0, by, 1)
		main.f_animPosDraw(anim(7301, 0, L), 0, by - 720, 1)
		main.f_animPosDraw(anim(7581, 0, L), 0, 0, 1)
	else
		main.f_animPosDraw(anim(7602, 0, L), 0, 0, 1)
		AR.drawMovelistArt(pausedRef())
	end
	local o = {}
	for k, v in pairs(opts or {}) do o[k] = v end
	o.skipBG0, o.skipBG1 = true, true
	local ids = bannerRows(t)
	local m = sec.menu
	local vb, vc = m.boxbg.visible, m.boxcursor.visible
	m.boxbg.visible = false
	if ids == nil then
		main.f_animPosDraw(anim(7583, 0, L), 0, 0, 1)
		m.boxcursor.visible = vc
		orig(t, item, cursorPosY, moveTxt, sec, bg, true, o)
	else
		main.f_animPosDraw(anim(7580, cfg.header, L), 0, 0, 1)
		m.boxcursor.visible = false
		o.skipTitle = true
		local t2 = {}
		for i, v in ipairs(t) do
			local c = {}
			for k, val in pairs(v) do c[k] = val end
			c.displayname = ''
			t2[i] = c
		end
		orig(t2, item, cursorPosY, moveTxt, sec, bg, true, o)
		local y = cfg.y0
		for i = 1, #t do
			local x = 48 - (i - 1) * 5
			if ids[i] == false then
				y = y + 16
			elseif i == item then
				main.f_animPosDraw(anim(7563, math.min(i - 1, 11), L), 0, y, 1)
				main.f_animPosDraw(anim(7562, ids[i], L), x + 18, y + 10, 1)
				y = y + 76
			else
				main.f_animPosDraw(anim(7561, ids[i], L), x + 10, y + 2, 1)
				y = y + 54
			end
		end
	end
	m.boxbg.visible, m.boxcursor.visible = vb, vc
	if cfg.clear then
		refresh()
	end
end

if main ~= nil and main.f_menuCommonDraw ~= nil and not AR.panelWrapped then
	AR.panelWrapped = true
	local drawPrev = main.f_menuCommonDraw
	main.f_menuCommonDraw = function(t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts)
		if active() then
			if sec == motif.option_info and not skipClear then
				return AR.panelMenu(drawPrev, t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts, {layer = 0, clear = true, header = 0, y0 = 128})
			end
			local pm = motif.pause_menu
			if pm ~= nil and skipClear and (sec == pm.pause_menu or sec == pm.training_pause_menu) then
				return AR.panelMenu(drawPrev, t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts, {layer = 2, clear = false, header = 1, y0 = 170})
			end
		end
		return drawPrev(t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts)
	end
end

return AR
