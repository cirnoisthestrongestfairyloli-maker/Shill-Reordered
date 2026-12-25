;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2000
ctrl = 0
sprpriority = 1
facep2=1

[State 800, CS]
type = changestate
trigger1 = numtarget(2000)
trigger1 = movehit
value = 2001
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 40
darken = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 2000,0
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 220,0
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 0,1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = animelemtime(7)<0;time=0
value = SCA,AA,AP,AT
time = 1;42
ignorehitpause = 1 
;persistent = 

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(6)>=0 && animelemtime(7)<0
trigger1 = var(30)=0 ;Throw Limited
trigger1 = !((enemynear(0),stateno=[350,351]) && (p2movetype=H))
attr = S,HT
hitflag = M-
guardflag = 
fall.animtype = Diagup
priority = 7,Miss
damage = 0,0
pausetime = 0,0
sparkno = -1
hitsound = -1
yaccel = 0.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p1facing = 1
p2facing = 1
id = 2000
numhits = 0

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(6)>=0 && animelemtime(7)<0
trigger1 = ((enemynear(0),stateno=[350,351]) && (p2movetype=H))
attr = S,HT
hitflag = MAF
guardflag = 
fall.animtype = Diagup
priority = 7,Miss
damage = 0,0
pausetime = 0,0
sparkno = -1
hitsound = -1
yaccel = 0.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p1facing = 1
p2facing = 1
id = 2000
numhits = 0

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 2000, Land]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2001]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2001+floor(0*(fvar(8):=1.0))
ctrl = 0
sprpriority = 1

[State 1001, ST]
type = targetstate
trigger1 = time = 0
id = 2000
value = 2050

[State 1001, TB]
type = TargetBind
trigger1 = time = 0
id = 2000
pos = 25,0

[State 1001, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 0, Width]
type = Width
trigger1 = animelemtime(3)<0
edge = 44,0
ignorehitpause=1

[State 0, Width]
type = Width
trigger1 = animelemtime(3)>=0
edge = 60,0
ignorehitpause=1

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 800,0
channel = 0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1,0
channel = 3

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(2)=0
id = 2000
value = 2051

[State 1001, TB]
type = TargetBind
trigger1 = animelemtime(2)=0
id = 2000
pos = 30,-17

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1,2
channel = 3

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = animelemtime(3)=0
value = ceil((-ceil(30.0*fvar(11)))*0.91)
ID = 2000
kill = 0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(5)=0||animelemtime(7)=0
value = 1,6
channel = 3

[State 1001, TB]
type = TargetBind
trigger1 = animelemtime(3)>=0
id = 2000
pos = 35,0

[STate 2001, VS]
type = velset
trigger1 = animelemtime(3)>=0
x = 3.5

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)>=0
trigger1 = (fvar(8):=0.5+0.05*floor(21.0*random/1000.0))||1
persistent = 10
anim = 22000+(random%3)
ID = 22000
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = fvar(8),fvar(8)
sprpriority = -1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = time<180
value = 1
movecamera = 1,1
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = time>=180
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 2001, CS]
type = changestate
triggerall = time >= 48
trigger1 = frontedgebodydist < 10
trigger2 = numtarget(2000)
trigger2 = target(2000),backedgebodydist < 10
value = 2002

;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2002]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2002
ctrl = 0
sprpriority = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = animelemtime(5)<0
flag = timerfreeze
ignorehitpause = 1

[State 2002, TLA]
type = targetlifeadd
trigger1 = time = 0
value = ceil((-ceil(290.0*fvar(11))+0*floor(var(4):=1))*0.91)
id = 2000
ignorehitpause = 1

[State 2002, TLA]
type = targetpoweradd
trigger1 = time = 0
value = 375
id = 2000
ignorehitpause = 1

[State 2002, PSND]
type = playsnd
trigger1 = time = 0
channel = 3
value = 1,8

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 0
time = 40
freq = 120
ampl = -4
;phase = 90
;ignorehitpause = 
;persistent = 

[State 2000, PSND]
type = playsnd
trigger1 = time = 6
value = 2000,1
channel = 0

[State 1001, ST]
type = targetstate
trigger1 = time = 0
id = 2000
value = 2052

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 8020+(random%2)
ID = 8000
pos = 35,0
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 2002, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
statetype = A
movetype = I
physics = N

[State 2002, VS]
type = velset
trigger1 = animelemtime(5)=0
x = -4
y = -3

[State 2002, Grav]
type = veladd
trigger1 = animelemtime(5)>0
y = 0.5

[State 2002, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 2003

;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2003]
type = S
movetype = I
physics = S
velset = 0,0
anim = 1012
ctrl = 0
sprpriority = 1

[State -3, Landing Sound]
type = PlaySnd
trigger1 = Time = 0
value = s40,0

[State 2003, PS]
type = posset
trigger1 = time = 0
y = 0

[State 2003, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2050]
type = S
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2050

;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2051]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2051

;---------------------------------------------------------------------------
; Flower "Reflowering of Gensokyo"
[Statedef 2052]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2052

[State 2052, SS]
type = selfstate
trigger1 = time>=120
value = ifelse(alive,5120,5150)

;---------------------------------------------------------------------------
; Fantasy "Beauty of Nature"
[Statedef 2100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2100+0*floor(var(57):=0)
ctrl = 0
sprpriority = 1
facep2=1

[State 2000, IKEMEN BUGFIX]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 1200, Cancel Proration]
type = varset
trigger1 = time = 0
trigger1 = fvar(10)<1.0
fvar(10) = fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 40
darken = 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1200,1
channel = 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(5)=0;
value = 210,0
channel = 0
[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(10)=0
value = 220,0
channel = 0
[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(15)=0
value = 800,0
channel = 0
[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(20)=0
value = 2100,0
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(5)=0||animelemtime(10)=0||animelemtime(15)=0||animelemtime(20)=0||animelemtime(26)=0
value = 0,1

[State 2100, VS]
type = velset
trigger1 = animelemtime(5)=0||animelemtime(26)=0
x = 6.0

[State 2100, PA]
type = posadd
trigger1 = animelemtime(5)=0||animelemtime(20)=0
x = 15
[State 2100, PA]
type = posadd
trigger1 = animelemtime(10)=0||animelemtime(26)=0
x = 12
[State 2100, PA]
type = posadd
trigger1 = animelemtime(15)=0
x = 23

[State 2100, MHR]
type = movehitreset
trigger1 = animelemtime(6)=0||animelemtime(11)=0||animelemtime(16)=0||animelemtime(21)=0||animelemtime(27)=0

[State 1200, HITDEF]
type = HitDef
triggerall = movecontact = 0 && movereversed=0
trigger1 = animelemno(0)=6||animelemno(0)=11||animelemno(0)=16||animelemno(0)=21
attr = S,HA
animtype = heavy
damage = ceil(46*(fvar(11)/cond(var(57)=2,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),8
priority = 4,hit
hitflag = MAF
guardflag = M
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -20,-52
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.slidetime = 30+3*((var(42)=1))
ground.hittime = 30+3*((var(42)=1))
air.hittime = 30+3*((var(42)=1))
guard.hittime = 30
guard.slidetime = 30
ground.velocity = -3.0
air.velocity = -3.0,0.0
getpower = 0,0
givepower = 60,60
yaccel = 0.5
fall = 0
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
forcenofall = 1
id = 2100

[State 0, TargetState]
type = TargetState
triggerall = NumTarget(2100)
trigger1 = movehit=[1,2]
trigger1 = target(2100),statetype = A
trigger1 = target(2100),stateno!=2150
value = 2150
ID = 2100
;ignorehitpause = 
;persistent = 

[State 1200, HITDEF]
type = HitDef
trigger1 = animelemno(0)=27
trigger1 = !movecontact && !movereversed
attr = S,HA
animtype = diagup
damage = ceil(125*(fvar(11)/cond(var(57)=2,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),22
priority = 4,hit
hitflag = MAF
guardflag = M
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-101
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.slidetime = 28+3*((var(42)=1))
ground.hittime = 28+3*((var(42)=1))
air.hittime = 28+3*((var(42)=1))
guard.hittime = 15
guard.slidetime = 15
ground.velocity = -1.0,-10.0
air.velocity = -1.0,-10.0
getpower = 0,0
givepower = 60,60
yaccel = 0.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 2101

[State 220, First Combo Hit]
type = varset
triggerall = var(57)=0
trigger1 = numtarget(2100)
trigger1 = target(2100),gethitvar(hitcount)=1
trigger2 = numtarget(2101)
trigger2 = target(2101),gethitvar(hitcount)=1
var(57) = 2;Change index
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(6)>=0 && animelemtime(7)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(11)>=0 && animelemtime(12)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(16)>=0 && animelemtime(17)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(21)>=0 && animelemtime(22)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(27)>=0 && animelemtime(28)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.75*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 2100, Hard Knockdown]
type = TargetState
trigger1 = animelemtime(27)>=0
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2101
ignorehitpause = 1

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(28)=0
trigger2 = animelemtime(27)>=0 && (movecontact||movereversed)
movetype = I
ignorehitpause = 1
persistent=0

[State 2000, VS]
type = varset
trigger1 = animelemtime(28)>=0
trigger1 = movecontact
var(1)=1

[State 2000, Land]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;------------------------------
; Beauty of Nature Snap P2
[Statedef 2150]
type = A
movetype = H
physics = N
velset = -3,0

[State 2150, PS]
type = posset
trigger1 = time = 0
y = 0

[State 2150, Fake Friction]
type = velmul
trigger1 = time
x = 0.85

[State 2150, SS]
type = changestate
trigger1 = 1
value = 2151;5000

;---------------------------------------------------------------------------
; Stand get-hit (shaking)
[Statedef 2151]
type = A
movetype = H
physics = N
velset = 0,0

[State 5000, 1] ;Anim for HIT_LIGHT to HIT_HARD
type = ChangeAnim
trigger1 = Time = 0
trigger1 = GetHitVar(animtype) != [3,5]
value = ifelse((GetHitVar(groundtype) = 1),5000,5010) + GetHitVar(animtype)

[State 5000, 2] ;Anim for HIT_BACK
type = ChangeAnim
trigger1 = Time = 0
trigger1 = GetHitVar(animtype) = [3,5]
value = 5030

[State 5000, 3] ;Anim for HIT_UP/HIT_DIAGUP (only if it exists)
type = ChangeAnim
trigger1 = Time = 0
trigger1 = (GetHitVar(animtype) = [4,5]) && (SelfAnimExist(5047 + GetHitVar(animtype)))
value = 5047 + GetHitVar(animtype) ;5051 - 4 + type

[State 5000, 4] ;Freeze anim
type = ChangeAnim
trigger1 = Time > 0
value = anim

[State 5000, 5] ;State type gets set to aerial if getting hit up
type = StateTypeSet
trigger1 = Time = 0
trigger1 = GetHitVar(yvel) != 0 || GetHitVar(fall)
trigger2 = Pos Y != 0
statetype = a

[State 5000, FFB Light]
type = ForceFeedback
trigger1 = anim = 5000
trigger2 = anim = 5010
persistent = 0
time = 6
waveform = square

[State 5000, FFB Medium]
type = ForceFeedback
trigger1 = anim = 5001
trigger2 = anim = 5011
persistent = 0
time = 8
waveform = sinesquare
ampl = 110,-1,-.3

[State 5000, FFB Hard]
type = ForceFeedback
trigger1 = anim = 5012
trigger2 = anim = 5002
trigger3 = anim = 5030
persistent = 0
time = 15
waveform = sinesquare
ampl = 140

[State 5000, 6]
type = ChangeState
trigger1 = HitShakeOver
trigger1 = GetHitVar(yvel) = 0 && !GetHitVar(fall)
value = 5001 ;Stand get-hit (knocked back)

[State 5000, 7]
type = ChangeState
trigger1 = HitShakeOver
value = 5030

;---------------------------------------------------------------------------
; "True Master Spark"
[Statedef 4000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4000
ctrl = 0
sprpriority = 1
facep2=1

[State 800, CS]
type = changestate
trigger1 = numtarget(4000)
trigger1 = movehit
value = 4001
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 60
supermovetime = 60

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 3999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 60
supermovetime = 60

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = S4,2
p2defmul = 1
poweradd = -5000
unhittable = 1
movetime = 60
darken = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 4000,0
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(11)=0
value = 0,1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 62
ignorehitpause = 1 

[State 4000, Version Set]
type = varset
trigger1 = animelemtime(12)<0
fvar(20) = cond(((enemynear(0),stateno=[350,351]) && (p2movetype=H)),0.7,1.0)

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(11)>=0 && animelemtime(12)<0
trigger1 = var(30)=0 ;Throw Limited
trigger1 = !((enemynear(0),stateno=[350,351]) && (p2movetype=H))
attr = S,HT
hitflag = M-
guardflag = 
fall.animtype = Diagup
priority = 7,Miss
damage = 0,0
pausetime = 0,0
sparkno = -1
hitsound = -1
yaccel = 0.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p1facing = 1
p2facing = 1
id = 4000
numhits = 0

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(11)>=0 && animelemtime(12)<0
trigger1 = ((enemynear(0),stateno=[350,351]) && (p2movetype=H))
attr = S,HT
hitflag = MAF
guardflag = 
fall.animtype = Diagup
priority = 7,Miss
damage = 0,0
pausetime = 0,0
sparkno = -1
hitsound = -1
yaccel = 0.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p1facing = 1
p2facing = 1
id = 4000
numhits = 0

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(12)=0
trigger2 = movecontact||movereversed
movetype = I
persistent = 0
ignorehitpause = 1

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 2000, Land]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; "Original Master Spark"
[Statedef 4001]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4001+0*(var(4):=1)
ctrl = 0
sprpriority = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 1001, ST]
type = targetstate
trigger1 = time = 0
id = 4000
value = 4050

[State 1001, TB]
type = TargetBind
trigger1 = time = 0
id = 4000
pos = 25,0

[State 0, Width]
type = Width
trigger1 = 1
edge = 80,0
ignorehitpause = 1

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 220,0
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 0,1

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1,10

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = animelemtime(3)=0
value = ceil((-ceil(20.0*fvar(20)))*0.91)
ID = 4000
kill = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 8020+(random%2)
ID = 8000
pos = 33,-90
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(3)=0
id = 4000
value = 4051

[State 4001, CS]
type = changestate
trigger1 = animelemtime(5)=0
value = 4002

;---------------------------------------------------------------------------
; "Original Master Spark"
[Statedef 4002]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4002+floor(0*(fvar(7):=1.0))
ctrl = 0
sprpriority = 1

[State 4002, AS]
type = Angleset
trigger1 = 1
value = 0

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
flag3 = globalnoshadow
ignorehitpause = 1

[State 0, EnvColor]
type = EnvColor
trigger1 = 1
value = 0,0,0
under = 1

[State 4002, ASS]
type = assertspecial
trigger1 = 1
flag = nofg
flag2 = nobg
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 4000,1
channel = 0

[State 4000, Effect]
type = helper
trigger1 = animelemtime(6)=0
helpertype = normal
name = "MasterSparkCharge"
ID = 24000
pos = 82,-61
postype = p1
stateno = 24000
ownpal = 1
facing = 1

[State 2000, PSND]
type = playsnd
trigger1 = time=120
value = 4000,2
channel = 0
[State 2000, PSND]
type = playsnd
trigger1 = time=120
value = 4000,2
channel = 1

[State 4002, VS]
type = velset
trigger1 = animelemtime(6)>=0
trigger1 = fvar(7)>0.25
x = -5.5*fvar(7)

[State 4002, Scale]
type = angledraw
trigger1 = animelemtime(6)>=0
scale = fvar(7),fvar(7)
ignorehitpause = 1

[State 4002, VM]
type = varset
trigger1 = animelemtime(6)>0
trigger1 = fvar(7)>0.25
fvar(7)=fvar(7)*0.98

[State 4002, VM]
type = varset
trigger1 = animelemtime(6)>0
trigger1 = fvar(7)<0.25
fvar(7)=0.25

[State 4002, VS]
type = velset
trigger1 = animelemtime(6)>=0
trigger1 = fvar(7)<=0.25
x = 0

[State 1001, ST]
type = targetstate
trigger1 = fvar(7)<=0.25
id = 4000
value = 4052
persistent = 0

[State 1001, ST]
type = targetbind
trigger1 = fvar(7)<=0.25
id = 4000
pos = 240,-300
persistent = 0

[State 4002, CS]
type = changestate
trigger1 = time>=144
value = 4003

;---------------------------------------------------------------------------
; "Original Master Spark"
[Statedef 4003]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4003
ctrl = 0
sprpriority = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = time=0
time = 300
freq = 120
ampl = -8

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
flag3 = globalnoshadow
ignorehitpause = 1

[State 0, EnvColor]
type = EnvColor
trigger1 = 1
value = 0,0,0
under = 1

[State 4002, ASS]
type = assertspecial
trigger1 = 1
flag = nofg
flag2 = nobg
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 4002, Scale]
type = angledraw
trigger1 = time
scale = 0.25,0.25
ignorehitpause = 1

[State 4002, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,11
channel=5
[State 4002, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,12
channel=6
[State 4002, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,12
channel=4

[State 1001, ST]
type = targetstate
trigger1 = time=0
id = 4000
value = 4053
persistent = 0

[State 1001, ST]
type = targetbind
trigger1 = time=0
id = 4000
pos = 240,0
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 24001
ID = 24001
pos = floor(20*0.25),ceil(-61.0*0.25)
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -1
scale = 2.0,3.0
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 4003, HitAdd]
type = targetlifeadd
trigger1 = time<=300
persistent = 5
id = 4000
value = ceil((-ceil(10.0*fvar(20)))*0.91);-10
kill=ifelse(time=300,1,0)

[State 4003, HitAdd]
type = targetpoweradd
trigger1 = time<=300
persistent = 5
id = 4000
value = 12

[State 4003, HitAdd]
type = HitAdd
trigger1 = time<=300
persistent = 5
value = 1
;ignorehitpause = 
;persistent = 

[State 0, Explod]
type = Explod
trigger1 = time<=300
persistent = 5
anim = 8020+(random%2)
ID = 8000
pos = -20+floor(41.0*random/1000.0),-32+floor(41.0*random/1000.0)
postype = p2
facing = 1
removetime = -2
scale = 2.0,2.0
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 4003, APFX]
type = allpalfx
trigger1 = time>=290 && time<306
time = 1
add = floor(256.0*(time-290)/16.0),floor(256.0*(time-290)/16.0),floor(256.0*(time-290)/16.0)

[State 4003, APFX]
type = allpalfx
trigger1 = time>=306
time = 1
add = 256,256,256

[State 4003, CS]
type = changestate
trigger1 = time>=336;366+240
value = 4004

;---------------------------------------------------------------------------
; "Original Master Spark"
[Statedef 4004]
type = S
movetype = I
physics = S
velset = 0,0
ctrl = 0+floor(0*(fvar(10):=0.4*cond(fvar(10)>=1.0,(fvar(30)),1.0)))
sprpriority = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = time=0
id = 24001
;ignorehitpause = 
;persistent = 

[State 4004, PS]
type = posset
trigger1 = time = 0
x = -80*facing
y = 0

[State 1001, ST]
type = targetstate
trigger1 = time=0
id = 4000
value = 4054
persistent = 0

[State 1001, ST]
type = targetbind
trigger1 = time=0
id = 4000
pos = 200,-400
persistent = 0

[State 4003, APFX]
type = allpalfx
trigger1 = time<16
time = 1
add = 256-floor(256.0*time/16.0),256-floor(256.0*time/16.0),256-floor(256.0*time/16.0)

[State 4004, CA]
type = changeanim
trigger1 = anim!=4004
trigger1 = target(4000),stateno = 6100
value = 4004

[State 4004, CS]
type = changestate
trigger1 = anim = 4004
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Masterspark FX
[Statedef 24000]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24000
ctrl = 0
sprpriority = 5

[State 24000, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,10

[State 24000, VS]
type = varset
trigger1 = 1
fvar(0) = root,fvar(7)

[State 24000, BTR]
type = bindtoroot
trigger1 = 1
pos = floor(82.0*fvar(0)),ceil(-61.0*fvar(0))
ignorehitpause = 1

[State 24000, Scale]
type = angledraw
trigger1 = 1
scale = 3.0*fvar(0)*ifelse(time<16,0.1+(0.9*time/16.0),1.0),3.0*fvar(0)*ifelse(time<16,0.1+(0.9*time/16.0),1.0)
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Zeeky]
type = destroyself
trigger1 = root,stateno = 4004

;---------------------------------------------------------------------------
; Masterspark Hit State
[Statedef 4050]
type = S
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2050

;---------------------------------------------------------------------------
; MasterSpark Hitstate
[Statedef 4051]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 4051

[State 4051, VS]
type = velset
trigger1 = animelemtime(6)>=0
x = -4
y = -20

;---------------------------------------------------------------------------
; MasterSpark Hitstate
[Statedef 4052]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 4052

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = 0
scale = 0.25,0.25
ignorehitpause = 1

[State 4051, VS]
type = velset
trigger1 = time=0
x = 0
y = 3;2

[State 4051, VS]
type = veladd
trigger1 = 1
x = 0
y = 0.135;125

;---------------------------------------------------------------------------
; MasterSpark Hitstate
[Statedef 4053]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 0, AngleDraw]
type = AngleDraw
trigger1 = time
value = 0
scale = 0.25,0.25
ignorehitpause = 1

;---------------------------------------------------------------------------
; MasterSpark Hitstate
[Statedef 4054]
type = A
movetype = H
physics = N
velset = 0,20
ctrl = 0
sprpriority = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 0, AngleDraw]
type = veladd
trigger1 = 1
y = 0.5

[State 4054, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 6100

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4100
ctrl = 0
sprpriority = 1
facep2=1

[State 1200, CS]
type = changestate
trigger1 = movehit
trigger1 = numtarget(4100)
value = 4110
ignorehitpause = 1
persistent = 0

[State 2000, IKEMEN BUGFIX]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 49
ignorehitpause = 1

[State 1200, Cancel Proration]
type = varset
trigger1 = time = 0
trigger1 = fvar(10)<1.0
fvar(10) = fvar(10)*0.925

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 4100,0
channel = 0

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 3999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,2
p2defmul = 1
poweradd = -3000
unhittable = 1
movetime = 40
darken = 0

[State 4100, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
statetype = A
physics = N

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 220,0
channel = 0

[State 1200, 1]
type = HitDef
trigger1 = animelemtime(5)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = A,HT
damage = 0,20
animtype = Heavy
guardflag =
hitflag = AF
priority = 7,Hit
pausetime = 0,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-51
hitsound = s1,0
guardsound = s2,0
ground.type = High
ground.slidetime = 21+3*(var(42))
ground.hittime = 21+3*(var(42))
air.hittime = 21+3*(var(42))
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -4.0
air.type = High
air.velocity = -4.0,-6.0
getpower = 0,0
givepower = 0,0
kill = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
air.fall = 1
fall.recover = 0
p2facing = 1
ID = 4100

[State 4100, STS]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause=1
persistent = 0

[State 4100, VS]
type = velset
trigger1 = animelemtime(5)=0
x = 3.0
y = -7.0

[State 4100, Grav]
type = veladd
trigger1 = animelemtime(5)>0
y = 0.5

[State 4100, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 4101

;---------------------------------------------------------------------------
; "Twin Spark" Landing
[Statedef 4101]
type = S
movetype = I
physics = S
velset = 0,0
anim = 4101
ctrl = 0
sprpriority = 1

[State 4101, PS]
type = posset
trigger1 = time = 0
y = 0

[State 4101, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 4101, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4110]
type = A
movetype = A
physics = N
velset = 0,0
anim = 4110
ctrl = 0
sprpriority = 1

[State 0, Width]
type = Width
trigger1 = 1
edge = 70,0
ignorehitpause = 1
;persistent = 

[State 4110, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(4100)
value = 4150

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(2)<0
id = 4100
pos = 44,0

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(2)>=0
id = 4100
pos = 50,-25

[State 4110, VS]
type = velset
trigger1 = animelemtime(2)=0
x = 3.0
y = -3.0

[State 4110, Grav]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.5

[State 4110, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= (-vel y)
value = 4111

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4111]
type = S
movetype = A
physics = N
velset = 0,0
anim = 4111
ctrl = 0
sprpriority = 1

[State 4111, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

[State 0, Width]
type = Width
trigger1 = 1
edge = 70,0
ignorehitpause = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(4100)
value = 4151

[State 1201, TS]
type = targetbind
trigger1 = time=0
id = 4100
pos = 15,0

[State 4111, PSND]
type = playsnd
trigger1 = time = 0
value = 1,8

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 0
time = 30
freq = 60
ampl = -4
;phase = 90
;ignorehitpause = 
;persistent = 

[State 4112, CS]
type = changestate
trigger1 = time >= 60
value = 4112

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4112]
type = A
movetype = A
physics = N
velset = 0,0
anim = 1011
ctrl = 0
sprpriority = 1

[State 4112, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 1002, VS]
type = velset
trigger1 = time = 0
x = -1
y = -4

[State 1002, Grav]
type = veladd
trigger1 = time
y = 0.5

[State 1002, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 4113

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4113]
type = S
movetype = A
physics = N
velset = 0,0
anim = 4112
ctrl = 0
sprpriority = 1

[State 4113, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 4100,1
channel = 0

[State 0, Width]
type = Width
trigger1 = 1
edge = 70,0
ignorehitpause = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State 4000, Effect]
type = helper
trigger1 = animelemtime(4)=0
trigger1 = (var(10):=floor(p2dist x))||1
helpertype = normal
name = "Yuuka Clone"
ID = 24100
pos = 0,0
postype = p1
stateno = 24100
ownpal = 1
facing = 1

[State 4113, CS]
type = changestate
trigger1 = animtime = 0
value = 4114

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4114]
type = A
movetype = A
physics = N
velset = 0,0
anim = 1011
ctrl = 0
sprpriority = 1

[State 4114, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 2000, PSND]
type = playsnd
trigger1 = !ishelper
trigger1 = animelemtime(1)=0
value = 4100,2
channel = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = ishelper
value = 0
movecamera = 1,1
;ignorehitpause = 
;persistent = 

[State 4114, VS]
type = velset
trigger1 = time = 0
x = -5
y = -9

[State 4114, VS]
type = veladd
trigger1 = vel y < 0
y = 0.5

[State 4114, VS]
type = changestate
trigger1 = vel y >= 0
value = 4115

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4115]
type = A
movetype = A
physics = N
velset = 0,0
anim = 4113
ctrl = 0
sprpriority = 1

[State 4115, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 0, ScreenBound]
type = ScreenBound
trigger1 = ishelper
value = 0
movecamera = 1,1
;ignorehitpause = 
;persistent = 

[State 4000, Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "MasterSparkCharge"
ID = 24101
pos = 82,-61
postype = p1
stateno = 24101
ownpal = 1
facing = 1

[State 2000, PSND]
type = playsnd
trigger1 = !ishelper
trigger1 = time=30
value = 4000,3
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = ishelper
trigger1 = time=100
value = 4000,4
channel = 1

[State 4000, Effect]
type = helper
trigger1 = !ishelper
trigger1 = time=60
trigger2 = ishelper
trigger2 = time=120
helpertype = normal
name = "MasterSpark"
ID = 24102
pos = 82,-61
postype = p1
stateno = 24102
ownpal = 1
facing = 1

[State 0, Explod]
type = Explod
trigger1 = time>=60
persistent = 5
anim = 8020+(random%2)
ID = 8000
pos = -20+floor(41.0*random/1000.0),-20-floor(41.0*random/1000.0)
postype = p2
facing = 1
removetime = -2
scale = 1.0,1.0
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = !ishelper
trigger1 = time>=60
persistent=6
value = ceil((-8-8*(time>=120))*0.91)
ID = 4100
kill = 1

[State 0, TargetLifeAdd]
type = hitAdd
trigger1 = !ishelper
trigger1 = time>=60
persistent=6
value = 1+1*(time>=120)

[State 0, TargetLifeAdd]
type = targetpoweradd
trigger1 = !ishelper
trigger1 = time>=60
persistent=6
value = 10+10*(time>=120)

[State 4116, CS]
type = changestate
trigger1 = !ishelper
trigger1 = time >= 270
value = 4116

[State 4116, CS]
type = changestate
trigger1 = ishelper
trigger1 = root,stateno != 4115
value = 24110

;---------------------------------------------------------------------------
; "Twin Spark"
[Statedef 4116]
type = A
movetype = I
physics = N
velset = 0,0
;anim = 4114
ctrl = 0
sprpriority = 1+floor(0*(fvar(10):=fvar(10)*0.4*cond(fvar(10)>=1.0,(fvar(30)),1.0)))

[State 4116, Timer Freeze]
type = assertspecial
trigger1 = 1
flag = timerfreeze

[State 4116, CA]
type = changeanim
trigger1 = time >= 29
trigger1 = anim != 4114
value = 4114

[State 4116, VA]
type = veladd
trigger1 = anim = 4114
trigger1 = time
y = 0.5

[State 4116, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 4117

;---------------------------------------------------------------------------
; Twin Spark Land
[Statedef 4117]
type = S
movetype = I
physics = S
velset = 0,0
anim = 1012
ctrl = 0
sprpriority = 1

[State 4117, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 4117, TS]
type = targetstate
trigger1 = time = 0
value = 4152

[State 2003, PS]
type = posset
trigger1 = time = 0
y = 0

[State 2003, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
[Statedef 24100]
type = S
movetype = A
physics = N
velset = 0,0
anim = 1998
sprpriority = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = ishelper
value = 0
movecamera = 1,1
;ignorehitpause = 
;persistent = 

[State 24100, PSND]
type = playsnd
trigger1 = time = 0
value = 4100,10

[State 24100, VS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 4111, PS]
type = Changeanim
trigger1 = time = 0
value = 4112
elem = 4

[State 24100, VS]
type = velset
trigger1 = time = 0
x = 2.0*var(10)/8.0

[State 24100, T]
type = turn
trigger1 = time = 4

[State 24100, VS]
type = velset
trigger1 = time = 8
x = 0

[State 4113, CS]
type = changestate
trigger1 = animtime = 0
value = 4114

;---------------------------------------------------------------------------
[Statedef 24110]
type = A
movetype = I
physics = N
velset = 0,0
sprpriority = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24110, Scale]
type = angledraw
trigger1 = 1
scale = 1.0-(1.0*time/16.0),1.0+(1.0*time/16.0)

[State 24110, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),floor(256.0*time/16.0)
ignorehitpause = 1

[State 24110, Zeeky]
type = destroyself
trigger1 = time>=16

;---------------------------------------------------------------------------
; Twinspark FX
[Statedef 24101]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24000
ctrl = 0
sprpriority = 5

[State 24000, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,10

[State 24000, BTR]
type = bindtoparent
trigger1 = 1
pos = 44,-22
ignorehitpause = 1

[State 24000, Scale]
type = angledraw
trigger1 = 1
scale = 1.5*ifelse(time<16,0.1+(0.9*time/16.0),1.0),1.5*ifelse(time<16,0.1+(0.9*time/16.0),1.0)
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Zeeky]
type = destroyself
trigger1 = root,stateno != 4115

;---------------------------------------------------------------------------
; Twinspark FX
[Statedef 24102]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24001
ctrl = 0
sprpriority = 5

[State 0, EnvShake]
type = EnvShake
trigger1 = time=0
time = 180
freq = 60
ampl = -4

[State 4002, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,11
channel=5
[State 4002, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,12
channel=6
[State 4002, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,12
channel=4

[State 24000, BTR]
type = bindtoparent
trigger1 = 1
pos = 44,-22
ignorehitpause = 1

[State 2400, AD]
type = angledraw
trigger1 = 1
value = -45
scale = 1.5,1.0
ignorehitpause = 1

[State 24102, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24102, TR]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24103, CS]
type = changestate
trigger1 = root,stateno != 4115
value = 24103

;---------------------------------------------------------------------------
; Twinspark FX
[Statedef 24103]
type = A
movetype = I
physics = N
velset = 2.5*cos(-60.0*pi/180.0),-2.5*sin(-60.0*pi/180.0)
ctrl = 0
sprpriority = 5

[State 24001, VA]
type = veladd
trigger1 = time
x = 0.25*cos(-60.0*pi/180.0)
y = -0.25*sin(-60.0*pi/180.0)

[State 24102, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24102, TR]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 2400, AD]
type = angledraw
trigger1 = time
value = -45
scale = 1.5,1.0*(0.85**time)
ignorehitpause = 1

[State 24001, Zeeky]
type = destroyself
trigger1 = time >= 29

;---------------------------------------------------------------------------
; Twin Spark Hitstate
[Statedef 4150]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 4150, CA2]
type = changeanim2
trigger1 = time = 0
value = 4150

;---------------------------------------------------------------------------
; Twin Spark Hitstate
[Statedef 4151]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 4150, CA2]
type = changeanim2
trigger1 = time = 0
value = 4151

;---------------------------------------------------------------------------
; Twin Spark Hitstate
[Statedef 4152]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 4150, CA2]
type = selfstate
trigger1 = time = 0
value = ifelse(alive,5120,5150)