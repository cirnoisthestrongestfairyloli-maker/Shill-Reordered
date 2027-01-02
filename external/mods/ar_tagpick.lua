-- Abstract Reordered: tag mode assist picker on character select.
-- Right after a character is picked in Tag mode a small menu opens on that side: up / down to choose the assist,
-- any attack button to confirm. The select screen waits for it. This is the only place an assist can be chosen.
-- In the match each fighter gets their choice as the map _ar_asPick (read by data/tag.zss).
-- Online both PCs run the select screen from the same inputs, so they end up with the same choices.

-- each fighter's three assists (the inputs for the same moves are in data/tag.zss)
local MOVES = {
	haruhi = {"Bat Swing", "Megaphone Uppercut", "Knock"},
	ichigo = {"Zangetsu", "Gazan", "Engetsu-zan"},
	homura = {"RPG-7", "Mortar", "Time-Stop Dodge"},
	madoka = {"Magical Arrow", "Lunatic Shaft", "Blast Squall"},
	sayaka = {"Oratorio", "Scherzo", "Oratorio (Medium)"},
	broly = {"Eraser Shot", "Gigantic Strike", "Gigantic Claw"},
	vegeta = {"Super Dash", "Straight Shooter", "Royal Rekka"},
	gokublack = {"Omen", "En Garde", "Noose"},
	kamijo = {"Triple Swipe", "Rising Breaker", "Buster Impact"},
	kuroko = {"Needles", "Teleport Kick", "Homing Needles"},
	reimu = {"Rain Dance", "Dimensional Rift", "Hakurei Amulet"},
	meisaku = {"Cyclone Light Step", "Scarlet Cannon", "Tremor Kick"},
	youmu = {"Slash of Life and Death", "Crescent Moon Slash", "Lotus Stance Cut"},
	sailor_moon = {"Moon Tiara Action", "Moon Screw Punch", "Twilight Flash"},
	sailor_mercury = {"Shine Aqua Illusion", "Reverse Break Step", "Shabon Spray"},
	cureblack = {"Leaping Ground Punch", "Ground Quake", "Leaping Punch (Medium)"},
	aoko = {"Magic Draw", "Aoko Moonsault", "Browning Starbow"},
	shiki = {"Trump Card No.3", "A Kick Even I Don't Understand", "Trump Card No.2"},
	saber = {"Mana Burst Charge", "Mana Burst Rise", "Mana Burst Low"},
	jotaro = {"ORA Rush", "Star Finger", "MACH ORA"},
	dio = {"MUDA MUDA", "The World", "MUDAAA!"},
	giorno = {"MUDAx3", "Now, It Lives", "Be Grown!"},
	avdol = {"Crossfire Hurricane", "Firewall", "Fire Detector"},
	johnny = {"Fang", "Spinning Claw", "Spin Claw"},
	ippo = {"Dempsey Roll", "Gazelle Punch", "Twisting Gut Blow"},
	panty = {"Backlace", "Backlace Anti-Air", "Cosmo's Pole"},
	stocking = {"Cutting Air", "Thigh Highs Cutter", "Stripecopter"},
	sol = {"Gun Flame", "Volcanic Viper", "Bandit Revolver"},
	taiga = {"Demon Thrust", "Tiger Upper", "Sled Ram"},
	kumagawa = {"Screw In", "Screw Up", "Screw Down"},
	shana = {"Blazing Flame", "Red Lotus", "Sword Fire"},
	rentaro = {"Gunfire", "Unebiko", "Kasen"},
	goku = {"Spirit Bomb", "Kamehameha", "Hurricane Kick"},
	ryuko = {"Life Fiber Blast", "Uppercut", "Blade Dash"},
	satsuki = {"Life Fiber Blast", "Uppercut", "Blade Dash"},
	weiss = {"Ice Shard", "Ice Pillar", "Glyph Dash Strike"},
	yang = {"Fire Cracker", "Burst of Embers", "Cold Shoulder"},
	batman = {"Straight Grapple", "Dark Knight Combo", "Dark Knight Strike"},
	alucard = {"Crunch", "Bat Bullets", "Lifesteal"},
	lilith = {"Soul Flash", "Shining Blade", "Merry Turn"},
	ryu = {"Hadoken", "Shoryuken", "Tatsumaki Senpukyaku"},
	alex = {"Flash Chop", "Power Bomb", "Flash Chop (Medium)"},
	rose = {"Soul Spark", "Soul Throw", "Soul Reflect"},
	akira = {"Kiko Kai", "Urarimon", "Kiko Kai (Medium)"},
	terry = {"Power Wave", "Rising Tackle", "Burn Knuckle"},
	iori = {"Yami Barai", "Oni Yaki", "Aoi Hana"},
	ash = {"Ventose", "Nivose", "Genie"},
	angel = {"Cosmic Futen Swing", "Reppun Kamui", "Red Sky of Yaponesia"},
	kuroyukihime = {"Death by Piercing", "Death by Barraging", "Death by Flashing"},
	akko = {"Shot of Determination", "Rise of Determination", "Yay Tackle"},
	diana = {"Graceful Shot", "Elegant Rise", "Calculated Shot"},
	kirino = {"Athletic Dash", "Shooting Star", "Anger"},
	emi = {"Volant Blade", "Skylight", "Aurora"},
	mokou = {"Fire Talons", "Blazing Bamboo Tube", "Mt. Fuji Eruption"},
	yuuka = {"Flower Parasol Charge", "Flowers in the Wind", "Fantastic Spring Flowers"},
	sumireko = {"Steel Beam", "Junk Vortex", "Manhole Geyser"},
	sanae = {"Wind Call", "Omikuji Bomb", "Cobalt"},
	ragna = {"Hell's Fang", "Gauntlet Hades", "Infernal Divider"},
	hazama = {"Jabaki", "Jasetsu", "Ouroboros"},
	bullet = {"Flint Shooter", "Cutting Shear", "Snap Hands Fist"},
	izayoi = {"Sonic Sabre", "Crusade Seraphim", "Mirage Thruster"},
	diavolo = {"Time Flows Again", "Finishing Blow", "King Crimson!"},
	rohan = {"I'm on the rise!", "Pen", "Octopus Order"},
	mario = {"Fireball", "Cape", "Super Jump Punch"},
	luigi = {"Fireball", "Green Missile", "Fiery Jump Punch"},
	shadow = {"Chaos Magic", "Chaos Arrow", "Chaos Nightmare"},
	sonic = {"Sonic Wave", "Spindash", "Boom Kick"},
	osaka = {"Bang!", "Uwa, kowaatsu", "Harisen Chop"},
	battlerbeatrice = {"Blue Truth", "Blue Strike", "Sommelier Finger"},
	remilia = {"Demon Lord Cradle", "Chain Gang", "Demon Lord Walk"},
	eri = {"Bead Smash", "Reverse Sobat", "Feather Roll"},
	gohan = {"Ki Blast", "Soaring Dragon Kick", "Hurricane Kick"},
	akuma = {"Gou Hadoken", "Gou Shoryuken", "Tatsumaki Zanku-kyaku"},
	piccolo = {"Micro Wave", "Carnage Blitz", "Mystic Harpoon"},
}
local FALLBACK = {'Assist 1', 'Assist 2', 'Assist 3'}

local function movesOf(ref)
	local c = ref and main.t_selChars[ref + 1]
	local key = tostring(c and c.char or ''):lower():gsub('\\', '/'):match('^[^/]+') or ''
	key = key:gsub('%.def$', ''):gsub('_ar$', '')
	return MOVES[key] or FALLBACK
end
local CONFIRM = {'a', 'b', 'c', 'x', 'y', 'z', 's'}
local TAG = 3                                   -- start.p[side].teamMode value for Tag
local SFF = 'data/AbstractReordered/lifebar_gauges.sff'   -- group 20: 1x1 colour pixels
local PANEL, LIGHT = 0, 6
local picks = {{}, {}}
local labels = {{}, {}}                         -- chosen move names, for the screen
local pending = {}                              -- per side: the menu that is open
local lastCmd = {}                              -- per side: the controller that is choosing
local sff, boxes = nil, {}
local reported = false

local function report(err)
	if reported then return end
	reported = true
	local f = io.open('save/ar_tagpick_error.txt', 'w')
	if f then
		f:write(tostring(err))
		f:close()
	end
end

local function box(colour, x, y, w, h, key)
	if boxes[key] == nil then
		sff = sff or sffNew(SFF)
		local a = animNew(sff, '20,' .. colour .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetLayerno(a, 1)
		animUpdate(a)
		boxes[key] = a
	end
	local a = boxes[key]
	animSetScale(a, w, h)
	animReset(a, {'pos'})
	animAddPos(a, x, y)
	animDraw(a)
	animUpdate(a)
end

local function text(str, x, y, scale)
	local ts = motif.title_info.textinput.TextSpriteData
	textImgReset(ts)
	pcall(textImgSetPos, ts, x, y)
	pcall(textImgSetScale, ts, scale, scale)
	pcall(textImgSetLayerno, ts, 2)
	textImgSetText(ts, str)
	textImgDraw(ts)
	textImgReset(ts)
	pcall(textImgSetLayerno, ts, 0)
end

local function sound(which)
	pcall(function()
		local s = motif.select_info.p1.cursor[which].default.snd
		sndPlay(motif.Snd, s[1], s[2])
	end)
end

local function close(side)
	local m = pending[side]
	picks[side][m.member] = m.choice
	labels[side][m.member] = m.names[m.choice]
	pending[side] = nil
	if m.ended then start.p[side].selEnd = true end
end

local function drawSide(side)
	local x = side == 1 and 24 or 836
	local m = pending[side]
	-- what has been chosen so far
	local shown = 0
	for member = 1, 4 do
		if picks[side][member] then
			text('Fighter ' .. member .. ' assist: ' .. tostring(labels[side][member] or ''), x, 436 + shown * 24, 0.4)
			shown = shown + 1
		end
	end
	if not m then return end
	box(PANEL, x, 190, 420, 210, 'panel' .. side)
	box(LIGHT, x + 10, 242 + (m.choice - 1) * 42, 400, 36, 'row' .. side)
	text('CHOOSE ASSIST - fighter ' .. m.member, x + 18, 222, 0.5)
	for i = 1, #m.names do
		text((i == m.choice and '> ' or '   ') .. m.names[i], x + 24, 268 + (i - 1) * 42, 0.5)
	end
	text('Up / Down, then any attack button', x + 18, 390, 0.4)
end

local function update(side)
	local m = pending[side]
	if not m then return end
	if m.wait > 0 then                           -- the press that picked the character must not confirm too
		m.wait = m.wait - 1
		return
	end
	if getInput(m.cmd, {'U'}) then
		m.choice = (m.choice - 2) % #m.names + 1
		sound('move')
	elseif getInput(m.cmd, {'D'}) then
		m.choice = m.choice % #m.names + 1
		sound('move')
	elseif getInput(m.cmd, CONFIRM) then
		sound('done')
		close(side)
	end
end

local function selecting()
	for side = 1, 2 do
		local p = start.p[side]
		if p and p.teamMode == TAG then
			update(side)
			drawSide(side)
		end
	end
end

local function apply()
	local old = id()
	for side = 1, 2 do
		for member, kind in pairs(picks[side]) do
			if player(side + 2 * (member - 1)) then
				mapSet('_ar_asPick', kind)
			end
		end
	end
	playerId(old)
end

-- used by ranked tag (ar_lobby.lua): read the choices made offline, and set them again for the online match
function arTagGetPicks(side)
	return {picks[side][1] or 1, picks[side][2] or 1}
end

function arTagSetPicks(p1, p2)
	picks = {{p1[1], p1[2]}, {p2[1], p2[2]}}
end

-- While a human player's partner is assisting, point it at an unused controller slot: your buttons no longer
-- reach it, while the inputs data/tag.zss presses for it (AssertInput) still do.
--
-- Online, the engine rewinds and replays frames, and this runs again for each replayed frame. The controller slots
-- and character maps are rewound with the match, Lua variables are NOT. So nothing here may be remembered in a Lua
-- variable: the slot to give back is kept in the map _ar_unplug. (It used to be a Lua table, and a rewind across the
-- end of an assist left the partner without controls on one PC only: a desync.)
local NOBODY = 8

local function mute()
	local old = id()
	for pn = 1, 4 do
		if player(pn) and teamMode() == 'tag' then
			local slot = getRemapInput(pn)
			if (map('_ar_mute') or 0) > 0 then
				if slot ~= NOBODY then
					mapSet('_ar_unplug', slot)
					remapInput(pn, NOBODY)
				end
			elseif slot == NOBODY then
				local back = map('_ar_unplug') or 0
				if back < 1 or back == NOBODY then
					-- not known (a match left in the middle of an assist): partners share their controls
					back = getRemapInput(pn > 2 and pn - 2 or pn + 2)
					if back == NOBODY then back = (pn - 1) % 2 + 1 end
				end
				mapSet('_ar_unplug', 0)
				remapInput(pn, back)
			end
		end
	end
	playerId(old)
end

if hook and hook.add then
	hook.add('loop', 'arTagMute', function()
		local ok, err = pcall(mute)
		if not ok then report(err) end
	end)
end

if hook and hook.add and start and start.f_selectMenu then
	local selectMenu = start.f_selectMenu
	start.f_selectMenu = function(side, cmd, player, member, selectState)
		-- the cursor stays put while this side's assist menu is open
		if pending[side] then return selectState, false end
		lastCmd[side] = cmd
		local state, redraw = selectMenu(side, cmd, player, member, selectState)
		-- that was the last fighter: hold the screen until the assist is chosen
		if pending[side] and start.p[side].selEnd then
			pending[side].ended = true
			start.p[side].selEnd = false
		end
		return state, redraw
	end

	hook.add('start.f_selectMenu.selected', 'arTagPicked', function(side, member, entry)
		if start.p[side].teamMode == TAG then
			pending[side] = {member = member, cmd = lastCmd[side] or side, choice = 1, wait = 12, ended = false,
				names = movesOf(entry and entry.ref)}
		end
		return nil
	end)
	hook.add('start.f_selectScreen', 'arTagPicker', function()
		local ok, err = pcall(selecting)
		if not ok then
			report(err)
			-- never leave the select screen stuck
			for side = 1, 2 do
				if pending[side] then pcall(close, side) end
			end
		end
		return nil
	end)
	hook.add('start.f_selectReset', 'arTagReset', function()
		picks, pending, lastCmd, labels = {{}, {}}, {}, {}, {{}, {}}
		return nil
	end)
	hook.add('loop', 'arTagApply', function()
		if picks[1][1] or picks[2][1] then
			local ok, err = pcall(apply)
			if not ok then report(err) end
		end
	end)
end
