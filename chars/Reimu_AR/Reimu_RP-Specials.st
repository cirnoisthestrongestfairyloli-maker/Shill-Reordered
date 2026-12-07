;---------------------------------------------------------------------------
; Ascension Kick
[Statedef 1000]
type = S
movetype = A
physics = S
ctrl = 0
poweradd = 45*(prevstateno!=1900)
anim = 1000
velset = 0,0
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, NHB]
type = nothitby
triggerall = (prevstateno!=1900)
trigger1 = time <= 18
trigger1 = var(10) <= 1
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 1000, NHB]
type = nothitby
triggerall = (prevstateno!=1900)
trigger1 = time <= 12
trigger1 = var(10) = 2
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 1000, NHB]
type = nothitby
triggerall = (prevstateno!=1900)
trigger1 = time <= 16
trigger1 = var(10) >= 3
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 1000, GC NHB]
type = nothitby
triggerall = (prevstateno=1900)
trigger1 = time <= 24
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1000,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1000,10

[State 1000, StateTypeSet]
Type = StateTypeSet
Trigger1 = animelemtime(5)=0
StateType = A
Physics = N

[State 1000, Explod]
Type = Explod
Trigger1 = animelemtime(4)=0
Anim = 1005
ID = 1005
Pos = 20,-50
PosType = P1
BindTime = -1
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1
IgnoreHitPause = 0

[State 1000, Explod]
Type = Explod
Trigger1 = animelemtime(4)=0
Anim = 1006
ID = 1006
Pos = 0,0
PosType = P1
SprPriority = 2
OnTop = 0
OwnPal = 1
IgnoreHitPause = 1

[State 1000, VelSet]
Type = VelSet
Trigger1 = animelemtime(5)=0
X = 3.5+0.5*(var(10)=2)+1*(var(10)=3)
Y = -7.5-0.5*(var(10)=2)-1*(var(10)=3)

[state 1000, GRAV]
type = veladd
trigger1 = animelemtime(5)>0
y = .5

[State 1000, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(4*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = A,SA
damage = ceil((80+20*(var(10)=2)+40*(var(10)=3))*fvar(11)*ifelse(var(42),1.25,1.0)),16+4*(var(10)=2)+8*(var(10)=3)                   ;Damage that move inflicts, guard damage
getpower = 80*(prevstateno!=1900),80*(prevstateno!=1900)
givepower = 40,40
animtype = Hard
guardflag = M
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = S1,10
guardsound = S2,0
ground.type = High
ground.slidetime = 26+3*((var(42)=1))
ground.hittime = 26+3*((var(42)=1))
air.hittime = 26+3*((var(42)=1))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -4.6,-7.6-2.5
air.velocity = -4.6,-7.6-2.5
air.type = High
yaccel = 0.5
p2facing = 1
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 1000

[State 1000, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(4*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(5)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = A,SA
damage = ceil(70*fvar(11)*ifelse(var(42),1.25,1.0)),14                   ;Damage that move inflicts, guard damage
getpower = 80*(prevstateno!=1900),80*(prevstateno!=1900)
givepower = 40,40
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = S1,10
guardsound = S2,0
ground.type = High
ground.slidetime = 26+3*((var(42)=1))
ground.hittime = 26+3*((var(42)=1))
air.hittime = 26+3*((var(42)=1))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -4.6,-7.6-2.5
air.velocity = -4.6,-7.6-2.5
air.type = High
yaccel = 0.5
p2facing = 1
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 1000

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(7)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1001, CS]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 1001

;---------------------------------------------------------------------------
; Ascension Kick Land
[Statedef 1001]
type = S
movetype = I
physics = S
velset = 0,0
anim = 1010
ctrl = 0
movehitpersist = 1

[State 1001, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1001, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1001, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Hakurei Amulet
[Statedef 1100]
type = S
movetype = A
physics = S
ctrl = 0
velset = 0,0
poweradd = 15
anim = 1100
sprpriority = 1
facep2 = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 1100,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 1100,1

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 0,1

[State 1100, Helper]
Type = Helper
Trigger1 = animelemtime(8)=0
OwnPal = 1
PosType = P1
Name = "Amulet"
Pos = 13,-65
ID = 1100
StateNo = 21100
;size.xscale = 0.75
;size.yscale = 0.75

[State 1110, RECOVER SPEDUP]
type = changeanim
trigger1 = var(10)<=1
trigger1 = animelemtime(9)=13;10
value = anim
elem = 10

[State 1110, RECOVER SPEDUP]
type = changeanim
trigger1 = var(10)=2
trigger1 = animelemtime(9)=14;12
value = anim
elem = 10

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(9)>=1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1100, Super Cancel]
type = varset
trigger1 = animelemtime(9)>=0
var(1) = 1

[State 1100, 5]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Air Hakurei Amulet
[Statedef 1101]
type = A
movetype = A
physics = N
ctrl = 0
poweradd = 15
anim = 1101
sprpriority = 1

[State 1101, GRAV]
type = veladd
trigger1 = time
y = 0.5

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1100,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1100,1

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 0,1

[State 1100, Helper]
Type = Helper
Trigger1 = animelemtime(4)=0
OwnPal = 1
PosType = P1
Name = "Amulet"
Pos = 13,-65
ID = 1101
StateNo = 21100
;size.xscale = 0.75
;size.yscale = 0.75

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(5)>=0
movetype = I
ignorehitpause = 1
persistent = 0

[State 1100, 5]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1102
ctrl = 0

;---------------------------------------------------------------------------
; Air Hakurei Amulet Land
[Statedef 1102]
type = S
movetype = I
physics = S
ctrl = 0
velset = 0,0
anim = 47
sprpriority = 1

[State 1102, POS]
type = posset
trigger1 = time = 0
y = 0

[State 1102, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Hakurei Amulet
[Statedef 21100]
type = S
movetype = A
physics = N
anim = 1110
sprpriority = 5
velset = 0,0

[State 1100, Helper]
Type = Helper
trigger1 = 1
persistent = 10
OwnPal = 1
PosType = P1
Name = "Amulet"
Pos = 0,0
ID = 1111
StateNo = 21101
ownpal = 0

[State 1110, VS]
type = varset
trigger1 = time = 0
var(0) = root,var(10)

[State 1110, VS]
type = varset
trigger1 = time = 0
trigger1 = ishelper(1101)
var(0) = ifelse(var(0)=3,80,ifelse(var(0)=2,60,30))

[State 1110, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1110, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
slot = 0
time = -1
Stateno = 21101
IgnoreHitPause = 1

[State 1110, AD]
type = angledraw
trigger1 = 1
value = 20*time
ignorehitpause = 1

[State 1110, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 1110, ASS]
type = assertspecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 1110, VS]
type = velset
trigger1 = ishelper(1100)
x = 3.0+2.0*(var(0)=2)+4.0*(var(0)=3)
ignorehitpause = 1

[State 1110, VS]
type = velset
trigger1 = ishelper(1101)
x = 5.0*sin(var(0)*pi/180.0)
y = 5.0*cos(var(0)*pi/180.0)
ignorehitpause = 1

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, HitDef]
type = Hitdef
triggerall = !((root,var(34))&floor(exp(5*ln(2)) + 0.5))
trigger1 = animelemtime(1)>0
trigger1 = !movecontact && !movereversed
attr = S,SP
animtype = Hard
damage = ceil(60*root,fvar(11)),12
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 0,10
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = s1,12
guardsound = s2,0
ground.type = High
ground.slidetime = 25-14*ishelper(1101)
ground.hittime = 25-14*ishelper(1101)
guard.slidetime = 19-12*ishelper(1101)
guard.hittime = 19-12*ishelper(1101)
air.hittime = 25-14*ishelper(1101)
ground.velocity = -4.5,0
guard.velocity = -4.5
air.velocity = -4.5,-6.0
airguard.velocity = -5.3,-1
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 60,60
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 1100

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movehit
fvar(10) = (root,fvar(10))*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1110, Seal]
type = RootMapAdd
trigger1 = movehit
map = "ar_seal"
value = 1
persistent = 0
ignorehitpause = 1

[State 1110, Through the border]
type = VarSet
trigger1 = var(2) = 0 && (root, map(ar_wallon)) = 1
trigger1 = abs(pos x - (root, map(ar_wallx))) < 18
var(2) = 1

[State 1110, Turn after them]
type = Turn
trigger1 = var(2) = 1 && p2dist x < -20

[State 1110, Turned]
type = VarSet
trigger1 = var(2) = 1 && p2dist x < -20
var(2) = 2

[State 1110, Aim]
type = VarSet
trigger1 = var(2) > 0 && numenemy
fvar(2) = ((enemynear, pos y) - 40 - pos y) * 0.12

[State 1110, Aim limit]
type = VarSet
trigger1 = var(2) > 0 && abs(fvar(2)) > 4
fvar(2) = ifelse(fvar(2) > 0, 4, -4)

[State 1110, Curve]
type = VelSet
trigger1 = var(2) > 0 && numenemy
y = fvar(2)

[State 1110, CS]
type = changestate
trigger1 = movecontact || movereversed || movehit
trigger2 = ishelper(1101)
trigger2 = vel y > 0
trigger2 = pos y > -(vel y)
value = 21101
ignorehitpause = 1

[State 1110, Zeeky]
type = destroyself
trigger1 = frontedgedist < -60
trigger2 = backedgedist < -60

;---------------------------------------------------------------------------
; Hakurei Amulet Destroy
[Statedef 21101]
type = S
movetype = I
physics = N
anim = 1111
velset = 0,0
movehitpersist = 1

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1111, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

[State 1111, AA]
type = angleadd
trigger1 = 1
value = 20
ignorehitpause = 1

[State 1111, AD]
type = angledraw
trigger1 = 1
scale = const(size.xscale)+(time * 0.1),const(size.yscale)+(time * 0.1)
ignorehitpause = 1

[State 1111, nothitby]
type = nothitby
trigger1 = ishelper
time = 1
value = SCA
ignorehitpause = 1

[State 1111, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 1111, Zeeky]
type = changestate
trigger1 = time >= 16
value = 999

;---------------------------------------------------------------------------
; Dimensional Rift
[Statedef 1200]
type = S
movetype = A
physics = S
ctrl = 0
poweradd = 30
anim = 1200
velset = 0,0
sprpriority = 1
facep2 = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1200,0
channel = 0

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "Teleport Clone"
id = 1210
stateno = 21200
pos = 0,0
postype = p1
ownpal = 0
facing = 1

[State 1200, PosAdd]
type = PosAdd
trigger1 = Time >= 8 ;Abstract Reordered: quicker teleport
x = ifelse(command = "holdfwd", Floor(P2Dist X+60), ifelse(var(10)>=3,50,ifelse(var(10)>=2,26,Floor(P2Dist X-100+200*(var(10)=3)))))

[State 1200, PosSet]
type = PosSet
trigger1 = Time >= 8 ;Abstract Reordered: quicker teleport
y = 0

[State 1060, ChangeState]
type = ChangeState
trigger1 = Time >= 8 ;Abstract Reordered: quicker teleport
value = ifelse(var(10)<=1,1201,ifelse(var(10)=2,1203,1204))

[State 0, Width]
type = Width
trigger1 = animelemtime(4)>=0
trigger1 = var(10)>=3
edge = 40,40
player = 0,0
;value = 0,0
;ignorehitpause = 
;persistent = 

;---------------------------------------------------------------------------
; Dimensional Rift - X Version
[Statedef 1201]
type = A
movetype = A
physics = N
ctrl = 0
poweradd = 0
anim = 1201
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(6*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1201, PA]
type = posadd
trigger1 = time = 0
y = -90

[State 1201, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 3.0
Y = -1.6

[State 1201, VA]
type = veladd
trigger1 = animelemtime(4)<0
y = 0.18

[State 2000, Teleport FX]
type = helper
trigger1 = animelemtime(1)=0
helpertype = normal
name = "Teleport Clone"
id = 1211
stateno = 21200
pos = 0,0
postype = p1
ownpal = 0
facing = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 420,0
channel = 0

[State 1201, VelSet]
Type = VelSet
Trigger1 = animelemtime(4)=0
X = 2.5
Y = 8.0

[State 210, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(6*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0
trigger1 = !movecontact && !movereversed
attr = A,SA
animtype = back
damage = ceil(70*fvar(11)*ifelse(var(42),1.25,1.0)),14                   ;Damage that move inflicts, guard damage
priority = 4,Hit
hitflag = MAFD
guardflag = HA
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-4
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 14+3*((var(42)=1))
ground.hittime = 14+3*((var(42)=1))
air.hittime = 14+3*((var(42)=1))
ground.velocity = -5.0,-5.5
air.velocity = -5.0,-5.5
down.hittime = 17
down.velocity = -5.0,-5.5
getpower = 80,80
givepower = 40,40
envshake.time = 12
envshake.freq = 120
envshake.ampl = 3
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
forcestand = 1
ID = 1201

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1201, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 1202

;---------------------------------------------------------------------------
; Dimensional Rift - X Version Land
[Statedef 1202]
type = S
movetype = I
physics = S
ctrl = 0
velset = 0,0
anim = 1202
sprpriority = 1
movehitpersist = 1

[State 1202, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1202, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1202, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Dimensional Rift - Y Version
[Statedef 1203]
type = C
movetype = A
physics = N
ctrl = 0
poweradd = 0
anim = 1203
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(7*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1203, ProjInv]
type = nothitby
trigger1 = animelemtime(8)<0
value = ,AP
ignorehitpause = 1

[State 420, Width]
type = width
trigger1 = animelemtime(4)>=0 && animelemtime(8)<0
edge = 32,0
ignorehitpause = 1

[State 2000, Teleport FX]
type = helper
trigger1 = animelemtime(1)=0
helpertype = normal
name = "Teleport Clone"
id = 1212
stateno = 21200
pos = 0,0
postype = p1
ownpal = 0
facing = 1

[State 1203, VelSet]
Type = VelSet
Trigger1 = animelemtime(8)<-1
X = 6.0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 210,0
channel = 0

[State 1203, VelMul]
Type = VelMul
Trigger1 = animelemtime(8)>=-1 && animelemtime(9)<0
X = 0.9

[State 1203, VelMul]
Type = VelMul
trigger1 = animelemtime(9)>=0
X = 0.8

[State 1203, VelMul]
Type = null;Statetypeset
Trigger1 = animelemtime(10)=0
physics = S

[State 210, 2]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(7*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0 && animelemtime(8)<0
trigger1 = !movecontact && !movereversed
attr = C,SA
animtype = Medium
priority = 4,Hit
damage = ceil(100*fvar(11)*ifelse(var(42),1.25,1.0)),20                   ;Damage that move inflicts, guard damage
hitflag = MAF
guardflag = L
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-10
hitsound = s1,2
guardsound = s2,0
ground.type = Low
ground.slidetime = 21+3*((var(42)=1));16
ground.hittime = 21+3*((var(42)=1));16
air.hittime = 21+3*((var(42)=1))
guard.slidetime = 17;12
guard.hittime = 17;12
ground.velocity = -4,-6.5
air.velocity = -1.5,-4
getpower = 80,80
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 1203
fall = 1
fall.recover = 0
yaccel = 0.5
forcestand = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(8)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1203, CS]
type = changestate
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; Dimensional Rift - Z Version
[Statedef 1204]
facep2 = 1
type = A
movetype = A
physics = N
ctrl = 0
poweradd = 0
anim = 1204+0*floor(var(57):=0)
sprpriority = 1

[State 0, Width]
type = Width
trigger1 = animelemtime(5)<0
edge = 40,40
player = 0,0

[State 1204, Turn]
type = turn
trigger1 = time = 1
trigger1 = p2dist x < 0

[State 2000, Teleport FX]
type = helper
trigger1 = animelemtime(1)=0
helpertype = normal
name = "Teleport Clone"
id = 1213
stateno = 21200
pos = 0,0
postype = p1
ownpal = 0
facing = 1

[State 1201, PA]
type = posadd
trigger1 = time = 0
y = -150

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 420,0
channel = 0

[State 1203, VelSet]
Type = VelSet
Trigger1 = animelemtime(1)=1
X = 1.0
y = -2.0

[State 1203, VelSet]
Type = VelSet
Trigger1 = animelemtime(3)=0
X = -2.5
y = -1.0

[State 1204, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1200,30
channel = 3
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 21220
ID = 21220
pos = 20,-50
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 1100, Helper]
Type = Helper
Trigger1 = animelemtime(3)=0
OwnPal = 1
PosType = P1
Name = "Needle"
Pos = 40,-60
ID = 21220
StateNo = 21220

[State 1100, Helper]
Type = Helper
Trigger1 = animelemtime(3)=0
OwnPal = 1
PosType = P1
Name = "Needle"
Pos = 40,-60
ID = 21221
StateNo = 21220

[State 1100, Helper]
Type = Helper
Trigger1 = animelemtime(3)=0
OwnPal = 1
PosType = P1
Name = "Needle"
Pos = 40,-60
ID = 21222
StateNo = 21220

[State 1204, STS]
type = statetypeset
trigger1 = animelemtime(3)=2
trigger1 = (var(1):=1)||1
movetype = I
ignorehitpause = 1

[State 1204, GRavity]
type = veladd
trigger1 = animelemtime(3)>0
y = 0.5
ignorehitpause =1 

[State 1201, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 1202

;---------------------------------------------------------------------------
; Dimensional Rift Teleport Clone
[Statedef 21200]
type = S
movetype = I
physics = N
anim = 1998
velset = 0,0

[State 1210, PSND]
type = playsnd
trigger1 = time = 0
value = 1200,1

[State 1210, CA]
type = changeanim
trigger1 = ishelper(1210)
value = 1200
elem = 3

[State 1210, CA]
type = changeanim
trigger1 = ishelper(1211)
value = 1201
elem = 2

[State 1210, CA]
type = changeanim
trigger1 = ishelper(1212)
value = 1203
elem = 2

[State 1210, CA]
type = changeanim
trigger1 = ishelper(1213)
value = 1204
elem = 2

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = SCA
time = -1
ignorehitpause = 1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, BTP]
type = bindtoroot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 1210, ALPHA]
type = trans
trigger1 = ishelper(1210)
trans = addalpha
alpha = 256-floor(256.0*time/10.0),0+floor(256.0*time/10.0)

[State 1210, AngleDraw]
Type = AngleDraw
Trigger1 = ishelper(1210)
Scale = 1.0-0.1*time,1.0+0.2*time
ignorehitpause = 1

[State 1210, ALPHA]
type = trans
trigger1 = !ishelper(1210)
trans = addalpha
alpha = floor(256.0*time/10.0),256-floor(256.0*time/10.0)

[State 1210, AngleDraw]
Type = AngleDraw
Trigger1 = !ishelper(1210)
Scale = 0.1*time, 3.0-0.2*time
ignorehitpause = 1

[State 1210, Zeeky]
type = destroyself
trigger1 = time > 10
trigger2 = root,movetype = H

;---------------------------------------------------------------------------
; Dimension Rift Z Projectile
[Statedef 21220]
type = A
movetype = A
physics = N
anim = 21221
velset = 0,0
sprpriority = 5

[State 21220, NHB]
type = nothitby
trigger1 = time = 0
value = ,AT,AP
time = -1
ignorehitpause = 1

[State 21220, HOR]
type = hitoverride
trigger1 = time = 0
time = -1
attr = SCA,AA,AP
slot = 0
stateno = 21221
ignorehitpause = 1

[State 21220, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21220, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21220, CondVarSet]
type = null
triggerall = time = 0
trigger1 = ishelper(21220)
trigger1 = (fvar(0):=-30.0)||1
trigger2 = ishelper(21221)
trigger2 = (fvar(0):=-55.0)||1
trigger3 = ishelper(21222)
trigger3 = (fvar(0):=-80.0)||1

[State 21220, VelS]
type = velset
trigger1 = 1
x = 10.0*cos(fvar(0)*pi/180.0)
y = -10.0*sin(fvar(0)*pi/180.0)
ignorehitpause = 1

[State 21220, Angledraw]
type = angledraw
trigger1 = 1
value = fvar(0)
ignorehitpause = 1

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(8*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, HitDef]
type = Hitdef
triggerall = !((root,var(34))&floor(exp(8*ln(2)) + 0.5))
trigger1 = time
trigger1 = !movecontact && !movereversed
attr = S,SP
animtype = Hard
damage = ceil(50*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),10
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 0,10
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = s1,13
guardsound = s2,0
ground.type = High
ground.slidetime = 17
ground.hittime = 17
air.hittime = 17
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -3.0
guard.velocity = -3.0
air.velocity = -3.0,-6.25
airguard.velocity = -3.0,-6.25
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 30,30
givepower = 15,15
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 1220

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1220)
trigger1 = target(1220),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State 21220, PVS]
type = parentvarset
trigger1 = movehit
fvar(10) = (root,fvar(10))*0.88*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
persistent = 0
ignorehitpause = 1

[State 21220, CS]
type = changestate
trigger1 = movecontact||movereversed
trigger2 = vel y > 0
trigger2 = pos y >= -(vel y)
value = 21221

;---------------------------------------------------------------------------
; Dimension Rift Z Projectile
[Statedef 21221]
type = A
movetype = I
physics = N
anim = 21222
velset = 0,0
sprpriority = 5
velset = 0.25*(vel x),-0.25*(vel y)
movehitpersist = 1

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(8*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 21221, VA]
type = varadd
trigger1 = time 
fvar(0) = -20.0
ignorehitpause = 1

[State 21220, Angledraw]
type = angledraw
trigger1 = 1
value = fvar(0)
ignorehitpause = 1

[State 21220, NHB]
type = nothitby
trigger1 = time = 0
value = SCA,AA,AT,AP
time = -1
ignorehitpause = 1

[State 21220, ASS]
type = assertspecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 21220, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/160.0),256
ignorehitpause = 1

[State 21221, CS]
type = changestate
trigger1 = time >= 16
value = 999

;---------------------------------------------------------------------------
; Rain Dance
[Statedef 1300]
type = U
movetype = A
physics = N
ctrl = 0
poweradd = 45
anim = 1300+1*(var(10)=2)+2*(var(10)>=3)+5*(statetype=A)+0*floor(var(24):=0)+0*floor(var(57):=0)
velset = 0,0
sprpriority = 1
juggle = 0

[State 1300, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype!=A
statetype = S
physics = S

[State 0, Turn]
type = Turn
trigger1 = statetype!=A
trigger1 = time = 0
trigger1 = p2dist x < 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(9*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1300, STS]
type = statetypeset
trigger1 = animelemtime(3)>=0
statetype = A
physics = N
ignorehitpause = 1

[State 1300, VelSet]
type = VelSet
trigger1 = animelemtime(3)=0
x = 6
y = -6.5

[State 1300, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 200,0
channel = 0

[State 1300, VelSet]
type = VelSet
trigger1 = animelemtime(7)=0
x = 5.75+1.5*(var(10)=2)+2.75*(var(10)>=3)
y = -0.25

[State 1300, VelSet]
type = VelMul
trigger1 = animelemtime(7)>=0
x = 0.95

[State 1000, Explod]
Type = Explod
Trigger1 = animelemtime(8)=0
Anim = 21300
ID = 21300
Pos = 0,0
PosType = P1
BindTime = -1
SprPriority = 5
removetime = -1
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1
IgnoreHitPause = 0

[State 1300, PSND]
type = playsnd
trigger1 = animelemtime(8)=0||animelemtime(9)=0||animelemtime(10)=0||animelemtime(11)=0
value = 0,3
channel = 3

[State 1300, MHR]
type = movehitreset
trigger1 = animelemtime(9)=0||animelemtime(10)=0||animelemtime(11)=0

[State 210, HITDEF]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(9*ln(2)) + 0.5)),0,1) || var(24)
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(8)>=0 && animelemtime(9)<0
trigger2 = animelemtime(9)>=0 && animelemtime(10)<0
trigger3 = animelemtime(10)>=0 && animelemtime(11)<0
trigger4 = animelemtime(11)>=0 && animelemtime(12)<0
attr = A,SA
animtype = back
damage = ceil(27*(fvar(11)/cond(var(57)=4,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),5                   ;Damage that move inflicts, guard damage
priority = 4,Hit
hitflag = MAF
guardflag = HA
pausetime = 4,4
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-4
hitsound = s1,1
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 22+3*((var(42)=1))
ground.hittime = 22+3*((var(42)=1))
air.hittime = 22+3*((var(42)=1))
ground.velocity = -0.25,-2.6
air.velocity = -0.25,-4.6
down.hittime = 22
getpower = 20,20
givepower = 10,10
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 1300

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(1300)
trigger1 = target(1300),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 4;Change index
ignorehitpause = 1
persistent = 0

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(8)>=0 && animelemtime(9)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(9)>=1 && animelemtime(10)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(10)>=1 && animelemtime(11)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(11)>=1 && animelemtime(12)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(12)>=0
trigger2 = animelemtime(11)>=1 && animelemtime(12)<0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animelemtime(13)>=0
id = 21300
ignorehitpause = 1
;persistent = 

[State 1000, Explod]
Type = Explod
Trigger1 = animelemtime(13)=0
Anim = 21301
ID = 21301
Pos = 0,0
PosType = P1
BindTime = 8
SprPriority = 5
removetime = -2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1
IgnoreHitPause = 0

[State 1301, VS]
type = veladd
trigger1 = animelemtime(13)>=0
y = 0.5

[State 1301, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1301

;---------------------------------------------------------------------------
; Rain Dance Land
[Statedef 1301]
type = S
movetype = I
physics = S
ctrl = 0
poweradd = 0
anim = 1310
velset = 0,0
sprpriority = 1
movehitpersist = 1

[State 1001, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1001, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1001, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Guard Cancel Counter
[Statedef 1900]
type = U
movetype = A
physics = N
velset = 0,0
;anim = 1900
poweradd = 0
ctrl = 0
sprpriority = 1
;facep2 = 1

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 30
;ignorehitpause = 
;persistent = 

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 21900;1999
stateno = 21900;1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 20;0
anim = -1
sound = S4,3
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 20;30
darken = 0

[State 1900, CS]
type = changestate
trigger1 = time>=20
trigger1 = (var(10):=1)||1
trigger1 = (var(44):=1)||1
value = 1000

;-----------------------
; Guard Cancel Use Effect
[Statedef 21900]
anim = 1999
velset = 0,0
sprpriority = 3

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 1999, Angleset]
type = angleadd
trigger1 = 1
value = -10

[State 1999, Varadd]
type = varadd
trigger1 = time <= 20
var(0) = 1

[State 1999, Angledraw]
type = angledraw
trigger1 = 1
scale = 0.5+0.15*var(0),0.5+0.15*var(0)

[State 700, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-ifelse(time<30,0,floor(256.0*(time-30)/40.0)),256

[State 700, Zeeky]
type = destroyself
trigger1 = time >= 70