;---------------------------------------------------------------------------
; Abstract Reordered additions for Youmu: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)
; X (Half-Ghost) reuses her own state 4100, see the AR blocks at the top of State -1 in Youmu_RP.cma
;---------------------------------------------------------------------------

[Statedef 7740]
type     = U
movetype = I
physics  = N
ctrl     = 0
anim     = ifelse(StateType = C, 131, ifelse(StateType = A, 132, 130))
sprpriority = 2

[State 7740, Air physics]
type = StateTypeSet
trigger1 = StateType = A
physics = A
ignorehitpause = 1
persistent = 1

[State 7740, Catch]
type = ReversalDef
trigger1 = Time = 0
reversal.attr = SCA, NA, SA, HA, NP, SP, HP, AA, AP
pausetime = 0, 13
numhits = 0
sparkno = -1
sparkxy = 0, 0
hitsound = -1, -1
p1stateno = 7741

[State 7740, Catch window]
type = HitOverride
trigger1 = Time = [3, 12]
time = 1
attr = SCA, NA, SA, HA, NP, SP, HP, AA, AP
stateno = 7741
ignorehitpause = 1

[State 7740, Flash]
type = PalFX
trigger1 = Time = 3
time = 9
add = 60, 200, 120
sinadd = 40, 60, 40, 31

[State 7740, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7740, Stay put]
type = VelSet
trigger1 = StateType != A
x = 0
y = 0

[State 7740, Ground whiff]
;window passed without catching anything
type = ChangeState
trigger1 = StateType != A
trigger1 = Time >= 13
value = 7748

[State 7740, Air whiff]
type = ChangeState
trigger1 = StateType = A
trigger1 = Time >= 20
value = 7749

;---------------------------------------------------------------------------
; Parry success

[Statedef 7741]
type     = U
movetype = I
physics  = N
ctrl     = 0
velset   = 0, 0
anim     = ifelse(StateType = C, 131, ifelse(StateType = A, 132, 130))

[State 7741, Air physics]
type = StateTypeSet
trigger1 = StateType = A
physics = A
ignorehitpause = 1
persistent = 1

[State 7741, Sound]
type = PlaySnd
trigger1 = Time = 0
value = F6, 0

[State 7741, Meter]
type = PowerAdd
trigger1 = Time = 0
value = 40
ignorehitpause = 1
persistent = 1

[State 7741, Life]
type = LifeAdd
trigger1 = Time = 0
value = 4
ignorehitpause = 1
persistent = 1

[State 7741, Safe]
type = NotHitBy
trigger1 = Time = 0
value = SCA
time = 18

[State 7741, Freeze]
type = Pause
trigger1 = Time = 0
time = 15
movetime = 15
ignorehitpause = 1
persistent = 1

[State 7741, Flash]
type = EnvColor
trigger1 = Time = 0
value = 255, 230, 200
time = 1

[State 7741, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7741, Stop in air]
type = VelSet
trigger1 = StateType = A
trigger1 = Time = 0
x = 0
y = 0

[State 7741, Free to act]
type = CtrlSet
trigger1 = Time = 3
value = 1

[State 7741, Ground end]
type = ChangeState
trigger1 = StateType != A
trigger1 = Time >= 15
value = ifelse(StateType = C, 11, 0)
ctrl = 1

[State 7741, Air end]
type = ChangeState
trigger1 = StateType = A
trigger1 = Time >= 20
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Parry whiffed on the ground: -80 meter, stuck for 18 frames (minus)

[Statedef 7748]
type     = U
movetype = I
physics  = U
ctrl     = 0
velset   = 0, 0

[State 7748, Cost]
type = PowerAdd
trigger1 = Time = 0
value = -80

[State 7748, Failed]
type = PalFX
trigger1 = Time = 0
time = 18
add = -40, -40, -40
mul = 200, 200, 200

[State 7748, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7748, Recover]
type = ChangeState
trigger1 = Time >= 18
value = ifelse(StateType = C, 11, 0)
ctrl = 1

;---------------------------------------------------------------------------
; Parry whiffed in the air: -80 meter, no control until he lands (landing goes to 52)

[Statedef 7749]
type     = A
movetype = I
physics  = A
ctrl     = 0

[State 7749, Cost]
type = PowerAdd
trigger1 = Time = 0
value = -80

[State 7749, Failed]
type = PalFX
trigger1 = Time = 0
time = 18
add = -40, -40, -40
mul = 200, 200, 200

[State 7749, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

;---------------------------------------------------------------------------
; Burst (from Kamijo): A+B+C while being hit. Invincible, blows the opponent away, no damage.
; Recharges in 75 seconds (var(35), counted down in State -1), fresh every round.

[Statedef 7750]
type     = S
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = ifelse(StateType = A, 9605, 9604)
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

[State 7750, Cooldown]
type = VarSet
trigger1 = Time = 0
var(35) = 4500

[State 7750, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7750, Voice]
type = PlaySnd
trigger1 = Time = 0
value = 1100, 10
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
attr = S, NA
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 7, Hit
pausetime = 0, 0
sparkno = -1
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

;---------------------------------------------------------------------------
[Statedef 7751]
type     = A
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = ifelse(StateType = A, 9605, 9604)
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

[State 7751, Cooldown]
type = VarSet
trigger1 = Time = 0
var(35) = 4500

[State 7751, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7751, Voice]
type = PlaySnd
trigger1 = Time = 0
value = 1100, 10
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
attr = A, NA
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 7, Hit
pausetime = 0, 0
sparkno = -1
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
