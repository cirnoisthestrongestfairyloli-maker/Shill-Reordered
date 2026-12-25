; Character Override File (Sumireko)
; Used to override states included in THIZ_System_Common1.st

;---------------------------------------------------------------------------
; Run forward
[Statedef 5201]
type    = S;A
movetype= I;H
physics = N;A
anim = 5200
facep2=1
;30f - anim duration
;13f~24f - airborne duration

[State -2, Counterhit Explod]
type = Explod
trigger1 = time = 0
anim = 7940+1*(teamside!=1)
ID = 7900+1*(numexplod(7900)>0)
pos = ifelse(teamside=1,0,320),(20*numexplod(7900))+60;120
postype = left
facing = 1
vfacing = 1
bindtime = -1
removetime = -2
pausemovetime = 65535
supermovetime = 65535
sprpriority = 999
scale = 0.6,0.6
ontop = 1
ownpal = 1
ignorehitpause = 1
persistent = 0

[State 5200, PA]
type = varset
trigger1 = time=0
var(10) = 0

[State 5201, 2]
type = VelSet
trigger1 = Time = 0
trigger2 = animelemtime(9)=0
x = 0
y = 0

[State 5200, PA]
type = varset
trigger1 = (command="holdfwd"&&command!="holdback")||(command!="holdfwd"&&command="holdback")
trigger1 = animelemtime(3)=0
var(10) = 0+1*(command="holdfwd")-1*(command="holdback")

[State 5201, PSND]
type = playsnd
trigger1 = time=0
trigger2 = animelemtime(9)=0
value = 40,0

[State 5201, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 20,10

[State 5201, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 200,0
channel = 0

[State 5201, 2]
type = VelSet
trigger1 = animelemtime(3)=0
x = 9.0*var(10);12f, 108xdist

[State 5201, 3]
type = PosSet
trigger1 = Time = 0
y = 0

[State 5201, 4]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 5201, 4]
type = Playerpush
trigger1 = var(10)!=0
trigger1 = animelemtime(1)>=0 && animelemtime(9)<0
value = 0
ignorehitpause = 1

[State 5201, 5] ;Blink white
type = PalFX
trigger1 = Time%6 = 0
trigger1 = time<15
time = 3
add = 128,128,128 ;256,256,256

[State 5201, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1

;Abstract Reordered: dashes from the other Touhou characters
[Statedef 100]
type = S
physics = S
anim = 100
ctrl = 0
sprpriority = 1

[State 100, 2] ;Prevent run from canceling into walk
type = AssertSpecial
trigger1 = 1
flag = NoWalk
flag2 = NoAutoTurn
ignorehitpause = 1

[State 100, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 100,0
persistent = 0

[State 100, Physics]
type = statetypeset
trigger1 = animelemtime(2)=0
physics = N
ignorehitpause = 1

[State 100, Velset]
type = velset
trigger1 = animelemtime(2)=0
x = const(velocity.run.fwd.x)

[State 100, Velset]
type = posadd
trigger1 = animelemtime(2)=[0,1]
x = floor(1.5*const(velocity.run.fwd.x))

[State 100, Jump]
type = ChangeState
trigger1 = animelemtime(2)>1
trigger1 = !AILevel
trigger1 = command = "holdfwd" && command = "holdup"
value = 40

[State 100, Friction]
type = velmul
trigger1 = animelemtime(2)>0
trigger1 = vel x > const(velocity.run.fwd.x)
x = 0.92

[State 100, Friction]
type = velset
trigger1 = animelemtime(2)>0
trigger1 = vel x < const(velocity.run.fwd.x)
x = const(velocity.run.fwd.x)

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 10100
ID = 10100
removeongethit = 1
pos = -4,-50
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1

[State 100, Effect]
type = helper
trigger1 = animelemtime(2)=0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = 32,-50
postype = p1
stateno = 10100
ownpal = 1
facing = 1

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)>=0
trigger1 = time%3=0
trigger1 = random%2=0
anim = 10102
ID = 10102
pos = 10-floor(65.0*random/1000.0),-5-floor(86.0*random/1000.0)
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 100, 4]
type = ChangeState
triggerall = time >= 16
trigger1 = command != "holdfwd"
trigger2 = time >= 70
value = 101

;---------------------------------------------------------------------------
; Dash Skid
[Statedef 101]
type = S
physics = S
anim = 101
sprpriority = 1

[State 100, 2] ;Prevent run from canceling into walk
type = AssertSpecial
trigger1 = 1
flag = NoWalk
flag2 = NoAutoTurn
ignorehitpause = 1

[State 100, 4]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Hop Backwards
[Statedef 105]
type = S
physics = S
ctrl = 0
anim = 105
sprpriority = 1

[State 100, 2] ;Prevent run from canceling into walk
type = AssertSpecial
trigger1 = 1
flag = NoWalk
flag2 = NoAutoTurn
ignorehitpause = 1

[State 105, SCA]
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 8
ignorehitpause = 1

[State 100, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 100,0
persistent = 0

[State 105, STS]
type = statetypeset
trigger1 = animelemtime(2)=0
physics = N
ignorehitpause = 1

[State 105, 1]
type = VelSet
trigger1 = animelemtime(2)=0
x = const(velocity.run.back.x)
y = 0

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 10100
ID = 10100
removeongethit = 1
pos = 9,-53
postype = p1 ;p2,front,back,left,right
facing = -1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1

[State 100, Effect]
type = helper
trigger1 = animelemtime(2)=0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = -29,-55
postype = p1
stateno = 10100
ownpal = 1
facing = -1

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)>=0
trigger1 = time%3=0
trigger1 = random%2=0
anim = 10102
ID = 10102
pos = 55-floor(65.0*random/1000.0),-5-floor(86.0*random/1000.0)
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1
removeongethit = 1

; Abstract Reordered: the backdash is a flat slide (no hop). Hold down to stop it and crouch.
[State 105, AR down cancel stop]
type = VelSet
trigger1 = time >= 2 && command = "holddown"
x = 0

[State 105, AR down cancel]
type = ChangeState
trigger1 = time >= 2 && command = "holddown"
value = 11
ctrl = 1

[State 105, 3]
type = ChangeState
trigger1 = animelemtime(2) >= 8
value = 106

;---------------------------------------------------------------------------
; Hop Backwards (land)
[Statedef 106]
type = S
physics = S
ctrl = 0
anim = 106

[State 106, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 100, 2] ;Prevent run from canceling into walk
type = AssertSpecial
trigger1 = 1
flag = NoWalk
ignorehitpause = 1

[State 106, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 106, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 106, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State 106, 5]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Air Dash Forward
[Statedef 110]
type = A
physics = N
velset = 0,0
ctrl = 0
anim = 110
sprpriority = 1

[State 100, 2] ;Prevent run from canceling into walk
type = AssertSpecial
trigger1 = 1
flag = NoAirGuard
flag2 = noautoturn
ignorehitpause = 1

[State 100, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 100,0
persistent = 0

[State 100, Physics]
type = statetypeset
trigger1 = animelemtime(2)=0
physics = N
ignorehitpause = 1

[State 100, Velset]
type = velset
trigger1 = animelemtime(2)=0
x = const(velocity.run.fwd.x)
y = -2.7

[State 110, Gravity]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.3+0.2*(animelemtime(4)>=0)
ignorehitpause = 1

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 10100
ID = 10100
removeongethit = 1
pos = -4,-50
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1

[State 100, Effect]
type = helper
trigger1 = animelemtime(2)=0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = 32,-53
postype = p1
stateno = 10100
ownpal = 1
facing = 1

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)>=0 && animelemtime(4)<0
trigger1 = time%3=0
trigger1 = random%2=0
anim = 10102
ID = 10102
pos = 10-floor(65.0*random/1000.0),-5-floor(86.0*random/1000.0)
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 105, 3]
type = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= -(vel y)
value = 106

;---------------------------------------------------------------------------
; Air Dash Backwards
[Statedef 115]
type = A
physics = N
ctrl = 0
anim = 115
velset = 0,0
sprpriority = 1

[State 100, 2] ;Prevent run from canceling into walk
type = AssertSpecial
trigger1 = 1
flag = NoAirGuard
flag2 = NoAutoTurn
ignorehitpause = 1

[State 100, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 100,0
persistent = 0

[State 105, 1]
type = VelSet
trigger1 = animelemTime(2)=0
x = const(velocity.run.back.x)
y = -2.7

[State 105, Gravity]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.3+0.2*(animelemtime(5)>=0)
ignorehitpause = 1

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 10100
ID = 10100
removeongethit = 1
pos = 9,-53
postype = p1 ;p2,front,back,left,right
facing = -1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1

[State 100, Effect]
type = helper
trigger1 = animelemtime(2)=0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = -29,-55
postype = p1
stateno = 10100
ownpal = 1
facing = -1

[State 100, Explod]
type = Explod
trigger1 = animelemtime(2)>=0 && animelemtime(5)<0
trigger1 = time%3=0
trigger1 = random%2=0
anim = 10102
ID = 10102
pos = 55-floor(65.0*random/1000.0),-5-floor(86.0*random/1000.0)
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 105, 3]
type = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= -(vel y)
value = 106

;---------------------------------------------------------------------------
; GUARD (start)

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

[State 7750, Voice v7]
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

[State 7751, Voice v7]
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
