; Abstract Reordered additions for Remilia: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)

;---------------------------------------------------------------------------
; Abstract Reordered: high jump after a launcher (Spirit Level 2+)
[Statedef 7770]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0, 0
anim = 41
facep2 = 1

[State 7770, Off the ground]
type = PosAdd
trigger1 = Time = 0
y = -4

[State 7770, Leap]
type = VelSet
trigger1 = Time = 1
x = ifelse(numtarget && p2bodydist x > 20, 3.5, 1.5)
y = -9.2

[State 7770, Go]
type = ChangeState
trigger1 = Time = 2
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Iaido: sheathe (held rekka button), release for the dash slash
[Statedef 7780]
type = S
movetype = A
physics = S
anim = 1000
ctrl = 0
velset = 0,0
juggle = 0
facep2 = 1

[State 7780, Pose]
type = ChangeAnim
trigger1 = 1
value = 1000
elem = 2

[State 7780, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 1000,10

[State 7780, Release]
type = ChangeState
trigger1 = Time >= 6
trigger1 = (var(10) <= 1 && command != "holdx") || (var(10) = 2 && command != "holdy") || (var(10) >= 3 && command != "holdz")
trigger2 = Time >= 45
value = 7781

[Statedef 7781]
type = S
movetype = A
physics = S
anim = 1015
ctrl = 0
velset = 0,0
juggle = 0
facep2 = 1
poweradd = 20

[State 7781, Skip the windup]
type = ChangeAnim
trigger1 = Time = 0
value = 1015
elem = 3

[State 7781, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 1000,11

[State 7781, Dash]
type = VelSet
trigger1 = Time < 5
x = 17

[State 7781, Brake]
type = VelMul
trigger1 = Time >= 7
x = 0.6

[State 7781, Trail]
type = AfterImage
trigger1 = Time = 0
time = 8
length = 8
trans = add

[State 7781, Hit]
type = HitDef
trigger1 = AnimElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger1 = !MoveContact && map(ar_iai) = 0
attr = S, SA
damage = ceil(100*fvar(11)), 18
animtype = Back
guardflag = M
hitflag = MAF
priority = 5, Hit
pausetime = 10, 12
sparkno = S8000
sparkxy = -10, -55
hitsound = s1, 2
guardsound = s2, 0
ground.type = High
ground.slidetime = 30
ground.hittime = 34
guard.hittime = 18
guard.slidetime = 18
air.hittime = 34
ground.velocity = -2.5, -7.5
air.velocity = -2.5, -7
guard.velocity = -7
fall = 1
fall.recover = 0
yaccel = 0.48
getpower = 60, 30
givepower = 30, 30

[State 7781, Once per combo]
type = MapSet
trigger1 = MoveHit
map = "ar_iai"
value = 1
ignorehitpause = 1

[State 7781, Spirit hit]
type = VarAdd
trigger1 = MoveHit
var(50) = 40
persistent = 0
ignorehitpause = 1

[State 7781, Spirit whiff]
type = VarAdd
trigger1 = AnimElemTime(5) = 0
trigger1 = !MoveContact
var(50) = -40

[State 7781, End]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; X: Myon dives at the opponent from wherever it is (helper state)
[Statedef 7785]
type = A
movetype = A
physics = N
anim = 7785
velset = 0,0
sprpriority = 4
juggle = 0

[State 7785, Taken]
type = RootMapSet
trigger1 = Time = 0
map = "ar_myongo"
value = 0

[State 7785, No shadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7785, Not hittable]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
ignorehitpause = 1

[State 7785, Face them]
type = Turn
trigger1 = Time = 0 && p2dist x < 0

[State 7785, Aim x]
type = VarSet
trigger1 = Time = 5 && NumEnemy
fvar(0) = (p2dist x) / 10.0

[State 7785, Aim y]
type = VarSet
trigger1 = Time = 5 && NumEnemy
fvar(1) = ((enemynear, pos y) - 45 - pos y) / 10.0

[State 7785, Sound]
type = PlaySnd
trigger1 = Time = 5
value = 1200,10

[State 7785, Dive]
type = VelSet
trigger1 = Time >= 5 && Time < 20
x = fvar(0)
y = fvar(1)

[State 7785, Stop]
type = VelSet
trigger1 = Time >= 20 || MoveContact
x = 0
y = 0

[State 7785, Trail]
type = AfterImage
trigger1 = Time = 5
time = 16
length = 8
trans = add

[State 7785, Hit]
type = HitDef
trigger1 = Time >= 6 && Time < 24 && !MoveContact
attr = A, SP
damage = 40, 5
animtype = Medium
guardflag = MA
hitflag = MAF
priority = 3, Hit
pausetime = 0, 10
sparkno = S8000
sparkxy = 0, 0
hitsound = s1, 1
guardsound = s2, 0
ground.type = High
ground.slidetime = 20
ground.hittime = 28
guard.hittime = 16
air.hittime = 28
ground.velocity = -3, 0
air.velocity = -2, -5
guard.velocity = -4
air.fall = 1
fall.recover = 1
fall.recovertime = 60
yaccel = 0.45
getpower = 20, 10
givepower = 10, 10
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
guard.cornerpush.veloff = 0

[State 7785, Back]
type = ChangeState
trigger1 = Time >= 30
trigger2 = Root, MoveType = H
trigger3 = RoundState != 2
value = 30050

;---------------------------------------------------------------------------
; Spirit Level 2+: dash through the opponent out of a heavy
[Statedef 7790]
type = S
movetype = I
physics = N
anim = 100
ctrl = 0
velset = 0,0
facep2 = 1

[State 7790, Distance]
type = MapSet
trigger1 = Time = 0
map = "ar_cv"
value = ifelse((p2dist x + 70) / 11.0 > 8, (p2dist x + 70) / 11.0, 8)

[State 7790, Spirit]
type = VarAdd
trigger1 = Time = 0
var(50) = -60

[State 7790, Move]
type = VelSet
trigger1 = Time >= 1
x = map(ar_cv)

[State 7790, Through]
type = PlayerPush
trigger1 = 1
value = 0

[State 7790, Trail]
type = AfterImage
trigger1 = Time = 0
time = 14
length = 8
trans = add

[State 7790, End]
type = ChangeState
trigger1 = Time >= 11
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Abstract Reordered: air Vampire Kiss (X in the air). 7810 = reach, 7811 = bite (same as the ground one, in the air)
[Statedef 7810]
type = A
movetype = A
physics = N
ctrl = 0
anim = 1200+1*(var(10)=2)
sprpriority = 1
juggle = 0
facep2 = 1
poweradd = 45

[State 7810, AR combo skip startup]
type = ChangeAnim
trigger1 = Time = 0 && p2movetype = H
value = anim
elem = 6

[State 7810, Slow]
type = VelSet
trigger1 = Time = 0
x = vel x * 0.35
y = -1.5

[State 7810, Grav]
type = VelAdd
trigger1 = Time > 0
y = 0.28

[State 7810, PSND]
type = PlaySnd
trigger1 = Time = 0
value = 1200, 0
channel = 0

[State 7810, Reach]
type = VelAdd
trigger1 = animelemtime(6) = 0
x = 3.5

[State 7810, HD]
type = HitDef
triggerall = !movecontact
trigger1 = animelemtime(6) >= 0 && animelemtime(12) < 0
attr = A, NT
hitflag = MAF
guardflag =
priority = 7, Miss
damage = 0, 0
pausetime = 0, 0
sparkno = -1
hitsound = -1
p1facing = 1
p2facing = 1
id = 1200
guard.dist = 0
numhits = 0

[State 7810, Connect]
type = ChangeState
trigger1 = numtarget(1200) && movehit
value = 7811
ignorehitpause = 1

[State 7810, Recovery]
type = StateTypeSet
trigger1 = animelemtime(12) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1

[State 7810, Land]
type = ChangeState
trigger1 = vel y > 0 && pos y >= -(vel y)
value = 52
ctrl = 1

[State 7810, End]
type = ChangeState
trigger1 = animtime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
[Statedef 7811]
type = A
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 1205+0*floor(fvar(10):=fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0))+0*(var(4):=1)
sprpriority = 1
facep2 = 0
movehitpersist = 1

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1,0

[State 1401, TS]
type = targetstate
trigger1 = time=0
ID = 1200
value = 1250
ignorehitpause = 1
persistent = 0

[State 1201, TB]
type = targetbind
trigger1 = time = 0
id = 1200
pos = 27,0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(5)=0
anim = 8005+(random%2)
ID = 8000
pos = 34,-65
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 9999
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1,10

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1200,11

[State 1201, HitAdd]
type = hitadd
trigger1 = animelemtime(5)=0
trigger2 = animelemtime(38)=0
value = 1

[State 1201, TLA]
type = targetlifeadd
trigger1 = animelemtime(6)>=1 && animelemtime(36)<0
value = -1
kill = 0

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)=0 && animelemtime(36)<0
trigger1 = target(1200),life>1
;persistent = 2
value = cond((target,life)>(5+10*(var(10)=2)+20*(var(10)>=3)),(5+10*(var(10)=2)+20*(var(10)>=3)),(target,life)-1)

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)=0 && animelemtime(36)<0
trigger1 = target(1200),life>1
trigger1 = var(50)>0
;persistent = 2
value = cond((target,life)>(5+10*(var(10)=2)+20*(var(10)>=3)),(5+10*(var(10)=2)+20*(var(10)>=3)),(target,life)-1)

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)>0 && animelemtime(36)<0
trigger1 = target(1200),life>1
persistent = 2
value = 1

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)>0 && animelemtime(36)<0
trigger1 = target(1200),life>1
trigger1 = var(50)>0
persistent = 2
value = 1

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(38)=0
value = 1,2

[State 0, Explod]
type = Explod
trigger1 = animelemtime(38)=0
anim = 8010+(random%2)
ID = 8000
pos = 48,-41
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 9999
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 1201, TLA]
type = targetlifeadd
trigger1 = animelemtime(38)=0
value = -11-20*(var(10)=2)-40*(var(10)>=3)
kill = 1

[State 1201, TLA]
type = poweradd
trigger1 = animelemtime(38)=0
value = 80*cond(var(50)>0,0,1)

[State 1201, TLA]
type = targetpoweradd
trigger1 = animelemtime(38)=0
value = 40

[State 1201, STS]
type = statetypeset
trigger1 = animelemtime(39)=0
statetype = A
physics = N

[State 1201, VS]
type = velset
trigger1 = animelemtime(39)=0
x = -5.5
y = -5.5

[State 1401, TS]
type = targetstate
trigger1 = animelemtime(39)=0
ID = 1200
value = 1251
ignorehitpause = 1
persistent = 0

[State 1201, Grav]
type = veladd
trigger1 = animelemtime(39)>0
y = 0.5

[State 801, IKEMEN Safeguard]
type = ChangeState
trigger1 = !NumTarget(1200)
trigger1 = animelemtime(39)<0
value = 50
ctrl = 1

[State 1201, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 52
ctrl = 1

;---------------------------------------------------------------------------
; Abstract Reordered: 8-way air dash (7820). Y + direction in the air, two per jump, hovers a moment, then goes
[Statedef 7820]
type = A
physics = N
ctrl = 0
anim = 110
velset = 0,0
sprpriority = 1

[State 7820, Flags]
type = AssertSpecial
trigger1 = 1
flag = NoAirGuard
flag2 = NoAutoTurn
ignorehitpause = 1

[State 7820, Count]
type = MapAdd
trigger1 = time = 0
map = "rm_ad"
value = 1

[State 7820, Latch Y]
type = MapSet
trigger1 = time = 0
map = "rm_dy"
value = cond((command = "holddown"), cond(pos y > -15, 0, 1), cond((command = "holdup"), -1, 0))

[State 7820, Latch X]
type = MapSet
trigger1 = time = 0
map = "rm_dx"
value = cond((command = "holdfwd"), 1, cond((command = "holdback"), -1, cond(map(rm_dy) != 0, 0, 1)))

[State 7820, Back anim]
type = ChangeAnim
trigger1 = time = 0
trigger1 = map(rm_dx) < 0
value = 115

[State 7820, Hover]
type = VelSet
trigger1 = time = 0
x = 0
y = 0

[State 7820, Go]
type = VelSet
trigger1 = animelemtime(5) = 0
x = map(rm_dx) * 6.2 * cond(map(rm_dy) != 0, 0.78, 1)
y = map(rm_dy) * 6.2 * cond(map(rm_dx) != 0, 0.78, 0.9)

[State 7820, Sound]
type = PlaySnd
trigger1 = animelemtime(5) = 0
value = 100, 0
persistent = 0

[State 7820, Explod]
type = Explod
trigger1 = animelemtime(5) = 0
anim = 10101
ID = 10101
pos = -4, -40
postype = p1
facing = 1
removetime = -2
scale = 1, 1
sprpriority = 5
ownpal = 1

[State 7820, Effect]
type = Helper
trigger1 = animelemtime(5) = 0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = 40, -42
postype = p1
stateno = 10100
ownpal = 1
facing = 1

[State 7820, Trail]
type = Explod
trigger1 = animelemtime(5) >= 0 && animelemtime(6) < 0
trigger1 = time % 3 = 0
trigger1 = random % 2 = 0
anim = 10102
ID = 10102
pos = 10 - floor(65.0 * random / 1000.0), -5 - floor(66.0 * random / 1000.0)
postype = p1
facing = 1
removetime = -2
scale = 1, 1
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 7820, Slow]
type = VelSet
trigger1 = animelemtime(6) = 0
x = vel x * 0.35
y = vel y * 0.35

[State 7820, Down cancel vel]
type = VelSet
trigger1 = animelemtime(5) >= 3 && map(rm_dy) != 1
trigger1 = command = "holddown"
x = vel x * 0.35
y = 2

[State 7820, Down cancel]
type = ChangeState
trigger1 = animelemtime(5) >= 3 && map(rm_dy) != 1
trigger1 = command = "holddown"
value = 50
ctrl = 1

[State 7820, Floor]
type = PosSet
trigger1 = time > 4
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
y = 0

[State 7820, Floor vel]
type = VelSet
trigger1 = time > 4
trigger1 = vel y > 0
trigger1 = pos y >= 0
y = 0

[State 7820, Land]
type = ChangeState
trigger1 = time > 4
trigger1 = pos y >= 0
trigger1 = vel y = 0
value = cond(map(rm_ad) < 2, 0, 52)
ctrl = 1

[State 7820, End]
type = ChangeState
trigger1 = animtime = 0
trigger2 = time >= 40
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Abstract Reordered: Fate, ported from Remilia_K by Kohaku (instant kill, Blood Drive only). 54000-54013, 54900, 56020, 50400-50402
[StateDef 54000]
type = S
movetype= A
physics = S
velset = 0,0
ctrl = 0
anim = 44000
sprpriority = 2

[State 4000, PlaySnd]
type = PlaySnd
trigger1 = AnimElem = 3
value = 30100,2

;Abstract Reordered: when Fate connects, Septette for the Dead Princess starts from 3:54
[State 54000, Song]
type = PlaySnd
trigger1 = movehit
value = 9900, 0
channel = 7
persistent = 0
ignorehitpause = 1

[State 54000, Song flag]
type = MapSet
trigger1 = movehit
map = "rm_fate"
value = 1
persistent = 0
ignorehitpause = 1

[State 4000, NotHitBy]
type = NotHitBy
trigger1 = AnimElem = 1
value = SCA
time = 20

[State 4000]
Type = null
Trigger1 = AnimElem = 2
Name = "Hyper"
Stateno = 50400
ID = 10400
Pos = 15,-30
PosType = P1
OwnPal = 1
SuperMoveTime = 999
PauseMoveTime = 999
IgnoreHitPause = 1
Persistent = 0

[State 4000]
Type = Helper
Trigger1 = AnimElem = 2
Name = "Hyper"
Stateno = 50401
ID = 10401
Pos = 15,-30
PosType = P1
OwnPal = 1
SuperMoveTime = 999
PauseMoveTime = 999
IgnoreHitPause = 1
Persistent = 0

[State 4000]
Type = Helper
Trigger1 = AnimElem = 2
Name = "Hyper"
Stateno = 50402
ID = 10402
Pos = 15,-30
PosType = P1
OwnPal = 1
SuperMoveTime = 999
PauseMoveTime = 999
IgnoreHitPause = 1
Persistent = 0

[State 4000]
type = SuperPause
trigger1 = AnimElem = 2
time = 30
movetime = 0
anim = -1
sound = 30000,10
pos = 999,999
darken = 0
unhittable = 1

[State 4000, AfterImage]
type = AfterImage
trigger1 = AnimElem = 2
time = 54
PalBright = 0,0,0
PalContrast = 256,128,128
PalAdd = 0,0,0
PalMul = 1,1,1
TimeGap = 2
FrameGap = 4
Trans = Add1
length = 9

[State -1]
Type = Helper
Trigger1 = AnimElem = 2
StateNo = 56020
ID = 10002
Name = "EX_Effect"
Pos = -22,-85
PosType = P1
Ownpal = 1
Keyctrl = 0
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 4000]
trigger1 = AnimElem = 1
type = NotHitBy
time = 18
value = SCA

[State 4000, PowerAdd]
type = PowerAdd
trigger1 = AnimElem = 2
value = -3000

[State 4000, 1]
type = HitDef
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
attr = S, HT
damage = 0,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 5,Hit
pausetime = 0,0
sparkno = S8020+(random%2)
guard.sparkno = S9000
sparkxy = -10, -76
hitsound = 30100,8
guardsound = 30300,4
ground.type = High
ground.slidetime = 5
ground.hittime  = 12
ground.velocity = -4
airguard.velocity = -1.9,-.8
air.type = High
air.velocity = -1.4,-3
air.hittime = 12
p2stateno = 54011

[State 4000]
type = explod
trigger1 = movehit = 1
anim = 44022
ID = 4022
postype = p2
pos = 0,-40
vel = -10+(random/50.0), -5-(random/200.0)
accel = 0, .5
facing = ifelse(random<500, -1, 1)
vfacing = ifelse(random<500, -1, 1)
trans = addalpha
alpha = 256,128
sprpriority = 5
scale= .5, .5
ownpal = 1

[State 4000]
type = Changestate
trigger1 = movehit
value = 54001

[State 4000, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[StateDef 54001]
type = S
movetype= A
physics = S
velset = 0,0
ctrl = 0
anim = 44001
sprpriority = 2

[State 4001, PlaySnd]
type = PlaySnd
trigger1 = Time % 90 = 0
value = 30000,19
volume = 255

[State 4001, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4001, AfterImage]
type = AfterImage
trigger1 = time = 0
time = 626
PalBright = 0,0,0
PalContrast = 256,128,128
PalAdd = 0,0,0
PalMul = 1,1,1
TimeGap = 2
FrameGap = 4
Trans = Add1
length = 9

[State 4001, TargetBind]
type = TargetBind
trigger1 = time = [0,180]
id = -1
pos = 60,0

[State 4001, PlaySnd]
type = PlaySnd
trigger1 = time = 60
trigger2 = time = 120
value = 30100,7

[State 4001]
type = explod
trigger1 = time = 60
trigger2 = time = 120
anim = 44021
ID = 4021
postype = p2
pos = 0,-40
vel = -4+(random/125.0), -7.5-(random/400.0)
accel = 0, .5
facing = ifelse(random<500, -1, 1)
vfacing =ifelse(random<500, -1, 1)
trans = addalpha
alpha = 256,128
sprpriority = 5
scale = .5, .5
ownpal = 1

[State 4001]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4001]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4001, end]
type = ChangeState
trigger1 = Time = 180
value = 54002

[StateDef 54002]
type = S
movetype= A
physics = S
velset = 0,0
ctrl = 0
anim = 44002
sprpriority = 2

[State 4002, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4002, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = 30100,8

[State 4002]
type = explod
trigger1 = time = 0
anim = 44022
ID = 4022
postype = p2
pos = 0,-40
vel = -10+(random/50.0), -5-(random/200.0)
accel = 0, .5
facing = ifelse(random<500, -1, 1)
vfacing = ifelse(random<500, -1, 1)
trans = addalpha
alpha = 256,128
sprpriority = 5
scale= .5, .5
ownpal = 1

[State 4002]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4002]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4002, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 54003

[StateDef 54003]
Type = S
MoveType= I
Physics = S
PowerAdd= 0
Ctrl = 0
VelSet = 0,0
Anim = 44003
SprPriority = 0

[State 4003, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4003]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4003]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4003, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = 30000,2

[State 4003, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 4003, Explod]
Type = Explod
Trigger1 = Time = 4
Pos = 0, 0
PosType = P1
SprPriority = 0
RemoveGetHit = 1
Anim = 44006
ID = 4006

[State 4003, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 54004

[StateDef 54004]
Type = A
MoveType= I
Physics = N
VelSet = -11,-17
Anim = 44004
SprPriority = 0

[State 4004, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4004]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4004]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4004, VelAdd]
Type = VelAdd
Trigger1 = Time = [1,4]
Y = 2

[State 4004, VelAdd]
Type = VelAdd
Trigger1 = Time = [5,11]
Y = 3.2

[State 4004, VelAdd]
Type = VelAdd
Trigger1 = Time = [12,14]
Y = 4

[State 4004, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 4004, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 54005

[StateDef 54005]
Type = S
MoveType= I
Physics = S
VelSet = 0, 0
Anim = 44005
SprPriority = 0

[State 4005, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4005]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4005]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4005, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 4005, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 54006

[StateDef 54006]
type = S
movetype= A
physics = S
velset = 0,0
ctrl = 0
anim = 44007
sprpriority = 2

[State 4006, PlaySnd]
type = PlaySnd
trigger1 = Time % 90 = 0
trigger1 = Anim = 44007
value = 30000,19
volume = 255

[State 4006, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4006]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4006]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4006, Helper]
type = Helper
trigger1 = AnimElem = 6
helpertype = Normal
name = "Soul"
ID = 4010
stateno = 54010
pos = 100,-50
postype = P1
facing = 1
ownpal = 1
removeongethit = 1

[State 4006, end]
type = ChangeAnim
trigger1 = Time = 120
value = 44008

[State 4006, end]
type = ChangeState
trigger1 = AnimTime = 0 && Anim = 44008
value = 54007

[StateDef 54007]
type = S
movetype= A
physics = S
velset = 0,0
ctrl = 0
anim = 44009
sprpriority = 2

[State 4001, PlaySnd]
type = PlaySnd
trigger1 = Time = 30
trigger1 = Anim = 44009
value = 30000,19
volume = 255

[State 4007, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4007]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4007]
type = BGPalFx
trigger1 = 1
time = 1
add = -240,-240,-240
ignorehitpause = 1

[State 4007, end]
type = ChangeAnim
trigger1 = Time = 80
value = 44010

[State 4007, end]
type = ChangeState
trigger1 = AnimTime = 0 && Anim = 44010
value = 54008

[Statedef 54008]
Type = S
MoveType = A
Physics = N
Anim = 44011
Ctrl = 0

[State 4008, PlaySnd]
type = PlaySnd
trigger1 = Time % 90 = 0
trigger1 = Anim = 44011
value = 30000,19
volume = 255

[State 4008, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nomusic

[State 4008]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = timerfreeze
;flag3 = nomusic
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4008]
type = BGPalFx
trigger1 = 1
add = -240,-240,-240
ignorehitpause = 1
time = 1
supermovetime = 9999
pausemovetime = 9999

[State 4008]
type = Helper
trigger1 = (Anim = 44011) && (AnimElemTime(2)= 70)
name = "cut-in"
stateno = 54900
ownpal = 1
postype = left
pos = 160
ignorehitpause = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
size.xscale = .625
size.yscale = .625

[State 4008, PlaySnd]
type = PlaySnd
trigger1 = (Anim = 44011) && (AnimElemTime(2)= 70)
value = 30100,25

[State 4008]
type = SuperPause
trigger1 = (Anim = 44011) && (AnimElemTime(2)= 70)
anim = -1
time = 50
movetime = 50
darken = 0

[State 4008, PlaySnd]
type = PlaySnd
trigger1 = (Anim = 44011) && (AnimElemTime(2)= 70)
value = 30000,14

[State 4008]
Type = PosAdd
Trigger1 = (Anim = 44011) && ((AnimElem = 7)||(AnimElem = 8))
X = 16

[State 4008]
Type = VarRangeSet
Trigger1 = (Anim = 44011) && (AnimElem = 2,=4)
Value = 0
First = 35
Last = 37

[State 4008]
Type = VarAdd
Trigger1 = (Anim = 44011) && (AnimElem = 2,=4)
fvar(38) = -3000
IgnoreHitPause = 1
Persistent = 1

[State 4008]
Type = VarAdd
Trigger1 = MoveHit = 1
fvar(39) = -20*fvar(39)/100.
IgnoreHitPause = 1
Persistent = 10

[State 4008]
Type = VarAdd
Trigger1 = MoveHit = 1
fvar(27) = 50
IgnoreHitPause = 1
Persistent = 10

[State 4008]
Type = VarSet
Trigger1 = MoveContact = 1
var(7) = IfElse(MoveHit,7,15)
IgnoreHitPause = 1
Persistent = 10

[State 4008]
Type = StateTypeSet
Trigger1 = (Anim = 44011) && (AnimElem = 10)
MoveType = I

[State 4008]
Type = Helper
Trigger1 = (Anim = 44011) && (AnimElemTime(2)= 45)
StateNo = 54009
ID = 4009
Name = "Destiny"
Pos = 13,-102
PosType = P1
Ownpal = 1
IgnoreHitPause = 1
Persistent = 1
Size.XScale = 1
Size.YScale = 1

[State 4008]
Type = PlaySnd
Trigger1 = (Anim = 44011) && (AnimElem = 8)
Value = 30100,6

[State 4008]
Type = PlaySnd
Trigger1 = (Anim = 44011) && (AnimElem = 9)
Value = 30100,19

[State 4008]
Type = ChangeAnim
Trigger1 = AnimTime = 250
Value = 44012

[State 4008, end]
type = ChangeState
trigger1 = AnimTime = 0 && Anim = 44012
value = 0
ctrl = 1

[Statedef 54009]
Physics = N
Anim = 44013
SprPriority = 6

[State 4009]
Type = PlaySnd
Trigger1 = time = 0
Value = 30100,11

[State 4009]
Type = AfterImage
Trigger1 = (Time = 0)
Trans = Add
Time = 3
Length = 20
TimeGap = 2
FrameGap = 4
PalBright = 0,0,0
PalContrast = 255,128,128
PalAdd = 0,0,0
PalMul = .8,.4,.4

[State 4009]
Type = AfterImageTime
Trigger1 = 1
Time = 2

[State 4009]
Type = ChangeAnim
Trigger1 = Root,HitPauseTime != 0
Value = Anim
Elem = AnimElemNo(-1)

[State 4009]
Type = VarAdd
Trigger1 = (Time > 0) && (Root,HitPauseTime = 0)
var(5) = 1

[State 4009]
Type = VarAdd
Trigger1 = (var(5) > 49)
var(6) = 1

[State 4009]
Type = VarAdd
Trigger1 = (var(6) = [2,30])
var(7) = -4
IgnoreHitPause = 1
Persistent = 5

[State 4009]
Type = VarAdd
Trigger1 = var(5) > 64
var(0) = 12

[State 4009]
Type = VarSet
Trigger1 = var(5) = 0 || var(5) = 69
var(1) = 13-(var(5)=29)*63

[State 4009]
Type = VarSet
Trigger1 = var(5) = 32
var(1) = -54

[State 4009]
Type = VarSet
Trigger1 = var(5) = 38 || var(5) = 44
var(1) = -54+(var(5)=44)*12

[State 4009]
Type = VarSet
Trigger1 = var(5) = 47 || var(5) = 50
var(1) = 28+(var(5)=50)*18

[State 4009]
Type = VarSet
Trigger1 = var(5) = 0 || var(5) = 29
var(2) = -107+(var(5)=29)*36

[State 4009]
Type = VarSet
Trigger1 = var(5) = 32 || var(5) = 35
var(2) = -29+(var(5)=35)*3

[State 4009]
Type = VarSet
Trigger1 = var(5) = 38 || var(5) = 44
var(2) = -25-(var(5)=44)*46

[State 4009]
Type = VarSet
Trigger1 = var(5) = 47 || var(5) = 50
var(2) = -82+(var(5)=50)*87

[State 4009]
Type = VarSet
Trigger1 = var(5) = 53
var(2) = 9

[State 4009]
Type = VarSet
Trigger1 = var(5) = 0 || var(5) = 29
var(3) = 90+(var(5)=29)*45

[State 4009]
Type = VarSet
Trigger1 = var(5) = 32 || var(5) = 35
var(3) = 165+(var(5)=35)*5

[State 4009]
Type = VarSet
Trigger1 = var(5) = 44 || var(5) = 47
var(3) = 135-(var(5)=47)*135

[State 4009]
Type = VarSet
Trigger1 = var(5) = 50
var(3) = 10

[State 4009]
Type = VarSet
Trigger1 = var(5) = 66
var(3) = -5

[State 4009]
Type = VarAdd
Trigger1 = var(5) = [0,15]
fvar(0) = IfElse(var(5)=0,1.9375,-.0625)

[State 4009]
Type = VarAdd
Trigger1 = var(5) = [0,15]
fvar(1) = .0625

[State 4009]
Type = VarAdd
Trigger1 = var(5) = [75,90]
fvar(0) = .0625

[State 4009]
Type = VarAdd
Trigger1 = var(5) = [75,90]
fvar(1) = -.0625

[State 4009]
Type = BindToRoot
Trigger1 = 1
Time = 1
Pos = var(1),var(2)

[State 4009]
Type = Trans
Trigger1 = !var(0)
Trans = Add

[State 4009]
Type = Trans
Trigger1 = var(0)
Trans = AddAlpha
Alpha = 256-var(0),256

[State 4009]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow

[State 4009]
Type = EnvShake
Trigger1 = (var(6) = [1,30])
Time  = 5
Ampl  = 22+var(7)
Freq  = 100
Phase = 100
Persistent = 5

[State 4009]
Type = SprPriority
Trigger1 = var(5) = 29 || var(5) = 50
Value = -1+(var(5)=40)*7

[State 4009]
Type = AngleDraw
Trigger1 = 1
Value = var(3)
Scale = fvar(0),fvar(1)

[State 4009]
Type = DestroySelf
Trigger1 = (var(5) > 94) || (Root,MoveType = H)

[Statedef 54010]
Type = A
Physics = N
Anim = 44014
SprPriority = 6

[State 4010, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = 30100,21

[State 4010, Trans]
type = Trans
trigger1 = 1
trans = Add

[State 4010]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow

[state fadein]
type=null
trans=addalpha
alpha=ifelse(time<=7,32*(time+1),256),ifelse(time<=8,256,(16-time)*32)
trigger1=time<=16

[State 4010, VelSet]
type = VelSet
trigger1 = Time = 0
x = 0
y = 0

[State 4010, VelSet]
type = VelSet
trigger1 = Root,Anim = 44009
y = -1.2

[State 4010, VelSet]
type = VelSet
trigger1 = Root,Anim = 44010
y = 0
x = 0

[State 4010, Explod]
type = Explod
trigger1 = time = 288
anim = 44015
ID = 4015
pos = 0,0
postype = back
facing = 1
vfacing = 1
bindtime = -1
removetime = -2
scale = 1,1
sprpriority = 10
persistent = 0

[State 4010, Explod]
type = Explod
trigger1 = Time = 350
anim = 44024
supermove = 1
pausemovetime = 99999
pos = 0,0
postype = back
bindtime = -1
sprpriority = 9
ownpal = 1

[State 4010, Explod]
type = Explod
trigger1 = time = 290
anim = 44019
ID = 4015
pos = 0,0
postype = p1
facing = 1
vfacing = 1
bindtime = 1
removetime = -2
scale = 1.5,1
sprpriority = 10

[State 4010]
Type = Helper
Trigger1 = time = 350
StateNo = 54013
ID = 4013
Name = "SoulBreak"
Pos = 0,0
PosType = P1
Ownpal = 1
IgnoreHitPause = 1
Persistent = 1

[State 4010]
Type = Helper
Trigger1 = time = 350
StateNo = 54013
ID = 4013
Name = "SoulBreak"
Pos = 0,0
PosType = P1
Ownpal = 1
IgnoreHitPause = 1
Persistent = 1

[State 4010, PlaySnd]
type = PlaySnd
trigger1 = time = 290
value = 30100,5

[State 4011, PlaySnd]
type = PlaySnd
trigger1 = time = 350
value = 30000,12

[State 4010, DestroySelf]
type = DestroySelf
trigger1 = Time = 350

[Statedef 54011]
type = S
physics = S
movetype = H
ctrl = 0
velset= 0,0
sprpriority = 1

[State 4011, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA

[State 4011, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0

[State 4011]
type = changeanim2
trigger1 = Time = 0
value = 44016

[State 4011]
type = changeanim2
trigger1 = Time = 180
value = 44023

[State 4011]
type = changeanim2
trigger1 = Time = 560
value = 44018

[State 4011, LifeAdd]
type = LifeAdd
trigger1 = time = 560
value = -99999
absolute = 1
kill = 1

[State 4011]
type = Changestate
trigger1 = time = 620 && Anim = 44018
value = 54012

[Statedef 54012]
type = S
physics = S
movetype = H
ctrl = 0
velset= 0,0
sprpriority = 1

[State 4012]
type = changeanim2
trigger1 = !time && !selfanimexist(5950)
value = 44017

[State 4012]
type = posset
trigger1 = 1
y = 0

[State 4012]
type = velset
trigger1 = 1
y = 0

[State 4012]
type = gamemakeanim
trigger1 = anim = 44017 && animelem = 7
value = 60
pos = 0,0
under = sysvar(1)<=14

[State 4012]
type = playsnd
trigger1 = anim = 44017 && animelem = 7
value = f7,0

[State 4012]
type = changeanim
trigger1 = time>=110 && selfanimexist(5111)
value = 5111

[State 4012]
type = selfstate
trigger1 = time>=130
value = ifelse(alive,5120,5150)

[Statedef 54013]
type = A
physics = N
ctrl = 0
anim = IfElse(Parent,Stateno = 42005,42007,44020)
velset = 0,0

[State 4013]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 4013]
type = Trans
trigger1 = 1
Trans = AddAlpha
Alpha = 256-floor(Time*19.2),256
time = 1

[State 4013]
type = SprPriority
trigger1 = 1
value = 4

[State 4013]
type = varrandom
trigger1 = Time = 0
v = 0
range = 20,60

[State 4013]
type = varrandom
trigger1 = Time = 0
v = 1
range = 1,360

[State 4013]
type = AngleSet
trigger1 = Time = 0
value = var(1)

[State 4013]
type = AngleDraw
trigger1 = 1
scale = 0.1+Time*0.4*var(0)*0.01,0.1+Time*0.4

[State 4013]
type = DestroySelf
trigger1 = time = 20

[Statedef 54900]
type    = S
movetype= I
physics = N
juggle  = 1
poweradd= 0
ctrl = 0
velset = 0,0
anim = 44900
sprpriority = 3

[State 4900, 0]
type = AssertSpecial
trigger1 = 1
flag = NoShadow
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999

[State 4900, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 4900, 2]
type = PosSet
trigger1 = time = 0
y = (239-ScreenPos Y)-150

[State 4900, 2]
type = PalFx
trigger1 = Time <= 25
time = 1
add = -250+(Time)*10,-250+(Time)*10,-250+(Time)*10

[State 4900, 3]
type = PalFx
trigger1 = Time >= 40
time = 1
add = -(Time-40)*6,-(Time-40)*6,-(Time-40)*6

[State 4900, 4]
type = Explod
trigger1 = time = 1
anim = 44901
ID = 4900
removetime = 80
ignorehitpause = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999

[State 4900, 4]
type = ModifyExplod
trigger1 = time < 25
ID = 4900
scale = .565+time/500.0,.565+time/500.0

[State 4900, 4]
type = ModifyExplod
trigger1 = time = [25,40]
ID = 4900
scale = .615+(time-25)/750.0,.615+(time-25)/750.0

[State 4900, 4]
type = ModifyExplod
trigger1 = time > 40
ID = 4900
scale = .635+(time-40)/400.0,.635+(time-40)/400.0

[State 4900, 4]
type = Explod
trigger1 = time = 1
anim = 44901
ID = 4901
removetime = 80
ignorehitpause = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999

[State 4900, 4]
type = ModifyExplod
trigger1 = time < 25
ID = 4901
scale = .505+time/250.0,.505+time/250.0

[State 4900, 4]
type = ModifyExplod
trigger1 = time = [25,40]
ID = 4901
scale = .605+(time-25)/375.0,.605+(time-25)/375.0

[State 4900, 4]
type = ModifyExplod
trigger1 = time > 40
ID = 4901
scale = .645+(time-40)/200.0,.645+(time-40)/200.0

[State 4900, 4]
type = Explod
trigger1 = time = 1
anim = 44901
ID = 4902
removetime = 80
ignorehitpause = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999

[State 4900, 4]
type = ModifyExplod
trigger1 = time < 25
ID = 4902
scale = .395+time/125.0,.395+time/125.0

[State 4900, 4]
type = ModifyExplod
trigger1 = time = [25,40]
ID = 4902
scale = .595+(time-25)/187.5,.595+(time-25)/187.5

[State 4900, 4]
type = ModifyExplod
trigger1 = time > 40
ID = 4902
scale = .655+(time-40)/100.0,.655+(time-40)/100.0

[State 4900, 9]
type = DestroySelf
trigger1 = time = 80

[StateDef 56020]
Type = A
Physics = N
Anim = 139999
SprPriority = 4
VelSet = 0,0

[State -1]
Type = NotHitBy
Trigger1 = 1
Value = SAC, NT, ST, HT ,NA, SA, HA ,NP, SP, HP
Time = 1

[State -1]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = 255,255

[State -1]
Type = VarSet
Trigger1 = Time = 30
V = 6
Value = 0

[State -1]
Type = VarAdd
Trigger1 = Time = [0,10]
Trigger2 = Time >= 30
V = 6
Value = 26

[State -1]
Type = VarAdd
Trigger1 = Time = [1,3]
Trigger2 = Time = [10,15]
FV  = 3
Value = 0.05

[State -1]
Type = VarAdd
Trigger1 = Time = [4,9]
Trigger2 = Time = [16,32]
FV  = 3
Value = -0.05

[State -1]
Type = Explod
Trigger1 = Time = 0
ID = 10000
Anim = 10000
Ownpal = 1
Scale = 0.725+FVar(3),0.725+FVar(3)
SprPriority = 5
RemoveTime = 32
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = ModifyExplod
Trigger1 = Time = [1,32]
ID = 10000
Scale = 0.725+FVar(3),0.725+FVar(3)
IgnoreHitPause = 1
Persistent = 1
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = VarAdd
Trigger1 = Time >= 23
FV  = 4
Value = 0.0175

[State -1]
Type = Explod
Trigger1 = IsHelper(10001)
Trigger1 = Time = 0
ID = 10002
Anim = 50002
Pos = 0,240
PosType = Back
Ownpal = 1
Scale = 0.50+FVar(4),0.50+FVar(4)
SprPriority = -5
RemoveTime = 50
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = Explod
Trigger1 = IsHelper(10002)
Trigger1 = Time = 0
ID = 10002
Anim = 50002
Pos = 0,240
PosType = Back
Ownpal = 1
Scale = 0.50+FVar(4),0.50+FVar(4)
SprPriority = -5
RemoveTime = 50
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = ModifyExplod
Trigger1 = Time = [1,50]
ID = 10002
Scale = 0.50+FVar(4),0.50+FVar(4)
IgnoreHitPause = 1
Persistent = 1
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = BGPalFX
Trigger1 = Time = [1,29]
Add = 0-Var(6),0-Var(6),0-Var(6)
Time = 1

[State -1]
Type = BGPalFX
Trigger1 = Time = [30,35]
Trigger1 = Parent,StateNo != 2000
Add = Ceil(-255+Var(6)*1.5),Ceil(-255+Var(6)*1.5),Ceil(-255+Var(6)*1.5)
Time = 1

[State -1]
Type = AssertSpecial
Trigger1 = Time <= 26
Flag = Noshadow
IgnoreHitPause = 1
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = AssertSpecial
Trigger1 = Time >= 27
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime  = 9999
PauseMoveTime  = 9999

[State -1]
Type = DestroySelf
Trigger1 = Time = 50

[StateDef 50400]
Type = A
MoveType = I
Physics = N
Anim = 50400
SprPriority = 999

[State 10400]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.3

[State 10400]
Type = VarAdd
Trigger1 = Time = [1,4]
FV = 1
Value = 0.16

[State 10400]
Type = VarAdd
Trigger1 = Time = [5,8]
FV = 1
Value = 0.1

[State 10400]
Type = VarAdd
Trigger1 = Time > 8
FV = 1
Value = 0.02

[State 10400]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 10400]
Type = Trans
Trigger1 = 1
Trans = Add

[State 10400]
Type = AngleSet
Trigger1 = Time = 0
Value = 20

[State 10400]
Type = AngleAdd
Trigger1 = Time > 0
Value = 10

[State 10400]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 10400]
Type = DestroySelf
Trigger1 = Time = 32

[StateDef 50401]
Type = A
MoveType = I
Physics = N
Anim = 50401
SprPriority = 999

[State 10401]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.5

[State 10401]
Type = VarAdd
Trigger1 = Time = [1,4]
FV = 1
Value = 0.1

[State 10401]
Type = VarAdd
Trigger1 = Time > 4
FV = 1
Value = 0.01

[State 10401]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 10401]
Type = Trans
Trigger1 = 1
Trans = Add

[State 10401]
Type = AngleSet
Trigger1 = Time = 0
Value = 20

[State 10401]
Type = AngleAdd
Trigger1 = Time > 0
Value = 10

[State 10401]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 10401]
Type = DestroySelf
Trigger1 = Time = 32

[StateDef 50402]
Type = A
MoveType = I
Physics = N
Anim = 50402
SprPriority = 999

[State 10402]
Type = Trans
Trigger1 = 1
Trans = Add

[State 10402]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 10402]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.5

[State 10402]
Type = VarAdd
Trigger1 = Time = [1,4]
FV = 1
Value = 0.1

[State 10402]
Type = VarAdd
Trigger1 = Time > 4
FV = 1
Value = 0.01

[State 10402]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 10402]
Type = DestroySelf
Trigger1 = Time = 32

;---------------------------------------------------------------------------
; Abstract Reordered: Blood Drive activation (7830). Taunt pose, super pause, camera zoom in and back out,
; then the background pulses red (var(55) in the negative states) and the 20 second install (var(44)) begins.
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
sound = S9600,0
darken = 1
p2defmul = 1
unhittable = 1

[State 7830, Sound]
type = PlaySnd
trigger1 = animelemtime(2) = 0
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

[State 7830, Glow]
type = PalFX
trigger1 = Time < 40
time = 1
add = 90, 0, 30
ignorehitpause = 1

[State 7830, Install on]
type = VarSet
trigger1 = AnimTime = 0
var(44) = 1200

[State 7830, Gauge spent]
type = VarSet
trigger1 = AnimTime = 0
var(41) = 0

[State 7830, Red fade]
type = VarSet
trigger1 = AnimTime = 0
var(55) = 60

[State 7830, End]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
