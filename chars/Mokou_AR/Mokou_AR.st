;---------------------------------------------------------------------------
; Abstract Reordered additions for Mokou: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)
;---------------------------------------------------------------------------

[Statedef 7780]
type = A
movetype = A
physics = A
velset = 0,-1
anim = 1100
poweradd = 20
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State 7780, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 1100,0
channel = 0

[State 7780, PSND2]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 7780, Hang]
type = VelSet
trigger1 = animelemtime(3)=0
x = -1.5
y = -2.0

[State 7780, Selfdamage]
type = VarSet
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(13) = ceil(18*fvar(13))

[State 7780, LifeDrainVar]
type = VarAdd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0

[State 7780, LifeDrain]
type = LifeAdd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 7780, Helper]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "AirPacket"
ID = 7781
pos = 30,-40
postype = p1
stateno = 7781
keyctrl = 0
ownpal = 1

[State 7780, Helper2]
type = Helper
triggerall = var(10) >= 3
trigger1 = animelemtime(3)=0
helpertype = normal
name = "AirPacket2"
ID = 7784
pos = 30,-40
postype = p1
stateno = 7785
keyctrl = 0
ownpal = 1

[State 7780, Flag Recovery]
type = StateTypeSet
trigger1 = animelemtime(3)>1
movetype = I
ignorehitpause = 1
persistent = 0

[State 7780, Land]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1101
ctrl = 0

[State 7780, Air end]
type = ChangeState
trigger1 = Time >= 40
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; air packet: flies down and forward, bursts into a pillar on the floor
[Statedef 7781]
type = A
movetype = A
physics = N
velset = 0,0
anim = 21101
sprpriority = 5
ctrl = 0

[State 7781, NHB]
type = NotHitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 7781, ASS]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7781, Var]
type = VarSet
trigger1 = time = 0
var(10) = ifelse(root,var(10)=3,ifelse(prevstateno=7785,2,1),root,var(10))

[State 7781, Vel]
type = VelSet
trigger1 = time = 0
x = 2.5+1.0*(var(10)>=2)+1.5*(var(10)>=3)
y = 3.0+1.0*(var(10)>=2)+1.5*(var(10)>=3)

[State 7781, Gravity]
type = VelAdd
trigger1 = time > 0
y = 0.35

[State 7781, Hold anim]
type = ChangeAnim
trigger1 = animelemno(0) >= 2
value = 21101
elem = 1

[State 7781, Spin]
type = AngleDraw
trigger1 = 1
value = -15*time
scale = 0.75,0.75
ignorehitpause = 1

[State 7781, Burst]
type = ChangeState
trigger1 = pos y >= -(vel y)
trigger2 = time >= 10
trigger2 = numenemy
trigger2 = abs(p2dist x) < 40
trigger2 = abs(p2dist y + enemynear(0),const(size.mid.pos.y)) < 40
value = 7783

[Statedef 7783]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21101
sprpriority = 5
ctrl = 0

[State 7783, Floor]
type = PosSet
trigger1 = time = 0
trigger1 = pos y > -20
y = 0

[State 7783, Go]
type = ChangeState
trigger1 = 1
value = 7782

;---------------------------------------------------------------------------
; air pillar: copy of Tube (21100) that also hits downed opponents
[Statedef 7782]
type = A
movetype = A
physics = N
velset = 0,0
;anim = 21100
sprpriority=5
ctrl = 0
juggle = 0

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 21102
ID = 21102
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP
slot = 0
time = -1
Stateno = 21105
IgnoreHitPause = 1

[State 21100, VS]
type = varset
trigger1 = prevstateno != 21105
trigger1 = time = 0
var(10)=ifelse(root,var(10)=3,var(10),root,var(10))

[State 21100, CA]
type = changeanim
trigger1 = time = 0
trigger1 = prevstateno != 21105
value = 21100
elem = 2

[State 21000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21000, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1000,10

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L) || (target,stateno=[260,262])
var(34) = (root,var(34)) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1010, HitDef]
type = Hitdef
triggerall = !((root,var(34))&floor(exp(3*ln(2)) + 0.5))
trigger1 = animelemtime(2)>=0 && animelemtime(3)<0
trigger1 = !movecontact && !movereversed
attr = S,SP
animtype = Hard
damage = ceil((50+12*(root,var(16)=2))*root,fvar(11)),10+2*(root,var(16)=2)
priority = 4,Hit
hitflag = MAFD
guardflag = MA
pausetime = 1,6
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = s1,2
guardsound = s2,0
ground.type = Low
ground.slidetime = 19
ground.hittime = 19
air.hittime = 19
guard.slidetime = 15
guard.hittime = 15
ground.velocity = -8.0,-5.5
guard.velocity = -8.0
air.velocity = -8.0,-5.5
airguard.velocity = -8.0,-5.5
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 80,80
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 1100

[State -5, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(3)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movehit
fvar(10) = (root,fvar(10))*0.75*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movecontact
fvar(12) = (root,fvar(12))*0.75*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 220, Wallslam]
type = targetstate
trigger1 = movehit
ignorehitpause = 1
persistent = 0
id = 1100
value = 260

[State 21100, CS]
type = changestate
;trigger1 = movecontact||movereversed
trigger1 = frontedgedist < -100
value = 21105

[State 1015, Destroyself]
type = changestate
trigger1 = animelemtime(3)=16
value = 999

[Statedef 7785]
type = A
movetype = A
physics = N
anim = 21101
sprpriority = 5

[State 7785, Go]
type = ChangeState
trigger1 = 1
value = 7781

;---------------------------------------------------------------------------
; Abstract Reordered: Eternal Blaze install activation (7830). Taunt, super pause, camera zoom in and out, red background pulse.
; var(53) = install timer, var(54) = background fade timer. The meter drains with the timer (see the negative states).
[Statedef 7830]
type = S
movetype = I
physics = S
ctrl = 0
anim = 195
velset = 0,0
sprpriority = 2

[State 7830, Invincible]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 7830, Pause]
type = SuperPause
trigger1 = Time = 0
time = 36
movetime = 0
anim = -1
sound = S4,0
darken = 1
p2defmul = 1
unhittable = 1

[State 7830, Sound]
type = PlaySnd
trigger1 = animelemtime(6) = 0
value = 195, 0
channel = 0

[State 7830, Zoom in]
type = Zoom
trigger1 = Time <= 8
scale = (1 + 0.0625 * Time) / camerazoom
pos = pos x, (pos y + 40) * camerazoom
ignorehitpause = 1

[State 7830, Zoom hold]
type = Zoom
trigger1 = Time > 8 && AnimTime < -9
scale = 1.5 / camerazoom
pos = pos x, (pos y + 40) * camerazoom
ignorehitpause = 1

[State 7830, Zoom out]
type = Zoom
trigger1 = AnimTime >= -9 && AnimTime < 0
scale = (1 + 0.5 * (0 - AnimTime) / 10) / camerazoom
pos = pos x, (pos y + 40) * camerazoom
ignorehitpause = 1

[State 7830, Grey fade]
type = BGPalFX
trigger1 = 1
time = 2
color = 256 - 256 * ifelse(Time > 40, 40, Time) / 40
ignorehitpause = 1

[State 7830, Glow]
type = PalFX
trigger1 = Time < 40
time = 1
add = 0, 40, 120
ignorehitpause = 1

[State 7830, Blue 7]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,7
dest = 500,7

[State 7830, Blue 8]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,8
dest = 500,8

[State 7830, Blue 9]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,9
dest = 500,9

[State 7830, Blue 11]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,11
dest = 500,11

[State 7830, Blue 14]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,14
dest = 500,14

[State 7830, Blue 15]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,15
dest = 500,15

[State 7830, Blue 16]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,16
dest = 500,16

[State 7830, Blue 17]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,17
dest = 500,17

[State 7830, Blue 20]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,20
dest = 500,20

[State 7830, Blue 21]
type = RemapPal
trigger1 = AnimTime = 0
source = 0,21
dest = 500,21

[State 7830, Blue fire]
type = VarSet
trigger1 = AnimTime = 0
var(16) = 2

[State 7830, Install on]
type = VarSet
trigger1 = AnimTime = 0
var(53) = 1500

[State 7830, Theme]
type = PlaySnd
trigger1 = Time = 1
value = 9800, 0
channel = 7
volumescale = 100
ignorehitpause = 1

[State 7830, End]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Abstract Reordered: exhausted after using Reckless Sacrifice during Eternal Blaze (hit, block or whiff)
[Statedef 7835]
type = S
movetype = I
physics = S
ctrl = 0
anim = 5300
velset = 0,0
sprpriority = 1

[State 7835, Dim]
type = PalFX
trigger1 = 1
time = 1
add = -30, -30, -30
ignorehitpause = 1

[State 7835, Done]
type = VarSet
trigger1 = Time = 0
var(54) = 0

[State 7835, End]
type = ChangeState
trigger1 = Time >= 90
value = 0
ctrl = 1
