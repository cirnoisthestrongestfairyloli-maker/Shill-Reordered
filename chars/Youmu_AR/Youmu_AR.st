;---------------------------------------------------------------------------
; Abstract Reordered additions for Youmu: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)
; X (Half-Ghost) reuses her own state 4100, see the AR blocks at the top of State -1 in Youmu_RP.cma
;---------------------------------------------------------------------------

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
