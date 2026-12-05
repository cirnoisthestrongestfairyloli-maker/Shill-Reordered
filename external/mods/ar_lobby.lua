-- Abstract Reordered: online lobby (Radmin VPN / LAN).
-- NETWORK > ONLINE LOBBY lists other players on your network who have the game open, and lets you
-- challenge one. A challenge you receive pops up in the main menu or the lobby.
-- The player who accepts hosts, the challenger joins, then both land in the usual netplay menu.
-- Networking is done by discord_presence/ar_lobby.py (inside the companion script that starts with
-- the game); this file only reads save/ar_lobby.txt and writes save/ar_lobby_cmd.txt.

local L = {
	stateFile = 'save/ar_lobby.txt',
	cmdFile = 'save/ar_lobby_cmd.txt',
	seq = 0,
	inNet = false,
	dismissed = {},   -- challenge ids already answered
	menuTick = 0,
}

local function split(s, sep)
	local t = {}
	for part in (s .. sep):gmatch('(.-)' .. sep) do
		table.insert(t, part)
	end
	return t
end

local function readState()
	local st = {peers = {}, me = nil, incoming = nil, outgoing = nil, running = false}
	local f = io.open(L.stateFile, 'r')
	if not f then return st end
	local text = f:read('*a') or ''
	f:close()
	st.running = true
	for line in text:gmatch('[^\r\n]+') do
		local p = split(line, '\t')
		if p[1] and p[1]:sub(1, 9) == 'peercard:' then
			local f = {}
			for v in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = v end
			if ARProfile then
				st.cards = st.cards or {}
				st.cards[p[1]:sub(10)] = ARProfile.fromFields(f)
			end
		elseif p[1] == 'inccard' or p[1] == 'oppcard' then
			local f = {}
			for v in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = v end
			if ARProfile then st[p[1]] = ARProfile.fromFields(f) end
		elseif p[1] == 'me' then
			st.me = {name = p[2] or '', build = p[3] or ''}
		elseif p[1] == 'peer' and #p >= 6 then
			table.insert(st.peers, {id = p[2], name = p[3], ip = p[4], status = p[5], same = p[6] == '1', rtt = tonumber(p[7]) or 0})
		elseif p[1] == 'join' and #p >= 4 then
			st.join = {id = p[2], name = p[3], state = p[4]}
		elseif p[1] == 'online' and #p >= 4 then
			st.online = {name = p[2], side = tonumber(p[3]) or 1, rtt = tonumber(p[4]) or 0}
		elseif p[1] == 'incoming' and #p >= 4 then
			st.incoming = {cid = p[2], id = p[3], name = p[4], left = tonumber(p[5]) or 0}
		elseif p[1] == 'outgoing' and #p >= 7 then
			st.outgoing = {cid = p[2], id = p[3], name = p[4], state = p[5], ip = p[6], port = tonumber(p[7]) or 0,
				wait = tonumber(p[8]) or 0, auto = p[9] == '1'}
		elseif p[1] == 'search' then
			st.search = {secs = tonumber(p[2]) or 0, searching = tonumber(p[3]) or 0}
		elseif p[1] == 'match' and #p >= 3 then
			st.match = {role = p[2], name = p[3], auto = p[4] == '1'}
		elseif p[1] == 'ranked' and #p >= 7 then
			st.ranked = {side = tonumber(p[2]) or 0, name = p[3], char = p[4], pal = tonumber(p[5]) or 1,
				rating = tonumber(p[6]) or 1000, seed = tonumber(p[7]) or 0}
			if #p >= 11 then   -- 2v2 tag: second fighter and both assists
				st.ranked.char2, st.ranked.pal2 = p[8], tonumber(p[9]) or 1
				st.ranked.assists = {tonumber(p[10]) or 1, tonumber(p[11]) or 1}
			end
		end
	end
	return st
end

-- one command line; the file is removed first because Ikemen's io.open(...,'w') does not truncate
local function command(cmd, arg)
	L.seq = L.seq + 1
	pcall(os.remove, L.cmdFile)
	local f = io.open(L.cmdFile, 'w')
	if f then
		f:write(tostring(os.time and os.time() or 0) .. '-' .. L.seq .. '\t' .. cmd .. '\t' .. (arg or '') .. '\n')
		f:close()
	end
end

local function sec()
	return motif[main.group] or motif.title_info
end

local function sound(kind)
	pcall(function()
		local s = sec()
		local snd = kind == 'cancel' and s.cancel.snd or (kind == 'done' and s.cursor.done.snd.default or s.cursor.move.snd)
		sndPlay(motif.Snd, snd[1], snd[2])
	end)
end

-- lobby background (1280x720, "ONLINE" top left) and music
L.bgSff = 'data/AbstractReordered/lobby/lobby.sff'
L.bgm = 'sound/Railgun_JudgementNoKatsudou.mp3'
L.rankedBgm = 'sound/Ranked_Queue_SpatialAwareness.mp3'   -- plays while searching in RANKED (BLUELOCK OST)

-- sprites in lobby.sff: 0,0 background; 10,k button; 11,k highlighted button (k: 0 LOBBIES, 1 MATCHMAKING, 2 BACK,
-- 3 RANKED). The hub shows them in the order of L.buttons.
L.buttons = {0, 1, 3, 4, 5, 2}
L.anims = {}
local function lobbySprite(g, i)
	local k = g .. ',' .. i
	if L.anims[k] == nil then
		L.anims[k] = false
		pcall(function()
			L.sff = L.sff or sffNew(L.bgSff)
			local a = animNew(L.sff, g .. ',' .. i .. ', 0,0, -1')
			animSetLocalcoord(a, motif.info.localcoord[1], motif.info.localcoord[2])
			animSetScale(a, 1, 1)
			animSetLayerno(a, 0)
			animUpdate(a)
			L.anims[k] = a
		end)
	end
	return L.anims[k]
end

local function lobbyBg()
	return lobbySprite(0, 0)
end

-- same drawing as the game's own text-input screen (title background + dark overlay + text);
-- withBg = the lobby picture instead of the title background; buttons = {sel = n} draws the hub buttons
local function drawScreen(text, withBg, buttons, extra)
	local s = sec()
	local bg = motif[main.background]
	local art = withBg and lobbyBg() or nil
	clearColor(bg.bgclearcolor[1], bg.bgclearcolor[2], bg.bgclearcolor[3])
	if art then
		main.f_animPosDraw(art, 0, 0, 1)
		if buttons then
			for i, k in ipairs(L.buttons) do
				local b = lobbySprite(i == buttons.sel and 11 or 10, k)
				if b then main.f_animPosDraw(b, 40, 196 + (i - 1) * 82, 1) end
			end
		end
	else
		bgDraw(bg.BGDef, 0)
		rectDraw(s.textinput.overlay.RectData)
	end
	local ts = s.textinput.TextSpriteData
	textImgReset(ts)
	pcall(textImgSetPos, ts, art and 60 or 189, 150)
	textImgSetText(ts, text)
	-- the picture and buttons are sprites on layer 0, which draw over text on the same layer:
	-- put the text on layer 1 (textImgReset above restores the motif's layer for the game's own screens)
	pcall(textImgSetLayerno, ts, art and 1 or 0)
	textImgDraw(ts)
	if buttons and buttons.extra then   -- a text entry under the picture buttons
		textImgReset(ts)
		pcall(textImgSetPos, ts, 60, 650)
		textImgSetText(ts, buttons.extra)
		pcall(textImgSetLayerno, ts, art and 1 or 0)
		textImgDraw(ts)
	end
	if not art then bgDraw(bg.BGDef, 1) end
	if extra then pcall(extra) end
	refresh()
end

local function lobbyMusic(on)
	if on then
		pcall(playBgm, {bgm = L.bgm, loop = 1, interrupt = true})
	else
		pcall(playBgm, {source = 'motif.title', interrupt = true})
	end
end

local function pressed(which)
	local m = sec().menu
	if which == 'cancel' then
		return esc() or getInput(-1, m.cancel.key)
	end
	return getInput(-1, m[which].key)
end

-------------------------------------------------------------------------- automatic rollback delay
-- Input delay ~ one-way latency in frames (60 fps), so rollbacks stay small. Set once, right before connecting,
-- from the lobby helper's smoothed ping (Ikemen only reads it when the session starts); your own Options value
-- is restored after the session.
local DELAY_MIN, DELAY_MAX = 1, 8

local function delayForPing(rtt)
	if not rtt or rtt <= 0 then return nil end
	local d = math.ceil((rtt / 2) / (1000 / 60))
	return math.max(DELAY_MIN, math.min(DELAY_MAX, d))
end

local function setDelay(rtt, why)
	local d = delayForPing(rtt)
	if d == nil then return end
	pcall(modifyGameOption, 'Netplay.Rollback.FrameDelay', d)
	local f = io.open('save/ar_netdelay.txt', 'a')
	if f then
		f:write(string.format('%s ping %d ms -> rollback frame delay %d (%s)\n', os.date and os.date('%H:%M:%S') or '', rtt, d, why))
		f:close()
	end
end

-- opponent's ping from the lobby helper: the live 'online' line, else the peer list (by id or name)
local function opponentPing(st, id, name)
	if st.online and st.online.rtt > 0 then return st.online.rtt end
	for _, p in ipairs(st.peers) do
		if (id and p.id == id) or (name and p.name == name) then return p.rtt end
	end
	return 0
end

-- host (server == '') or join (server = IP), then the synced netplay menu, like NETWORK > HOST/JOIN
-- oppId / label identify the opponent, for the automatic rollback delay
local function netplay(server, label, oppId, autoVersus, rk)
	local okD, userDelay = pcall(gameOption, 'Netplay.Rollback.FrameDelay')
	pcall(function() setDelay(opponentPing(readState(), oppId, label), 'connecting to ' .. tostring(label)) end)
	L.inNet = true
	pcall(main.f_waitForPreloads, true)
	local linked = main.f_connect(server, label)
	if linked then
		if server == '' then           -- a room host learns its opponent only now
			command('room_live')
			pcall(function() setDelay(opponentPing(readState()), 'room joined') end)
		end
		if synchronize() then
			main.f_clearShuffleTables()
			if autoVersus then
				-- matchmaking: straight into VERSUS 2P, the same calls the netplay menu makes for that item
				main.f_default()
				local mode = main.t_itemname.netplayversus({{itemname = 'netplayversus', displayname = 'VERSUS 2P'}}, 1)
				if rk then L.rankedSetup(rk) end   -- RANKED: both picks and the stage are forced, the same on both PCs
				main.f_unlock(false)
				if mode ~= nil then mode() end
				if rk then rk.active = false end
				main.f_default()
				main.f_unlock(false)
			else
				main.f_menuSnap(motif[main.group])
				main.f_menuItemBgAnimReset(motif[main.group])
				fadeInInit(motif[main.group].fadein.FadeData)
				main.menu.submenu.server.loop()
			end
		end
		replayStop()
		exitNetPlay()
		exitReplay()
		L.inNet = false
		-- main.lua's showSessionWarning() is local, so do the same thing here (desync/disconnect notice)
		local ok, err = pcall(function()
			local text = getSessionWarning()
			if text ~= nil and text ~= '' then
				main.f_warning(text, motif[main.group], motif[main.background])
			end
		end)
		if not ok and tostring(err):find('<game end>', 1, true) then error(err, 0) end
	end
	L.inNet = false
	if okD and userDelay ~= nil then   -- back to your own Options value
		pcall(modifyGameOption, 'Netplay.Rollback.FrameDelay', userDelay)
	end
	return linked
end

-- errors in lobby code are logged and swallowed; "game closed" and anything during netplay pass through
local function guarded(f, ...)
	local ok, err = pcall(f, ...)
	if not ok then
		local msg = tostring(err)
		if L.inNet or msg:find('<game end>', 1, true) then
			L.inNet = false
			error(err, 0)
		end
		local fh = io.open('save/ar_lobby_error.txt', 'w')
		if fh then fh:write(msg .. '\n') fh:close() end
	end
	return ok
end

local function pad(s, n)
	s = tostring(s or '')
	if #s >= n then return s end
	return s .. string.rep(' ', n - #s)
end

local statusText = {menu = 'in menu', lobby = 'in lobby', playing = 'in a match', online = 'playing online',
	searching = 'looking for a match', training = 'in training', arcade = 'in arcade', hosting = 'hosting a room'}

-- who can be challenged: in the menus/lobby, or in training/arcade (they answer from the pause menu)
local challengeable = {menu = true, lobby = true, training = true, arcade = true}

-- incoming challenge popup; returns true if accepted (and the netplay session has finished)
local function challengePopup(inc, withBg)
	local t, card = 0, readState().inccard
	L.dismissed[inc.cid] = true
	while true do
		t = t + 1
		local st = t % 15 == 1 and readState() or nil
		if st and (not st.incoming or st.incoming.cid ~= inc.cid) then
			return false   -- withdrawn or expired
		end
		if st then inc.left = st.incoming.left; card = st.inccard or card end
		drawScreen(inc.name .. ' challenges you!  (' .. math.max(0, inc.left) .. ')\\n\\n'
			.. 'CONFIRM: accept and host the match\\nESC: decline', withBg, nil, function()
				if card and ARProfile then ARProfile.drawCard(60, 380, card.p, card.rec, 1, 1, 'challenge') end
			end)
		if t > 20 then   -- ignore buttons still held
			if pressed('done') then
				sound('done')
				command('accept', inc.cid)
				netplay('', inc.name, inc.id)
				return true
			elseif pressed('cancel') then
				sound('cancel')
				command('decline', inc.cid)
				return false
			end
		end
	end
end

-- HOST A ROOM: the engine's "waiting for player 2" screen; ESC closes the room.
function L.hostRoom()
	command('host', '1')
	local linked = netplay('', 'your room')
	command('host', '0')
	return linked and 'done' or 'back'
end

-- join an open room: claim its slot first (so two people can't take it), then connect straight to the host
function L.joinRoom(p)
	command('join', p.id)
	local t, st = 0, readState()
	while true do
		t = t + 1
		if t % 6 == 1 then st = readState() end
		local j = st.join
		if j and j.id == p.id and t > 6 then
			if j.state == 'ok' then
				command('clear_join')
				netplay(p.ip, p.name, p.id)
				return 'done'
			elseif j.state ~= 'waiting' then
				command('clear_join')
				return 'back', (j.state == 'full' and "That room is full or closed." or (p.name .. "'s room didn't answer."))
			end
		end
		drawScreen('Joining ' .. p.name .. "'s room...\\n\\nESC: cancel", true)
		if t > 15 and pressed('cancel') then
			sound('cancel')
			command('clear_join')
			return 'back'
		end
	end
end

-- LOBBIES: host a room, join an open room, or challenge a player.
-- Returns 'done' after a netplay session, 'back' for the hub.
-- the card of a player known only by name (an older build sends none)
local function cardOr(card, name)
	if card or not ARProfile then return card end
	return ARProfile.fromFields({'x', name or 'Player'})
end

-- queue screen: cards when ar_profile is there, otherwise the old text screen
local function queueScreen(title, lines, opp, found, tick)
	if not ARProfile or not ARProfile.drawQueue then
		drawScreen(title .. '\\n\\n' .. table.concat(lines, '\\n'), true)
		return
	end
	local bg = motif[main.background]
	clearColor(bg.bgclearcolor[1], bg.bgclearcolor[2], bg.bgclearcolor[3])
	pcall(ARProfile.drawQueue, {title = title, lines = lines, opp = opp, found = found}, tick)
	refresh()
end

function L.lobbyList()
	local sel, t, st = 1, 0, readState()
	local msg, msgT = nil, 0
	local acceptedAt = nil
	while true do
		t = t + 1
		if t % 10 == 1 then st = readState() end

		-- someone challenged us
		if st.incoming and not L.dismissed[st.incoming.cid] then
			if challengePopup(st.incoming, true) then
				return 'done'
			end
			t = 0
			st = readState()
		end

		local out = st.outgoing
		-- what can be selected, top to bottom: host button, open rooms, players
		local entries, rooms, players = {}, {}, {}
		if st.running then
			table.insert(entries, {kind = 'host'})
			for _, p in ipairs(st.peers) do
				table.insert(p.status == 'hosting' and rooms or players, p)
			end
			for _, p in ipairs(rooms) do table.insert(entries, {kind = 'room', p = p}) end
			for _, p in ipairs(players) do table.insert(entries, {kind = 'player', p = p}) end
			if sel > #entries then sel = #entries end
		end
		local lines = {}
		local message = nil
		local view = {}
		if st.running then
			for _, e in ipairs(entries) do
				if e.kind == 'host' then
					view[#view + 1] = {label = 'HOST A ROOM'}
				else
					local p = e.p
					local state = e.kind == 'room' and 'room open' or (statusText[p.status] or p.status)
					view[#view + 1] = {
						label = e.kind == 'room' and (p.name .. "'s room") or p.name,
						note = p.same and state or 'different build',
						card = cardOr(st.cards and st.cards[p.id], p.name),
						detail = state .. '     ' .. p.rtt .. ' ms',
					}
				end
			end
		end
		if out then
			if out.state == 'waiting' then
				table.insert(lines, 'Challenging ' .. out.name .. '...   (ESC to cancel)')
			elseif out.state == 'accepted' then
				table.insert(lines, out.name .. ' accepted!  Connecting...')
				acceptedAt = acceptedAt or t
				if t - acceptedAt > 60 + (out.wait or 0) * 60 then   -- give the host a moment to start listening
					command('clear')
					local ip, name, oid = out.ip, out.name, out.id
					netplay(ip, name, oid)
					return 'done'
				end
			else
				msg = ({declined = out.name .. ' declined.', busy = out.name .. ' is busy right now.',
					timeout = 'No answer from ' .. out.name .. '.'})[out.state] or (out.name .. ': ' .. out.state)
				msgT = 180
				command('clear')
				st.outgoing = nil
			end
		elseif msgT > 0 then
			msgT = msgT - 1
			table.insert(lines, msg)
		end

		message = lines[1]
		if ARProfile and ARProfile.drawLobby then
			local bg = motif[main.background]
			clearColor(bg.bgclearcolor[1], bg.bgclearcolor[2], bg.bgclearcolor[3])
			local hint = 'UP / DOWN: choose     CONFIRM: select     ESC: back'
			if out and out.state == 'waiting' then hint = 'ESC: cancel the challenge' end
			pcall(ARProfile.drawLobby, {
				title = 'LOBBIES', entries = view, sel = math.max(1, sel), hint = hint,
				message = message or (not st.running and 'The lobby helper is not running.')
					or (#st.peers == 0 and 'No one is on the game dumbass') or nil,
				empty = 'The lobby helper is not running.',
			})
			refresh()
		else
			drawScreen(table.concat(lines, '\\n'), true)
		end

		if t > 15 then
			if out and out.state == 'waiting' then
				if pressed('cancel') then
					sound('cancel')
					command('cancel')
					st.outgoing = nil
				end
			elseif not out then
				if pressed('cancel') then
					sound('cancel')
					return 'back'
				elseif #entries > 0 and pressed('next') then
					sel = sel % #entries + 1
					sound('move')
				elseif #entries > 0 and pressed('previous') then
					sel = (sel - 2) % #entries + 1
					sound('move')
				elseif #entries > 0 and entries[sel].kind == 'host' and pressed('done') then
					sound('done')
					if L.hostRoom() == 'done' then return 'done' end
					t = 0
					st = readState()
				elseif #entries > 0 and entries[sel].kind == 'room' and pressed('done') then
					sound('done')
					local r, why = L.joinRoom(entries[sel].p)
					if r == 'done' then return 'done' end
					if why then msg, msgT = why, 180 end
					t = 0
					st = readState()
				elseif #entries > 0 and pressed('done') then
					local p = entries[sel].p
					if p and challengeable[p.status] then
						sound('done')
						command('challenge', p.id)
						acceptedAt = nil
						st.outgoing = {cid = '', id = p.id, name = p.name, state = 'waiting', ip = p.ip, port = 0}
					else
						msg, msgT = (p and p.name or '?') .. ' is busy right now.', 120
					end
				end
			end
		end
	end
end

-- MATCHMAKING: search until another searching player is found, then host or join automatically.
function L.matchmaking()
	command('search', '1')
	local t, st, acceptedAt, foundAt, opp = 0, readState(), nil, nil, nil
	local hosting, hostName, hostAuto = false, nil, nil
	while true do
		t = t + 1
		if t % 10 == 1 or (foundAt and t - foundAt < 20) then st = readState() end
		if st.match and t > 10 and not hosting then   -- we were picked and host
			hosting, hostName, hostAuto = true, st.match.name, st.match.auto
			foundAt = foundAt or t
		end
		local out = st.outgoing
		if out and out.state == 'accepted' then
			acceptedAt = acceptedAt or t
			foundAt = foundAt or t
		end
		if foundAt then
			opp = st.oppcard or opp or cardOr(nil, hostName or (out and out.name))
		end
		-- the host starts first (listening), the joiner a little later
		if hosting and t - foundAt >= 45 then
			command('clear_match')
			netplay('', hostName, nil, hostAuto)
			return 'done'
		end
		if not hosting and acceptedAt and out and t - acceptedAt > 90 + (out.wait or 0) * 60 then
			command('clear')
			netplay(out.ip, out.name, out.id, out.auto)
			return 'done'
		end
		local lines = {}
		if not st.running then
			table.insert(lines, 'The lobby helper is not running.')
		elseif foundAt then
			table.insert(lines, 'Opponent found: ' .. (hostName or (out and out.name) or '?') .. '!   Connecting...')
		else
			local secs = st.search and st.search.secs or 0
			table.insert(lines, string.format('Time %d:%02d', math.floor(secs / 60), secs % 60))
			table.insert(lines, 'Players online: ' .. #st.peers .. '    also searching: ' .. (st.search and st.search.searching or 0))
			table.insert(lines, 'ESC: stop searching')
		end
		queueScreen('MATCHMAKING', lines, opp, foundAt and (t - foundAt) or nil, t)
		if t > 15 and not foundAt and pressed('cancel') then
			sound('cancel')
			command('search', '0')
			return 'back'
		end
	end
end

-------------------------------------------------------------------------- RANKED
-- Pick a character offline (the normal select screen, P1 only), then search only other RANKED players. The lobby
-- helpers swap both pre-picks, ratings and a stage seed before connecting; both games then force the same two
-- characters (main.forceChar), palettes and stage, so the synced select screen only shows "RANKED MATCH" and the
-- opponent's pick appears on the VS screen. One match, then the result and "search again".
-- The rating (one per player, any character) is in save/ar_ranked.txt; cadenza.lua's rank block updates it at the
-- KO (Elo + grade bonus) and shows it on the win overlay. A match that never finishes changes nothing.
-- While a ranked match runs, the global arRanked holds: side (1 host = P1, 2 joiner = P2), refs/pals/ratings/names
-- per side, stage, active, launched, and result (set by cadenza.lua).
L.rankedFile = 'save/ar_ranked.txt'
L.rankedTagFile = 'save/ar_ranked_tag.txt'   -- 2v2 tag has its own rating
L.tierNames = {'BRONZE', 'SILVER', 'GOLD', 'PLATINUM', 'DIAMOND', 'MASTER'}

function L.rankedRating(tag)
	local f = io.open(tag and L.rankedTagFile or L.rankedFile, 'r')
	if not f then return 1000 end
	local text = f:read('*a') or ''
	f:close()
	return tonumber(text:match('rating=(%-?%d+)')) or 1000
end

local function charRefOf(def)
	if def == nil or def == '' then return nil end
	def = def:lower()
	return main.t_charDef[def] or main.t_charDef[(def:gsub('/', '\\'))] or main.t_charDef[(def:gsub('\\', '/'))]
end

local function charName(ref)
	local ok, n = pcall(getCharName, ref)
	if ok and n ~= nil and n ~= '' then return tostring(n) end
	local c = main.t_selChars[ref + 1]
	return c and tostring(c.char) or '?'
end

-- the game's own select screen with only P1 picking; returns {ref, pal, char} or nil (ESC)
-- tag: two fighters (and their assists) -> also {tag, ref2, pal2, char2, assists}
function L.rankedPick(tag)
	local ok, res = pcall(function()
		main.f_default()
		if tag then
			main.teamMenu[1].tag = true
			main.numTag = {2, 2}
		else
			main.teamMenu[1].single = true
		end
		main.selectMenu[1], main.selectMenu[2] = true, false
		main.stageMenu = false
		setGameMode('rankedpick')
		textImgSetText(motif.select_info.title.TextSpriteData, tag and 'RANKED TAG: CHOOSE TWO' or 'RANKED: CHOOSE YOUR CHARACTER')
		start.f_selectReset(true)
		if gameOption('Config.BootLoadingMode') == 1 then
			main.f_waitForPreloads()
		end
		if not start.f_selectScreen() then
			return nil
		end
		local sel = start.p[1].t_selected[1]
		local ch = sel and sel.ref and main.t_selChars[sel.ref + 1]
		if ch == nil or ch.char == nil then
			return nil
		end
		local pick = {ref = sel.ref, pal = sel.pal or 1, char = (tostring(ch.char):gsub('\\', '/'))}
		if tag then
			local second = start.p[1].t_selected[2]
			local ch2 = second and second.ref and main.t_selChars[second.ref + 1]
			if ch2 == nil or ch2.char == nil then
				return nil
			end
			pick.tag, pick.ref2, pick.pal2 = true, second.ref, second.pal or 1
			pick.char2 = (tostring(ch2.char):gsub('\\', '/'))
			pick.assists = arTagGetPicks and arTagGetPicks(1) or {1, 1}
		end
		return pick
	end)
	pcall(function()
		start.f_selectReset(true)
		main.f_default()
	end)
	if not ok then
		if tostring(res):find('<game end>', 1, true) then error(res, 0) end
		local fh = io.open('save/ar_lobby_error.txt', 'w')
		if fh then fh:write('ranked pick: ' .. tostring(res) .. '\n') fh:close() end
		return nil
	end
	return res
end

-- the opponent's line from the helper -> the arRanked table (nil + reason if their character is not in this build)
local function rankedInfo(st, pick, rating)
	local r = st.ranked
	if r == nil or (r.side ~= 1 and r.side ~= 2) then return nil, 'No ranked data from the opponent.' end
	local oppRef = charRefOf(r.char)
	if oppRef == nil then return nil, r.name .. "'s character is not in your build." end
	local me, op = r.side, 3 - r.side
	local rk = {side = me, refs = {}, pals = {}, ratings = {}, names = {}, seed = r.seed, active = false}
	rk.refs[me], rk.pals[me], rk.ratings[me] = pick.ref, pick.pal, rating
	rk.names[me] = (st.me and st.me.name) or 'You'
	rk.refs[op], rk.pals[op], rk.ratings[op], rk.names[op] = oppRef, r.pal, r.rating, r.name
	if pick.tag then
		local oppRef2 = charRefOf(r.char2)
		if oppRef2 == nil then return nil, r.name .. "'s second character is not in your build." end
		rk.tag, rk.refs2, rk.pals2, rk.assists = true, {}, {}, {}
		rk.refs2[me], rk.pals2[me], rk.assists[me] = pick.ref2, pick.pal2, pick.assists
		rk.refs2[op], rk.pals2[op], rk.assists[op] = oppRef2, r.pal2, r.assists
	end
	return rk
end

-- called by netplay() after the VERSUS 2P mode is set up, on both PCs with the same data
function L.rankedSetup(rk)
	arRanked = rk
	rk.active, rk.launched, rk.palsSet, rk.result = true, false, false, nil
	main.stageMenu = false
	main.orderSelect = {false, false}
	main.forceChar = {{rk.refs[1]}, {rk.refs[2]}}
	for side = 1, 2 do
		for k in pairs(main.teamMenu[side]) do main.teamMenu[side][k] = false end   -- no team menu: single
	end
	if rk.tag then
		main.forceChar = {{rk.refs[1], rk.refs2[1]}, {rk.refs[2], rk.refs2[2]}}
		main.teamMenu[1].tag, main.teamMenu[2].tag = true, true
		main.numTag = {2, 2}
	end
	-- stage from the shared seed, over the stages sorted by file name (not select.def order, which can differ
	-- between two builds)
	local pool = {}
	for _, v in ipairs(main.t_selectableStages or {}) do table.insert(pool, v) end
	local function stageKey(ref)
		local s = main.t_selStages[ref]
		return s and tostring(s.def or ''):lower():gsub('\\', '/') or ''
	end
	table.sort(pool, function(a, b) return stageKey(a) < stageKey(b) end)
	if #pool > 0 then
		rk.stage = pool[(math.floor(rk.seed or 0) % #pool) + 1]
	end
	pcall(textImgSetText, motif.select_info.title.TextSpriteData, rk.tag and 'RANKED TAG MATCH' or 'RANKED MATCH')
end

local function rankedOn()
	return arRanked ~= nil and arRanked.active
end

if hook and hook.add then
	-- ranked tag: the online mode's team menu only lists Single, so hand the screen a Tag entry instead
	hook.add('start.selectScreen.teamMenu', 'arRankedTagMenu', function(side, items)
		if arRanked == nil or not arRanked.active or not arRanked.tag then return end
		for i = #items, 1, -1 do items[i] = nil end
		items[1] = {itemname = 'tag', displayname = 'Tag', mode = 3}
	end)
	-- no cursor art on the ranked select screen (start.c keeps the last hovered character otherwise)
	hook.add('start.f_selectReset', 'arRankedReset', function()
		if rankedOn() then
			for _, c in ipairs(start.c or {}) do c.selRef = nil end
		end
	end)
	-- forced picks come with a default palette: put the pre-picked ones back (same on both PCs)
	hook.add('start.f_selectScreen', 'arRankedPals', function()
		local rk = arRanked
		if not rankedOn() or rk.palsSet or not start.p[1].selEnd or not start.p[2].selEnd then return end
		local a, b = start.p[1].t_selected[1], start.p[2].t_selected[1]
		if a == nil or b == nil then return end
		if rk.tag and (start.p[1].t_selected[2] == nil or start.p[2].t_selected[2] == nil) then return end
		rk.palsSet = true
		a.pal = rk.pals[1]
		b.pal = rk.pals[2]
		if a.ref == b.ref and a.pal == b.pal then
			b.pal = a.pal == 1 and 2 or 1     -- mirror match with the same colour: P2 changes
		end
		if rk.tag then
			local taken = {[a.ref .. ':' .. a.pal] = true, [b.ref .. ':' .. b.pal] = true}
			for side = 1, 2 do
				local v = start.p[side].t_selected[2]
				v.pal = rk.pals2[side]
				while taken[v.ref .. ':' .. v.pal] do v.pal = v.pal % 6 + 1 end
				taken[v.ref .. ':' .. v.pal] = true
			end
			if arTagSetPicks then arTagSetPicks(rk.assists[1], rk.assists[2]) end
		end
	end)
	-- one match, then leave (start.exit) instead of the next round of select screens
	hook.add('start.postMatch', 'arRankedPostMatch', function()
		if rankedOn() then return 'menu' end
		return nil
	end)
end

if start ~= nil and start.f_setStage ~= nil and not L.stageWrapped then
	L.stageWrapped = true
	local setStageOrig = start.f_setStage
	start.f_setStage = function(num, assigned)
		if rankedOn() and arRanked.stage ~= nil then
			arRanked.launched = true
			return setStageOrig(arRanked.stage, true)
		end
		return setStageOrig(num, assigned)
	end
end
if start ~= nil and start.f_selectScreen ~= nil and not L.selectWrapped then
	L.selectWrapped = true
	local selectScreenOrig = start.f_selectScreen
	start.f_selectScreen = function(...)
		if rankedOn() and arRanked.launched then
			return false              -- the ranked match was played (or broke off): leave like ESC
		end
		return selectScreenOrig(...)
	end
end

-------------------------------------------------------------------------- ranked replays
-- The engine already records every netplay session. After a ranked match the file is renamed to
-- "<P1 name> vs <P2 name> <date>.replay" and the pre-picks go in "<file>.ranked": a ranked match skips the netplay
-- menu, so playback has to rebuild the same forced setup or the recorded inputs drive the wrong screens.
local function fileSafe(s)
	s = tostring(s or ''):gsub('[%c\\/:%*%?"<>|%.]', ''):gsub('^%s+', ''):gsub('%s+$', '')
	return s ~= '' and s or 'Player'
end

function L.saveRankedReplay(rk)
	local old = main.lastReplayPath
	main.lastReplayPath = nil
	if old == nil or rk == nil or not rk.launched or not main.f_fileExists(old) then return end
	local base = 'save/replays/' .. fileSafe(rk.names[1]) .. ' vs ' .. fileSafe(rk.names[2]) .. ' ' .. os.date('%Y-%m-%d %Hh%M')
	local path, n = base .. '.replay', 1
	while main.f_fileExists(path) do
		n = n + 1
		path = base .. ' (' .. n .. ').replay'
	end
	if not os.rename(old, path) then path = old end
	local lines = {'side=' .. rk.side, 'seed=' .. string.format('%.0f', rk.seed or 0)}
	for s = 1, 2 do
		local c = main.t_selChars[rk.refs[s] + 1]
		table.insert(lines, 'char' .. s .. '=' .. tostring(c and c.char or ''):gsub('\\', '/'))
		table.insert(lines, 'pal' .. s .. '=' .. tostring(rk.pals[s]))
		table.insert(lines, 'rating' .. s .. '=' .. tostring(rk.ratings[s]))
		table.insert(lines, 'name' .. s .. '=' .. tostring(rk.names[s]))
	end
	if rk.tag then
		table.insert(lines, 'tag=1')
		for s = 1, 2 do
			local c = main.t_selChars[rk.refs2[s] + 1]
			table.insert(lines, 'second' .. s .. '=' .. tostring(c and c.char or ''):gsub('\\', '/'))
			table.insert(lines, 'secondpal' .. s .. '=' .. tostring(rk.pals2[s]))
			table.insert(lines, 'assistA' .. s .. '=' .. tostring(rk.assists[s][1]))
			table.insert(lines, 'assistB' .. s .. '=' .. tostring(rk.assists[s][2]))
		end
	end
	pcall(os.remove, path .. '.ranked')
	local f = io.open(path .. '.ranked', 'w')
	if f then
		f:write(table.concat(lines, '\n') .. '\n')
		f:close()
	end
end

-- called by main.f_replay once the replay is open; false = not a ranked replay (use the netplay menu)
function arPlayRankedReplay(path)
	local f = io.open(path .. '.ranked', 'r')
	if not f then return false end
	local d = {}
	for line in (f:read('*a') or ''):gmatch('[^\r\n]+') do
		local k, v = line:match('^(%w+)=(.*)$')
		if k then d[k] = v end
	end
	f:close()
	local rk = {side = tonumber(d.side) or 1, seed = tonumber(d.seed) or 0, refs = {}, pals = {}, ratings = {},
		names = {}, playback = true}
	for s = 1, 2 do
		rk.refs[s] = charRefOf(d['char' .. s])
		if rk.refs[s] == nil then
			main.f_warning('A character in this replay is not in your build.', motif[main.group], motif[main.background])
			return true
		end
		rk.pals[s] = tonumber(d['pal' .. s]) or 1
		rk.ratings[s] = tonumber(d['rating' .. s]) or 1000
		rk.names[s] = d['name' .. s] or ('P' .. s)
	end
	if d.tag == '1' then
		rk.tag, rk.refs2, rk.pals2, rk.assists = true, {}, {}, {}
		for s = 1, 2 do
			rk.refs2[s] = charRefOf(d['second' .. s])
			if rk.refs2[s] == nil then
				main.f_warning('A character in this replay is not in your build.', motif[main.group], motif[main.background])
				return true
			end
			rk.pals2[s] = tonumber(d['secondpal' .. s]) or 1
			rk.assists[s] = {tonumber(d['assistA' .. s]) or 1, tonumber(d['assistB' .. s]) or 1}
		end
	end
	main.f_clearShuffleTables()
	main.f_default()
	local mode = main.t_itemname.netplayversus({{itemname = 'netplayversus', displayname = 'VERSUS 2P'}}, 1)
	L.rankedSetup(rk)
	main.f_unlock(false)
	local ok, err = pcall(function() if mode ~= nil then mode() end end)
	rk.active = false
	arRanked = nil
	main.f_default()
	main.f_unlock(false)
	if not ok then error(err, 0) end
	return true
end

-- The ranked Discord bot (discord_presence/ar_botsync.py) owns the real rating when it is reachable. It writes
-- save/ar_botstatus.txt (state=online/offline/off, rating, wins, losses, linked, code, last). Offline or not set up:
-- the local rating in save/ar_ranked.txt is used exactly as before.
function L.botStatus()
	local f = io.open('save/ar_botstatus.txt', 'r')
	if not f then return nil end
	local text = f:read('*a') or ''
	f:close()
	local d = {}
	for k, v in text:gmatch('([%w_]+)=([^\r\n]*)') do d[k] = v end
	if d.state == nil or d.state == 'off' then return nil end
	return d
end

local function botLines()
	local b = L.botStatus()
	if b == nil then return {} end
	local out = {''}
	if b.state == 'online' and b.rating then
		table.insert(out, string.format('Server rating: %s   (%sW-%sL)', b.rating, b.wins or '0', b.losses or '0'))
	else
		table.insert(out, 'Ranked server: offline - your local rating is used')
	end
	if b.last and b.last ~= '' then table.insert(out, 'Result: ' .. b.last) end
	if b.linked == '0' and b.code and b.code ~= '' then
		table.insert(out, 'Link Discord: type  /link ' .. b.code .. '  in the server')
	end
	return out
end

-- result after the netplay session; returns true to search again with the same character
local function rankedAfter(rk, pick)
	local t = 0
	local lines = {'RANKED', ''}
	local res = rk and rk.result
	if res and res.sides and rk.side and res.sides[rk.side] then
		local e = res.sides[rk.side]
		local op = res.sides[3 - rk.side]
		table.insert(lines, (res.w == rk.side and 'WIN' or 'LOSS') .. '  vs  ' .. (rk.names[3 - rk.side] or '?'))
		table.insert(lines, string.format('Your rating: %d -> %d  (%s%d)   %s', e.old, e.new, e.delta >= 0 and '+' or '',
			e.delta, L.tierNames[e.tier] or ''))
		if e.tier > e.tierOld then table.insert(lines, 'RANK UP!') elseif e.tier < e.tierOld then table.insert(lines, 'RANK DOWN') end
		if op then
			table.insert(lines, string.format('%s: %d -> %d', rk.names[3 - rk.side] or '?', op.old, op.new))
		end
	else
		table.insert(lines, 'Match cancelled - no rating change.')
		table.insert(lines, 'Your rating: ' .. L.rankedRating(pick.tag))
	end
	table.insert(lines, '')
	table.insert(lines, 'CONFIRM: search again with ' .. charName(pick.ref) .. (pick.tag and (' / ' .. charName(pick.ref2)) or ''))
	table.insert(lines, 'ESC: back to the lobby')
	-- tell the ranked server who won (solo matches only; it works out the Elo itself). Fails quietly when offline.
	local reportIt = res and res.sides and rk.side and res.sides[rk.side] and not rk.tag and res.w ~= nil
	local text = table.concat(lines, '\\n')
	while true do
		t = t + 1
		if t == 1 and reportIt then
			pcall(command, 'rreport', (res.w == rk.side and '1' or '0') .. '|' .. tostring(res.grade or 1))
		end
		if t > 1 and t % 30 == 20 and reportIt then
			-- the server lines go in front of the last three lines (blank, CONFIRM, ESC)
			local shown = {}
			for i = 1, #lines - 3 do shown[i] = lines[i] end
			for _, l in ipairs(botLines()) do table.insert(shown, l) end
			for i = #lines - 2, #lines do table.insert(shown, lines[i]) end
			text = table.concat(shown, '\\n')
		end
		drawScreen(text, true)
		if t > 30 then
			if pressed('done') then
				sound('done')
				return true
			elseif pressed('cancel') then
				sound('cancel')
				return false
			end
		end
	end
end

-- search other RANKED players; returns 'played' after a netplay session, 'back' on ESC
function L.rankedSearch(pick)
	local rating = L.rankedRating(pick.tag)
	pcall(playBgm, {bgm = L.rankedBgm, loop = 1, interrupt = true})   -- queue song; L.ranked/the hub put the lobby music back
	local extra = pick.tag and ('|' .. pick.char2 .. '|' .. pick.pal2 .. '|' .. pick.assists[1] .. '|' .. pick.assists[2]) or ''
	command('rsearch', pick.char .. '|' .. pick.pal .. '|' .. rating .. extra)
	local t, st, acceptedAt, waitT = 0, readState(), nil, 0
	local foundAt, opp = nil, nil
	local name = charName(pick.ref) .. (pick.tag and (' / ' .. charName(pick.ref2)) or '')
	local title = pick.tag and 'RANKED TAG' or 'RANKED'
	local function go(server, label, oppId, s)
		local rk, why = rankedInfo(s, pick, rating)
		-- one command per frame: the helper only sees the latest line of the command file
		command(server == '' and 'clear_match' or 'clear')
		if rk == nil then
			for _ = 1, 150 do drawScreen('RANKED\\n\\nCould not start the match:\\n' .. why, true) end
			command('clear_ranked')
			return 'back'
		end
		main.lastReplayPath = nil
		netplay(server, label, oppId, true, rk)
		pcall(L.saveRankedReplay, rk)
		command('clear_ranked')
		arRanked = nil
		return 'played', rk
	end
	while true do
		t = t + 1
		if t % 10 == 1 or (foundAt and t - foundAt < 20) then st = readState() end
		local out = st.outgoing
		if (st.match and t > 10) or (out and out.state == 'accepted') then
			foundAt = foundAt or t
			opp = st.oppcard or opp or cardOr(nil, (st.match and st.match.name) or (out and out.name))
		end
		if st.match and t > 10 then   -- we were picked and host (P1)
			if st.ranked and (not pick.tag or st.ranked.char2) then
				if t - foundAt >= 45 then return go('', st.match.name, nil, st) end
				waitT = 0
			end
			waitT = waitT + 1
			if waitT > 120 then        -- matched by a helper without ranked data: give up on this one
				command('clear_match')
				return 'back'
			end
		end
		local lines = {}
		if not st.running then
			table.insert(lines, 'The lobby helper is not running.')
		elseif out and out.state == 'accepted' then
			table.insert(lines, 'Opponent found: ' .. out.name .. '!   Connecting...')
			acceptedAt = acceptedAt or t
			if t - acceptedAt > 90 + (out.wait or 0) * 60 then   -- give the host a moment to start listening
				local ip, oname, oid = out.ip, out.name, out.id
				return go(ip, oname, oid, st)
			end
		else
			local secs = st.search and st.search.secs or 0
			table.insert(lines, 'Your character: ' .. name .. '      Rating: ' .. rating)
			table.insert(lines, string.format('Time: %d:%02d', math.floor(secs / 60), secs % 60))
			table.insert(lines, 'Players online: ' .. #st.peers .. '    in ranked queue: ' .. (st.search and st.search.searching or 0))
			table.insert(lines, 'ESC: stop searching')
		end
		queueScreen(title, lines, opp, foundAt and (t - foundAt) or nil, t)
		if t > 15 and not acceptedAt and not st.match and pressed('cancel') then
			sound('cancel')
			command('search', '0')
			return 'back'
		end
	end
end

-- RANKED button: pick, search, play, result, repeat
function L.rankedMode()
	local sel, t = 1, 0
	local cards, sff = {}, nil
	local function card(i, x, y)
		if cards[i] == nil then
			cards[i] = false
			pcall(function()
				sff = sff or sffNew('data/AbstractReordered/trainmenu.sff')
				local a = animNew(sff, '31,' .. i .. ', 0,0, -1')
				animSetLocalcoord(a, 1280, 720)
				animSetScale(a, 1, 1)
				animSetLayerno(a, 1)
				animUpdate(a)
				cards[i] = a
			end)
		end
		if cards[i] then main.f_animPosDraw(cards[i], x, y, 1) end
	end
	local function say(str, x, y, scale)
		local ts = sec().textinput.TextSpriteData
		textImgReset(ts)
		pcall(textImgSetPos, ts, x, y)
		pcall(textImgSetScale, ts, scale, scale)
		pcall(textImgSetLayerno, ts, 2)
		textImgSetText(ts, str)
		textImgDraw(ts)
		textImgReset(ts)
		pcall(textImgSetLayerno, ts, 0)
	end
	-- rank name, rating and record from the mode's own file
	local function standing(tag)
		local d = {rating = 1000, wins = 0, losses = 0}
		local f = io.open(tag and L.rankedTagFile or L.rankedFile, 'r')
		if f then
			for k, v in (f:read('*a') or ''):gmatch('(%a+)=(%-?%d+)') do d[k] = tonumber(v) end
			f:close()
		end
		local tier = 1
		for i, floor in ipairs({0, 1100, 1250, 1400, 1550, 1700}) do   -- same floors as cadenza.lua
			if d.rating >= floor then tier = i end
		end
		return L.tierNames[tier], d
	end
	local info = {{standing(false)}, {standing(true)}}
	while true do
		t = t + 1
		local bg = motif[main.background]
		clearColor(bg.bgclearcolor[1], bg.bgclearcolor[2], bg.bgclearcolor[3])
		local art = lobbyBg()
		if art then main.f_animPosDraw(art, 0, 0, 1) end
		say('CHOOSE YOUR RANKED QUEUE', 390, 140, 0.9)
		for i = 1, 2 do
			local x = i == 1 and 190 or 670
			card((i - 1) * 2 + (sel == i and 1 or 0), x, 180)
			local name, d = info[i][1], info[i][2]
			say(name .. '     ' .. d.rating, x + 110, 526, sel == i and 0.75 or 0.6)
			say(d.wins .. ' wins     ' .. d.losses .. ' losses', x + 120, 566, 0.5)
		end
		say('LEFT / RIGHT to choose     CONFIRM to queue     ESC to go back', 330, 660, 0.5)
		refresh()
		if t > 15 then
			if pressed('next') or pressed('previous') or getInput(-1, {'L'}) or getInput(-1, {'R'}) then
				sel = 3 - sel
				sound('move')
			elseif pressed('done') then
				sound('done')
				return sel == 2
			elseif pressed('cancel') then
				sound('cancel')
				return nil
			end
		end
	end
end

-- RANKED button: choose 1 v 1 or tag, pick, search, play, result, repeat
function L.ranked()
	local tag = L.rankedMode()   -- false = 1 v 1, true = 2 v 2 tag, nil = back
	if tag == nil then return 'back' end
	local pick = L.rankedPick(tag)
	lobbyMusic(true)
	if pick == nil then return 'back' end
	while true do
		local r, rk = L.rankedSearch(pick)
		if r ~= 'played' then return 'back' end
		lobbyMusic(true)
		if not rankedAfter(rk, pick) then return 'back' end
	end
end

-- LEADERBOARD: the ratings the lobby helper has collected (save/ar_leaderboard.txt: uid, name, rating, wins,
-- losses, tab separated). Your own row is marked with ">".
L.boardFile = 'save/ar_leaderboard.txt'

function L.leaderboardText()
	local myUid = ''
	local u = io.open('save/ar_uid.txt', 'r')
	if u then
		myUid = (u:read('*a') or ''):gsub('%s', '')
		u:close()
	end
	local rows = {}
	local f = io.open(L.boardFile, 'r')
	if f then
		for line in (f:read('*a') or ''):gmatch('[^\r\n]+') do
			local p = split(line, '\t')
			if #p >= 5 then
				table.insert(rows, {uid = p[1], name = p[2], rating = tonumber(p[3]) or 0,
					wins = tonumber(p[4]) or 0, losses = tonumber(p[5]) or 0})
			end
		end
		f:close()
	end
	table.sort(rows, function(a, b)
		if a.rating ~= b.rating then return a.rating > b.rating end
		return a.name < b.name
	end)
	local function tier(r)
		local t, floors = 1, {0, 1100, 1250, 1400, 1550, 1700}   -- same floors as cadenza.lua's AR.ranked.tiers
		for i, v in ipairs(floors) do
			if r >= v then t = i end
		end
		return L.tierNames[t]
	end
	local lines = {'LEADERBOARD', ''}
	for i, r in ipairs(rows) do
		if i <= 10 or r.uid == myUid then
			table.insert(lines, string.format('%s %d.  %s   %d   %dW %dL   %s', r.uid == myUid and '>' or '  ', i,
				r.name, r.rating, r.wins, r.losses, tier(r.rating)))
		end
	end
	if #rows == 0 then
		table.insert(lines, 'No ranked matches yet.')
	end
	table.insert(lines, '')
	table.insert(lines, 'ESC: back')
	return table.concat(lines, '\\n')
end

function L.leaderboard()
	local t, text = 0, L.leaderboardText()
	while true do
		t = t + 1
		if t % 60 == 0 then text = L.leaderboardText() end
		drawScreen(text, true)
		if t > 15 and (pressed('cancel') or pressed('done')) then
			sound('cancel')
			return
		end
	end
end

-- hub: LOBBIES / MATCHMAKING / RANKED / CUSTOMIZE / LEADERBOARD / BACK buttons over the lobby picture
-- (button ids are the sprite numbers in lobby.sff; CUSTOMIZE and LEADERBOARD screens live in ar_profile.lua)
function L.lobby()
	command('lobby', '1')
	lobbyMusic(true)
	local sel, t, st = 1, 0, readState()
	while true do
		t = t + 1
		if t % 10 == 1 then st = readState() end
		if st.incoming and not L.dismissed[st.incoming.cid] then
			if challengePopup(st.incoming, true) then
				command('lobby', '0')
				return
			end
			t = 0
		end
		local who = st.me and st.me.name or '?'
		local info = 'You are: ' .. who .. '      Players online: ' .. #st.peers
		if not st.running then info = 'The lobby helper is not running (needs Python + discord_presence).' end
		drawScreen(info, true, {sel = sel})
		if t > 15 then
			local n = #L.buttons
			local id = L.buttons[sel]
			if pressed('next') then
				sel = sel % n + 1
				sound('move')
			elseif pressed('previous') then
				sel = (sel - 2) % n + 1
				sound('move')
			elseif pressed('cancel') or (id == 2 and pressed('done')) then
				sound('cancel')
				command('lobby', '0')
				return
			elseif pressed('done') then
				sound('done')
				local r
				if id == 0 then
					r = L.lobbyList()
				elseif id == 1 then
					r = L.matchmaking()
				elseif id == 4 then
					if ARProfile then guarded(ARProfile.customize) end
				elseif id == 5 then
					if ARProfile then guarded(ARProfile.leaderboard) else L.leaderboard() end
				else
					r = L.ranked()
					lobbyMusic(true)
				end
				if r == 'done' then
					command('lobby', '0')
					return
				end
				t = 0
				st = readState()
			end
		end
	end
end

-------------------------------------------------------------------------- player name profile
-- save/ar_profile.txt holds "name=<lobby name>". Asked once on first launch, changed in
-- OPTIONS > Netplay Settings > Lobby Name. The lobby helper re-reads it every couple of seconds.
L.profileFile = 'save/ar_profile.txt'

local function cleanName(s)
	s = tostring(s or ''):gsub('[%c\\]', ' '):gsub('^%s+', ''):gsub('%s+$', '')
	if #s > 20 then s = s:sub(1, 20) end
	return s
end

function L.getName()
	local f = io.open(L.profileFile, 'r')
	if not f then return nil end
	local text = f:read('*a') or ''
	f:close()
	local n = text:match('name=([^\r\n]*)')
	n = cleanName(n)
	if n == '' then return nil end
	return n
end

function L.setName(n)
	n = cleanName(n)
	if n == '' then return false end
	local rest = {}
	local old = io.open(L.profileFile, 'r')
	if old then
		for line in (old:read('*a') or ''):gmatch('[^\r\n]+') do
			if not line:match('^name=') then rest[#rest + 1] = line end
		end
		old:close()
	end
	local f = io.open(L.profileFile, 'w')
	if not f then return false end
	f:write('name=' .. n .. '\n')
	for _, line in ipairs(rest) do f:write(line .. '\n') end
	f:close()
	return true
end

-- text-input screen of the given motif section (same as NEW ADDRESS / Port Change)
local function askName(s, bgdef, prompt, current)
	return main.f_drawInput(s.textinput.TextSpriteData, prompt, s, bgdef, s.textinput.overlay.RectData, current or '')
end

-- shown once, the first time the main menu appears
function L.firstLaunch()
	local s = motif.title_info
	local n = cleanName(askName(s, motif[main.background],
		'Welcome to Abstract Reordered!\\nEnter a player name for online lobbies (change it later in Options).', ''))
	if n == '' then
		n = cleanName((os.getenv and os.getenv('USERNAME')) or '') -- ESC: keep the PC user name for now
		if n == '' then n = 'Player' end
	end
	L.setName(n)
	for _ = 1, 60 do   -- short confirmation, also lets go of the ENTER key before the menu reads input
		drawScreen('Lobby name set to: ' .. n .. '\\n\\nYou can change it in OPTIONS > Netplay Settings.')
	end
end

-------------------------------------------------------------------------- menus
-- ONLINE LOBBY on the main menu where NETWORK was, and OPTIONS > Netplay Settings > Lobby Name
-- (menus are built after mods load). NETWORK (HOST GAME / JOIN GAME) is hidden: a group with an
-- empty display name is skipped by main.f_start. The hidden 'server' netplay menu is untouched.
pcall(main.f_appendItemname, motif.title_info.menu, '', 'arlobby', 'ONLINE LOBBY', 'menunetwork')
pcall(function() motif.title_info.menu.itemname.menunetwork = '' end)
pcall(main.f_appendItemname, motif.option_info.menu, 'menunetplay', 'arname', 'Lobby Name', 'portchange')

if options and options.t_itemname and options.t_vardisplay then
	options.t_vardisplay.arname = function()
		return L.getName() or '(not set)'
	end
	options.t_itemname.arname = function(t, item, cursorPosY, moveTxt)
		if getInput(-1, motif.option_info.menu.done.key) then
			local s = motif.option_info
			pcall(sndPlay, motif.Snd, s.cursor.move.snd[1], s.cursor.move.snd[2])
			local n = cleanName(askName(s, motif.optionbgdef, 'Enter your lobby name (max 20 characters).\\nPress ENTER to accept, ESC to cancel.', L.getName()))
			if n ~= '' and L.setName(n) then
				pcall(sndPlay, motif.Snd, s.cursor.done.snd[1], s.cursor.done.snd[2])
				t.items[item].vardisplay = n
			else
				pcall(sndPlay, motif.Snd, s.cancel.snd[1], s.cancel.snd[2])
			end
		end
		return true
	end
end

if main and main.t_itemname then
	main.t_itemname.arlobby = function(t, item)
		guarded(L.lobby)
		pcall(command, 'lobby', '0')
		lobbyMusic(false)
		pcall(textImgSetLayerno, motif.title_info.textinput.TextSpriteData, 0)   -- back to the motif's layer
		return nil
	end
end

-- challenges received while browsing the main menu
if hook and hook.add then
	-- (hook 'main.menu.loop' only runs when a menu opens, so per-frame work goes through the menu draw below)
end

-- every frame of the title menus: first-launch name prompt (after the boot logo), and challenges
-- received while browsing the menus
function L.menuFrame()
	-- a challenge accepted from the pause menu: the match has ended, now host it
	if L.pendingHost then
		local h = L.pendingHost
		L.pendingHost = nil
		guarded(netplay, '', h.name, h.id)
		return
	end
	if not L.profileChecked then
		L.profileChecked = true
		if not L.getName() then
			guarded(L.firstLaunch)
		end
	end
	L.menuTick = L.menuTick + 1
	if L.menuTick % 15 ~= 0 then return end
	local okRead, st = pcall(readState)
	if okRead and st.incoming and not L.dismissed[st.incoming.cid] then
		guarded(challengePopup, st.incoming)
	end
end

if main and type(main.f_menuCommonDraw) == 'function' then
	local origDraw = main.f_menuCommonDraw
	main.f_menuCommonDraw = function(t, item, cursorPosY, moveTxt, sec, ...)
		if sec ~= nil and sec == motif.title_info then
			L.menuFrame()
		end
		return origDraw(t, item, cursorPosY, moveTxt, sec, ...)
	end
end

-------------------------------------------------------------------------- challenges during training / arcade
-- The lobby helper lets players in training or arcade be challenged. During the fight a banner shows the
-- challenge; pausing adds ACCEPT / DECLINE CHALLENGE at the top of the pause menu. Accepting ends the match
-- (like the pause menu's EXIT) and hosts from the menu; the challenger is told to wait a few seconds.
L.fight = {tick = 0, inc = nil}

local function fightModeOk()
	local ok, m = pcall(gameMode)
	return ok and (m == 'training' or m == 'arcade')
end

local function fightBanner(inc)
	pcall(function()
		if ARProfile then
			if L.cardCid ~= inc.cid then
				L.cardCid, L.card = inc.cid, readState().inccard
			end
			if L.card then ARProfile.drawCard(40, 76, L.card.p, L.card.rec, 0.6, 2, 'banner') end
		end
		local ts = motif.title_info.textinput.TextSpriteData
		textImgReset(ts)
		pcall(textImgSetPos, ts, 40, 60)
		textImgSetText(ts, inc.name .. ' challenges you!  Pause to answer  (' .. math.max(0, inc.left or 0) .. ')')
		pcall(textImgSetLayerno, ts, 2)
		textImgDraw(ts)
	end)
end

if hook and hook.add then
	hook.add('loop', 'arLobbyFightChallenge', function()
		pcall(function()
			if not fightModeOk() then
				L.fight.inc = nil
				return
			end
			L.fight.tick = L.fight.tick + 1
			if L.fight.tick % 30 == 1 then
				local st = readState()
				local inc = st.incoming
				L.fight.inc = (inc and not L.dismissed[inc.cid]) and inc or nil
			end
			if L.fight.inc then
				fightBanner(L.fight.inc)
			end
		end)
	end)

	-- pause menu: add/remove the two items at the top of the root pause menu
	hook.add('menu.menu.loop', 'arLobbyPauseItems', function()
		pcall(function()
			local root = menu.currentMenuId and menu[menu.currentMenuId]
			if root == nil or type(root.items) ~= 'table' then return end
			local has = root.items[1] and root.items[1].itemname == 'archalaccept'
			local inc = fightModeOk() and L.fight.inc or nil
			if inc and not has then
				table.insert(root.items, 1, {itemname = 'archaldecline', displayname = 'DECLINE CHALLENGE', paramname = 'archaldecline'})
				table.insert(root.items, 1, {itemname = 'archalaccept', displayname = 'ACCEPT CHALLENGE: ' .. inc.name, paramname = 'archalaccept'})
				root.item, root.cursorPosY, root.moveTxt = 1, 1, 0
			elseif has and not inc then
				table.remove(root.items, 1)
				if root.items[1] and root.items[1].itemname == 'archaldecline' then table.remove(root.items, 1) end
				root.item, root.cursorPosY, root.moveTxt = 1, 1, 0
			end
		end)
	end)
end

if menu and menu.t_itemname then
	menu.t_itemname.archalaccept = function(t, item, cursorPosY, moveTxt, sec)
		if getInput(-1, sec.menu.done.key) and L.fight.inc then
			local inc = L.fight.inc
			pcall(sndPlay, motif.Snd, sec.cursor.done.snd[1], sec.cursor.done.snd[2])
			L.dismissed[inc.cid] = true
			L.fight.inc = nil
			command('accept', inc.cid .. '|late')
			L.pendingHost = {name = inc.name, id = inc.id}
			endMatch()                 -- same as the pause menu's EXIT
			start.exit = true
			main.pauseMenuActive = false
			return false
		end
		return true
	end
	menu.t_itemname.archaldecline = function(t, item, cursorPosY, moveTxt, sec)
		if getInput(-1, sec.menu.done.key) and L.fight.inc then
			pcall(sndPlay, motif.Snd, sec.cancel.snd[1], sec.cancel.snd[2])
			L.dismissed[L.fight.inc.cid] = true
			command('decline', L.fight.inc.cid)
			L.fight.inc = nil   -- the pause-menu hook removes the items next frame
		end
		return true
	end
end
