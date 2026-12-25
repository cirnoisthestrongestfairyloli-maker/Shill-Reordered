;===========================================================================
;†††-2 STATES†††
;===========================================================================
[statedef -2]
;---------------------------------------------------------------------------
;■フリータイマー
[state -2, varadd]
type = varadd
trigger1 = roundstate > 1
var(2) = 1
ignorehitpause = 1
;---------------------------------------------------------------------------
;■バイタリティ監視
[state -2, varset]
type = varset
trigger1 = roundstate <= 3
var(3) = life
;---------------------------------------------------------------------------
;■放置バグ回避
[state -2, selfstate]
type = selfstate
trigger1 = anim = 0
trigger1 = stateno = 0
trigger1 = prevstateno != 0
trigger1 = ctrl
trigger1 = time > 10
value = 0
ctrl = 1
;---------------------------------------------------------------------------
;■挑発ボイス（監視）
[state -2, playsnd]
type = playsnd
trigger1 = alive
trigger1 = anim = 195
trigger1 = animelemtime(3) = 0
value = 10,90
channel = 0
;---------------------------------------------------------------------------
;■ダメージボイス
[state -2, playsnd]
type = playsnd
trigger1 = alive = 1
trigger1 = time = 3
trigger1 = roundstate = 2
trigger1 = movetype = h
trigger1 = random < 500
trigger1 = (stateno != [150,155])
trigger1 = (stateno != [5100,5120]) && (stateno != 5001) && (stateno != 5011)
trigger1 = (stateno != 5030) && (stateno != 5035) && (stateno != 5040) && (stateno != 5050)
trigger1 = (stateno != 5071) && (stateno != 5200) && (stateno != 5201) && (stateno != 5210)
trigger1 = (anim != 5120) && (anim != 9020) && (anim != [66660,66662]) && (anim != 100327)
value = 11,1+floor(random/334);;0-2
channel = 11
lowpriority = 1
;---------------------------------------------------------------------------
;■KOボイス
[state -2, varset]
type = varset
trigger1 = alive = 1
trigger1 = var(20) != 0
var(20) = 0

[state -2, varadd]
type = varadd
trigger1 = alive = 0
trigger1 = var(20) < 3
var(20) = 1
ignorehitpause = 1

[state -2, playsnd]
type = playsnd
trigger1 = alive = 0
trigger1 = var(20) = 2
value = 11,20
channel = 11
ignorehitpause = 1
;---------------------------------------------------------------------------
;■ワールドエンド発動待機
[state -2, helper]
type = helper
triggerall = numhelper(15000) = 0
triggerall = roundstate = 2
triggerall = var(2) >= 10
triggerall = var(40) = 0
triggerall = var(41) = 1
triggerall = var(45) = 1
trigger1 = ctrl
name = "hikari"
id = 15000
stateno = 15000
postype = front
pos = -160,0
facing = facing
pausemovetime = 3
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)
ownpal = 1

[state -2, palfx]
type = palfx
trigger1 = numhelper(15000) = 1
trigger1 = helper(15000),time = 1
time = 180
sinadd = 100,100,100,360
ignorehitpause = 1
persistent = 0

[state -2, varset]
type = varset
triggerall = var(45) = 1
triggerall = roundstate = 2
trigger1 = numpartner
trigger1 = life + partner,life < (lifemax + partner,lifemax)/2
var(41) = 1
ignorehitpause = 1

[state -2, varrangeset]
type = varrangeset
trigger1 = roundstate < 2
value = 0
first = 40
last = 41
;===========================================================================
;Abstract Reordered: Hope gauge (var(24), 0-100, 2 stocks of 50). Her hits fill it:
;+3 per normal hit, +5 per special hit, +1 when blocked, nothing during supers.
;var(25) = armed (X spent 50), var(26) = last combo count, var(27) = this special is powered.
[state -2, AR hope round reset]
type = varrangeset
trigger1 = !ishelper
trigger1 = roundstate < 2
value = 0
first = 24
last = 27

[state -2, AR hope gain]
type = varadd
triggerall = !ishelper
triggerall = roundstate = 2
triggerall = var(14) > var(26)
triggerall = numenemy
trigger1 = stateno < 3000 || stateno >= 5000
var(24) = (var(14) - var(26)) * ifelse((enemynear,stateno >= 150) && (enemynear,stateno <= 155), 1, ifelse((stateno >= 1000) && (stateno < 2000), 5, 3) + (var(14) >= 4) + (var(14) >= 8))
ignorehitpause = 1

[state -2, AR hope combo count]
type = varset
trigger1 = !ishelper
var(26) = var(14)
ignorehitpause = 1

[state -2, AR hope cap]
type = varset
trigger1 = !ishelper
trigger1 = var(24) > 100
var(24) = 100
ignorehitpause = 1

[state -2, AR hope floor]
type = varset
trigger1 = !ishelper
trigger1 = var(24) < 0
var(24) = 0
ignorehitpause = 1

[state -2, AR hope lost on hit]
type = varset
trigger1 = !ishelper
trigger1 = var(25) = 1
trigger1 = movetype = h
trigger1 = (stateno < 150) || (stateno > 155)
var(25) = 0
ignorehitpause = 1

[state -2, AR hope powered off]
type = varset
trigger1 = !ishelper
trigger1 = (stateno < 1000) || (stateno > 1301)
var(27) = 0
ignorehitpause = 1

[state -2, AR hope armed glow]
type = palfx
trigger1 = !ishelper
trigger1 = var(25) = 1
trigger1 = movetype != h
time = 2
add = 50,0,40
sinadd = 50,15,45,40
ignorehitpause = 1

;Abstract Reordered: mechanic meter HUD - Kuroko's MAGIC CIRCUIT bar, fill in the parry colour,
;bottom corner of the screen (P1 bottom-left, P2 bottom-right), no icon. Only the look changed; the meter logic is untouched.
[state -2, AR meter HUD frame P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(7790) = 0
trigger1 = 1
anim = 7790
ID = 7790
pos = 8, GameHeight - (29)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD back P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(7792) = 0
trigger1 = 1
anim = 7792
ID = 7792
pos = 16, GameHeight - (18)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 11
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD fill 7791 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(7791) = 0
trigger1 = 1
anim = 7791
ID = 7791
pos = 16, GameHeight - (18)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 12
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD tick 0 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(7803) = 0
trigger1 = 1
anim = 7793
ID = 7803
pos = 62.0, GameHeight - (18)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 13
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD frame P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(7790) = 0
trigger1 = 1
anim = 7790
ID = 7790
pos = GameWidth - (116), GameHeight - (29)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD back P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(7792) = 0
trigger1 = 1
anim = 7792
ID = 7792
pos = GameWidth - (108), GameHeight - (18)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 11
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD fill 7791 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(7791) = 0
trigger1 = 1
anim = 7791
ID = 7791
pos = GameWidth - (16), GameHeight - (18)
postype = left
facing = -1
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 12
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD tick 0 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(7803) = 0
trigger1 = 1
anim = 7793
ID = 7803
pos = GameWidth - (62.0), GameHeight - (18)
postype = left
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 13
ontop = 1
ownpal = 1
scale = .5,.5
removeongethit = 0
ignorehitpause = 1

[state -2, AR meter HUD scale 7791]
triggerall = 0   ;AR: shown on the lifebar now
type = ModifyExplod
triggerall = !ishelper
trigger1 = NumExplod(7791)
ID = 7791
scale = 0.5 * (ifelse((var(24) / 100.0) < 0, 0, ifelse((var(24) / 100.0) > 1, 1, (var(24) / 100.0)))) + 0.00005, .5
ignorehitpause = 1

;===========================================================================
;■デバッグ表示
[state -2, displaytoclipboard];■default
type = displaytoclipboard
trigger1 = !ishelper
text = "combo: %d / bdistx: %d / bdisty: %d / pos y: %d/ v7: %d\n"
params = var(14),floor(p2bodydist x),floor(p2bodydist y),pos y,var(7)

[state -2, appendtoclipboard]
type = appendtoclipboard
trigger1 = !ishelper
text = "mode: %d / g-cancel: %d / m-limit: %d / p2a: %d / prev: %d\n"
params = var(53),var(55),var(56),var(49),prevstateno

[state -2, appendtoclipboard]
type = appendtoclipboard
trigger1 = !ishelper
trigger1 = var(45) != 0
text = "combo: %d / w-end: %d / flag: %d / hom: %d\n"
params = var(14),var(40),var(41),var(45)

;===========================================================================
; Abstract Reordered: this character's own burst (Touma's), ground 7750 / air 7751
;===========================================================================
[Statedef 7750]
type     = S
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = 9604
sprpriority = 3

[State 7750, Invincible]
type = NotHitBy
trigger1 = 1
value = SCA

[State 7750, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7750, Sound s3]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7750, Voice v27]
type = PlaySnd
trigger1 = Time = 0
value = 9, 45
channel = 0

[State 7750, Flash]
type = PalFX
trigger1 = Time = 0
time = 12
add = 120, 120, 120

[State 7750, Shake]
type = EnvShake
trigger1 = Time = 0
time = 12
ampl = 4

[State 7750, Attacking]
type = StateTypeSet
trigger1 = Time = 4
movetype = A

[State 7750, Done attacking]
type = StateTypeSet
trigger1 = Time = 10
movetype = I

[State 7750, Burst cloud ground]
type = Explod
trigger1 = Time = 4
trigger1 = StateType != A
anim = 9670
ID = 9670
pos = 0, 50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7750, Burst cloud air]
type = Explod
trigger1 = Time = 4
trigger1 = StateType = A
anim = 9671
ID = 9671
pos = 0, -50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7750, Blow away]
type = HitDef
trigger1 = Time = [4, 9]
trigger1 = !MoveContact
trigger1 = !MoveReversed
attr = S, NA
ID = 2300
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 3, Hit
pausetime = 0, 0
sparkno = -1
sparkxy = -10, -56
hitsound = -1
ground.type = High
ground.slidetime = 5
ground.hittime = 12
ground.velocity = -18.4, -5
air.type = High
air.velocity = -18.4, -4
air.hittime = 12
airguard.velocity = -18.9, -0.8
fall = 1
fall.recover = 0
;hard knockdown: no tech, no quick rise
down.recover = 0
down.recovertime = 50
getpower = 0
givepower = 0
ground.cornerpush.veloff = 0

[State 7750, End]
type = ChangeState
trigger1 = Time >= 32
value = 0
ctrl = 1

[Statedef 7751]
type     = A
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = 9605
sprpriority = 3

[State 7751, Invincible]
type = NotHitBy
trigger1 = Time < 30
value = SCA

[State 7751, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7751, Sound s3]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7751, Voice v27]
type = PlaySnd
trigger1 = Time = 0
value = 9, 45
channel = 0

[State 7751, Flash]
type = PalFX
trigger1 = Time = 0
time = 12
add = 120, 120, 120

[State 7751, Shake]
type = EnvShake
trigger1 = Time = 0
time = 12
ampl = 4

[State 7751, Attacking]
type = StateTypeSet
trigger1 = Time = 4
movetype = A

[State 7751, Done attacking]
type = StateTypeSet
trigger1 = Time = 10
movetype = I

[State 7751, Burst cloud ground]
type = Explod
trigger1 = Time = 4
trigger1 = StateType != A
anim = 9670
ID = 9670
pos = 0, 50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7751, Burst cloud air]
type = Explod
trigger1 = Time = 4
trigger1 = StateType = A
anim = 9671
ID = 9671
pos = 0, -50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7751, Blow away]
type = HitDef
trigger1 = Time = [4, 9]
trigger1 = !MoveContact
trigger1 = !MoveReversed
attr = A, NA
ID = 2300
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 3, Hit
pausetime = 0, 0
sparkno = -1
sparkxy = -10, -56
hitsound = -1
ground.type = High
ground.slidetime = 5
ground.hittime = 12
ground.velocity = -18.4, -5
air.type = High
air.velocity = -18.4, -4
air.hittime = 12
airguard.velocity = -18.9, -0.8
fall = 1
fall.recover = 0
;hard knockdown: no tech, no quick rise
down.recover = 0
down.recovertime = 50
getpower = 0
givepower = 0

[State 7751, Fall]
type = VelAdd
trigger1 = Time >= 24
y = 0.47

[State 7751, Land]
type = ChangeState
trigger1 = Time >= 24
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0
value = 52
ctrl = 1
