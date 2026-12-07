;---------------------------------------------------------------------------
; Abstract Reordered additions for Reimu: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)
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
add = 255, 90, 110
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
value = 0, 0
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
value = 0, 0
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
; Hakurei Border (X). 7760 normal, 7761 EX. Helpers: 7765 barrier -> moving border, 7767 fade, 7768 projectile shield
[Statedef 7760]
type = U
movetype = A
physics = N
anim = 1100
ctrl = 0
velset = 0,0
sprpriority = 1
facep2 = 1
poweradd = 40

[State 7760, Air]
type = VelMul
trigger1 = StateType = A
y = 0.5

[State 7760, Sound]
type = PlaySnd
trigger1 = Time = 8
value = 7760, 0

[State 7760, Border]
type = Helper
trigger1 = Time = 8
trigger1 = NumHelper(7765) = 0
helpertype = normal
name = "Border"
id = 7765
stateno = 7765
pos = 28, -44
postype = p1
ownpal = 1

[State 7760, End]
type = ChangeState
trigger1 = Time >= 26
value = ifelse(StateType = A, 50, 0)
ctrl = 1

[Statedef 7761]
type = U
movetype = A
physics = N
anim = 1100
ctrl = 0
velset = 0,0
sprpriority = 1
facep2 = 1
poweradd = -500

[State 7761, Air]
type = VelMul
trigger1 = StateType = A
y = 0.5

[State 7761, Flash]
type = PalFX
trigger1 = Time < 12
time = 1
add = 120, 40, 60

[State 7761, Invincible to projectiles]
type = NotHitBy
trigger1 = 1
value = , AP, NP, SP, HP
time = 1

[State 7761, Sound]
type = PlaySnd
trigger1 = Time = 6
value = 7760, 0

[State 7761, Border]
type = Helper
trigger1 = Time = 7
trigger1 = NumHelper(7765) = 0
helpertype = normal
name = "Border EX"
id = 7765
stateno = 7765
pos = 28, -44
postype = p1
ownpal = 1

[State 7761, End]
type = ChangeState
trigger1 = Time >= 24
value = ifelse(StateType = A, 50, 0)
ctrl = 1

;--- barrier forming
[Statedef 7765]
type = A
movetype = I
physics = N
anim = 7762
velset = 0,0
sprpriority = 8

[State 7765, EX]
type = VarSet
trigger1 = Time = 0
var(1) = (Parent, StateNo = 7761)

[State 7765, Draw]
type = AngleDraw
trigger1 = 1
scale = .5, .5
ignorehitpause = 1

[State 7765, Shield]
type = Helper
trigger1 = !NumHelper(7768)
helpertype = normal
name = "Shield"
id = 7768
stateno = 7768
postype = p1
ownpal = 1

[State 7765, No shadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7765, Go]
type = ChangeState
trigger1 = AnimTime = 0
value = 7766

;--- the border moves forward and launches what it touches
[Statedef 7766]
type = A
movetype = A
physics = N
anim = 7764
velset = 0,0
sprpriority = 8

[State 7766, Move]
type = VelSet
trigger1 = Time = 0
x = ifelse(var(1), 3.5, 1.5)

[State 7766, No shadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7766, Additive]
type = Trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 7766, Not hittable]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
ignorehitpause = 1

[State 7766, Shield]
type = Helper
trigger1 = !NumHelper(7768)
helpertype = normal
name = "Shield"
id = 7768
stateno = 7768
postype = p1
ownpal = 1

[State 7766, Hit]
type = HitDef
trigger1 = Time >= 1 && !MoveContact
attr = S, SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
damage = ifelse(var(1), 80, 50), 4
pausetime = 0, 20
sparkno = S8000
guard.sparkno = -1
sparkxy = -10, 0
hitsound = s1, 2
guardsound = s2, 0
ground.type = High
ground.slidetime = 30
ground.hittime = 36
guard.hittime = 22
air.hittime = 36
guard.dist = 10
ground.velocity = -1, -8
guard.velocity = -6
air.velocity = -1, -7
airguard.velocity = -3, -3
fall = 1
fall.recover = 0
getpower = 30, 0
givepower = 20, 20
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
yaccel = .45

[State 7766, Seal burst]
type = RootMapSet
trigger1 = movehit && (root, map(ar_seal)) >= 3
map = "ar_pend"
value = 14
ignorehitpause = 1

[State 7766, End]
type = ChangeState
trigger1 = MoveContact
trigger2 = Time >= ifelse(var(1), 110, 90)
trigger3 = Parent, MoveType = H && Parent, StateNo != [120,155]
trigger4 = RoundState > 2
value = 7767

;--- fade out
[Statedef 7767]
type = A
movetype = I
physics = N
velset = 0,0
sprpriority = 8

[State 7767, No shadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7767, Not hittable]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
ignorehitpause = 1

[State 7767, Fade]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256 - 16 * Time, 256
ignorehitpause = 1

[State 7767, Gone]
type = DestroySelf
trigger1 = Time >= 16

;--- eats enemy projectiles that touch the border
[Statedef 7768]
type = A
movetype = I
physics = N
anim = 7765
ctrl = 0
velset = 0,0

[State 7768, Absorb]
type = HitOverride
trigger1 = 1
attr = SCA, AP
stateno = 7768
time = -1
ignorehitpause = 1

[State 7768, Only projectiles]
type = HitBy
trigger1 = 1
value = SCA, NP, SP, HP
time = 1
ignorehitpause = 1

[State 7768, Follow]
type = BindToParent
trigger1 = 1
facing = 1
ignorehitpause = 1

[State 7768, End]
type = DestroySelf
trigger1 = Parent, StateNo != [7765, 7766]
trigger2 = Time >= 200

;---------------------------------------------------------------------------
; Abstract Reordered: Dimensional Rift in the air (same teleport as the ground one, no follow-up kick).
[Statedef 7770]
type = A
movetype = I
physics = N
ctrl = 0
anim = 1200
velset = 0,0
sprpriority = 1

[State 7770, Hover]
type = VelSet
trigger1 = 1
x = 0
y = 0

[State 7770, Sound]
type = PlaySnd
trigger1 = animelemtime(4) = 0
value = 1200,0
channel = 0

[State 7770, Clone]
type = Helper
trigger1 = animelemtime(4) = 0
helpertype = normal
name = "Teleport Clone"
id = 1210
stateno = 21200
pos = 0,0
postype = p1
ownpal = 0
facing = 1

[State 7770, Teleport]
type = PosAdd
trigger1 = Time = 8
x = ifelse(command = "holdfwd", Floor(P2Dist X+60), ifelse(var(10)>=3,50,ifelse(var(10)>=2,26,Floor(P2Dist X-100))))

[State 7770, Face them]
type = Turn
trigger1 = Time = 9 && p2dist x < 0

[State 7770, Back to the air]
type = ChangeState
trigger1 = Time >= 9
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Back + X: plant a standing border
[Statedef 7774]
type = U
movetype = A
physics = N
anim = 1100
ctrl = 0
velset = 0,0
facep2 = 1
poweradd = 25

[State 7774, Air]
type = VelSet
trigger1 = StateType = A
y = 0.3

[State 7774, Sound]
type = PlaySnd
trigger1 = Time = 8
value = 1100,0

[State 7774, Wall]
type = Helper
trigger1 = Time = 8
trigger1 = NumHelper(7775) = 0
helpertype = normal
name = "Wall"
id = 7775
stateno = 7775
pos = 62, -50
postype = p1
ownpal = 1

[State 7774, End]
type = ChangeState
trigger1 = Time >= 24
value = ifelse(StateType = A, 50, 0)
ctrl = 1

; the standing border: bounces the opponent back off it (twice at most), curves her amulets
[Statedef 7775]
type = A
movetype = A
physics = N
anim = 7764
velset = 0,0
sprpriority = 2
juggle = 0

[State 7775, Where]
type = RootMapSet
trigger1 = 1
map = "ar_wallx"
value = floor(pos x)
ignorehitpause = 1

[State 7775, On]
type = RootMapSet
trigger1 = 1
map = "ar_wallon"
value = 1
ignorehitpause = 1

[State 7775, No shadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7775, Look]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 190, 256
ignorehitpause = 1

[State 7775, Not hittable]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
ignorehitpause = 1

[State 7775, Face them]
type = Turn
trigger1 = p2dist x < -6

[State 7775, Cooldown]
type = VarAdd
trigger1 = var(2) > 0
var(2) = -1

[State 7775, Again]
type = MoveHitReset
trigger1 = var(2) = 1

[State 7775, Hit]
type = HitDef
trigger1 = Time >= 6 && !MoveContact && var(2) = 0 && var(3) < 2
attr = S, SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
damage = 22, 2
pausetime = 0, 10
sparkno = S8000
guard.sparkno = -1
sparkxy = -6, 0
hitsound = s1, 2
guardsound = s2, 0
ground.type = High
ground.slidetime = 20
ground.hittime = 30
guard.hittime = 16
air.hittime = 34
guard.dist = 0
ground.velocity = -4.5, -5.5
guard.velocity = -6
air.velocity = -4.5, -5.5
airguard.velocity = -4, -3
fall = 1
fall.recover = 0
yaccel = .45
getpower = 15, 0
givepower = 10, 10
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0

[State 7775, Touched]
type = VarAdd
trigger1 = MoveContact && var(2) = 0
var(3) = 1
ignorehitpause = 1

[State 7775, Touched cooldown]
type = VarSet
trigger1 = MoveContact && var(2) = 0
var(2) = 45
ignorehitpause = 1

[State 7775, Off]
type = RootMapSet
trigger1 = Time >= 300
trigger2 = var(3) >= 2 && var(2) <= 30
trigger3 = Root, MoveType = H && Root, StateNo != [120,155]
trigger4 = RoundState > 2
map = "ar_wallon"
value = 0
ignorehitpause = 1

[State 7775, End]
type = ChangeState
trigger1 = Time >= 300
trigger2 = var(3) >= 2 && var(2) <= 30
trigger3 = Root, MoveType = H && Root, StateNo != [120,155]
trigger4 = RoundState > 2
value = 7767

; the three seals going off
[Statedef 7776]
type = A
movetype = A
physics = N
anim = 7776
velset = 0,0
sprpriority = 6
juggle = 0

[State 7776, Draw]
type = AngleDraw
trigger1 = 1
scale = 2, 2
ignorehitpause = 1

[State 7776, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 1100,1

[State 7776, Not hittable]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
ignorehitpause = 1

[State 7776, Hit]
type = HitDef
trigger1 = !MoveContact && Time < 8
attr = S, SP
hitflag = MAFD
guardflag = MA
animtype = Hard
air.animtype = Back
damage = 95, 0
priority = 7, Hit
pausetime = 0, 14
sparkno = S8000
sparkxy = 0, 0
hitsound = s1, 2
ground.type = High
ground.slidetime = 30
ground.hittime = 40
air.hittime = 40
down.hittime = 40
ground.velocity = -1, -9.5
air.velocity = -1, -8.5
down.velocity = -1, -8
fall = 1
fall.recover = 0
yaccel = .42
getpower = 0, 0
givepower = 20, 20

[State 7776, End]
type = DestroySelf
trigger1 = AnimTime = 0

