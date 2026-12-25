;================================ STAND ========================================
[Statedef 0]
type = S
physics = S
sprpriority = 0
anim = 0

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
y = 0

[State 0, 1]
type = ChangeAnim
trigger1 = Anim != 0 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 0

[State 2]
type = VelSet
trigger1 = 1
x = 0
y = 0

[State 0, Dead]
type = changestate
trigger1 = !alive
value = 5050

[State 0, 4] ;Are you dead?
type = ChangeState
trigger1 = !alive
value = 5050

;========================== STAND TO CROUCH  ===================================
[Statedef 10]
type = C
physics = C
sprpriority = 0
velset = 0,0
anim = 10

[State 10, No walking]
type = assertspecial
trigger1 = 1
flag = nowalk

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
y = 0

[State 10, 2]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
;============================= CROUCHING =======================================
[Statedef 11]
type = C
physics = C
sprpriority = 0
velset = 0,0
anim = 11

[State 11, No walking]
type = assertspecial
trigger1 = 1
flag = nowalk

[State 11, 1] ;Change from turning animation
type = ChangeAnim
trigger1 = Anim = 6 && AnimTime = 0
value = 11
;============================ CROUCH TO STAND ==================================
[Statedef 12]
type = S
physics = S
sprpriority = 0
velset = 0,0
anim = 12

[State 12, No walking]
type = assertspecial
trigger1 = 1
flag = nowalk

[State 12, 1]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
;================================= WALK ========================================
[Statedef 20]
type = S
physics = S
sprpriority = 0
ctrl = 1

[State 20, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = const(velocity.walk.fwd.x)

[State 20, 2]
type = VelSet
trigger1 = command = "holdback"
x = const(velocity.walk.back.x)

[State 20, 3]
type = ChangeAnim
triggerall = command = "holdfwd"
triggerall = vel x > 0
trigger1 = Anim != 20 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 20

[State 20, 4]
type = ChangeAnim
triggerall = command = "holdback"
triggerall = vel x < 0
trigger1 = Anim != 21 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 21

[State 0, ChangeState]
type = ChangeState
trigger1 = command != "holdback" && command !="holdfwd"&&!AILevel
value = 0
ctrl = 1
;============================ JUMP START =======================================
[Statedef 40]
type = S
physics = N
movetype = I
sprpriority = 0
anim = ifelse(prevstateno = 100,45,40)
ctrl = 0
velset = 0, 0
facep2 = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = AnimTime = 0
value = s40,0
channel = -1

[State 40, Var]
type = varset
trigger1 = !time
var(13) = ifelse(prevstateno = 100, 3, 1)

[State 40, Var]
type = varset
trigger1 = !AIlevel
trigger1 = var(13) != 3 && command != "holdup"
var(13) = 2

[State 40, Var]
type = varset
trigger1 = AIlevel
trigger1 = var(13) != 3
var(13) = 1

[State 40, Direction]
type = varset
trigger1 = !AIlevel
sysvar(1) = ifelse(!time, 0, ifelse(command = "holdfwd", 1, ifelse(command = "holdback", -1, sysvar(1))))

[State 40, Direction]
type = varset
trigger1 = AIlevel
sysvar(1) = ifelse((enemynear, movetype != A || backedgebodydist <= 10), 1, ifelse((enemynear, movetype = A), -1, 0))

[State 40, Vel]
type = velset
trigger1 = !animtime && var(13) != 3
x = ifelse(!sysvar(1), const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x)))
y = 1 * const(velocity.jump.y);ifelse(var(13) = 2, 0.7, 1) * const(velocity.jump.y)

[State 40, Vel]
type = velset
trigger1 = !animtime && var(13) = 3
x = ifelse(!sysvar(1), const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, 1.25 * const(velocity.jump.fwd.x), 1.25 * const(velocity.jump.back.x)))
y = 1 * const(velocity.jump.y);ifelse(var(13) = 2, 0.7, 1) * const(velocity.jump.y)

[State 40, Vel]
type = velset
trigger1 = !animtime && var(13) = 3 && sysvar(1)
x = ifelse(!sysvar(1), const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, 1.25 * const(velocity.jump.fwd.x), 1.25 * const(velocity.jump.back.x)))
y = 1 * const(velocity.jump.y);ifelse(var(13) = 2, 0.7, 1) * const(velocity.jump.y)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1
;============================= AIR JUMP START ==================================
[Statedef 45]
type = A
physics = N
movetype = I
sprpriority = 0
ctrl = 0
velset = 0,0

[State 45, 1]
type = ChangeAnim
trigger1 = SelfAnimExist(44)
value = 44

[State 45, 2]
type = ChangeAnim
trigger1 = !SelfAnimExist(44)
value = 41

[State 45, 3]
type = VarSet
trigger1 = Time = 0
sysvar(1) = 0

[State 45, 4]
type = VarSet
trigger1 = command = "holdfwd"
sysvar(1) = 1

[State 45, 5]
type = VarSet
trigger1 = command = "holdback"
sysvar(1) = -1

[State 45, 6]
type = VelSet
trigger1 = Time = 2
x = ifelse(sysvar(1) = 0, const(velocity.airjump.neu.x), ifelse(sysvar(1)=1, const(velocity.airjump.fwd.x), const(velocity.airjump.back.x)))
y = const(velocity.airjump.y)*.575

[State 45, 7]
type = ChangeState
trigger1 = Time = 2
value = 50
ctrl = 1
;================================ JUMP UP ======================================
[Statedef 50]
type = A
physics = N
movetype = I
sprpriority = 0

[State 50, 1]
type = VarSet
trigger1 = Time = 0
sysvar(1) = 0

[State 50, 2];different animations for air jump
type = ChangeAnim
trigger1 = prevstateno = 45
trigger1 = Time = 0
value = ifelse((vel x)=0, 41, ifelse((vel x)>0, 45, 46))

[State 50, 2]
type = ChangeAnim
trigger1 = prevstateno != 45
trigger1 = Time = 0
value = ifelse((vel x)=0, 41, ifelse((vel x)>0, 42, 43))

;[State 0, VelAdd]
;type = VelAdd
;trigger1 = command = "holdfwd"
;trigger1 = vel x < (const(velocity.jump.fwd.x))
;x = .115

;[State 0, VelAdd]
;type = VelAdd
;trigger1 = command = "holdback"
;trigger1 = vel x > (const(velocity.jump.back.x))
;x = -.115

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52

;======================= JUMP DOWN (COMPATIBILITY) =============================
[Statedef 51]
type = A
physics = A

[State 51, 1]
type = Null
trigger1 = 1
;=============================== JUMP LAND =====================================
[Statedef 52]
type = S
physics = S
movetype = I
sprpriority = 0
ctrl = 0
anim = 47

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s52,0
channel = -1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 7100
ID = 7100
pos = -5,0
postype = p1
bindtime = 1
removetime = -2
scale = .6,.5
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = addalpha
alpha = 170,256

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, stop]
type = velset
trigger1 = time = 0
x = 0
y = 0

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = 0
trigger1 = command = "holddown"
value = 48

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = anim = 48
statetype = C

[State 52, ctrl]
type=ctrlset
trigger1 = time >= 3
value = 1

[State 52, 4]
type = ChangeState
triggerall = animtime = 0
trigger1 = anim = 48
trigger2 = anim = 6
value = 11
ctrl = 1

[State 52, end]
type=changestate
;trigger1 = anim = 47
trigger1 = !animtime
value = 0
ctrl = 1
;================================ RUN ==========================================
[Statedef 100];empty
type = S
physics = S
movetype = I
sprpriority = 0
velset = 0, 0
anim = 100
ctrl = 1

[State 100, End]
type = changestate
trigger1 = anim = 101 && !animtime
value = 0
ctrl = 1
;=============================== DASH FWD ======================================
[Statedef 102]
type = S
physics = S
movetype = I
sprpriority = 0
velset = 0,0
anim = 102
ctrl = 0

[State 102, Vel]
type = velset
trigger1 = animelem = 1
x = -1.75 * const(velocity.run.back.x)
y = 0

[State 102, Vel]
type = velset
trigger1 = animelem = 3
x = 0
y = 0

[State 102, Snd]
type = playsnd
trigger1 = animelem = 1
value = s100,0
channel = -1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 4
value = S52,0
channel = -1
volumescale = 50

[State 52, ctrl]
type=ctrlset
trigger1 = time > 18
value = 1

;[State 102, End]
;type = changestate
;triggerall = (animelemtime(2) > 4) && (animelemtime(3) < 0)
;trigger1 = command = "holdfwd"&&!AIlevel
;trigger2 = AIlevel
;value = 100

[State 102, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;=============================== BACK DASH =====================================
[Statedef 105]
type = A
physics = S
movetype = I
sprpriority = 0
velset = 0,0
anim = 105
ctrl = 0

[State 105, Vel]
type = velset
trigger1 = animelem = 1
x = 1.75*const(velocity.run.back.x)
y = 0

[State 102, Vel]
type = velset
trigger1 = animelem = 4
x = 0
y = 0

[State 102, Snd]
type = playsnd
trigger1 = animelem = 1
value = s100,1
channel = -1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 4
value = S52,0
channel = -1
volumescale = 50

[State 105, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;============================= WIN STATE DECIDER ===============================
[Statedef 180]
type = S

;[State 180, 1];win by sgs
;type = changestate
;trigger1 = prevstateno=3601
;value = 182

[State 180, 1]
type = ChangeState
trigger1 = prevstateno != 182 ;different from sgs
value = 181+(random%2)

;[State 180, winSGS]
;type = changestate
;trigger1 = prevstateno = 182
;value = 182

;================================== WINPOSE ====================================
[Statedef 181]
type = S
sprpriority = 2
ctrl = 0
anim = 181
velset = 0,0

[State 351, win]
type = assertspecial
trigger1 = time < 200
flag = roundnotover

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 1
value = s180,0
channel = 0
volumescale = 200

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
;================================== WINPOSE ====================================
[Statedef 182]
type = S
sprpriority = 2
ctrl = 0
anim = 182
velset = 0,0

[State 351, win]
type = assertspecial
trigger1 = time < 200
flag = roundnotover

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 1
value = s180,1+(random%2)
channel = 0
volumescale = 200

[State -2, Envshake]
type = Envshake
trigger1 = AnimElem = 6
time = 10
freq = 80
ampl = -2

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 6
value = s800,1
channel = -1
volumescale = 75

[State -2, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 32*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
x = -16*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(5) = 0
x = -12*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(6) = 0
x = -4*const(size.xscale)

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
;=============================== PRE INTRO =====================================
[Statedef 190]
type = S
ctrl = 0
anim = 191
velset = 0,0
sprpriority = 1

[State 190, 1] ;Freeze animation until PreIntro is over
type = ChangeState
trigger1 = RoundState = 0
value = 191+(random%2)

[State 190, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 190, 4] ;Change to stand state
type = ChangeState
trigger1 = AnimTime = 0
value = 0
;=================================== INTRO =====================================
[Statedef 191]
type = S
ctrl = 0
anim = 191
velset = 0,0
sprpriority = 1

[State -2, Envshake]
type = Envshake
trigger1 = AnimElem = 5
time = 10
freq = 80
ampl = -2

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 5
value = s190,0
channel = 0
volumescale = 200

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 5
value = s195,2
channel = 5
volumescale = 100

[State 190, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = Time = [0,180]
flag = Intro

[State 190, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
;=================================== INTRO =====================================
[Statedef 192]
type = S
ctrl = 0
anim = 192
velset = 0,0
sprpriority = 1

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElemtime(1) = 10
value = s190,1
channel = 0
volumescale = 200

[State 190, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = Time = [0,180]
flag = Intro

[State 190, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
;=================================== TAUNT =====================================
[Statedef 195]
type = S
physics = S
movetype = I
ctrl = 0
anim = 195
velset = 0,0
sprpriority = 1

[State -2, Envshake]
type = Envshake
trigger1 = AnimElem = 6
time = 10
freq = 80
ampl = -2

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 1
value = s195,0+(random%2)
channel = 0
volumescale = 200

[State 801, Sound]
type = PlaySnd
trigger1 = AnimElem = 6
value = s195,2
channel = 5
volumescale = 100

[State 195, Poweradd]
type = Poweradd
trigger1 = time = 17
value = 40

[State -2, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 32*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
x = -16*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(5) = 0
x = -12*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(6) = 0
x = -4*const(size.xscale)

[State 195, 2]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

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

[State 7750, Voice v4]
type = PlaySnd
trigger1 = Time = 0
value = 1000, 0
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

[State 7751, Voice v4]
type = PlaySnd
trigger1 = Time = 0
value = 1000, 0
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
