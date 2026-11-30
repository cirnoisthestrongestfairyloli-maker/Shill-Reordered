-- Abstract Reordered: training options screen for the pause menu (sections, segmented choices), plus the
-- input display and frame meter it can switch on. Everything is guarded so it can never stop a match.
-- Art: 1x1 colour pixels in data/AbstractReordered/lifebar_gauges.sff group 20, stretched into boxes.

local T = {sel = 1, top = 1, hist = {}, frames = {{}, {}}, idle = 0, reported = false}
local SFF = 'data/AbstractReordered/lifebar_gauges.sff'
-- colours: images of group 20
local PANEL, RED, DIM, STRIPE, GREEN, ORANGE, BLUE, GREY = 0, 1, 2, 3, 4, 5, 6, 7
local sff, anims = nil, {}

local function report(err)
	if T.reported then return end
	T.reported = true
	local f = io.open('save/ar_trainmenu_error.txt', 'w')
	if f then
		f:write(tostring(err))
		f:close()
	end
end

local function box(colour, x, y, w, h, key)
	local k = colour .. '|' .. key
	if anims[k] == nil then
		sff = sff or sffNew(SFF)
		local a = animNew(sff, '20,' .. colour .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetLayerno(a, 1)
		animUpdate(a)
		anims[k] = a
	end
	local a = anims[k]
	animSetScale(a, w, h)
	animReset(a, {'pos'})
	animAddPos(a, x, y)
	animDraw(a)
	animUpdate(a)
end

-- the purple art: group, image, stretched to w x h (nil = its own size)
local ART = 'data/AbstractReordered/trainmenu.sff'
local SIZE = {[0] = {1280, 720}, [1] = {920, 40}, [2] = {148, 30}}
local artSff, artAnims = nil, {}
local function art(g, i, x, y, w, h, key, bw, bh)
	local k = g .. ',' .. i .. '|' .. key
	if artAnims[k] == nil then
		artSff = artSff or sffNew(ART)
		local a = animNew(artSff, g .. ',' .. i .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetLayerno(a, 1)
		animUpdate(a)
		artAnims[k] = a
	end
	local a = artAnims[k]
	local size = SIZE[g]
	bw, bh = bw or (size and size[1]), bh or (size and size[2])
	animSetScale(a, (w and bw) and w / bw or 1, (h and bh) and h / bh or 1)
	animReset(a, {'pos'})
	animAddPos(a, x, y)
	animDraw(a)
	animUpdate(a)
end

local function text(str, x, y, scale)
	local ts = motif.title_info.textinput.TextSpriteData
	textImgReset(ts)
	pcall(textImgSetPos, ts, math.floor(x), math.floor(y))
	pcall(textImgSetScale, ts, scale, scale)
	pcall(textImgSetLayerno, ts, 2)
	textImgSetText(ts, str)
	textImgDraw(ts)
	textImgReset(ts)
	pcall(textImgSetLayerno, ts, 0)
end

-- matches run at the stage's shape: the part of the 1280 wide menu space that is really visible
local function visible()
	local old = id()
	local aspect = 4 / 3
	if player(1) then
		local w, h = screenWidth(), screenHeight()
		if h and h > 0 then aspect = w / h end
	end
	playerId(old)
	local width = math.min(1280, 720 * aspect)
	return (1280 - width) / 2, width
end

---------------------------------------------------------------- the options screen
local YESNO = {{displayname = 'YES'}, {displayname = 'NO'}}
local ROWS = {
	{head = 'THE DUMMY', art = 1},
	{name = 'dummycontrol', label = 'Control'},
	{name = 'ailevel', label = 'CPU level'},
	{name = 'dummymode', label = 'Stance'},
	{name = 'guardmode', label = 'Guard'},
	{name = 'distance', label = 'Distance'},
	{name = 'buttonjam', label = 'Repeat button'},
	{name = 'fallrecovery', label = 'Recovery'},
	{head = 'LIFE AND ENERGY', art = 2},
	{name = 'liferefill', label = 'Life'},
	{name = 'meter', label = 'Energy'},
	{head = 'ON SCREEN', art = 3},
	{name = 'damageinfo', label = 'Attack data', values = YESNO},
	{name = 'arinputs', label = 'Inputs', values = YESNO, default = 2},
	{name = 'arframes', label = 'Frame meter', values = YESNO, default = 2},
	{head = 'ACTIONS', art = 4},
	{action = 'moves', label = 'Move list and preview'},
	{action = 'buttons', label = 'Button config'},
	{action = 'reset', label = 'Reset position'},
	{action = 'back', label = 'Back'},
}

local function valuesOf(row)
	return row.values or menu.t_valuename[row.name] or {}
end

local function current(row)
	local n = #valuesOf(row)
	local v = menu[row.name] or row.default or 1
	return math.max(1, math.min(n, v))
end

local function step(i, dir)
	repeat
		i = (i - 1 + dir) % #ROWS + 1
	until not ROWS[i].head
	return i
end

local function sound(sec, snd)
	pcall(function() sndPlay(motif.Snd, snd[1], snd[2]) end)
end

local function leave(sec)
	sound(sec, sec.cancel.snd)
	if menu.currentMenu[1] ~= menu.currentMenu[2] then
		pcall(main.f_menuSnap, sec)
	end
	menu.currentMenu[1] = menu.currentMenu[2]
end

local function draw()
	local left, width = visible()
	local w = math.min(width - 40, 920)
	local x = left + (width - w) / 2
	art(0, 0, 0, 0, nil, nil, 'bg')
	art(4, 0, x - 10, 6, nil, nil, 'title')
	-- 13 lines fit; keep the selected one in view
	local lines = 13
	if T.sel <= T.top then T.top = math.max(1, T.sel - 1) end
	if T.sel >= T.top + lines then T.top = T.sel - lines + 1 end
	for slot = 0, lines - 1 do
		local i = T.top + slot
		local row = ROWS[i]
		if not row then break end
		local y = 90 + slot * 45
		if row.head then
			art(4, row.art, x - 6, y + 2, nil, nil, 'h' .. slot)
			local after = ({190, 300, 200, 160})[row.art]
			art(3, 0, x + after, y + 28, w - after, 3, 'rule' .. slot, 600, 3)
		else
			art(1, (i == T.sel) and 1 or 0, x, y + 2, w, 40, 'row' .. slot)
			text(row.label, x + 22, y + 31, 0.55)
			if row.name then
				local values, cur = valuesOf(row), current(row)
				local right = x + w - 14
				if #values >= 2 and #values <= 4 then
					local seg = math.min(150, (w - 290) / #values)
					for v = 1, #values do
						local sx = right - (#values - v + 1) * seg
						local image = (v == cur) and (i == T.sel and 2 or 1) or 0
						art(2, image, sx + 2, y + 7, seg - 4, 30, 'seg' .. slot .. '_' .. v)
						text(tostring(values[v].displayname or v):upper(), sx + 12, y + 29, 0.38)
					end
				else
					local label = values[cur] and tostring(values[cur].displayname) or '-'
					if row.name == 'ailevel' then
						for v = 1, #values do
							art(2, (v <= cur) and (i == T.sel and 2 or 1) or 0, right - 296 + v * 24, y + 11, 24, 22, 'lv' .. v)
						end
						text(label, right - 56, y + 31, 0.5)
					else
						text('<   ' .. label:upper() .. '   >', right - 300, y + 31, 0.5)
					end
				end
			end
		end
	end
	text('UP / DOWN: choose     LEFT / RIGHT: change     CONFIRM: select     BACK: return', x, 702, 0.4)
end

---------------------------------------------------------------- button config
local KEYS = {
	{key = 'up', label = 'Up'}, {key = 'down', label = 'Down'}, {key = 'left', label = 'Left'}, {key = 'right', label = 'Right'},
	{key = 'a', label = 'Light (A)'}, {key = 'b', label = 'Medium (B)'}, {key = 'c', label = 'Heavy (C)'},
	{key = 'x', label = 'Unique (X)'}, {key = 'y', label = 'Grab (Y)'}, {key = 'z', label = 'Parry (Z)'},
	{key = 'start', label = 'Start'}, {key = 'w', label = 'Select / reset position'},
}
local CFG = {player = 1, device = 1, sel = 3, top = 1, capture = nil}
local DEVICES = {{name = 'Keyboard', cfg = 'Keys'}, {name = 'Gamepad', cfg = 'Joystick'}}

local function option(name)
	return DEVICES[CFG.device].cfg .. '_P' .. CFG.player .. '.' .. name
end

local function bound(name)
	local ok, v = pcall(gameOption, option(name))
	return ok and tostring(v) or '-'
end

local function buttonRows()
	local rows = {{label = 'Player', value = 'Player ' .. CFG.player, pick = 'player'},
		{label = 'Device', value = DEVICES[CFG.device].name, pick = 'device'}}
	for _, k in ipairs(KEYS) do
		rows[#rows + 1] = {label = k.label, value = bound(k.key), key = k.key}
	end
	rows[#rows + 1] = {label = 'Back', back = true}
	return rows
end

-- give a button a new input; whatever used that input before gets the old one, so nothing is left unbound
local function assign(name, input)
	local old = bound(name)
	for _, k in ipairs(KEYS) do
		if k.key ~= name and bound(k.key) == input then
			modifyGameOption(option(k.key), old)
		end
	end
	modifyGameOption(option(name), input)
	options.f_setKeyConfig(DEVICES[CFG.device].cfg)
	pcall(options.f_saveCfg, false)
end

local function drawList(title, rows, sel, top, lines, rowDraw, hint)
	local left, width = visible()
	local w = math.min(width - 40, 920)
	local x = left + (width - w) / 2
	art(0, 0, 0, 0, nil, nil, 'bg')
	art(4, title, x - 10, 6, nil, nil, 'title')
	for slot = 0, lines - 1 do
		local row = rows[top + slot]
		if not row then break end
		rowDraw(row, x, 90 + slot * 45, w, top + slot == sel, slot)
	end
	text(hint, x, 702, 0.4)
end

local function buttonConfig(sec)
	local rows = buttonRows()
	if CFG.sel <= CFG.top then CFG.top = math.max(1, CFG.sel - 1) end
	if CFG.sel >= CFG.top + 13 then CFG.top = CFG.sel - 12 end
	local hint = 'UP / DOWN: choose     CONFIRM: set a new input     LEFT / RIGHT: player and device     BACK: return'
	if CFG.capture then hint = 'Press the new input now     (ESC: cancel)' end
	drawList(5, rows, CFG.sel, CFG.top, 13, function(row, x, y, w, on, slot)
		art(1, on and 1 or 0, x, y + 2, w, 40, 'row' .. slot)
		text(row.label, x + 22, y + 31, 0.55)
		if row.value then
			local value = row.value
			if on and CFG.capture then value = '...' end
			art(2, on and 2 or 0, x + w - 316, y + 7, 300, 30, 'val' .. slot)
			text(value, x + w - 290, y + 29, 0.45)
		end
	end, hint)

	local c = CFG.capture
	if c then
		if esc() then
			esc(false)
			resetKey()
			CFG.capture = nil
			return false
		end
		if c.wait > 0 then
			c.wait = c.wait - 1
			resetKey()
			return false
		end
		local input = ''
		if CFG.device == 1 then
			input = getKey()
		else
			local now = getJoystickKey(gameOption(option('Joystick')))
			if now == '' then
				c.released = true
			elseif c.released then
				input = now
			end
		end
		if input ~= '' and input ~= 'nil' and input ~= 'ESCAPE' then
			assign(c.key, input)
			resetKey()
			CFG.capture, CFG.cool = nil, 12
			sound(sec, sec.cursor.done.snd)
		end
		return false
	end
	if (CFG.cool or 0) > 0 then
		CFG.cool = CFG.cool - 1
		return false
	end
	local row = rows[CFG.sel]
	if esc() or getInput(-1, sec.menu.cancel.key) then
		esc(false)
		return true
	elseif getInput(-1, {'U'}) then
		CFG.sel = (CFG.sel - 2) % #rows + 1
		sound(sec, sec.cursor.move.snd)
	elseif getInput(-1, {'D'}) then
		CFG.sel = CFG.sel % #rows + 1
		sound(sec, sec.cursor.move.snd)
	elseif row.pick and (getInput(-1, {'L'}) or getInput(-1, {'R'}) or getInput(-1, sec.menu.done.key)) then
		if row.pick == 'player' then CFG.player = 3 - CFG.player else CFG.device = 3 - CFG.device end
		sound(sec, sec.cursor.move.snd)
	elseif getInput(-1, sec.menu.done.key) then
		if row.back then return true end
		if row.key then
			resetKey()
			CFG.capture = {key = row.key, wait = 10, released = false}
		end
	end
	return false
end

---------------------------------------------------------------- move list and preview
local MV = {sel = 1, top = 1, rows = {}, key = nil}
local codesByLength = nil

local function tokens(str)
	if not codesByLength then
		codesByLength = {}
		for k, g in pairs(motif.glyphs or {}) do
			if type(k) == 'string' and k:match('^[%^_]') and g.Size and g.AnimData then codesByLength[#codesByLength + 1] = k end
		end
		table.sort(codesByLength, function(a, b) return #a > #b end)
	end
	local out, run, i = {}, '', 1
	local function flush()
		run = run:gsub('^%s+', ''):gsub('%s+$', '')
		if run ~= '' then out[#out + 1] = {text = run} end
		run = ''
	end
	while i <= #str do
		local found = nil
		local ch = str:sub(i, i)
		if ch == '_' or ch == '^' then
			for _, k in ipairs(codesByLength) do
				if str:sub(i, i + #k - 1) == k then
					found = k
					break
				end
			end
		end
		if found then
			flush()
			out[#out + 1] = {glyph = found}
			i = i + #found
		else
			run = run .. ch
			i = i + 1
		end
	end
	flush()
	return out
end

local function parseMovelist(str)
	local rows, air = {}, false
	local waiting, describing = {}, {}
	for line in (str .. '\n'):gmatch('([^\n]*)\n') do
		line = line:gsub('\r', '')
		local head = line:match('^%s*<#%x+>(.-)</>')
		local name, input = line:match('^([^\t]+)\t+(.+)$')
		if name and input:find('[_%^]') then
			name = name:gsub('<[^>]->', ''):gsub('%s+$', '')
			local bars = line:match('%((%d) bars?%)')
			rows[#rows + 1] = {name = name, parts = tokens(input), cost = bars and ('-' .. bars .. '000') or nil,
				air = name:lower():find('%(air%)') ~= nil or name:lower():find('^air ') ~= nil}
			waiting[#waiting + 1] = rows[#rows]
			describing = {}
		elseif head then
			rows[#rows + 1] = {head = head}
			waiting, describing = {}, {}
		elseif line:match('^%s+%S') then
			-- moves listed one under another share the text below them
			if #waiting > 0 then describing, waiting = waiting, {} end
			local words = line:gsub('<[^>]->', ''):gsub('^%s+', '')
			for _, r in ipairs(describing) do
				r.desc = r.desc and (r.desc .. ' ' .. words) or words
			end
		else
			waiting, describing = {}, {}
		end
	end
	return rows
end

local BITS = {U = 1, D = 2, B = 4, F = 8, a = 16, b = 32, c = 64, x = 128, y = 256, z = 512}

-- the frames of input that perform a move: one mask per frame (the first way written, if there are several)
local function sequence(row)
	local dirs, buttons, holdNext = {}, 0, false
	for _, p in ipairs(row.parts) do
		if p.text then
			if p.text:find('/') then break end
			if p.text:find('%[') then holdNext = true end
		else
			local button = p.glyph:match('^%^([ABCXYZ])$')
			local dir = p.glyph:match('^_([UDFB][FB]?)$')
			if button then
				buttons = buttons + BITS[button:lower()]
			elseif dir then
				local mask = 0
				for letter in dir:gmatch('.') do mask = mask + BITS[letter] end
				dirs[#dirs + 1] = {mask = mask, frames = holdNext and 60 or 3}
				holdNext = false
			end
		end
	end
	local frames = {}
	local function add(mask, n)
		for _ = 1, n do frames[#frames + 1] = mask end
	end
	if row.air then
		add(BITS.U, 4)
		add(0, 14)
	end
	for i, d in ipairs(dirs) do
		if i > 1 and dirs[i - 1].mask == d.mask then add(0, 2) end
		add(d.mask, d.frames)
	end
	if buttons > 0 then
		add((dirs[#dirs] and dirs[#dirs].mask or 0) + buttons, 3)
	end
	add(0, 1)
	return frames
end

local function loadMoves()
	local old = id()
	local str = ''
	-- in a 2 v 2 the second fighter of your team is player 3
	MV.team = player(3) and true or false
	if not MV.team then MV.who = 1 end
	MV.who = MV.who or 1
	MV.name, MV.out = '', true
	if player(MV.who) then
		local ok, s = pcall(getMovelist)
		if ok and s then str = s end
		local okName, n = pcall(name)
		if okName and n then MV.name = tostring(n) end
		local okOut, waiting = pcall(standby)
		MV.out = not (okOut and waiting)
	end
	playerId(old)
	if str ~= MV.key then
		MV.key, MV.rows, MV.sel, MV.top = str, parseMovelist(str), 1, 1
	end
	if MV.rows[MV.sel] and MV.rows[MV.sel].head then
		for i, r in ipairs(MV.rows) do
			if not r.head then MV.sel = i break end
		end
	end
end

local function moveIcons(row, x, y, slot)
	for n, p in ipairs(row.parts) do
		if p.glyph == '_+' then
			text('+', x + 4, y + 30, 0.55)
			x = x + 20
		elseif p.glyph then
			local g = motif.glyphs[p.glyph]
			local s = 26 / g.Size[2]
			local w = g.Size[1] * s
			art(2, 0, x, y + 6, w + 8, 32, 'ic' .. slot .. '_' .. n)
			animSetScale(g.AnimData, s, s)
			animSetPos(g.AnimData, math.floor(x + 4), math.floor(y + 9))
			animSetWindow(g.AnimData, 0, 0, 1280, 720)
			animSetLayerno(g.AnimData, 2)
			animDraw(g.AnimData)
			x = x + w + 12
		else
			text(p.text, x + 2, y + 29, 0.4)
			x = x + 10 + #p.text * 8
		end
	end
end

local function moveList(sec)
	loadMoves()
	local rows = MV.rows
	if MV.sel <= MV.top then MV.top = math.max(1, MV.sel - 1) end
	if MV.sel >= MV.top + 10 then MV.top = MV.sel - 9 end
	drawList(6, rows, MV.sel, MV.top, 10, function(row, x, y, w, on, slot)
		if row.head then
			text(row.head, x + 6, y + 32, 0.5)
			art(3, 0, x + 20 + #row.head * 13, y + 28, math.max(20, w - 20 - #row.head * 13), 3, 'rule' .. slot, 600, 3)
		else
			art(1, on and 1 or 0, x, y + 2, w, 40, 'row' .. slot)
			text(row.name:sub(1, 34), x + 22, y + 31, 0.5)
			moveIcons(row, x + 420, y, slot)
			if row.cost then text(row.cost, x + w - 90, y + 30, 0.45) end
		end
	end, MV.team and 'LEFT / RIGHT: other fighter     UP / DOWN: choose     CONFIRM: watch the move     BACK: return'
		or 'UP / DOWN: choose     CONFIRM: watch the move     BACK: return')
	if MV.team then
		local left, width = visible()
		text('< ' .. MV.name .. (MV.out and '' or '  (waiting)') .. ' >', left + width - 420, 52, 0.55)
		if not MV.out then text('Tag this fighter in to watch their moves.', left + width - 420, 80, 0.4) end
	end
	if #rows == 0 then text('This character has no move list.', 200, 200, 0.6) end
	local chosen = rows[MV.sel]
	if chosen and chosen.desc then
		local left, width = visible()
		local x = left + (width - math.min(width - 40, 920)) / 2
		local line, n = '', 0
		for word in (chosen.desc .. ' \1'):gmatch('%S+') do
			if word == '\1' or #line + #word > 82 then
				if line ~= '' and n < 4 then
					text(line, x + 8, 566 + n * 30, 0.46)
					n = n + 1
				end
				line = ''
			end
			if word ~= '\1' then line = line == '' and word or (line .. ' ' .. word) end
		end
	end

	local function step(dir)
		if #rows == 0 then return end
		for _ = 1, #rows do
			MV.sel = (MV.sel - 1 + dir) % #rows + 1
			if not rows[MV.sel].head then break end
		end
		sound(sec, sec.cursor.move.snd)
	end
	if esc() or getInput(-1, sec.menu.cancel.key) then
		esc(false)
		return true
	elseif getInput(-1, {'U'}) then
		step(-1)
	elseif getInput(-1, {'D'}) then
		step(1)
	elseif MV.team and (getInput(-1, {'L'}) or getInput(-1, {'R'})) then
		MV.who = MV.who == 1 and 3 or 1
		sound(sec, sec.cursor.move.snd)
	elseif getInput(-1, sec.menu.done.key) then
		local row = rows[MV.sel]
		if row and not row.head and MV.out then
			sound(sec, sec.cursor.done.snd)
			-- close the pause menu, then press the move's inputs for player 1
			T.play, T.playAt, T.playWait = sequence(row), 1, 20
			menu.currentMenu[1] = menu.currentMenu[2]
			menu.pauseExitDelay = gameOption('Input.PauseExitDelay')
		end
	end
	return false
end

-- called every unpaused training frame
local function playback()
	if not T.play then return end
	if T.playWait > 0 then
		T.playWait = T.playWait - 1
		return
	end
	local mask = T.play[T.playAt] or 0
	local old = id()
	if player(1) then mapSet('_ar_mv_mask', mask) end
	if player(3) then mapSet('_ar_mv_mask', mask) end
	playerId(old)
	T.playAt = T.playAt + 1
	if T.playAt > #T.play + 1 then T.play = nil end
end

local function screen(tbl, sec, bg)
	if menu._lastMenuTbl ~= tbl then
		menu._lastMenuTbl = tbl
		T.sel, T.top = 2, 1
		T.view = nil
		tbl.reset = false
	end
	local busy = not main.pauseMenuActive or fadeActive() or menu.pauseExitDelay >= 0
	if T.view == 'buttons' then
		if not busy and buttonConfig(sec) then T.view = nil sound(sec, sec.cancel.snd) end
		return
	elseif T.view == 'moves' then
		if not busy and moveList(sec) then T.view = nil sound(sec, sec.cancel.snd) end
		return
	end
	draw()
	if busy then
		return
	end
	local row = ROWS[T.sel]
	if esc() or getInput(-1, sec.menu.cancel.key) then
		esc(false)
		leave(sec)
	elseif getInput(-1, {'U'}) then
		T.sel = step(T.sel, -1)
		sound(sec, sec.cursor.move.snd)
	elseif getInput(-1, {'D'}) then
		T.sel = step(T.sel, 1)
		sound(sec, sec.cursor.move.snd)
	elseif row.name and (getInput(-1, {'L'}) or getInput(-1, {'R'})) then
		local n = #valuesOf(row)
		if n > 0 then
			local dir = getInput(-1, {'L'}) and -1 or 1
			menu[row.name] = (current(row) - 1 + dir) % n + 1
			sound(sec, sec.cursor.move.snd)
		end
	elseif getInput(-1, sec.menu.done.key) then
		if row.action == 'back' then
			leave(sec)
		elseif row.action == 'moves' or row.action == 'buttons' then
			T.view = row.action
			CFG.cool = 8
			sound(sec, sec.cursor.done.snd)
		elseif row.action == 'reset' then
			if player(1) then mapSet('_ar_trainReset', 1) end
		if player(3) then mapSet('_ar_trainReset', 1) end
			leave(sec)
			menu.pauseExitDelay = gameOption('Input.PauseExitDelay')
		elseif row.name then
			menu[row.name] = current(row) % #valuesOf(row) + 1
			sound(sec, sec.cursor.move.snd)
		end
	end
end

-- in training, "Command List" in the pause menu opens the move list with preview
local function hookCommandList()
	if T.commandHooked or not (menu and menu.t_itemname and menu.t_itemname.commandlist) then return end
	T.commandHooked = true
	local original = menu.t_itemname.commandlist
	local view = {}
	menu.t_itemname.commandlist = function(t, item, cursorPosY, moveTxt, sec)
		if gameMode() ~= 'training' or not menu.training then
			return original(t, item, cursorPosY, moveTxt, sec)
		end
		if getInput(-1, sec.menu.done.key) then
			sound(sec, sec.cursor.done.snd)
			CFG.cool = 8
			local first = true
			menu.currentMenu[1] = function()
				menu._lastMenuTbl = view
				local busy = not main.pauseMenuActive or fadeActive() or menu.pauseExitDelay >= 0
				local ok, back = pcall(function()
					if first or busy then
						first = false
						loadMoves()
						drawList(6, {}, 1, 1, 0, function() end, '')
						return false
					end
					return moveList(sec)
				end)
				if not ok then report(back) end
				if not ok or back then leave(sec) end
			end
			return false
		end
		return true
	end
end

-- swap the engine's plain training submenu for this screen once the pause menus exist
local function install()
	hookCommandList()
	local m = menu and menu.training and menu.training.submenu and menu.training.submenu.menutraining
	if not m or m.arScreen then return end
	local entry = menu.t_menuIndex and menu.t_menuIndex.training
	if not entry then return end
	local old = m.loop
	m.arScreen = true
	m.loop = function()
		local ok, err = pcall(screen, m, entry.sec, entry.bg)
		if not ok then
			report(err)
			if old then old() end
		end
	end
end

---------------------------------------------------------------- every settings and pause menu, in this style
local function menuKind(sec)
	if sec == motif.option_info then return 7 end
	local p = motif.pause_menu
	if p and sec and (sec == p.pause_menu or sec == p.training_pause_menu) then return 8 end
	return nil
end

local function styledMenu(t, item, sec, skipClear, title)
	pcall(main.f_preloadTick, 2)
	local left, width = visible()
	local w = math.min(width - 40, 920)
	local x = left + (width - w) / 2
	if not skipClear then clearColor(14, 6, 32) end
	art(0, 0, 0, 0, nil, nil, 'mbg')
	art(4, title, x - 10, 6, nil, nil, 'mtitle')
	local lines = 12
	local top = math.max(1, math.min(item - math.floor(lines / 2), #t - lines + 1))
	for slot = 0, lines - 1 do
		local i = top + slot
		local row = t[i]
		if not row then break end
		local y = 96 + slot * 46
		if not tostring(row.itemname):match('^spacer') then
			local on = i == item
			art(1, on and 1 or 0, x, y + 2, w, 41, 'm' .. slot)
			text(tostring(row.displayname or ''), x + 26, y + 31, 0.55)
			local value = row.vardisplay
			if value == nil or value == '' then value = row.infodisplay end
			if value ~= nil and value ~= '' then
				art(2, on and 2 or 0, x + w - 336, y + 8, 320, 30, 'mv' .. slot)
				text(tostring(value):sub(1, 30), x + w - 312, y + 30, 0.45)
			end
		end
	end
	if top > 1 then text('^ more', x + w - 90, 86, 0.4) end
	if top + lines <= #t then text('v more', x + w - 90, 672, 0.4) end
	text('UP / DOWN: choose     LEFT / RIGHT: change     CONFIRM: select     BACK: return', x, 702, 0.4)
	if not skipClear then refresh() end
end

local function wrapMenus()
	if not (main and main.f_menuCommonDraw) or T.menusWrapped then return end
	T.menusWrapped = true
	local original = main.f_menuCommonDraw
	main.f_menuCommonDraw = function(t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts)
		local title = menuKind(sec)
		if title then
			local ok, err = pcall(styledMenu, t, item, sec, skipClear, title)
			if ok then return end
			report(err)
		end
		return original(t, item, cursorPosY, moveTxt, sec, bg, skipClear, opts)
	end
end

-- Key Config / Joystick Config open the new Button Config screen instead of the engine's
local function hookKeyConfig()
	for device, name in ipairs({'keyboard', 'gamepad'}) do
		if options and options.t_itemname and options.t_itemname[name] and not T['opt' .. name] then
			T['opt' .. name] = true
			local original = options.t_itemname[name]
			options.t_itemname[name] = function(tbl, item, cursorPosY, moveTxt)
				local sec = motif.option_info
				if not getInput(-1, sec.menu.done.key) then return true end
				sound(sec, sec.cursor.done.snd)
				CFG.device, CFG.sel, CFG.top, CFG.cool, CFG.capture = device, 3, 1, 10, nil
				while true do
					local ok, back = pcall(buttonConfig, sec)
					if not ok then
						report(back)
						return original(tbl, item, cursorPosY, moveTxt)
					end
					refresh()
					if back then break end
				end
				sound(sec, sec.cancel.snd)
				resetKey()
				return true
			end
		end
		if menu and menu.t_itemname and menu.t_itemname[name] and not T['pause' .. name] then
			T['pause' .. name] = true
			local original = menu.t_itemname[name]
			local view = {}
			menu.t_itemname[name] = function(t, item, cursorPosY, moveTxt, sec)
				if not getInput(-1, sec.menu.done.key) then return true end
				sound(sec, sec.cursor.done.snd)
				CFG.device, CFG.sel, CFG.top, CFG.cool, CFG.capture = device, 3, 1, 10, nil
				local first = true
				menu.currentMenu[1] = function()
					menu._lastMenuTbl = view
					local busy = not main.pauseMenuActive or fadeActive() or menu.pauseExitDelay >= 0
					local ok, back = pcall(function()
						if first or busy then
							first = false
							drawList(5, {}, 1, 1, 0, function() end, '')
							return false
						end
						return buttonConfig(sec)
					end)
					if not ok then report(back) end
					if not ok or back then leave(sec) end
				end
				return false
			end
		end
	end
end

local function installMenus()
	wrapMenus()
	hookKeyConfig()
end

---------------------------------------------------------------- inputs and frame meter
local function held(key)
	local ok, v = pcall(inputTime, key)
	return ok and v and v > 0
end

-- what is held now: the move list icon codes (arrow first, then buttons)
local function readInput()
	-- arrows are drawn as the player sees them: left is the "back" arrow, right the "forward" one
	local v = held('U') and 'U' or (held('D') and 'D' or '')
	local h = held('L') and 'B' or (held('R') and 'F' or '')
	local codes = {}
	if v .. h ~= '' then codes[#codes + 1] = '_' .. v .. h end
	for _, b in ipairs({'a', 'b', 'c', 'x', 'y', 'z'}) do
		if held(b) then codes[#codes + 1] = '^' .. b:upper() end
	end
	return table.concat(codes, ' '), codes
end

-- one move list icon, ICON high, with its left edge at x; returns its width
local ICON = 28
local function icon(code, x, y)
	local g = motif.glyphs and motif.glyphs[code]
	if not g or not g.AnimData or not g.Size then return 0 end
	local s = ICON / g.Size[2]
	animSetScale(g.AnimData, s, s)
	animSetPos(g.AnimData, math.floor(x), math.floor(y))
	animSetWindow(g.AnimData, 0, 0, 1280, 720)
	animSetLayerno(g.AnimData, 2)
	animDraw(g.AnimData)
	return g.Size[1] * s
end

local function phase()
	if moveType() == 'H' then return BLUE end
	if moveType() == 'A' then
		local ok, hit = pcall(moveContact)
		return (ok and hit and hit > 0) and ORANGE or RED
	end
	if ctrl() then return GREEN end
	return GREY
end

local function tick()
	if gameMode() ~= 'training' then return end
	install()
	if not paused() then playback() end
	local inputs = (menu.arinputs or 2) == 1
	local frames = (menu.arframes or 2) == 1
	if not (inputs or frames) or paused() then return end
	local old = id()
	local p = {}
	for i = 1, 2 do
		if player(i) then
			p[i] = phase()
			if i == 1 and inputs then
				local now, codes = readInput()
				local top = T.hist[1]
				if top and top.what == now then
					top.n = math.min(999, top.n + 1)
				else
					table.insert(T.hist, 1, {what = now, codes = codes, n = 1})
					if #T.hist > 10 then table.remove(T.hist) end
				end
			end
		end
	end
	playerId(old)
	local left = visible()
	if inputs then
		-- newest on top: how long it was held, then the icons; nothing behind them
		for i, h in ipairs(T.hist) do
			local y = 142 + (i - 1) * 31   -- just under the Burst lamp
			text(string.format('%3d', h.n), left + 16, y + 21, 0.45)
			local x = left + 66
			for _, code in ipairs(h.codes) do
				x = x + icon(code, x, y) + 4
			end
		end
	end
	if frames and p[1] and p[2] then
		-- the strip restarts when something happens after both have been free for a while
		if p[1] == GREEN and p[2] == GREEN then
			T.idle = T.idle + 1
		else
			if T.idle > 20 then T.frames = {{}, {}} end
			T.idle = 0
		end
		if T.idle <= 20 then
			for i = 1, 2 do
				table.insert(T.frames[i], p[i])
				if #T.frames[i] > 90 then table.remove(T.frames[i], 1) end
			end
		end
		local x = left + 24
		art(3, 1, x - 8, 624, 90 * 9 + 16, 62, 'fmbg', 64, 64)
		for i = 1, 2 do
			for n, colour in ipairs(T.frames[i]) do
				box(colour, x + (n - 1) * 9, 630 + (i - 1) * 26, 7, 22, 'f' .. i .. '_' .. n)
			end
		end
		text('red: attack   orange: hit/blocked   blue: being hit   grey: busy   green: free', x - 8, 704, 0.36)
	end
end

if hook and hook.add then
	hook.add('menu.menu.loop', 'arTrainMenuInstall', function()
		local ok, err = pcall(install)
		if not ok then report(err) end
		ok, err = pcall(installMenus)
		if not ok then report(err) end
	end)
	hook.add('options.menu.loop', 'arStyledOptions', function()
		local ok, err = pcall(installMenus)
		if not ok then report(err) end
	end)
	hook.add('loop#training', 'arTrainOverlay', function()
		local ok, err = pcall(tick)
		if not ok then report(err) end
	end)
end
