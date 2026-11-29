;---------------------------------------------------------------------------
; Omnidirectional Demon Binding Circle
[Statedef 2000]
type = S
movetype = A
physics = S
ctrl = 0
velset = 0,0
anim = 2000+0*floor(var(57):=0)
sprpriority = 1
facep2 = 1

[State 200, SuperCancel Damage Dampen]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10) = fvar(10)*0.925
ignorehitpause = 1
persistent = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(7)=30
value = 2000,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(9)=0
value = 425,0
channel = 0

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
pausemovetime = 60
supermovetime = 60

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
darken = 0
movetime = 60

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

[State 2000, Startup Invul]
type = nothitby
trigger1 = time = 0
value = SCA
time = 75

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(10)=0
value = 2000,2
channel = 7

[State 2000, Circle]
type = helper
trigger1 = animelemtime(10)=0
helpertype = normal
name = "Binding Circle"
ID = 22000
pos = 0,0
postype = p1
stateno = 22000
ownpal = 1
facing = 1
size.xscale = 2.0
size.yscale = 2.0
pausemovetime = 60
supermovetime = 60

[State 1110, MHR]
type = movehitreset
trigger1 = animelemtime(12)=0||animelemtime(13)=0||animelemtime(14)=0||animelemtime(15)=0||animelemtime(16)=0
trigger2 = animelemtime(17)=0||animelemtime(18)=0||animelemtime(19)=0||animelemtime(20)=0||animelemtime(21)=0

[State 200, 1]
type = HitDef
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(11)=0||animelemtime(12)=0||animelemtime(13)=0||animelemtime(14)=0||animelemtime(15)=0
trigger2 = animelemtime(16)=0||animelemtime(17)=0||animelemtime(18)=0||animelemtime(19)=0||animelemtime(20)=0
trigger3 = animelemtime(21)=0
attr = S,HA
damage = ceil(35*(fvar(11)/cond(var(57)=5,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),5                   ;Damage that move inflicts, guard damage
animtype = Hard
guardflag = M
hitflag = MAFD
priority = 4,Hit
pausetime = 0,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50+floor(p2dist y)
hitsound = s1,7
guardsound = s2,0
ground.type = High
ground.slidetime = 26+3*((var(42)=1))
ground.hittime = 26+3*((var(42)=1))
air.hittime = 26+3*((var(42)=1))
ground.velocity = -0.6,-10
airguard.velocity = -2,-3
air.type = High
air.velocity = -0.6,-10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
getpower = 0,0
givepower = 30,30
yaccel = 0.5
p2facing = 1
fall = 1
fall.recover = 0
id = 2000

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(2000)
trigger1 = target(2000),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 5;Change index
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype= A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2000
ignorehitpause = 1

[State 21220, PVS]
type = varset
trigger1 = movehit=1
fvar(10) = fvar(10)*0.92*cond(fvar(10)>=1.0,(fvar(30)),1.0)

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(22)>=0
trigger2 = animelemtime(21)>=0 && animelemtime(22)<0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 2000, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------------------------------------------------------
; Demon Bind Circle FX
[Statedef 22000]
type = S
movetype = I
physics = N
anim = 2010
velset = 0,0
sprpriority = 8

[State 2010, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 2010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 2010, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Mul = 256,256,256
ignorehitpause = 1

[State 2010, T]
Type = Trans
Trigger1 = 1
Trans = Add
ignorehitpause = 1

[State 2010, Zeeky]
type = destroyself
trigger1 = root,stateno != 2000

[State 2010, CS]
type = changestate
trigger1 = root,animelemtime(22)=0
value = 22001

;--------------------------------------------------------------------------
; Demon Bind Circle FX
[Statedef 22001]
type = S
movetype = I
physics = N
velset = 0,0
sprpriority = 8

[State 2010, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 2010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 2010, T]
Type = Trans
Trigger1 = 1
Trans = Add
ignorehitpause = 1

[State 2010, Zeeky]
type = destroyself
trigger1 = root,stateno != 2000
trigger2 = time >= 52

[State 2010, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Mul = 256-5*time,256-5*time,256-5*time
ignorehitpause = 1

;--------------------------------------------------------------------------
; Divine Spirit "Fantasy Seal"
[Statedef 2100]
type = U
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 2100+5*(statetype=A)+0*floor(var(57):=0)
sprpriority = 1
facep2 = 1

[State 200, SuperCancel Damage Dampen]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10) = fvar(10)*0.925
ignorehitpause = 1
persistent = 0

[State 2000, IKEMEN BUGFIX]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 60
ignorehitpause = 1

[State 4000, VS]
type = varset
trigger1 = time = 0
var(10)=0

[State 2100, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 2100,0
channel = 0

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
pausemovetime = 60
supermovetime = 60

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

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 60
darken = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(11)=0
persistent = 0
value = 2100,2
channel = 0

[State 4000, PSND]
type = playsnd
trigger1 = animelemtime(11)=0||animelemtime(13)=0||animelemtime(15)=0||animelemtime(17)=0
trigger2 = animelemtime(19)=0||animelemtime(21)=0||animelemtime(23)=0||animelemtime(25)=0
channel = 1
value = 2100,10

[State 2100, VS]
type = varadd
trigger1 = animelemtime(11)=0||animelemtime(13)=0||animelemtime(15)=0||animelemtime(17)=0
trigger2 = animelemtime(19)=0||animelemtime(21)=0||animelemtime(23)=0||animelemtime(25)=0
var(10)=1

[State 2100, Helper]
Type = Helper
trigger1 = animelemtime(11)=0||animelemtime(13)=0||animelemtime(15)=0||animelemtime(17)=0
trigger2 = animelemtime(19)=0||animelemtime(21)=0||animelemtime(23)=0||animelemtime(25)=0
OwnPal = 1
PosType = P1
Pos = 0,-50
ID = 22100
StateNo = 22100
Name = "Fantasy Orb"
size.xscale = 2.0
size.yscale = 2.0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = time>44+70
movetype = I
ignorehitpause = 1
persistent = 0

[State 4002, Grav]
type = veladd
trigger1 = statetype = A
trigger1 = animelemtime(39)>=0
y = 0.5

[State 2100, CS]
type = changestate
trigger1 = statetype != A
trigger1 = animtime = 0
value = 0
ctrl = 1

[State 2100, CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 2101
ctrl = 0

;--------------------------------------------------------------------------
; Fantasy Seal Land
[Statedef 2101]
type = S
movetype = I
physics = S
ctrl = 0
velset = 0,0
anim = 2106
sprpriority = 1
movehitpersist = 1

[State 4001, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 4001, PS]
type = posset
trigger1 = time = 0
y = 0

[State 4001, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Fantasy Seal Orb
[StateDef 22100]
Type = A
MoveType = A
Physics = N
;Anim = 1998;4010
SprPriority = 5

[State 4011, VS]
type = varset
trigger1 = 1
var(3) = 22100

[State 4010, Timer]
type = varadd
trigger1 = time
trigger2 = time = 0
trigger2 = var(0) > 0
var(0) = 1

[State 4010, Set To Root Var]
type = varset
trigger1 = var(0) = 0
var(10) = root,var(10)
ignorehitpause = 1
persistent = 0

[State 4010, CA]
type = changeanim
trigger1 = var(0) = 0
value = 22100+(var(10)%3)
ignorehitpause = 1

[State 4010, VelSet] 
Type = VelSet
Trigger1 = var(0) = 0
X = 5*Cos(Pi*(45.0*Var(10)/180))
Y = -5*Sin(Pi*(45.0*Var(10)/180))

[State 4010, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 4010, HitOverride]
Type = HitOverride
Trigger1 = 1
persistent = 0
Attr = SCA,AA,AP;,AT
Stateno = 22105
time = -1
IgnoreHitPause = 1

[State 4010, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 4010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 4010, AA]
type = angleadd
trigger1 = 1
value = -1

[State 4010, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;[State -2, Counterhit Bonus Damage]
;type = Attackmulset
;trigger1 = 1
;value = ifelse(root,var(42),1.25,1.0)
;ignorehitpause = 1

[State 4012, HitDef]
Type = HitDef
triggerall = var(4) < 1
Triggerall = !MoveContact
trigger1 = prevstateno != 22105
Attr = A,HP
HitFlag = MAFP
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 7,Hit
Damage = ceil(20*(root,fvar(11)/cond(root,var(57)=6,(root,fvar(30)),1))),3;ceil(15*root,fvar(11)),1
GetPower = 0,0
GivePower = 18,18
hitsound = s1,10
guardsound = s2,0
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
PauseTime = 0,15
Ground.Type = High
Ground.SlideTime = 40
Ground.HitTime = 40
air.hittime = 40
Guard.slideTime = 22
Guard.hitTime = 22
Guard.Dist = 50
Ground.Velocity = -8,-9
Guard.Velocity = -6
Air.Velocity = -8,-9
AirGuard.Velocity = -3,-4
yaccel = 0.5
Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
id = 2100

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(2100)
trigger1 = target(2100),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 6;Change index
ignorehitpause = 1
persistent = 0

[State 21220, PVS]
type = parentvarset
trigger1 = movehit=1
fvar(10) = (root,fvar(10))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
persistent = 0
ignorehitpause = 1

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype = A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2100
ignorehitpause = 1

[State 4011, CS]
Type = changestate
trigger1 = movecontact
value = 22105
ignorehitpause = 1

[State 4010, CS]
type = changestate
trigger1 = var(0)>=25
trigger1 = (var(0):=0) || 1
value = 22101

;---------------------------------------------------------------------------
; Fantasy Seal Orb Seeker
[StateDef 22101]
Type = A
MoveType = A
Physics = N
SprPriority = 10
velset = 0,0

[State 4011, VS]
type = varset
trigger1 = 1
var(3) = 22102

[State 4010, AA]
type = angleadd
trigger1 = 1
value = -1

[State 4010, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 4010, Timer]
type = varadd
trigger1 = time
trigger2 = time = 0
trigger2 = var(0) > 0
var(0) = 1

[State 4010, HitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA, AA, AP, AT
IgnoreHitPause = 1

[State 4010, VS]
type = null
trigger1 = numenemy
trigger1 = time = 0
trigger1 = (fvar(0):= (enemynear(0),pos x - pos x) * facing) || 1
trigger1 = (fvar(1):= enemynear(0),pos y - pos y + enemynear(0),const(size.mid.pos.y)) || 1
trigger1 = (fvar(2):=((fvar(0)**2.0)+(fvar(1)**2.0))**0.5) || 1
trigger2 = !numenemy
trigger2 = (fvar(0):=1)||1
trigger2 = (fvar(1):=0)||1
trigger2 = (fvar(2):=(((fvar(0)**2)+(fvar(1)**2))**0.5))||1

[State 4010, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 4010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 4011, CS]
type = changestate
trigger1 = 1
value = 22102

;---------------------------------------------------------------------------
; Fantasy Seal Orb Seeker
[StateDef 22102]
Type = A
MoveType = A
Physics = N
SprPriority = 10
velset = 0,0

[State 22102, Tail]
type = explod
trigger1 = var(0)%2=0
anim = 22110+(var(10)%3)
id = 22110
pos = 0,0
postype = p1
scale = 1.0,1.0
sprpriority = 5
ownpal = 0
ignorehitpause = 1

[State 4010, VS]
type = null
trigger1 = numenemy
trigger1 = var(0)<20;time = 0
trigger1 = (fvar(0):= (enemynear(0),pos x - pos x) * facing) || 1
trigger1 = (fvar(1):= enemynear(0),pos y - pos y + enemynear(0),const(size.mid.pos.y)) || 1
trigger1 = (fvar(2):=((fvar(0)**2.0)+(fvar(1)**2.0))**0.5) || 1
trigger2 = !numenemy
trigger2 = (fvar(0):=1)||1
trigger2 = (fvar(1):=0)||1
trigger2 = (fvar(2):=(((fvar(0)**2)+(fvar(1)**2))**0.5))||1

[State 4010, AA]
type = angleadd
trigger1 = 1
value = -1

[State 4010, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 4010, Timer]
type = varadd
trigger1 = time
trigger2 = time = 0
trigger2 = var(0) > 0
var(0) = 1

[State 4012, VelSet] 
Type = VelSet
Trigger1 = 1
;X = ifelse(var(0)<40,var(0)*0.5,20.0)*fvar(0)/fvar(2);*Cos(Pi*(1.0*FVar(2)/180))
;Y = ifelse(var(0)<40,var(0)*0.5,20.0)*fvar(1)/fvar(2);*Sin(Pi*(1.0*FVar(2)/180))
X = (5.0+ifelse((var(0)=[1,50]),var(0)*0.2,10.0))*fvar(0)/fvar(2);*Cos(Pi*(1.0*FVar(2)/180))
Y = (5.0+ifelse((var(0)=[1,50]),var(0)*0.2,10.0))*fvar(1)/fvar(2);*Sin(Pi*(1.0*FVar(2)/180))

[State 4010, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 4010, HitOverride]
Type = HitOverride
Trigger1 = 1
persistent = 0
Attr = SCA,AA,AP;,AT
Stateno = 22105
time = -1
IgnoreHitPause = 1

[State 4010, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 4010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

;[State -2, Counterhit Bonus Damage]
;type = Attackmulset
;trigger1 = 1
;value = ifelse(root,var(42),1.25,1.0)
;ignorehitpause = 1

[State 4012, HitDef]
Type = HitDef
trigger1 = var(4) < 2;3
Trigger1 = !movecontact
Attr = A,HP
HitFlag = MAFP
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 7,Hit
Damage = ceil(20*(root,fvar(11)/cond(root,var(57)=6,(root,fvar(30)),1))),3;ceil(15*root,fvar(11)),1
GetPower = 0,0
GivePower = 18,18
hitsound = s1,10
guardsound = s2,0
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
PauseTime = 0,10
Ground.Type = High
Ground.SlideTime = 40
Ground.HitTime = 40
air.hittime = 40
Guard.slideTime = 22
Guard.hitTime = 22
Guard.Dist = 50
Ground.Velocity = -9,-8
Guard.Velocity = -6
Air.Velocity = -9,-8
AirGuard.Velocity = -3,-4
yaccel = 0.5
Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
id = 2100

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(2100)
trigger1 = target(2100),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 6;Change index
ignorehitpause = 1
persistent = 0

[State 21220, PVS]
type = parentvarset
trigger1 = movehit=1
fvar(10) = (root,fvar(10))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
persistent = 0
ignorehitpause = 1

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype= A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2100
ignorehitpause =1

[State 4011, CS]
Type = changestate
trigger1 = movecontact
value = 22105
ignorehitpause = 1

[State 4011, CS]
Type = changestate
trigger1 = frontedgedist < -200
trigger2 = backedgedist < -200
trigger3 = pos y > 200
trigger4 = screenpos y < -200
trigger5 = var(0) > 300
value = 22103
ignorehitpause = 1

;---------------------------------------------------------------------------
; Fantasy Seal Orb Destruct
[StateDef 22103]
Type = A
MoveType = I
Physics = N
SprPriority = 10
velset = 0,0

[State 4010, AA]
type = angleadd
trigger1 = 1
value = -1

[State 4010, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 4010, HitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA, AA, AP, AT
IgnoreHitPause = 1

[State 4010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 4013, Zeeky]
type = changestate;destroyself
trigger1 = time >= 60
value = 999

[State 4010, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = ifelse(time>=16,0,256-16*time),256
ignorehitpause = 1

;---------------------------------------------------------------------------
; Fantasy Seal Orb Hit
[StateDef 22105]
Type = A
MoveType = I
Physics = N
SprPriority = 10
;velset = 0,0

[State 4010, AA]
type = angleadd
trigger1 = 1
value = -1

[State 4010, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 4010, HitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
IgnoreHitPause = 1

[State 4010, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 4010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 4015, VA]
type = varadd
trigger1 = 1
persistent = 0
var(4) = 1 ;Hitcounter

[State 4014, CS]
type = changestate
trigger1 = time
; Check if hit 2 times. If yes, destroy, if not, go back to prevstate
value = ifelse(var(4)>=2,22103,var(3))

;---------------------------------------------------------------------------
; "Fantasy Heaven"
[Statedef 4000]
type = S
movetype = I
physics = S
ctrl = 0
velset = 0,0
anim = 4000
sprpriority = 1
facep2 = 1

[State 2000, IKEMEN BUGFIX]
type = NotHitBy
trigger1 = time<113
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 4000,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 420,0
channel = 0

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
pausemovetime = 113;60
supermovetime = 113;60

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
pausemovetime = 113;60
supermovetime = 113;60

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 113;60
anim = -1
sound = S4,1
p2defmul = 1
poweradd = -3000
unhittable = 1
movetime = 113;60
darken = 0

[State 4000, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
channel = 1
value = 4000,10

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb1"
ID = 24000
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb2"
ID = 24001
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb3"
ID = 24002
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb4"
ID = 24003
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb5"
ID = 24004
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb6"
ID = 24005
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, ORB]
type = helper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "YinYangOrb7"
ID = 24006
pos = 0,0
postype = p1
stateno = 24000
ownpal = 1
facing = 1
supermovetime = 999999

[State 4000, VS]
type = varset
trigger1 = animelemtime(7)>=0
var(17) = 900 ;15 second timer
ignorehitpause = 1

[State 4000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Fantasy Heaven Activate
[Statedef 4001]
type = S
movetype = A
physics = S
ctrl = 0
velset = 0,0
anim = 4001+0*(var(16):=0)+0*(var(17):=0)+0*(var(10):=720)
sprpriority = 1
facep2 = 1
; Var(17)=CCW Rotation
; Var(18)=CW Rotation

[State 200, SuperCancel Damage Dampen]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10) = fvar(10)*0.925
ignorehitpause = 1
persistent = 0

[State 4001, NHB]
type = nothitby
trigger1 = anim = 4001
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 210, PSND]
type = playsnd
trigger1 = anim = 4001 && animelemtime(1)=0
value = 2100,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(11)=0
persistent = 0
value = 2100,2
channel = 0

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
pausemovetime = 72
supermovetime = 72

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
pausemovetime = 72
supermovetime = 72

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 65;72
anim = -1
sound = S4,1
p2defmul = 1
poweradd = 0
unhittable = 1
movetime = 65;72
darken = 0

[State 4000, PSND]
type = playsnd
trigger1 = animelemtime(12)=0
channel = 1
value = 4000,12
persistent = 0

[State 4001, VA]
type = varadd
trigger1 = time > 74
var(10)=1
ignorehitpause = 1

[State 4001, VA]
type = varadd
trigger1 = time > 74
trigger1 = var(10)<=360
var(10)=720
ignorehitpause = 1

[State 4001, VA]
type = varadd
trigger1 = time > 74
trigger1 = var(10)>=1080
var(10)=720
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*((0+var(10))%180))
ID = 24020
pos = floor(40.0*cos(((0+var(10)))*pi/180.0)),floor(40.0*sin(((0+var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse(((0+var(10))%360=[0,179]),1,-1)
vfacing = ifelse(((0+var(10))%360=[0,179]),1,-1)
vel = 10.0*cos(((0+var(10)))*pi/180.0),10.0*sin(((0+var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*((90+var(10))%180))
ID = 24020
pos = floor(40.0*cos(((90+var(10)))*pi/180.0)),floor(40.0*sin(((90+var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse(((90+var(10))%360=[0,179]),1,-1)
vfacing = ifelse(((90+var(10))%360=[0,179]),1,-1)
vel = 10.0*cos(((90+var(10)))*pi/180.0),10.0*sin(((90+var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*((180+var(10))%180))
ID = 24020
pos = floor(40.0*cos(((180+var(10)))*pi/180.0)),floor(40.0*sin(((180+var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse(((180+var(10))%360=[0,179]),1,-1)
vfacing = ifelse(((180+var(10))%360=[0,179]),1,-1)
vel = 10.0*cos(((180+var(10)))*pi/180.0),10.0*sin(((180+var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*((270+var(10))%180))
ID = 24020
pos = floor(40.0*cos(((270+var(10)))*pi/180.0)),floor(40.0*sin(((270+var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse(((270+var(10))%360=[0,179]),1,-1)
vfacing = ifelse(((270+var(10))%360=[0,179]),1,-1)
vel = 10.0*cos(((270+var(10)))*pi/180.0),10.0*sin(((270+var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*(((1440+45)-var(10))%180))
ID = 24020
pos = floor(40.0*cos((((1440+45)-var(10)))*pi/180.0)),floor(40.0*sin((((1440+45)-var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse((((1440+45)-var(10))%360=[0,179]),1,-1)
vfacing = ifelse((((1440+45)-var(10))%360=[0,179]),1,-1)
vel = 10.0*cos((((1440+45)-var(10)))*pi/180.0),10.0*sin((((1440+45)-var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*(((1440+135)-var(10))%180))
ID = 24020
pos = floor(40.0*cos((((1440+135)-var(10)))*pi/180.0)),floor(40.0*sin((((1440+135)-var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse((((1440+135)-var(10))%360=[0,179]),1,-1)
vfacing = ifelse((((1440+135)-var(10))%360=[0,179]),1,-1)
vel = 10.0*cos((((1440+135)-var(10)))*pi/180.0),10.0*sin((((1440+135)-var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*(((1440+225)-var(10))%180))
ID = 24020
pos = floor(40.0*cos((((1440+225)-var(10)))*pi/180.0)),floor(40.0*sin((((1440+225)-var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse((((1440+225)-var(10))%360=[0,179]),1,-1)
vfacing = ifelse((((1440+225)-var(10))%360=[0,179]),1,-1)
vel = 10.0*cos((((1440+225)-var(10)))*pi/180.0),10.0*sin((((1440+225)-var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = (time = [74,252])
persistent = 4
anim = 24020+floor(0.5*(((1440+315)-var(10))%180))
ID = 24020
pos = floor(40.0*cos((((1440+315)-var(10)))*pi/180.0)),floor(40.0*sin((((1440+315)-var(10)))*pi/180.0))-50
postype = p1 ;p2,front,back,left,right
facing = ifelse((((1440+315)-var(10))%360=[0,179]),1,-1)
vfacing = ifelse((((1440+315)-var(10))%360=[0,179]),1,-1)
vel = 10.0*cos((((1440+315)-var(10)))*pi/180.0),10.0*sin((((1440+315)-var(10)))*pi/180.0)
removetime = 40
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1

[State 4000, Effect]
type = helper
trigger1 = (time = [74,252])
persistent = 4
helpertype = normal
name = "Pulse"
ID = 24011
pos = 0,-50
postype = p1
stateno = 24011
ownpal = 1
facing = 1

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = time >= 256
movetype = I
ignorehitpause = 1
persistent = 0

[State 2100, CS]
type = changeanim
trigger1 = time = 273
value = 4002

[State 2100, CS]
type = changestate
trigger1 = anim = 4002 && animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Fantasy Heaven Orb
[StateDef 24000]
Type = A
MoveType = I
Physics = N
Anim = 24000
SprPriority = 5

[State 24000, AS]
type = angleadd
trigger1 = 1
value = -10

[State 24000, AD]
type = AngleDraw
trigger1 = 1
;value = -10*time
scale = 0.5,0.5
ignorehitpause = 1

[State 24000, SPR]
type = SprPriority
trigger1 = rootdist y >= 55
trigger2 = rootdist y <= 50
value = ifelse((rootdist y >= 55),-5,5)

[State 0, ModifyExplod]
type = ModifyExplod
triggerall = numexplod(24001)
trigger1 = rootdist y >= 55
trigger2 = rootdist y <= 50
ID = 24001
sprpriority = ifelse((rootdist y >= 55),-4,6)

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Conditional Varset]
type = null
triggerall = time = 0
trigger1 = ishelper(24000)
trigger1 = (fvar(0):=(0.0*360.0/7.0))||1
trigger2 = ishelper(24001)
trigger2 = (fvar(0):=(1.0*360.0/7.0))||1
trigger3 = ishelper(24002)
trigger3 = (fvar(0):=(2.0*360.0/7.0))||1
trigger4 = ishelper(24003)
trigger4 = (fvar(0):=(3.0*360.0/7.0))||1
trigger5 = ishelper(24004)
trigger5 = (fvar(0):=(4.0*360.0/7.0))||1
trigger6 = ishelper(24005)
trigger6 = (fvar(0):=(5.0*360.0/7.0))||1
trigger7 = ishelper(24006)
trigger7 = (fvar(0):=(6.0*360.0/7.0))||1

[State 24000, VA]
type = varadd
trigger1 = time
fvar(0) = 5.0
ignorehitpause = 1

[State 24000, BTR]
type = posset
trigger1 = 1
x = 60*cos(fvar(0)*pi/180.0)+(root,pos x)
y = 15*sin(fvar(0)*pi/180.0)+(root,pos y)-50
ignorehitpause = 1

[State 24000, PlaySnd]
type = Playsnd
trigger1 = ishelper(24000) && (root,var(16)>=1)
trigger2 = ishelper(24001) && (root,var(16)>=2)
trigger3 = ishelper(24002) && (root,var(16)>=3)
trigger4 = ishelper(24003) && (root,var(16)>=4)
trigger5 = ishelper(24004) && (root,var(16)>=5)
trigger6 = ishelper(24005) && (root,var(16)>=6)
trigger7 = ishelper(24006) && (root,var(16)>=7)
value = 4000,11
persistent = 0

[State 1000, Explod]
Type = Explod
trigger1 = ishelper(24000) && (root,var(16)>=1)
trigger2 = ishelper(24001) && (root,var(16)>=2)
trigger3 = ishelper(24002) && (root,var(16)>=3)
trigger4 = ishelper(24003) && (root,var(16)>=4)
trigger5 = ishelper(24004) && (root,var(16)>=5)
trigger6 = ishelper(24005) && (root,var(16)>=6)
trigger7 = ishelper(24006) && (root,var(16)>=7)
Anim = 24001
ID = 24001
Pos = 0,0
PosType = P1
scale = 0.8,0.8
BindTime = -1
removetime = -1
SprPriority = 6
OwnPal = 0
RemoveOnGetHit = 1
IgnoreHitPause = 0
persistent = 0
supermovetime = 999999

[State 1000, Explod]
Type = Explod
trigger1 = ishelper(24000) && (root,var(16)>=1)
trigger2 = ishelper(24001) && (root,var(16)>=2)
trigger3 = ishelper(24002) && (root,var(16)>=3)
trigger4 = ishelper(24003) && (root,var(16)>=4)
trigger5 = ishelper(24004) && (root,var(16)>=5)
trigger6 = ishelper(24005) && (root,var(16)>=6)
trigger7 = ishelper(24006) && (root,var(16)>=7)
Anim = 24002
ID = 24002
Pos = 0,0
PosType = P1
scale = 0.75,0.75
BindTime = -1
removetime = -2
SprPriority = ifelse((rootdist y >= 55),-4,6)
OwnPal = 0
RemoveOnGetHit = 1
IgnoreHitPause = 0
persistent = 0
supermovetime = 999999

[State 1000, Explod]
Type = Explod
trigger1 = ishelper(24000) && (root,var(16)>=1)
trigger2 = ishelper(24001) && (root,var(16)>=2)
trigger3 = ishelper(24002) && (root,var(16)>=3)
trigger4 = ishelper(24003) && (root,var(16)>=4)
trigger5 = ishelper(24004) && (root,var(16)>=5)
trigger6 = ishelper(24005) && (root,var(16)>=6)
trigger7 = ishelper(24006) && (root,var(16)>=7)
Anim = 24003+0*(var(11):=1)
ID = 24003
Pos = 0,0
PosType = P1
scale = 1.5,1.5
BindTime = -1
removetime = -2
SprPriority = ifelse((rootdist y >= 55),-4,6)
OwnPal = 0
RemoveOnGetHit = 1
IgnoreHitPause = 0
persistent = 0
supermovetime = 999999

[State 24000, REX]
type = removeexplod
trigger1 = root,var(17)<=0
trigger2 = root,stateno = 4001
id = 24001
ignorehitpause = 1

[State 24000, CS]
type = changestate
trigger1 = root,stateno = 4001
value = 24002

[State 24000, CS]
type = changestate
trigger1 = root,var(17)<=0
;trigger2 = root,stateno = 4001
value = 24001
ignorehitpause = 1

;---------------------------------------------------------------------------
; Fantasy Heaven Orb
[StateDef 24001]
Type = A
MoveType = I
Physics = N
SprPriority = 5

[State 1000, Explod]
Type = Explod
triggerall = var(11)=1
trigger1 = time = 0
Anim = 24003
ID = 24003
Pos = 0,0
PosType = P1
scale = 0.8,0.8
BindTime = -1
removetime = -2
SprPriority = ifelse((rootdist y >= 55),-4,6)
OwnPal = 0
RemoveOnGetHit = 1
IgnoreHitPause = 0
persistent = 0

[State 24000, AS]
type = angleadd
trigger1 = 1
value = -10

[State 24000, AD]
type = AngleDraw
trigger1 = time
;value = -10*time
scale = 0.5,0.5
ignorehitpause = 1

[State 24000, SPR]
type = SprPriority
trigger1 = rootdist y >= 55
trigger2 = rootdist y <= 50
value = ifelse((rootdist y >= 55),-5,5)

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, VA]
type = varadd
trigger1 = time
fvar(0) = 5.0
ignorehitpause = 1

[State 24000, BTR]
type = posset
trigger1 = 1
x = 60*cos(fvar(0)*pi/180.0)+(root,pos x)
y = 15*sin(fvar(0)*pi/180.0)+(root,pos y)-50
ignorehitpause = 1

[State 2400, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),floor(256.0*time/16.0)
ignorehitpause = 1

[State 24001, Zeeky]
type = destroyself
trigger1 = time >= 16

;---------------------------------------------------------------------------
; Fantasy Heaven Orb
[StateDef 24002]
Type = A
MoveType = I
Physics = N
SprPriority = 5

[State 24000, AS]
type = angleadd
trigger1 = 1
value = -10

[State 24000, AD]
type = AngleDraw
trigger1 = time
;value = -10*time
scale = 0.5,0.5
ignorehitpause = 1

[State 24000, SPR]
type = SprPriority
trigger1 = rootdist y >= 55
trigger2 = rootdist y <= 50
value = ifelse((rootdist y >= 55),4,4)

[State 0, ModifyExplod]
type = ModifyExplod
triggerall = numexplod(24001)
trigger1 = rootdist y >= 55
trigger2 = rootdist y <= 50
ID = 24001
sprpriority = ifelse((rootdist y >= 55),5,5)

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, VA]
type = varadd
trigger1 = time
fvar(0) = 6.0
ignorehitpause = 1

[State 24000, BTR]
type = posset
trigger1 = 1
x = 60*cos(fvar(0)*pi/180.0)+(root,pos x)
y = (15+ifelse(time<10,floor(45.0*time/10.0),45))*sin(fvar(0)*pi/180.0)+(root,pos y)-50
ignorehitpause = 1

[State 1000, Explod]
Type = Explod
trigger1 = time = 0
Anim = 24001
ID = 24001
Pos = 0,0
PosType = P1
scale = 0.8,0.8
BindTime = -1
removetime = 70
SprPriority = 6
OwnPal = 0
RemoveOnGetHit = 1
IgnoreHitPause = 0
persistent = 0
supermovetime = 99999999

[State 24000, REX]
type = removeexplod
trigger1 = root,stateno != 4001
id = 24001
ignorehitpause = 1

[State 24000, CS]
type = destroyself
trigger1 = root,stateno != 4001
trigger2 = time >= 253+20

;---------------------------------------------------------------------------
; Fantasy Heaven Pulse
[StateDef 24011]
Type = A
MoveType = A
Physics = N
;anim = 24010
SprPriority = 5
movehitpersist = 1

[State 24011, CA]
type = changeanim
trigger1 = anim != 24010
value = 24010
ignorehitpause = 1

[State 24011, Scale]
type = angledraw
trigger1 = 1
scale = 0.5*var(0),0.5*var(0)
ignorehitpause = 1

[State 4010, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 4010, HitOverride]
Type = HitOverride
Trigger1 = 1
persistent = 0
Attr = SCA,AA,AP,AT
Stateno = 24011
time = -1
IgnoreHitPause = 1

[State 4010, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*var(0)/16.0),256
ignorehitpause = 1

[State 4010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24011, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,-50
ignorehitpause = 1

[State 4012, HitDef]
Type = HitDef
Trigger1 = !movecontact && !movereversed
Attr = A,HP
HitFlag = MAFP
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 7,Hit
Damage = 10,2
GetPower = 0,0
GivePower = 13,13;20,20
hitsound = -1;s1,2
guardsound = -1;s2,0
sparkno = -1;s8010+(random%2)
guard.sparkno = -1;s8030
sparkxy = -10,0
PauseTime = 0,10
Ground.Type = High
Ground.SlideTime = 40
Ground.HitTime = 40
air.hittime = 40
Guard.slideTime = 22
Guard.hitTime = 22
Guard.Dist = 50
Ground.Velocity = -15.0,-6.25
Guard.Velocity = -15.0
Air.Velocity = -15.0,-6.25
AirGuard.Velocity = -15.0,-6.25
yaccel = 0.5
Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
id = 4000

[State 2001, HItsoundflag]
type = parentvarset
trigger1 = movecontact
var(38)=ifelse(movehit,24000,2)
persistent = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = movehit=1
anim = 8010+(random%2)
ID = 8000
pos = 0,enemynear(0),const(size.mid.pos.y)
postype = p2 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 9999
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 21220, PVS]
type = parentvarset
trigger1 = movehit=1
fvar(10) = (root,fvar(10))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
persistent = 0
ignorehitpause = 1

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype= A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 4000
ignorehitpause =1

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = movecontact
movetype = I
ignorehitpause = 1
persistent = 0

[State 24011, CS]
type = changestate
trigger1 = var(0) >= 16
value = 24012

[State 24011, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; Fantasy Heaven Pulse
[StateDef 24012]
Type = A
MoveType = I
Physics = N
anim = 1998
SprPriority = 5
movehitpersist = 1

[State 24012, CS]
type = changestate
trigger1 = time >= 6
value = 999

;---------------------------------------------------------------------------
; "Fantasy Nature"
[Statedef 4200]
type = S
movetype = A
physics = S
ctrl = 0
velset = 0,0
anim = 4200+0*(var(18):=0)
sprpriority = 1
facep2 = 1

[State 200, SuperCancel Damage Dampen]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10) = fvar(10)*0.925
ignorehitpause = 1
persistent = 0

[State 2000, IKEMEN BUGFIX]
type = NotHitBy
trigger1 = time<=40
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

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

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 2100,0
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

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,1
p2defmul = 1
poweradd = -5000
unhittable = 1
movetime = 40
darken = 0

[State 800, CS]
type = changestate
trigger1 = numtarget(4200)
trigger1 = movehit && animelemtime(11)<0
value = 4201
ignorehitpause = 1
persistent = 0

[State 800, HD]
type = HitDef
trigger1 = var(30)=0 ;ONLY WHEN THROWS ARE ALLOWED
trigger1 = animelemno(0)=6
attr = S,HT
damage = 0,0
pausetime = 0,0
kill = 0
hitflag = M-
fall.animtype = Diagup
priority = 7,Miss
sparkno = -1
guard.sparkno = -1
hitsound = -1
guardsound = -1
yaccel = 0.5
p1sprpriority = 1
p1facing = 1
p2facing = 1
guard.dist = 0
getpower = 0,0
givepower = 0,0
ID = 4200
numhits = 0

[State 0, AttackDist]
type = AttackDist
trigger1 = animelemtime(7)>=0
value = 160
ignorehitpause = 1

[State 4200, VS]
type = varset
trigger1 = animelemtime(7)=0
trigger1 = !movecontact && !movereversed
var(18)=1

[State 200, 1]
type = HitDef
trigger1 = animelemtime(11)>=0 && animelemtime(12)<0
trigger1 = !movecontact && !movereversed 
attr = A,HA
damage = 0,84
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4,Hit
pausetime = 0,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,0
hitsound = -1
guardsound = s2,0
ground.type = High
ground.slidetime = 26
ground.hittime = 26
ground.velocity = -0.6,-12
airguard.velocity = -2,-3
air.type = High
air.velocity = -0.6,-12
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
getpower = 0,0
givepower = 0,600
yaccel = 0.5
p2facing = 1
fall = 1
fall.recover = 0
id = 4201

[State 420, STS]
type = statetypeset
trigger1 = animelemtime(7)=0
statetype = A
physics = N
ignorehitpause = 1

[State 4201, PSND]
type = playsnd
trigger1 = animelemtime(11)=0
value = 210,0
channel = 0

[State 4201, PSND]
type = playsnd
trigger1 = animelemtime(11)=0
value = 1,12

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(11)=0
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = -90,5
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(11)=4
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = 0,20
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(11)=8
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = 90,35
postype = p1
ownpal = 1
facing = 1

[State 4200, Vel]
type = velset
trigger1 = animelemtime(7)=0
x = 3.0
y = -7.0

[State 4200, Grav]
type = veladd
trigger1 = animelemtime(7)>0
y = 0.25

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(12)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1400, CS]
type = ChangeState
trigger1 = numtarget(4201)
trigger1 = movehit
value = 4204
ignorehitpause = 1
persistent = 0

[State 2100, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1001
ctrl = 0

;---------------------------------------------------------------------------
; Fantasy Nature Grab Success
[Statedef 4201]
type = S
movetype = A
physics = S
ctrl = 0
velset = 0,0
anim = 4201
sprpriority = 1
facep2 = 1

[State 4201, FAcing]
type = varset
trigger1 = time = 0
var(10) = facing

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, Width]
type = Width
trigger1 = animelemtime(2)<0
edge = 0,30

[State 0, TargetBind]
type = TargetBind
trigger1 = time = 0 
time = 1
id = 4200
pos = 30,0

[State 0, TargetState]
type = TargetState
trigger1 = NumTarget(4200)
trigger1 = time = 0
value = 4250
ID = 4200

[State 420, STS]
type = statetypeset
trigger1 = animelemtime(2)=0
statetype = A
physics = N
ignorehitpause = 1

[State 4201, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 210,0
channel = 0

[State 4201, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1,12

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=0
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = -90,5
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=4
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = 0,20
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=8
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = 90,35
postype = p1
ownpal = 1
facing = 1

[State 4200, Vel]
type = velset
trigger1 = animelemtime(2)=0
x = 3.0
y = -7.0

[State 4200, Grav]
type = veladd
trigger1 = animelemtime(2)>0 && animelemtime(11)<0
y = 0.35

[State 4200, VS]
type = velset
trigger1 = animelemtime(11)=0
x = 0
y = 0

[State 4200, VS]
type = posset
trigger1 = animelemtime(11)=0
x = 0
y = 0

[State 4200, SB]
type = ScreenBound
trigger1 = animelemtime(2)>=0 
value = 0
movecamera = 0,0
;ignorehitpause = 
;persistent = 

[State 4201, Trans]
type = trans
trigger1 = animelemtime(8)>=0 && animelemtime(11)<0
trans = addalpha
alpha = 256-floor(256.0*animelemtime(8)/10.0),floor(256.0*animelemtime(8)/10.0)
ignorehitpause = 1

[State 4201, AllPalFX]
type = allpalfx
trigger1 = animelemtime(11)>=0
time = 2
mul = 256-floor(256.0*animelemtime(11)/30.0),256-floor(256.0*animelemtime(11)/30.0),256-floor(256.0*animelemtime(11)/30.0)
ignorehitpause = 1

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !numtarget(4200)
trigger1 = animelemtime(2)<0
value = 891

[State 4201, CS]
type = changestate
trigger1 = animelemtime(11)>=30
value = 4202

;---------------------------------------------------------------------------
; Fantasy Nature Grab Success
[Statedef 4202]
type = S
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 1998
sprpriority = 1

[State 4202, ASS]
type = assertspecial
trigger1 = 1
flag = nobardisplay
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
triggerall = numtarget(4200) || numtarget(4201)
trigger1 = time = 0
value = 4251
ID = 4200+1*numtarget(4201)

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nofg
flag3 = nobg
ignorehitpause = 1

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time<30
time = 2
mul = 0,0,0
ignorehitpause = 1
;persistent = 

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time=[30,49]
time = 2
mul = floor(256.0*(time-30)/20.0),floor(256.0*(time-30)/20.0),floor(256.0*(time-30)/20.0)
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 30
helpertype = normal
name = "Amulet_Spawn"
id = 24210
stateno = 24210
pos = 0,0
postype = p2
ownpal = 1
facing = 1

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time=[230,249]
time = 2
add = 256-floor(256.0*(time-230)/20.0),256-floor(256.0*(time-230)/20.0),256-floor(256.0*(time-230)/20.0)
ignorehitpause = 1

[State 4202, TB]
type = targetstate
trigger1 = time = 230
id = 4200+1*numtarget(4201)
value = 4252

[State 4201, PSND]
type = playsnd
trigger1 = time = 260
value = 195,2
channel = 0

[State 4201, PSND]
type = playsnd
trigger1 = time = 460
value = 425,0
channel = 0

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 460
time = 180
freq = 60
ampl = -4 

[State 4202, PSND]
type = playsnd
trigger1 = time = 460
value = 4200,11
channel = 5

[State 4202, HA]
type = hitadd
trigger1 = time = 460
value = 1

[State 4202, TLA]
type = targetlifeadd
trigger1 = time = 460
value = ifelse(numtarget(4201),-420,-500)
id = 4200+1*numtarget(4201)

[State 4202, TLA]
type = targetpoweradd
trigger1 = time = 460
value = 600
id = 4200+1*numtarget(4201)

[State 4202, PSND]
type = playsnd
trigger1 = time = 460
value = 4200,11
channel = 6

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time=[460,479]
time = 2
add = 256-floor(256.0*(time-460)/20.0),256-floor(256.0*(time-460)/20.0),256-floor(256.0*(time-460)/20.0)
ignorehitpause = 1

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time=[600,659]
time = 2
add = floor(256.0*(time-600)/60.0),floor(256.0*(time-600)/60.0),floor(256.0*(time-600)/60.0)
ignorehitpause = 1

[State 4202, CS]
type = changestate
trigger1 = time>=659
value = 4203

;---------------------------------------------------------------------------
; Fantasy Nature Grab Success
[Statedef 4203]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0,0
anim = 4202
sprpriority = 1

[State 4202, ASS]
type = stopsnd
trigger1 = time = 0
channel = 7
ignorehitpause = 1

[State 4203, Damage Dampen]
type = varset
trigger1 = time = 0
fvar(10) = fvar(10)*0.66*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time <= 9
time = 1
add = 256-floor(256.0*time/10.0),256-floor(256.0*time/10.0),256-floor(256.0*time/10.0)
ignorehitpause = 1

[State 4203, TS]
type = targetstate
trigger1 = time = 0
id = 4200+1*numtarget(4201)
value = 6050

[State 4203, PS]
type = posset
trigger1 = time = 0
x = 0
y = -240

[State 4203, TB]
type = targetbind
trigger1 = time = 0
time = 1
id = 4200+1*numtarget(4201)
pos = 100,0

[State 4203, VA]
type = veladd
trigger1 = time
y = 0.5

[State 2100, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1001
ctrl = 0

;---------------------------------------------------------------------------
; Fantasy Nature Grab Success
[Statedef 4204]
type = A
movetype = A
physics = N
ctrl = 0
anim = 4201
sprpriority = 1
facep2 = 1

[State 4204, CA]
type = changeanim
trigger1 = time = 0
value = 4201
elem = 6

[State 4201, FAcing]
type = varset
trigger1 = time = 0
var(10) = facing

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=4
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = 0,20
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=8
helpertype = normal
name = "Spark"
id = 24200
stateno = 24200
pos = 90,35
postype = p1
ownpal = 1
facing = 1

[State 0, Width]
type = Width
trigger1 = animelemtime(2)<0
edge = 0,30

[State 0, TargetState]
type = TargetState
triggerall = NumTarget(4201)
trigger1 = time = 0
value = 4253
ID = 4201

[State 4200, Grav]
type = veladd
trigger1 = animelemtime(2)>0 && animelemtime(11)<0
y = 0.35

[State 4200, VS]
type = velset
trigger1 = animelemtime(11)=0
x = 0
y = 0

[State 4200, VS]
type = posset
trigger1 = animelemtime(11)=0
x = 0
y = 0

[State 4200, SB]
type = ScreenBound
trigger1 = animelemtime(2)>=0 
value = 0
movecamera = 0,0

[State 4201, Trans]
type = trans
trigger1 = animelemtime(8)>=0 && animelemtime(11)<0
trans = addalpha
alpha = 256-floor(256.0*animelemtime(8)/10.0),floor(256.0*animelemtime(8)/10.0)
ignorehitpause = 1

[State 4201, AllPalFX]
type = allpalfx
trigger1 = animelemtime(11)>=0
time = 2
mul = 256-floor(256.0*animelemtime(11)/30.0),256-floor(256.0*animelemtime(11)/30.0),256-floor(256.0*animelemtime(11)/30.0)
ignorehitpause = 1
;persistent = 

[State 4201, CS]
type = changestate
trigger1 = animelemtime(11)>=30
value = 4202

;---------------------------------------------------------------------------
; Fantasy Nature Hitstate 1
[Statedef 4250]
type = S
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 4050, PosSet]
type = PosSet
trigger1 = 1
y = 0

[State 4050, CA2]
type = changeanim2
trigger1 = time = 0
value = 4250

;---------------------------------------------------------------------------
; Fantasy Nature Hitstate 2
[Statedef 4253]
type = U
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 4050, CA2]
type = changeanim2
trigger1 = time = 0
value = 4250
elem = 2

;---------------------------------------------------------------------------
; Fantasy Nature Hitstate 3
[Statedef 4251]
type = A
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1
;persistent = 

[State 0, Posset]
type = Posset
trigger1 = time = 0
x = 0
y = 0

[State 0, Posset]
type = Posset
trigger1 = time = 0
y = floor(gameheight/2.0)-floor(screenpos y)

[State 4050, CA2]
type = changeanim2
trigger1 = time = 0
value = 4251

;---------------------------------------------------------------------------
; Fantasy Nature Hitstate 4
[Statedef 4252]
type = A
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 4252, Scale]
type = angledraw
trigger1 = 1
scale = 0.5,0.5
ignorehitpause = 1

[State 4251, PA]
type = posadd
trigger1 = time = 0
x = floor(gamewidth*0.25)
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

;---------------------------------------------------------------------------
; Fantasy Nature FX
[StateDef 24200]
Type = A
MoveType = I
Physics = N
anim = 24200
SprPriority = 5

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 24201
ID = 24200
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -2
pausemovetime = 0
;scale = 2.5,2.5
sprpriority = 5
ownpal = 0
removeongethit = 0

[State 24200, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24200, Angledraw]
type = angledraw
trigger1 = time<6
scale = 0.4+0.1*time,0.4+0.1*time
ignorehitpause = 1

[State 24200, Angledraw]
type = angledraw
trigger1 = time>=6
scale = 1.0+0.02*time,1.0+0.02*time
ignorehitpause = 1

[State 24200, TRANS]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-ifelse(animelemtime(2)<0,0,floor(256.0*animelemtime(2)/16.0)),256

[State 24200, Zeeky]
type = destroyself
trigger1 = animelemtime(2)>=16

;---------------------------------------------------------------------------
; Fantasy Nature FX
[StateDef 24210]
Type = A
MoveType = I
Physics = N
anim = 1998
SprPriority = 5

[State 24210, VS]
type = varset
trigger1 = time = 0
var(0) = enemynear(0),id

[State 24210, PS]
type = posset
trigger1 = 1
x = floor(playerid(var(0)),pos x)
y = floor(playerid(var(0)),pos y)

[State 4001, VA]
type = varset
trigger1 = time>=15
persistent = 6
var(10)=2*floor(180.0*(random%500)/500.0)
ignorehitpause = 1

[State 24210, Explod]
type = hitadd
triggerall = time>=15
trigger1 = time<=15+400
persistent = 10
value = 1
ignorehitpause = 1

[State 24210, PSND]
type = playsnd
triggerall = time <= 425
trigger1 = time = 25 || time = 55 || time = 85 || time = 105 || time = 125 || time = 145
trigger2 = time>145
trigger2 = (time-5)%10=0
value = 4200,10
channel = 5
ignorehitpause = 1

[State 24210, Explod]
type = explod
triggerall = time>=15
trigger1 = time<=15+400
trigger1 = (fvar(0):=0.5+(1.0*random/1000.0))||1
persistent = 10
anim = 24020+floor(0.5*((0+var(10))%180))
ID = 24020
pos = -floor(360.0*cos(((0+var(10)))*pi/180.0)),-floor(360.0*sin(((0+var(10)))*pi/180.0))
postype = p1 ;p2,front,back,left,right
facing = ifelse(((0+var(10))%360=[0,179]),1,-1)
vfacing = ifelse(((0+var(10))%360=[0,179]),1,-1)
vel = 36.0*cos(((0+var(10)))*pi/180.0),36.0*sin(((0+var(10)))*pi/180.0)
removetime = 10
pausemovetime = 0
scale = fvar(0),fvar(0)
sprpriority = 5
ontop = 0
ownpal = 1

[State 24210, VarSet]
type = VarSet
trigger1 = root,time = 226
var(11) = var(10)

[State 24210, Explod]
type = explod
trigger1 = time=15+185
persistent = 10
anim = 24220
ID = 24220
pos = floor(gamewidth/2.0)-floor(7.5),floor(gameheight)
postype = left ;p2,front,back,left,right
vel = 0.1*(root,var(10)),0.05
facing = root,var(10)
removetime = -1
pausemovetime = 0
scale = 3.0,3.0
sprpriority = 5
ontop = 1
ownpal = 1

[State 2000, Spellcard Effect]
type = helper
triggerall = time>=25
trigger1 = time<=25+400
persistent = 10
helpertype = normal
name = "SpellExplod"
id = 24220
stateno = 24220
pos = 0,0
postype = p1
ownpal = 0
facing = 1

[State 24210, CS]
type = ModifyExplod
trigger1 = root,time = 231
id = 24020
pos = -floor(360.0*cos(((0+var(11)))*pi/180.0))+((36.0*cos(((0+var(11)))*pi/180.0))*6),-floor(360.0*sin(((0+var(11)))*pi/180.0))+((36.0*sin(((0+var(11)))*pi/180.0))*6)
postype = p1

[State 24210, CS]
type = changestate
trigger1 = root,time >= 460
value = 24230

;---------------------------------------------------------------------------
; Fantasy Nature FX
[StateDef 24220]
Type = A
MoveType = I
Physics = N
anim = 1111
SprPriority = 5

[State 24210, Explod]
type = explod
trigger1 = time = 0
anim = 24210
ID = 24210
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = ifelse(random%2=0,1,-1)
vfacing = ifelse(random%2=0,1,-1)
pausemovetime = 0
sprpriority = 5
scale = 3.0,3.0
ontop = 0
ownpal = 0

[State 24210, Explod]
type = explod
trigger1 = time = 0
anim = 8020+(random%2)
ID = 8000
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = ifelse(random%2=0,1,-1)
vfacing = ifelse(random%2=0,1,-1)
pausemovetime = 0
sprpriority = 5
ontop = 0
ownpal = 0

[State 24220, Scale]
type = null;
trigger1 = time = 0
trigger1 = (fvar(0) := 0.8+(0.4*random/1000.0))||1
trigger1 = (fvar(1) := ifelse(random%2=0,fvar(0),0.5*fvar(0)))||1

[State 24220, Rotate]
type = changeanim
trigger1 = time = 0
value = 1111+(random%2)
elem = 1+floor(9.0*random/1000.0)
ignorehitpause = 1

[State 2422, scale]
type = angledraw
trigger1 = 1
scale = (3.0*fvar(0))*(0.97**time),(3.0*fvar(1))*(0.97**time)
ignorehitpause = 1

[State 24220, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-ifelse(time<12,0,floor(256.0*(time-12)/12.0)),256
ignorehitpause = 1

[State 24220, Flag]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24220, PosSet]
type = PosSet
trigger1 = root,time = 231
x = parent,pos x
y = parent,pos y

[State 24220, CS]
type = ModifyExplod
trigger1 = root,time = 231
id = 24210
postype = p1

[State 24220, CS]
type = ModifyExplod
trigger1 = root,time = 231
id = 8000
postype = p1

[State 24220, Destroy]
type = destroyself
trigger1 = time >= 24
trigger2 = root,stateno = 4202
trigger2 = root,time >= 460

;---------------------------------------------------------------------------
; Fantasy Nature Explosion
[StateDef 24230]
Type = A
MoveType = I
Physics = N
anim = 24230
SprPriority = 5

[State 24230, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24230, Trans]
type = trans
trigger1 = 1
trans= addalpha
alpha = 256,256
ignorehitpause = 1

[State 24210, PS]
type = posset
trigger1 = 1
x = floor(playerid(var(0)),pos x)
y = floor(playerid(var(0)),pos y)

[State 24210, Scale]
type = angledraw
trigger1 = 1
scale = 2.0+0.02*time,2.0+0.02*time
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 24232
ID = 24230
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -1
pausemovetime = 0
scale = 2.5,2.5
sprpriority = 5
ownpal = 0
removeongethit = 0
;ignorehitpause =

[State 24230, MEX]
type = modifyexplod
trigger1 = time
id = 24230
scale = 2.0+0.025*time,2.0+0.025*time

[State 24230, REX]
type = removeexplod
trigger1 = root,stateno != 4202
id = 24220

[State 24230, REX]
type = removeexplod
trigger1 = root,stateno != 4202
id = 24230

[State 24230, REX]
type = destroyself
trigger1 = root,stateno != 4202