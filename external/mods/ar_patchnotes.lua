-- Abstract Reordered: PATCH NOTES on the main menu (above OPTIONS).
-- The text lives in data/AbstractReordered/patchnotes.txt and is read again every time the screen is opened.
--   [general]            notes about the whole game
--   [Broly_AR]           notes about one character (its folder name under chars/)
-- Every other line is shown as written; lines starting with ; are ignored.
-- Characters are listed only when they have notes, and shown like the Command List: art on the right.

local P = {}
P.file = 'data/AbstractReordered/patchnotes.txt'

local LEFT, TOP, WIDTH = 56, 170, 650      -- text area inside the dark panel
local LINE, ROWS = 34, 14                  -- line height and lines per page
local WHITE, PINK, GREY = {255, 255, 255}, {255, 130, 215}, {165, 150, 190}

local function cadenza()
	return package.loaded['data.AbstractReordered.cadenza']
end

---------------------------------------------------------------- data
function P.load()
	local general, chars, order = {}, {}, {}
	local f = io.open(P.file, 'r')
	if f == nil then
		return general, chars, order
	end
	local cur = nil
	for line in f:lines() do
		line = line:gsub('^\239\187\191', ''):gsub('%s+$', '')
		local sec = line:match('^%[(.-)%]$')
		if sec then
			if sec:lower() == 'general' then
				cur = general
			else
				local key = sec:lower()
				if chars[key] == nil then
					chars[key] = {folder = sec, lines = {}}
					table.insert(order, key)
				end
				cur = chars[key].lines
			end
		elseif cur ~= nil and not line:match('^%s*;') then
			table.insert(cur, line)
		end
	end
	f:close()
	local function trim(t)                  -- no blank lines at either end
		while #t > 0 and t[1] == '' do table.remove(t, 1) end
		while #t > 0 and t[#t] == '' do table.remove(t) end
	end
	trim(general)
	for i = #order, 1, -1 do
		trim(chars[order[i]].lines)
		if #chars[order[i]].lines == 0 then
			table.remove(order, i)
		end
	end
	return general, chars, order
end

-- select-screen entry of a character folder: its name and its index (for the art)
local function findChar(key)
	for i, ch in ipairs(main.t_selChars or {}) do
		if ch.char ~= nil and ch.char ~= 'randomselect' then
			local folder = tostring(ch.char):gsub('\\', '/'):gsub('^chars/', ''):match('^[^/]+') or ''
			if folder:gsub('%.def$', ''):lower() == key then
				return ch.name, i - 1
			end
		end
	end
	return nil, nil
end

---------------------------------------------------------------- drawing
local function textData()
	return motif.title_info.textinput.TextSpriteData
end

local function text(str, x, y, col, scale)
	local ts = textData()
	textImgReset(ts)
	pcall(textImgSetPos, ts, x, y)
	pcall(textImgSetScale, ts, scale or 1, scale or 1)
	pcall(textImgSetAlign, ts, 1)
	pcall(textImgSetWindow, ts, 0, 0, motif.info.localcoord[1], motif.info.localcoord[2])
	pcall(textImgSetColor, ts, col[1], col[2], col[3], 255)
	textImgSetText(ts, str)
	pcall(textImgSetLayerno, ts, 2)          -- over the art and the panel
	textImgDraw(ts)
end

local function textWidth(str)
	local ok, w = pcall(textImgGetTextWidth, textData(), str)
	if ok and type(w) == 'number' and w > 0 then
		return w
	end
	return #str * 12
end

---------------------------------------------------------------- move list glyphs (_D_DF_F, ^A, ...)
-- same codes and pictures as the Command List
local glyphKeys = nil

local function glyphAt(str, pos)
	if glyphKeys == nil then
		glyphKeys = {}
		for k, g in pairs(motif.glyphs or {}) do
			if type(k) == 'string' and g.Size ~= nil and g.AnimData ~= nil and k:match('^[%^_]') then
				table.insert(glyphKeys, k)
			end
		end
		table.sort(glyphKeys, function(a, b) return #a > #b end)
	end
	for _, k in ipairs(glyphKeys) do
		if str:sub(pos, pos + #k - 1) == k then
			return k
		end
	end
	return nil
end

-- a string as a list of text runs and glyph codes
local function parts(str)
	local out, run, i = {}, '', 1
	while i <= #str do
		local c = str:sub(i, i)
		local k = (c == '_' or c == '^') and glyphAt(str, i) or nil
		if k then
			if run ~= '' then
				table.insert(out, {text = run})
				run = ''
			end
			table.insert(out, {glyph = k})
			i = i + #k
		else
			run = run .. c
			i = i + 1
		end
	end
	if run ~= '' then
		table.insert(out, {text = run})
	end
	return out
end

local function fontHeight()
	local f = motif.files.font['font' .. tostring(motif.title_info.textinput.font[1])]
	return f ~= nil and f.size ~= nil and f.size[2] or 27
end

local function glyphScale(k, scale)
	return fontHeight() * scale * 0.85 / motif.glyphs[k].Size[2]
end

local function lineWidth(str, scale)
	local w = 0
	for _, p in ipairs(parts(str)) do
		if p.glyph then
			w = w + motif.glyphs[p.glyph].Size[1] * glyphScale(p.glyph, scale) + 3
		else
			textImgReset(textData())
			w = w + textWidth(p.text) * scale
		end
	end
	return w
end

-- one line with glyphs; y is the text baseline, like text()
local function rich(str, x, y, col, scale)
	scale = scale or 1
	if not str:find('[_%^]') then
		text(str, x, y, col, scale)
		return
	end
	for _, p in ipairs(parts(str)) do
		if p.glyph then
			local g = motif.glyphs[p.glyph]
			local s = glyphScale(p.glyph, scale)
			pcall(function()
				animSetScale(g.AnimData, s, s)
				animSetPos(g.AnimData, math.floor(x), math.floor(y + 5 * scale))
				animSetWindow(g.AnimData, 0, 0, motif.info.localcoord[1], motif.info.localcoord[2])
				animSetLayerno(g.AnimData, 2)
				animDraw(g.AnimData)
			end)
			x = x + g.Size[1] * s + 3
		else
			text(p.text, x, y, col, scale)
			textImgReset(textData())
			x = x + textWidth(p.text) * scale
		end
	end
end

-- word wrap; a wrapped "- " bullet keeps its indent
local function wrap(lines)
	local out = {}
	textImgReset(textData())
	for _, line in ipairs(lines) do
		if line == '' then
			table.insert(out, '')
		else
			local indent = line:match('^%s*[-*] ') and '   ' or ''
			local row = line:match('^%s*') or ''
			local empty = true
			for word in line:gmatch('%S+') do
				local try = empty and (row .. word) or (row .. ' ' .. word)
				if not empty and lineWidth(try, 1) > WIDTH then
					table.insert(out, row)
					row = indent .. word
				else
					row = try
				end
				empty = false
			end
			table.insert(out, row)
		end
	end
	return out
end

local function frame(tick, ref)
	-- screens with no character of their own (the first list, general changes) show Sailor Mercury
	if ref == nil then
		local _, mercury = findChar('sailor_mercury_ar')
		ref = mercury
	end
	local AR = cadenza()
	clearColor(10, 4, 20)
	if AR ~= nil then
		pcall(function()
			main.f_animPosDraw(AR.scaledL(7300, math.floor(tick / 2) % 4, 3, 2), 0, 0, 1)
			if ref ~= nil then
				AR.drawMovelistArt(ref)
			end
			main.f_animPosDraw(AR.scaledL(7585, 0, 1, 2), 0, 0, 1)
		end)
	end
end

local function finishFrame()
	refresh()
end

---------------------------------------------------------------- input
local function snd(kind)
	pcall(function()
		local s = motif.title_info
		local v = kind == 'cancel' and s.cancel.snd or (kind == 'done' and s.cursor.done.snd.default or s.cursor.move.snd)
		sndPlay(motif.Snd, v[1], v[2])
	end)
end

local function input()
	local m = motif.title_info.menu
	if esc() or getInput(-1, m.cancel.key) then
		esc(false)
		return 'cancel'
	elseif getInput(-1, m.done.key) then
		return 'done'
	elseif getInput(-1, {'U'}) then
		return 'up'
	elseif getInput(-1, {'D'}) then
		return 'down'
	elseif getInput(-1, {'L'}) then
		return 'left'
	elseif getInput(-1, {'R'}) then
		return 'right'
	end
	return nil
end

---------------------------------------------------------------- screens
-- a list to pick from; returns the chosen index, or nil on cancel. art(i) = character shown beside it
local function pick(title, rows, start, art, empty)
	local sel, t, top = start or 1, 0, 1
	while true do
		t = t + 1
		if sel < top then top = sel end
		if sel > top + ROWS - 2 then top = sel - ROWS + 2 end
		frame(t, art and art(sel) or nil)
		text(title, LEFT, TOP, GREY)
		local y = TOP + 52
		if empty then
			text(empty, LEFT, y, WHITE)
			y = y + 60
		end
		for i = top, math.min(#rows, top + ROWS - 2) do
			text(rows[i], i == sel and LEFT + 24 or LEFT, y, i == sel and PINK or WHITE, 1.15)
			if i == sel then
				text('>', LEFT, y, PINK, 1.15)
			end
			y = y + 44
			if y > 690 then break end
		end
		finishFrame()
		if t > 8 then
			local k = input()
			if k == 'up' then
				sel = (sel - 2) % #rows + 1
				snd('move')
			elseif k == 'down' then
				sel = sel % #rows + 1
				snd('move')
			elseif k == 'done' then
				snd('done')
				return sel
			elseif k == 'cancel' then
				snd('cancel')
				return nil
			end
		end
	end
end

-- scrolling text pages; pages = {{title, lines, ref}}, left/right changes page. Returns the page left on
local function read(pages, start)
	local n, t, first = start or 1, 0, 1
	local wrapped = {}
	while true do
		t = t + 1
		local pg = pages[n]
		if wrapped[n] == nil then
			wrapped[n] = wrap(pg.lines)
		end
		local lines = wrapped[n]
		local last = math.max(1, #lines - ROWS + 2)
		first = math.min(first, last)
		frame(t, pg.ref)
		text(#pages > 1 and string.format('<  %s  >    %d / %d', pg.title, n, #pages) or pg.title, LEFT, TOP, PINK, 1.2)
		local y = TOP + 50
		for i = first, math.min(#lines, first + ROWS - 2) do
			local line = lines[i]
			-- dates and headings (no bullet, no indent) stand out in grey
			rich(line, LEFT, y, line:match('^%d%d%d%d%-%d%d%-%d%d') and GREY or WHITE)
			y = y + LINE
		end
		local hint = 'ESC: back'
		if #lines > ROWS - 1 then
			hint = 'UP / DOWN: scroll    ' .. hint
			if first > 1 then text('^', LEFT + WIDTH, TOP + 50, GREY) end
			if first < last then text('v', LEFT + WIDTH - 40, TOP + 50 + LINE * (ROWS - 2), GREY) end
		end
		if #pages > 1 then
			hint = 'LEFT / RIGHT: character    ' .. hint
		end
		text(hint, 24, 702, GREY, 0.75)
		finishFrame()
		if t > 8 then
			local k = input()
			if k == 'up' and first > 1 then
				first = first - 1
				snd('move')
			elseif k == 'down' and first < last then
				first = first + 1
				snd('move')
			elseif (k == 'left' or k == 'right') and #pages > 1 then
				n = (n - 1 + (k == 'left' and -1 or 1)) % #pages + 1
				first = 1
				snd('move')
			elseif k == 'cancel' or k == 'done' then
				snd('cancel')
				return n
			end
		end
	end
end

function P.screen()
	local general, chars, order = P.load()
	local pages, names = {}, {}
	for _, key in ipairs(order) do
		local name, ref = findChar(key)
		table.insert(pages, {title = name or chars[key].folder, lines = chars[key].lines, ref = ref})
	end
	table.sort(pages, function(a, b) return a.title:lower() < b.title:lower() end)
	for _, pg in ipairs(pages) do
		table.insert(names, pg.title)
	end

	local rows, kinds = {}, {}
	if #general > 0 then
		table.insert(rows, 'GENERAL CHANGES')
		table.insert(kinds, 'general')
	end
	if #pages > 0 then
		table.insert(rows, 'CHARACTERS')
		table.insert(kinds, 'chars')
	end
	local empty = #rows == 0 and 'No patch notes yet.' or nil
	table.insert(rows, 'BACK')
	table.insert(kinds, 'back')

	local sel, who = 1, 1
	while true do
		local c = pick('Abstract Reordered', rows, sel, nil, empty)
		if c == nil or kinds[c] == 'back' then
			return
		end
		sel = c
		if kinds[c] == 'general' then
			read({{title = 'GENERAL CHANGES', lines = general}})
		else
			while true do
				local i = pick('Pick a character', names, who, function(i) return pages[i].ref end)
				if i == nil then
					break
				end
				who = read(pages, i)
			end
		end
	end
end

local function restoreText()
	local ts = textData()
	pcall(textImgReset, ts)
	pcall(textImgSetLayerno, ts, 0)          -- back to the motif's layer
end

---------------------------------------------------------------- menu entry
if main ~= nil and main.t_itemname ~= nil then
	main.t_itemname.arpatchnotes = function(t, item)
		local ok, err = pcall(P.screen)
		restoreText()
		if not ok then
			local f = io.open('save/ar_patchnotes_error.txt', 'w')
			if f then
				f:write(tostring(err))
				f:close()
			end
		end
		return nil
	end
	-- menus are built after mods load
	pcall(main.f_appendItemname, motif.title_info.menu, '', 'arpatchnotes', 'PATCH NOTES', 'options')
end

AR_PATCHNOTES = P
return P
