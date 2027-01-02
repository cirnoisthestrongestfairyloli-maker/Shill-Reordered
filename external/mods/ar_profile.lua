-- Abstract Reordered: player card (BlazBlue style) with a CUSTOMIZE screen and a LEADERBOARD screen.
-- The card is saved in save/ar_profile.txt (name, icon, title, color, msg); the lobby helper sends it to other
-- players and keeps everyone it has heard from in save/ar_leaderboard.txt. Opened from the ONLINE LOBBY buttons.

ARProfile = ARProfile or {}
local P = ARProfile

P.file = 'save/ar_profile.txt'
P.boardFile = 'save/ar_leaderboard.txt'
P.titles = {'Rookie Challenger', 'Street Brawler', 'Combo Artist', 'Parry Specialist', 'Burst Saver', 'Grab Enjoyer',
	'Corner Carrier', 'Zoning Menace', 'Comeback Royalty', 'Training Room Hermit', 'SOS Brigade Member', 'Stand User',
	'Magical Girl', 'Soul Reaper', 'Super Saiyan', 'Gensokyo Resident', 'Final Boss', 'Just Here For Fun'}
-- titles added with "Card Maker.bat" (Titles tab): one per line, they follow the general ones (ids stay below 100)
do
	local f = io.open('data/AbstractReordered/lobby/titles_user.txt', 'r')
	if f then
		for line in f:lines() do
			line = line:gsub('[%c]', ''):gsub('^%s+', ''):gsub('%s+$', '')
			if line ~= '' and #P.titles < 99 then P.titles[#P.titles + 1] = line:sub(1, 28) end
		end
		f:close()
	end
end
-- one title per character (key without _ar). Title id = 100 + the character's sprite number.
P.charTitles = {
	haruhi = 'SOS Brigade Chief',
	ichigo = 'Substitute Soul Reaper',
	homura = 'Time Looper',
	broly = 'Legendary Super Saiyan',
	kuroko = 'Judgment Teleporter',
	meisaku = 'Gate Guardian',
	homer = 'Donut Connoisseur',
	stocking = 'Sweet Tooth Angel',
	sailor_mercury = 'Genius of Water',
	cureblack = 'Emissary of Light',
	aoko = 'The Fifth Magician',
	jotaro = 'Yare Yare Daze',
	ippo = 'Dempsey Roll Devotee',
	saber = 'King of Knights',
	kamijo = 'Imagine Breaker',
	gokublack = 'Zero Mortals',
	vegeta = 'Prince of Saiyans',
	madoka = 'Law of Cycles',
	sayaka = 'Knight of the Mermaid',
	sol = 'Flame of Corruption',
	panty = 'Fallen Angel on the Town',
	shiki = 'Death Line Reader',
	taiga = 'Palmtop Tiger',
	kumagawa = 'It Is Not My Fault',
	goku = 'Hero of Earth',
	gran = 'Skyfarer Captain',
	dio = 'Ruler of Time',
	ryuko = 'Scissor Blade Rebel',
	satsuki = 'Student Council President',
	sailor_moon = 'Guardian of Love and Justice',
	lilith = 'Soul Fragment',
	yoruichi = 'Flash Goddess',
	nicenature = 'Bronze Collector',
	mitsuru = 'Ice Queen Executor',
	giorno = 'Golden Dream',
	weiss = 'Snow Heiress',
	shana = 'Flame Haze',
	rentaro = 'Civil Officer',
	batman = 'The Dark Knight',
	yang = 'Burning Blonde',
	johnny = 'Golden Spin',
	alucard = 'No Life King',
	ryu = 'The Wandering Fist',
	akira = 'Rival School Rider',
	angel = 'Wild Angel',
	terry = 'Hungry Wolf',
	alex = 'Hyper Bomber',
	ash = 'Crimson Trickster',
	youmu = 'Half-Phantom Gardener',
	iori = 'Orochi Blood',
	rose = 'Soul Fortune Teller',
	kuroyukihime = 'Black Lotus',
	akko = 'The Believing Heart',
	diana = 'The Pride of House Cavendish',
	kirino = 'The Little Sister',
	emi = 'Hero of Ente Isla',
	mokou = 'Immortal Phoenix',
	yuuka = 'Flower Master',
	sumireko = 'Occult Club President',
	sanae = 'Living God of Wind',
	ragna = 'The Grim Reaper',
	hazama = 'Terumi the Serpent',
	bullet = 'Heat the Beat',
	izayoi = 'Gain Arts Knight',
	diavolo = 'King of Crimson',
	rohan = 'Manga Artist',
	mario = 'Mushroom Kingdom Plumber',
	luigi = 'The Man in Green',
	shadow = 'The Ultimate Life Form',
	sonic = 'The Fastest Thing Alive',
	osaka = 'Daydreaming Transfer Student',
	battlerbeatrice = 'The Endless Witch and Her Opponent',
	remilia = 'Scarlet Devil',
	reimu = 'Shrine Maiden of Paradise',
	eri = 'Bright Challenger',
	avdol = 'Magician of Red',
}
P.colors = {'Crimson', 'Azure', 'Violet', 'Emerald', 'Gold', 'Rose', 'Slate', 'Black'}
-- card pictures in lobby/cardbg.sff: group = id; animated ones have frames/ticks, zoom 2 = stored at half size
P.backgrounds = {
	{id = 0, name = 'Plain colour'},
	{id = 2, name = 'Destroyer God'},
	{id = 3, name = 'Asahi Hai'},
	{id = 5, name = 'Nerd Rage'},
	{id = 6, name = 'Orihime Plush'},
	{id = 7, name = 'Deep Thoughts'},
	{id = 8, name = 'Under the Stars'},
	{id = 10, name = 'The Nose'},
	{id = 13, name = 'Red Blossoms'},
	{id = 15, name = 'Goku Smile'},
	{id = 16, name = 'Duck Chat'},
	{id = 17, name = 'Nathaniel Bandy'},
	{id = 9, name = 'Deep Focus (moving)', frames = 26, ticks = 6},
	{id = 11, name = 'Night Club (moving)', frames = 114, ticks = 8, zoom = 2},
	{id = 12, name = 'Itoshi and Shidou (moving)', frames = 198, ticks = 8, zoom = 2},
	{id = 14, name = 'Donuts (moving)', frames = 28, ticks = 6},
}
local TIERS = {{0, 'Bronze'}, {1100, 'Silver'}, {1250, 'Gold'}, {1400, 'Platinum'}, {1550, 'Diamond'}, {1700, 'Master'}}

-------------------------------------------------------------------------- data
local function clean(s, n)
	s = tostring(s or ''):gsub('[%c\\]', ' '):gsub('^%s+', ''):gsub('%s+$', '')
	if #s > n then s = s:sub(1, n) end
	return s
end

local function readFile(path)
	local f = io.open(path, 'r')
	if not f then return '' end
	local t = f:read('*a') or ''
	f:close()
	return t
end

local function number(v, lo, hi, default)
	v = tonumber(v)
	if v == nil then return default end
	return math.max(lo, math.min(hi, math.floor(v)))
end

function P.load()
	local t = '\n' .. readFile(P.file)
	local function get(k) return t:match('\n' .. k .. '=([^\r\n]*)') end
	return {
		name = clean(get('name'), 20),
		icon = clean(get('icon'), 40):lower(),
		title = number(get('title'), 1, 999, 1),
		color = number(get('color'), 1, #P.colors, 3),
		msg = clean(get('msg'), 40),
		bg = number(get('bg'), 0, 99, 0),
		art = clean(get('art'), 40):lower(),
	}
end

function P.save(p)
	local f = io.open(P.file, 'w')
	if not f then return false end
	f:write('name=' .. clean(p.name, 20) .. '\nicon=' .. clean(p.icon, 40) .. '\ntitle=' .. p.title
		.. '\ncolor=' .. p.color .. '\nmsg=' .. clean(p.msg, 40) .. '\nbg=' .. (p.bg or 0) .. '\nart=' .. clean(p.art, 40) .. '\n')
	f:close()
	return true
end

-- our own ranked record
local function myRecord()
	local t = '\n' .. readFile('save/ar_ranked.txt')
	local function get(k, d) return tonumber(t:match('\n' .. k .. '=(%-?%d+)')) or d end
	return {rating = get('rating', 1000), wins = get('wins', 0), losses = get('losses', 0)}
end

local function myUid()
	return (readFile('save/ar_uid.txt'):gsub('%s', ''))
end

local function tier(r)
	local name = TIERS[1][2]
	for _, t in ipairs(TIERS) do
		if r >= t[1] then name = t[2] end
	end
	return name
end

-- extra icons that are not characters: pictures in lobby.sff group 25
P.icons = {
	{key = 'photo_glasses', name = 'Glasses', i = 0},
}
local custom = {}
-- icons made with "Card Maker.bat": key|name|image|file, pictures in lobby/cardbg.sff group 100
for line in readFile('data/AbstractReordered/lobby/icons_user.txt'):gmatch('[^\r\n]+') do
	local key, name, i = line:match('^([%w_]+)|([^|]*)|(%d+)|')
	if key then
		P.icons[#P.icons + 1] = {key = key:lower(), name = name, i = tonumber(i), user = true}
	end
end

-- backgrounds the player added with "Add card backgrounds.bat": id|name|frames|ticks|zoom|file
for line in readFile('data/AbstractReordered/lobby/cardbg_user.txt'):gmatch('[^\r\n]+') do
	local id, name, frames, ticks, zoom = line:match('^(%d+)|([^|]*)|(%d+)|(%d+)|(%d+)|')
	if id then
		local b = {id = tonumber(id), name = clean(name, 40), zoom = tonumber(zoom)}
		if tonumber(frames) > 1 then b.frames, b.ticks = tonumber(frames), math.max(1, tonumber(ticks)) end
		P.backgrounds[#P.backgrounds + 1] = b
	end
end

-- roster: folder key -> sprite number in cadenza.sff, in select.def order
local roster, spriteOf
local function loadRoster()
	if roster then return end
	roster, spriteOf = {}, {}
	for key, n in readFile('data/AbstractReordered/cadenza.lua'):gmatch("%['([%w_]+)'%]%s*=%s*{n = (%d+)") do
		spriteOf[key] = tonumber(n)
	end
	local sel = readFile('data/select.def'):match('%[Characters%](.-)%[ExtraStages%]') or ''
	for line in sel:gmatch('[^\r\n]+') do
		local c = line:gsub(';.*$', ''):match('^%s*([%w_%-]+)')
		if c then
			local key = c:lower()
			if spriteOf[key] then table.insert(roster, key) end
		end
	end
	if #roster == 0 then
		for key in pairs(spriteOf) do table.insert(roster, key) end
		table.sort(roster)
	end
	for _, c in ipairs(P.icons) do
		custom[c.key] = c
		table.insert(roster, c.key)
	end
end

local function iconName(key)
	if custom[key] then return custom[key].name end
	local s = (key or ''):gsub('_ar$', ''):gsub('_', ' ')
	return (s:gsub('(%a)(%w*)', function(a, b) return a:upper() .. b end))
end

-- the words for a title id, and whose title it is (nil for the general ones)
local function titleOf(id)
	if id < 100 then return P.titles[id] or P.titles[1] end
	loadRoster()
	for key, n in pairs(spriteOf) do
		local short = key:gsub('_ar$', '')
		if n == id - 100 and P.charTitles[short] then return P.charTitles[short], iconName(key) end
	end
	return P.titles[1]
end

-- every title the picker offers: the general ones, then the characters' in roster order
local function titleIds()
	local ids = {}
	for i = 1, #P.titles do ids[#ids + 1] = i end
	for _, key in ipairs(roster) do
		if spriteOf[key] and P.charTitles[(key:gsub('_ar$', ''))] then ids[#ids + 1] = 100 + spriteOf[key] end
	end
	return ids
end

-------------------------------------------------------------------------- drawing
local sffs, anims = {}, {}
local function sprite(path, g, i, key, layer, frames, ticks)
	layer = layer or 0
	local k = path .. '|' .. g .. ',' .. i .. '|' .. (key or '') .. '|' .. layer
	if anims[k] == nil then
		anims[k] = false
		pcall(function()
			sffs[path] = sffs[path] or sffNew(path)
			local act = g .. ',' .. i .. ', 0,0, -1'
			if frames then                         -- a looping animation: images 0 .. frames-1
				local t = {}
				for f = 0, frames - 1 do t[#t + 1] = g .. ',' .. f .. ', 0,0, ' .. ticks end
				act = table.concat(t, '\n')
			end
			local a = animNew(sffs[path], act)
			animSetLocalcoord(a, motif.info.localcoord[1], motif.info.localcoord[2])
			animSetLayerno(a, layer)
			animUpdate(a)
			anims[k] = a
		end)
	end
	return anims[k] or nil
end

local LOBBY = 'data/AbstractReordered/lobby/lobby.sff'
local CADENZA = 'data/AbstractReordered/cadenza.sff'
local CARDBG = 'data/AbstractReordered/lobby/cardbg.sff'

local function put(a, x, y, scale, clip)
	if not a then return end
	pcall(animSetScale, a, scale or 1, scale or 1)
	if clip then pcall(animSetWindow, a, clip[1], clip[2], clip[3], clip[4]) end
	main.f_animPosDraw(a, x, y, 1)
end

local function sec()
	return motif[main.group] or motif.title_info
end

local function text(str, x, y, scale, layer)
	local ts = sec().textinput.TextSpriteData
	textImgReset(ts)
	pcall(textImgSetPos, ts, x, y)
	pcall(textImgSetScale, ts, scale or 0.6, scale or 0.6)
	pcall(textImgSetLayerno, ts, math.max(1, layer or 1))
	textImgSetText(ts, str)
	textImgDraw(ts)
	textImgReset(ts)
	pcall(textImgSetLayerno, ts, 0)
end

local function background()
	local bg = motif[main.background]
	clearColor(bg.bgclearcolor[1], bg.bgclearcolor[2], bg.bgclearcolor[3])
	local art = sprite(LOBBY, 23, 0)
	if art then main.f_animPosDraw(art, 0, 0, 1) end
end

local function backgroundOf(id)
	for _, b in ipairs(P.backgrounds) do
		if b.id == id then return b end
	end
	return P.backgrounds[1]
end

local function putIcon(key, x, y, s, clip, animKey, layer)
	local c = custom[key]
	if c then
		if c.user then
			put(sprite('data/AbstractReordered/lobby/cardbg.sff', 100, c.i, animKey, layer), x, y, s, clip)
		else
			put(sprite(LOBBY, 25, c.i, animKey, layer), x, y, s, clip)
		end
		return
	end
	local n = spriteOf[key] or spriteOf[roster[1]]
	if n then put(sprite(CADENZA, 7400, n, animKey, layer), x, y, s, clip) end
end

-- the player card, 600 x 220 times s. key keeps two cards on one screen apart.
function P.drawCard(x, y, p, rec, s, layer, key)
	s, layer, key = s or 1, layer or 0, key or 'c'
	loadRoster()
	local bg = backgroundOf(p.bg or 0)
	if bg.id > 0 then
		put(sprite(CARDBG, bg.id, 0, key, layer, bg.frames, bg.ticks), x, y, s * (bg.zoom or 1))
		put(sprite(LOBBY, 24, p.color - 1, key, layer), x, y, s)
	else
		put(sprite(LOBBY, 20, p.color - 1, key, layer), x, y, s)
	end
	-- the character's art on the right (its axis is bottom centre), cut to the card. A chosen character shows on
	-- any background; left on automatic it is the icon's character, on plain backgrounds only
	local art, n = p.art or '', nil
	if spriteOf[art] then
		n = spriteOf[art]
	elseif art ~= 'none' and bg.id == 0 and not custom[p.icon] then
		n = spriteOf[p.icon] or spriteOf[roster[1]]
	end
	if n then
		put(sprite(CADENZA, 7700, n, key, layer), x + 468 * s, y + 330 * s, 0.55 * s,
			{x + 332 * s, y + 8 * s, x + 592 * s, y + 212 * s})
	end
	putIcon(p.icon, x + 20 * s, y + 14 * s, 1.15 * s,
		{x + 19 * s, y + 19 * s, x + 81 * s, y + 81 * s}, key, layer)
	local function line(str, dx, dy, size) text(str, x + dx * s, y + dy * s, size * s, layer) end
	line(p.name ~= '' and p.name or 'Player', 98, 46, 0.75)
	line((titleOf(p.title)), 98, 78, 0.55)
	line(tier(rec.rating) .. '   ' .. rec.rating .. ' RP', 98, 108, 0.5)
	if p.msg ~= '' then line('"' .. p.msg .. '"', 22, 150, 0.5) end
	line('Match ' .. (rec.wins + rec.losses), 28, 197, 0.55)
	line('Wins ' .. rec.wins, 190, 197, 0.55)
end

-- another player's card from a line of the lobby helper's state file:
-- fields: tag, name, rating, wins, losses, icon, title, colour, greeting, background
function P.fromFields(f)
	return {
		p = {name = clean(f[2], 20), icon = clean(f[6], 40):lower(), title = number(f[7], 1, 999, 1),
			color = number(f[8], 1, #P.colors, 3), msg = clean(f[9], 40), bg = number(f[10], 0, 99, 0), art = clean(f[11], 40):lower()},
		rec = {rating = tonumber(f[3]) or 1000, wins = tonumber(f[4]) or 0, losses = tonumber(f[5]) or 0},
	}
end

local function fields(line)
	local f = {}
	for v in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = v end
	return f
end

function P.mine()
	return P.load(), myRecord()
end

-- versus screen of an online match: both cards along the bottom, P1 on the left
local vs = {tick = 0}
if hook and hook.add then
	hook.add('start.f_selectVersus', 'arProfileVersus', function()
		pcall(function()
			if not tostring(gameMode() or ''):match('^netplay') then return end
			vs.tick = vs.tick + 1
			if vs.tick % 60 == 1 then
				vs.side, vs.opp = 1, nil
				for line in readFile('save/ar_lobby.txt'):gmatch('[^\r\n]+') do
					local f = fields(line)
					if f[1] == 'online' then vs.side = tonumber(f[3]) or 1 end
					if f[1] == 'oppcard' then vs.opp = P.fromFields(f) end
				end
			end
			local mine, rec = P.load(), myRecord()
			local spots = {24, motif.info.localcoord[1] - 24 - 450}
			local own = vs.side == 2 and 2 or 1
			P.drawCard(spots[own], 530, mine, rec, 0.75, 2, 'vsme')
			if vs.opp then P.drawCard(spots[3 - own], 530, vs.opp.p, vs.opp.rec, 0.75, 2, 'vsopp') end
		end)
		return nil
	end)
end

-------------------------------------------------------------------------- input
local function pressed(which)
	local m = sec().menu
	if which == 'cancel' then
		return esc() or getInput(-1, m.cancel.key)
	end
	return getInput(-1, m[which].key)
end

local function sound(kind)
	pcall(function()
		local s = sec()
		local snd = kind == 'cancel' and s.cancel.snd or (kind == 'done' and s.cursor.done.snd.default or s.cursor.move.snd)
		sndPlay(motif.Snd, snd[1], snd[2])
	end)
end

-- the arrows one by one: the menu's own next/previous also answer to right/left, so these screens
-- must not use them for movement
local function left() return getInput(-1, {'L'}) end
local function right() return getInput(-1, {'R'}) end
local function up() return getInput(-1, {'U'}) end
local function down() return getInput(-1, {'D'}) end

local function ask(prompt, current)
	local s = sec()
	return main.f_drawInput(s.textinput.TextSpriteData, prompt, s, motif[main.background], s.textinput.overlay.RectData, current or '')
end

-------------------------------------------------------------------------- pickers
-- A menu of every choice for one part of the card, with the card previewed beside it.
-- field: 'icon' (a grid of portraits), 'title', 'color' or 'bg' (lists). Confirm keeps it, Back leaves it as it was.
function P.pick(field, p)
	loadRoster()
	local values, labels = {}, {}
	local heading
	if field == 'icon' then
		heading = 'CHOOSE AN ICON'
		for _, key in ipairs(roster) do
			values[#values + 1], labels[#labels + 1] = key, iconName(key)
		end
	elseif field == 'art' then
		heading = 'CHOOSE A CHARACTER'
		values, labels = {'', 'none'}, {'Same as icon', 'No character'}
		for _, key in ipairs(roster) do
			if spriteOf[key] then values[#values + 1], labels[#labels + 1] = key, iconName(key) end
		end
	elseif field == 'title' then
		heading = 'CHOOSE A TITLE'
		for _, id in ipairs(titleIds()) do
			local name, owner = titleOf(id)
			values[#values + 1] = id
			labels[#labels + 1] = owner and (name .. '  (' .. owner .. ')') or name
		end
	elseif field == 'color' then
		heading = 'CHOOSE A CARD COLOUR'
		for i, name in ipairs(P.colors) do
			values[#values + 1], labels[#labels + 1] = i, name
		end
	else
		heading = 'CHOOSE A BACKGROUND'
		for _, b in ipairs(P.backgrounds) do
			values[#values + 1], labels[#labels + 1] = b.id, b.name
		end
	end
	local grid = field == 'icon' or field == 'art'
	local cols = grid and 7 or 1
	local rows = grid and 6 or 8
	local old, sel = p[field], 1
	for i, v in ipairs(values) do
		if v == old then sel = i end
	end
	local top, t, n = 0, 0, #values      -- top = first row shown, counted from 0
	local rec = myRecord()
	while true do
		t = t + 1
		local row = math.floor((sel - 1) / cols)
		if row < top then top = row end
		if row >= top + rows then top = row - rows + 1 end
		p[field] = values[sel]           -- live preview
		background()
		text(heading, 60, 150, 0.8)
		for slot = 0, rows * cols - 1 do
			local i = top * cols + slot + 1
			if i <= n then
				if grid then
					local x, y = 52 + (slot % cols) * 76, 178 + math.floor(slot / cols) * 72
					if i == sel then
						put(sprite(LOBBY, 21, 1, 'pick'), x - 24, y - 6, 1.7, {x - 4, y - 4, x + 66, y + 66})
					end
					if values[i] == '' then
						text('AUTO', x + 8, y + 36, 0.5)
					elseif values[i] == 'none' then
						text('NONE', x + 8, y + 36, 0.5)
					else
						putIcon(values[i], x, y, 1.15, {x, y, x + 62, y + 62}, 'g' .. slot, 0)
					end
				else
					local y = 178 + slot * 56
					put(sprite(LOBBY, 21, i == sel and 1 or 0, 'l' .. slot), 40, y)
					text(labels[i], 62, y + 33, 0.5)
				end
			end
		end
		P.drawCard(640, 220, p, rec)
		text(labels[sel] .. '    ' .. sel .. ' / ' .. n, 646, 480, 0.55)
		text(grid and 'Arrows: move     Confirm: pick     Back: cancel'
			or 'Up / Down: move     Left / Right: page     Confirm: pick     Back: cancel', 60, 650, 0.45)
		refresh()
		if t > 12 then
			local step = 0
			if down() then
				step = cols
			elseif up() then
				step = -cols
			elseif left() then
				step = grid and -1 or -rows
			elseif right() then
				step = grid and 1 or rows
			elseif pressed('cancel') then
				sound('cancel')
				p[field] = old
				return
			elseif pressed('done') then
				sound('done')
				return
			end
			if step ~= 0 then
				if grid or math.abs(step) == 1 then
					sel = (sel - 1 + step) % n + 1        -- wraps round
				else
					sel = math.max(1, math.min(n, sel + step))
				end
				sound('move')
			end
		end
	end
end

-------------------------------------------------------------------------- lobby and queue screens
local function ease(k)
	k = math.max(0, math.min(1, k))
	return 1 - (1 - k) * (1 - k) * (1 - k)
end

-- queue screen (matchmaking and ranked): your card on the left; the opponent's slides in once found.
-- q = {title, lines = {...}, opp = card or nil, found = frames since the opponent was found or nil}
function P.drawQueue(q, tick)
	loadRoster()
	background()
	text(q.title, 40, 120, 1.0)
	local mine, rec = P.load(), myRecord()
	text('YOU', 40, 214, 0.55)
	P.drawCard(24, 224, mine, rec, 0.98, 0, 'qme')
	if q.found and q.opp then
		local x = 668 + (1280 - 668) * (1 - ease(q.found / 30))
		text('OPPONENT', math.floor(x) + 16, 214, 0.55, 1)
		P.drawCard(math.floor(x), 224, q.opp.p, q.opp.rec, 0.98, 0, 'qopp')
		if q.found > 30 then text('VS', 623, 346, 0.9) end
	else
		-- an empty slot that breathes while we wait
		for i = 0, 3 do
			put(sprite(LOBBY, 21, 0, 'wait' .. i), 668, 228 + i * 53)
		end
		text('Waiting for an opponent' .. string.rep('.', math.floor(tick / 20) % 4), 760, 346, 0.6)
	end
	for i, line in ipairs(q.lines or {}) do
		text(line, 40, 500 + (i - 1) * 38, 0.55)
	end
end

-- lobby list: rows on the left, the highlighted player's card on the right.
-- l = {title, entries = {{label, note, card}}, sel, message, hint}
function P.drawLobby(l)
	loadRoster()
	background()
	text(l.title, 40, 100, 1.0)
	local visible = 8
	local top = math.max(1, math.min(l.sel - visible + 1, math.max(1, #l.entries - visible + 1)))
	if l.sel < top then top = l.sel end
	for slot = 1, math.min(visible, #l.entries) do
		local i = top + slot - 1
		local e, y = l.entries[i], 140 + (slot - 1) * 60
		put(sprite(LOBBY, 21, i == l.sel and 1 or 0, 'lb' .. slot), 32, y)
		local textX = 56
		if e.card then
			putIcon(e.card.p.icon, 50, y + 2, 0.82, {51, y + 3, 95, y + 47}, 'lbi' .. slot, 0)
			textX = 108
		end
		text(e.label, textX, y + 33, 0.55)
		if e.note then text(e.note, 420, y + 33, 0.45) end
	end
	if #l.entries == 0 then text(l.empty or '', 56, 180, 0.55) end
	local e = l.entries[l.sel]
	if e and e.card then
		P.drawCard(640, 160, e.card.p, e.card.rec, 1, 0, 'lbcard')
		if e.detail then text(e.detail, 656, 416, 0.55) end
	else
		local mine, rec = P.load(), myRecord()
		P.drawCard(640, 160, mine, rec, 1, 0, 'lbmine')
		text('This is your card', 656, 416, 0.55)
	end
	if l.message then text(l.message, 656, 480, 0.65) end
	text(l.hint or '', 40, 660, 0.5)
end

-------------------------------------------------------------------------- CUSTOMIZE
function P.customize()
	loadRoster()
	local p = P.load()
	if p.icon == '' or not (spriteOf[p.icon] or custom[p.icon]) then p.icon = roster[1] or '' end
	local fields = {'Name', 'Icon', 'Character', 'Title', 'Card colour', 'Background', 'Greeting', 'Save and back'}
	local sel, t = 1, 0
	local function iconIndex()
		for i, k in ipairs(roster) do
			if k == p.icon then return i end
		end
		return 1
	end
	local function cycle(step)
		if sel == 2 and #roster > 0 then
			p.icon = roster[(iconIndex() - 1 + step) % #roster + 1]
		elseif sel == 3 then
			local list, at = {'', 'none'}, 1
			for _, key in ipairs(roster) do
				if spriteOf[key] then list[#list + 1] = key end
			end
			for i, v in ipairs(list) do
				if v == p.art then at = i end
			end
			p.art = list[(at - 1 + step) % #list + 1]
		elseif sel == 4 then
			local ids, at = titleIds(), 1
			for i, id in ipairs(ids) do
				if id == p.title then at = i end
			end
			p.title = ids[(at - 1 + step) % #ids + 1]
		elseif sel == 5 then
			p.color = (p.color - 1 + step) % #P.colors + 1
		elseif sel == 6 then
			local at = 1
			for i, b in ipairs(P.backgrounds) do
				if b.id == p.bg then at = i end
			end
			p.bg = P.backgrounds[(at - 1 + step) % #P.backgrounds + 1].id
		else
			return false
		end
		sound('move')
		return true
	end
	while true do
		t = t + 1
		background()
		local title, owner = titleOf(p.title)
		if owner then title = title .. '  (' .. owner .. ')' end
		local art = p.art == 'none' and 'No character' or (p.art == '' and 'Same as icon' or iconName(p.art))
		local values = {p.name, iconName(p.icon), art, title, P.colors[p.color], backgroundOf(p.bg).name,
			p.msg == '' and '(none)' or p.msg, ''}
		text('CUSTOMIZE YOUR CARD', 60, 150, 0.8)
		for i, label in ipairs(fields) do
			local y = 180 + (i - 1) * 58
			put(sprite(LOBBY, 21, i == sel and 1 or 0, 'f' .. i), 40, y)
			text(label, 62, y + 33, 0.55)
			local v = values[i]
			if i == sel and (i >= 2 and i <= 6) then v = '<  ' .. v .. '  >' end
			text(v, 240, y + 33, 0.5)
		end
		P.drawCard(640, 220, p, myRecord())
		text('Up / Down: choose     Confirm: open menu / type     Left / Right: quick change     Back: save', 60, 650, 0.45)
		refresh()
		if t > 12 then
			if down() then
				sel = sel % #fields + 1
				sound('move')
			elseif up() then
				sel = (sel - 2) % #fields + 1
				sound('move')
			elseif left() then
				cycle(-1)
			elseif right() then
				cycle(1)
			elseif pressed('cancel') then
				break
			elseif pressed('done') then
				sound('done')
				if sel == 1 then
					local n = clean(ask('Enter your name (max 20 characters).\\nPress ENTER to accept, ESC to cancel.', p.name), 20)
					if n ~= '' then p.name = n end
					t = 0
				elseif sel == 7 then
					p.msg = clean(ask('Enter your greeting (max 40 characters).\\nPress ENTER to accept, ESC to leave it empty.', p.msg), 40)
					t = 0
				elseif sel == #fields then
					break
				else
					P.pick(({[2] = 'icon', [3] = 'art', [4] = 'title', [5] = 'color', [6] = 'bg'})[sel], p)
					t = 0
				end
			end
		end
	end
	sound('cancel')
	if p.name == '' then p.name = 'Player' end
	P.save(p)
end

-------------------------------------------------------------------------- LEADERBOARD
-- rows: uid, name, rating, wins, losses[, icon, title, color, greeting]
function P.rows()
	local uid, mine = myUid(), P.load()
	local rows, seenMe = {}, false
	for line in readFile(P.boardFile):gmatch('[^\r\n]+') do
		local f = {}
		for v in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = v end
		if #f >= 5 then
			local r = {uid = f[1], rec = {rating = tonumber(f[3]) or 0, wins = tonumber(f[4]) or 0, losses = tonumber(f[5]) or 0},
				p = {name = clean(f[2], 20), icon = clean(f[6], 40):lower(), title = number(f[7], 1, 999, 1),
					color = number(f[8], 1, #P.colors, 3), msg = clean(f[9], 40), bg = number(f[10], 0, 99, 0), art = clean(f[11], 40):lower()}}
			if r.uid == uid then
				r.p, r.me, seenMe = mine, true, true
			end
			table.insert(rows, r)
		end
	end
	if not seenMe then
		table.insert(rows, {uid = uid, me = true, p = mine, rec = myRecord()})
	end
	table.sort(rows, function(a, b)
		if a.rec.rating ~= b.rec.rating then return a.rec.rating > b.rec.rating end
		return a.p.name < b.p.name
	end)
	return rows
end

function P.leaderboard()
	loadRoster()
	local rows = P.rows()
	local sel, top, t = 1, 1, 0
	for i, r in ipairs(rows) do
		if r.me then sel = i end
	end
	local VISIBLE = 8
	while true do
		t = t + 1
		if t % 90 == 0 then
			rows = P.rows()
			sel = math.min(sel, #rows)
		end
		if sel < top then top = sel end
		if sel >= top + VISIBLE then top = sel - VISIBLE + 1 end
		top = math.max(1, math.min(top, math.max(1, #rows - VISIBLE + 1)))
		background()
		text('LEADERBOARD', 60, 150, 0.8)
		text('#     PLAYER                          RP        W - L', 64, 184, 0.45)
		for slot = 1, math.min(VISIBLE, #rows) do
			local i = top + slot - 1
			local r, y = rows[i], 196 + (slot - 1) * 56
			put(sprite(LOBBY, 21, i == sel and 1 or 0, 'r' .. slot), 40, y)
			text(tostring(i), 62, y + 33, 0.6)
			putIcon(r.p.icon, 100, y + 2, 0.82, {101, y + 3, 145, y + 47}, 'r' .. slot)
			text((r.p.name ~= '' and r.p.name or 'Player') .. (r.me and '  (you)' or ''), 158, y + 33, 0.55)
			text(tostring(r.rec.rating), 420, y + 33, 0.55)
			text(r.rec.wins .. ' - ' .. r.rec.losses, 495, y + 33, 0.5)
		end
		local r = rows[sel]
		if r then
			text('Place ' .. sel .. ' of ' .. #rows, 646, 200, 0.55)
			P.drawCard(640, 220, r.p, r.rec)
			local played = r.rec.wins + r.rec.losses
			local rate = played > 0 and math.floor(r.rec.wins * 100 / played + 0.5) or 0
			text('Win rate ' .. rate .. '%', 646, 480, 0.55)
		end
		text('Only players your game has met in the lobby appear here.     Back: return', 60, 670, 0.45)
		refresh()
		if t > 12 then
			if pressed('next') and #rows > 0 then
				sel = sel % #rows + 1
				sound('move')
			elseif pressed('previous') and #rows > 0 then
				sel = (sel - 2) % #rows + 1
				sound('move')
			elseif pressed('cancel') or pressed('done') then
				sound('cancel')
				return
			end
		end
	end
end
