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
