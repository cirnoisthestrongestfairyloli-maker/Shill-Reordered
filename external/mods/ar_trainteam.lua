-- Abstract Reordered: TRAINING asks first - singles or 2 v 2 tag - on a screen over the character select
-- background, then goes to the normal select screen with that team size for both sides.
-- Art: data/AbstractReordered/trainmenu.sff group 30 (0/1 singles off/on, 2/3 tag off/on).

local SFF = 'data/AbstractReordered/trainmenu.sff'
local CARD_W, CARD_H, GAP = 420, 300, 60
local tag = false                               -- the choice for the current training session
local sff, anims = nil, {}

local function report(err)
	local f = io.open('save/ar_trainteam_error.txt', 'w')
	if f then
		f:write(tostring(err))
		f:close()
	end
end

local function card(index, x, y)
	local a = anims[index]
	if a == nil then
		sff = sff or sffNew(SFF)
		a = animNew(sff, '30,' .. index .. ', 0,0, -1')
		animSetLocalcoord(a, 1280, 720)
		animSetScale(a, 1, 1)                   -- without this the art is blown up to several times its size
		animSetLayerno(a, 1)
		animUpdate(a)
		anims[index] = a
	end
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

-- returns false (singles), true (tag) or nil (back to the menu)
local function choose()
	local sel, t = tag and 2 or 1, 0
	local menu = motif[main.group].menu
	while true do
		t = t + 1
		local bg = motif.selectbgdef.BGDef
		pcall(clearColor, 0, 0, 0)
		bgDraw(bg, 0)
		local x = (1280 - 2 * CARD_W - GAP) / 2
		card(sel == 1 and 1 or 0, x, 200)
		card(sel == 2 and 3 or 2, x + CARD_W + GAP, 200)
		text('TRAINING - CHOOSE A FORMAT', 330, 130, 0.9)
		text('Left / Right, then CONFIRM        ESC: back', 370, 580, 0.6)
		refresh()                               -- the select screen's front layer is left out: it covers the cards
		if t > 15 then
			if getInput(-1, {'L'}) or getInput(-1, {'R'}) then
				sel = 3 - sel
				sound('move')
			elseif esc() or getInput(-1, menu.cancel.key) then
				esc(false)
				return nil
			elseif getInput(-1, menu.done.key) then
				sound('done')
				return sel == 2
			end
		end
	end
end

if main and main.t_itemname and main.t_itemname.training then
	local training = main.t_itemname.training
	main.t_itemname.training = function(t, item)
		local run = training(t, item)
		return function(...)
			local ok, pick = pcall(choose)
			if not ok then
				if tostring(pick):find('<game end>', 1, true) then error(pick, 0) end
				report(pick)
				pick = false
			end
			if pick == nil then
				bgReset(motif[main.background].BGDef)
				fadeInInit(motif[main.group].fadein.FadeData)
				playBgm({source = 'motif.title', interrupt = true})
				return
			end
			tag = pick
			if tag then
				main.teamMenu[1] = {tag = true}
				main.teamMenu[2] = {tag = true}
				main.numTag = {2, 2}
				main.forceChar[2] = nil          -- you choose the dummy team too
			end
			return run(...)
		end
	end
end

if hook and hook.add then
	-- the training select screen only lists Single: hand it a Tag entry instead when 2 v 2 was chosen
	hook.add('start.selectScreen.teamMenu', 'arTrainTeamMenu', function(side, items)
		if not tag or not gameMode('training') then return end
		for i = #items, 1, -1 do items[i] = nil end
		items[1] = {itemname = 'tag', displayname = 'Tag', mode = 3}
	end)
end
