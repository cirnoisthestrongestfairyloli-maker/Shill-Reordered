;---------------------------------------------------------------------------
; FC
[Statedef 1000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1000+1*(var(10)=2)+2*(var(10)>=3)
poweradd = 60
ctrl = 0
sprpriority = 1
facep2 = 1

[State 800, CS]
type = changestate
trigger1 = numtarget(1000)
trigger1 = movehit
value = ifelse(var(62) = 1, 1010, 1001) ;Abstract Reordered: grab cancelled from 236 goes straight into the throw up
ignorehitpause = 1
persistent = 0

[State 1000, Startup Invuln]
type = nothitby
trigger1 = animelemtime(3)<0
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = 220,0
channel = 0

[State 1000, IDDQD]
type = HitDef
trigger1 = animelemtime(2)>=0 && animelemtime(3)<0
trigger1 = var(30)=0 ;Throw Limited
trigger1 = var(62) != 1
attr = S,ST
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
id = 1000
numhits = 0

[State 1000, AR rekka pull]
type = TargetBind
triggerall = var(62) = 1
triggerall = numtarget
triggerall = !movecontact
triggerall = target, MoveType = H
trigger1 = animelemtime(2) >= -6 && animelemtime(3) < 0
pos = 40, target, Pos Y - Pos Y
ignorehitpause = 1


[State 1000, AR hit grab]
type = HitDef
trigger1 = animelemtime(2)>=0 && animelemtime(3)<0
trigger1 = var(30)=0 ;Throw Limited
trigger1 = var(62) = 1 ;Abstract Reordered: from 236 it is a hit grab (hits opponents in hitstun / air) so it combos
attr = S,NA
hitflag = MAFD
guardflag = 
fall.animtype = Diagup
priority = 7,Hit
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
id = 1000
numhits = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(3)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; FC
[Statedef 1001]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1010
ctrl = 0
sprpriority = 1

[State 1001, ST]
type = targetstate
trigger1 = time = 0
id = 1000
value = 1050

[State 1001, TB]
type = TargetBind
trigger1 = time = 0
id = 1000
pos = 25,0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1,0
channel = 3

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0;||animelemtime(20)=0
id = 1000
value = 1051

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(20)=0
id = 1000
value = 1052

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
value = 200,0
channel = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(20)=0
value = 220,0
channel = 0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0;||animelemtime(20)=0
value = 1,1
channel = 3

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(20)=0
value = 1,8
channel = 3

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(2)=0
time = 12
freq = 60
ampl = -4

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(2)=0
id = 1000
value = -18
kill = 0

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
id = 1000
value = ceil((-ceil(5.0*fvar(11)))*0.91)
kill = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
anim = 8000+(random%2)
ID = 8000
pos = 38,-10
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

[State 0, Explod]
type = Explod
trigger1 = animelemtime(20)=0
anim = 8020+(random%2)
ID = 8000
pos = 38,-10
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

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(20)=0
id = 1000
value = ceil((-ceil((155+20*(var(10)=2)+40*(var(10)>=3))*fvar(11))+0*floor(var(4):=1))*0.91)
kill = 1

[State 1001, HitAdd]
type = hitadd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0||animelemtime(20)=0
value = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
time = 4
freq = 120
ampl = -2

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(20)=0
time = 20
freq = 120
ampl = -16

[State 0, PA]
type = poweradd
trigger1 = animelemtime(20)=0
value = 200

[State 0, PA]
type = targetpoweradd
trigger1 = animelemtime(20)=0
id = 1000
value = 100

[State 1050, CA2]
type = changestate
trigger1 = animtime = 0
value = 1002

;Abstract Reordered: heavy air Soil Tilling lands into the same multi-punch barrage as the ground grab (target id 1600)
[Statedef 7802]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1010
ctrl = 0
sprpriority = 1

[State 7802, Land]
type = posset
trigger1 = time = 0
y = 0

[State 1001, ST]
type = targetstate
trigger1 = time = 0
id = 1600
value = 1050

[State 1001, TB]
type = TargetBind
trigger1 = time = 0
id = 1600
pos = 25,0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1,0
channel = 3

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0;||animelemtime(20)=0
id = 1600
value = 1051

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(20)=0
id = 1600
value = 7804

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
value = 200,0
channel = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(20)=0
value = 220,0
channel = 0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0;||animelemtime(20)=0
value = 1,1
channel = 3

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(20)=0
value = 1,8
channel = 3

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(2)=0
time = 12
freq = 60
ampl = -4

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(2)=0
id = 1600
value = -18
kill = 0

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
id = 1600
value = ceil((-ceil(5.0*fvar(11)))*0.91)
kill = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
anim = 8000+(random%2)
ID = 8000
pos = 38,-10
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

[State 0, Explod]
type = Explod
trigger1 = animelemtime(20)=0
anim = 8020+(random%2)
ID = 8000
pos = 38,-10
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

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(20)=0
id = 1600
value = ceil((-ceil((155+20*(var(10)=2)+40*(var(10)>=3))*fvar(11))+0*floor(var(4):=1))*0.91)
kill = 1

[State 1001, HitAdd]
type = hitadd
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0||animelemtime(20)=0
value = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(7)=0||animelemtime(10)=0||animelemtime(12)=0
trigger2 = animelemtime(15)=0||animelemtime(17)=0
time = 4
freq = 120
ampl = -2

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(20)=0
time = 20
freq = 120
ampl = -16

[State 0, PA]
type = poweradd
trigger1 = animelemtime(20)=0
value = 200

[State 0, PA]
type = targetpoweradd
trigger1 = animelemtime(20)=0
id = 1600
value = 100

[State 1050, CA2]
type = changestate
trigger1 = animtime = 0
value = 1002

;---------------------------------------------------------------------------
; FC
[Statedef 1002]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1011
ctrl = 0
sprpriority = 1

[State 1002, VS]
type = velset
trigger1 = time = 0
x = -2
y = -6

[State 1002, Grav]
type = veladd
trigger1 = time
y = 0.5

[State 1002, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1003

;---------------------------------------------------------------------------
; FC
[Statedef 1003]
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

[State 1003, POS]
type = posset
trigger1 = time = 0
y = 0

[State 1003, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Soil Tilling - Followup
[Statedef 1010]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1020
ctrl = 0
sprpriority = 1

[State 1001, ST]
type = targetstate
trigger1 = time = 0
id = 1000
value = 1060

[State 1010, T]
type = turn
trigger1 = var(10)<=1
trigger1 = animelemtime(2)=0

[State 1001, TB]
type = TargetBind
trigger1 = time=0||animelemno(0)=2
id = 1000
pos = 25,0
[State 0, TargetFacing]
type = TargetFacing
trigger1 = time=0||animelemno(0)=2
value = -1
ID = 1000

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1,0
channel = 3

[State 1001, ST]
type = targetstate
trigger1 = animelemtime(3)=0
id = 1000
value = 1061

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 220,0
channel = 0

[State 1001, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 0,2

[State 1001, TargetLifeAdd]
type = targetlifeadd
trigger1 = animelemtime(3)=0
id = 1000
value = ceil((-ceil((35.0)*fvar(11))+0*floor(var(4):=1))*0.91)
kill = 1

[State 1001, HitAdd]
type = hitadd
trigger1 = animelemtime(3)=0
value = 1

[State 0, PA]
type = poweradd
trigger1 = animelemtime(3)=0
value = 40

[State 0, PA]
type = targetpoweradd
trigger1 = animelemtime(3)=0
id = 1000
value = 20

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1


;---------------------------------------------------------------------------
; FC
[Statedef 1050]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 1050, CA2]
type = changeanim2
trigger1 = time = 0
value = 1050

;---------------------------------------------------------------------------
; FC
[Statedef 1051]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 1050, CA2]
type = changeanim2
trigger1 = time = 0
value = 1051

;---------------------------------------------------------------------------
; FC
[Statedef 1052]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 1050, CA2]
type = changeanim2
trigger1 = time = 0
value = 1052

[State 1052, Selfstate]
type = selfstate
trigger1 = animelemtime(2)>=60
value = ifelse(!alive,5150,5120)

;---------------------------------------------------------------------------
; Abstract Reordered: EX air grab hitstate - the opponent stays down for about 1.7 seconds (hittable OTG)
[Statedef 7804]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 7804, Anim]
type = ChangeAnim2
trigger1 = time = 0
value = 4151

[State 7804, Get up]
type = SelfState
trigger1 = time >= 100
value = ifelse(!alive,5150,5120)

;---------------------------------------------------------------------------
; Soil Till Follow
[Statedef 1060]
type = S
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 1050, CA2]
type = changeanim2
trigger1 = time = 0
value = 1060

;---------------------------------------------------------------------------
; Follow Up Hitstate
[Statedef 1061]
type = A
movetype = H
physics = N
sprpriority = 1

[State 1050, CA2]
type = changeanim2
trigger1 = time = 0
value = 1061

[State 851, Bind]
type = velset
trigger1 = animelemtime(1)=0
x = -1.0
y = -12.5

[State 851, Accel]
type = veladd ;Gravity
trigger1 = animelemtime(1)>0
y = 0.5

[State 851, Hitground]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 852

;---------------------------------------------------------------------------
; 623
[Statedef 1100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1100+1*(var(10)=2)+2*(var(10)>=3)
poweradd = 45
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 7000
ID = 7000
pos = 20,0
postype = p1 ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1100, PA]
type = posadd
trigger1 = animelemtime(3)=0
x = 12

[State 1100, VS]
type = velset
trigger1 = animelemno(0)=[3,4]
x = 4.0+4.0*(var(10)=2)+8.0*(var(10)>=3)

[State 1100, ProjInv]
type = nothitby
triggerall = animelemtime(6)<0;animelemtime(3)=0
trigger1 = var(10)<=2
trigger2 = var(10)>=3
trigger2 = animelemtime(3)>=0
value = ,AP
time = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1100,0
channel = 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1100,10;0,1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(3)>=0
trigger1 = animelemtime(6)<0
trigger1 = numhelper(21100)=0
helpertype = normal
name = "ProjAbsorb"
id = 21100
stateno = 21100
pos = 0,0
postype = p1
ownpal = 1
facing = 1
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "Petals"
id = 21110
stateno = 21110
pos = 100,-53
postype = p1
ownpal = 1
facing = 1

[State 100, Effect]
type = helper
triggerall = animelemtime(3)%4=0
trigger1 = animelemtime(3)>=0 && animelemtime(5)<0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = 58,-53
postype = p1
stateno = 10100
ownpal = 1
facing = 1

[State 1200, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
animtype = heavy
damage = ceil((100+10*(var(10)=2)+20*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),20+2*(var(10)=2)+4*(var(10)>=3)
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
ground.slidetime = 24+3*((var(42)=1))
ground.hittime = 24+3*((var(42)=1))
air.hittime = 24+3*((var(42)=1))
guard.hittime = 19
guard.slidetime = 19
ground.velocity = -4.0
air.velocity = -4.0,-4.0
getpower = 60,60
givepower = 30,30
yaccel = 0.5
fall = 0
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 1100

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 623 Projectile Hitbox
[Statedef 21100]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21101
ctrl = 0
sprpriority = 1

[State 21100, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = 1
attr = SCA,AP,AT
slot = 0
stateno = 21101
time = -1
ignorehitpause = 1
;persistent = 

[State 21100, BTR]
type = bindtoroot
trigger1 = 1
pos = 46,-52
ignorehitpause = 1

[State 21100, ASS]
type = assertspecial
trigger1 = 1
flag = invisible
flag2 = noshadow
ignorehitpause = 1

[State 21100, Zeeky]
type = destroyself
trigger1 = root,stateno = 1100
trigger1 = root,animelemtime(6)>=0
trigger2 = root,stateno != 1100

;---------------------------------------------------------------------------
; 623 Projectile Hitbox
[Statedef 21101]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1998
ctrl = 0
sprpriority = 1

[State 21100, Zeeky]
type = destroyself
trigger1 = root,stateno = 1100
trigger1 = root,animelemtime(6)>=0
trigger2 = root,stateno != 1100

[State 21100, Zeeky]
type = changestate
trigger1 = 1
value = 21100
ignorehitpause = 1

;---------------------------------------------------------------------------
; 623 Projectile Effect
[Statedef 21110]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21301
ctrl = 0
sprpriority = 5

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21110, AD]
type = angledraw
trigger1 = 1
value = 90
;scale=2.0,2.0
ignorehitpause = 1

[State 21110, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21100, Zeeky]
type = destroyself
trigger1 = animtime = 0

;---------------------------------------------------------------------------
; 623 Projectile Hitbox
[Statedef 21120]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21110
ctrl = 0
sprpriority = 4

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21100, BTR]
type = bindtoroot
trigger1 = 1
pos = 12,-52
ignorehitpause = 1

[State 21120, AD]
type = angledraw
trigger1 = 1
scale = 0.5*ifelse(var(0)<4,var(0)/4.0,1.0),0.75
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 21120
ID = 21120
pos = floor(100.0*ifelse(var(0)<4,var(0)/4.0,1.0)),0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -1
scale = 1,1
sprpriority = 5
ownpal = 0
removeongethit = 0

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 21120
anim = 21120
pos = floor(100.0*ifelse(var(0)<4,var(0)/4.0,1.0)),0
postype = p1 ;p2,front,back,left,right
scale = 0.5*ifelse(var(0)<4,var(0)/4.0,1.0),0.5*ifelse(var(0)<4,var(0)/4.0,1.0)

[State 21100, Zeeky]
type = changestate;destroyself
trigger1 = root,stateno = 1100
trigger1 = root,animelemtime(5)>=5
trigger2 = root,stateno != 1100
value = 21121

[State 21100, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
; 623 Projectile Hitbox
[Statedef 21121]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 4

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21120, AD]
type = angledraw
trigger1 = time
scale = 0.5*ifelse(var(0)<4,var(0)/4.0,1.0),0.75
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 21120
anim = 21120
pos = floor(100.0*ifelse(var(0)<4,var(0)/4.0,1.0)),0
postype = p1 ;p2,front,back,left,right
scale = 0.5*ifelse(var(0)<4,var(0)/4.0,1.0)+0.025*time,0.5*ifelse(var(0)<4,var(0)/4.0,1.0)+0.025*time
trans = addalpha
alpha = 256-floor(256.0*time/8.0),floor(256.0*time/8.0)

[State 21121, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/8.0),floor(256.0*time/8.0)
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = time>=8
id = 21120
ignorehitpause = 1
;persistent = 

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 21121
ID = 21121
pos = -10+floor(100.0*ifelse(var(0)<4,var(0)/4.0,1.0)),0
postype = p1 ;p2,front,back,left,right
facing = 1
vel = -1.0,-5
accel = -0.1,0.4
removetime = 27
pausemovetime = 0
scale = 0.5,0.5;1.0,1.0
sprpriority = 6
ownpal = 0
removeongethit = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 21121
ID = 21121
pos = floor(100.0*ifelse(var(0)<4,var(0)/4.0,1.0)),0
postype = p1 ;p2,front,back,left,right
facing = 1
vel = 0.1,-5
accel = 0,0.4
removetime = 27
pausemovetime = 0
scale = 0.5,0.5;1.0,1.0
sprpriority = 6
ownpal = 0
removeongethit = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 21121
ID = 21121
pos = 10+floor(100.0*ifelse(var(0)<4,var(0)/4.0,1.0)),0
postype = p1 ;p2,front,back,left,right
facing = 1
vel = 1,-4
accel = 0.1,0.2
removetime = 27
pausemovetime = 0
scale = 0.5,0.5;1.0,1.0
sprpriority = 6
ownpal = 0
removeongethit = 0
ignorehitpause = 1

[State 21121, Zeeky]
type = destroyself
trigger1 = time>=8

[State 21100, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
; 421
[Statedef 1200]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1200+1*(var(10)=2)+2*(var(10)>=3)+0*(var(13):=0)
poweradd = 45
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1200, CS]
type = changestate
trigger1 = movehit
trigger1 = numtarget(1200)
value = 1201
ignorehitpause = 1
persistent = 0

[State 1200, Beauty of Nature Cancel Proration]
type = varset
trigger1 = time = 0
trigger1 = prevstateno = 2100
;fvar(10) = fvar(10)*0.6;0.8
var(13)=1

[State 1200, PA]
type = posadd
trigger1 = animelemtime(2)=0
x = 2

[State 1200, PA]
type = posadd
trigger1 = animelemtime(3)=0
x = 20

[State 1200, VS]
type = velset
trigger1 = animelemtime(3)=0
trigger1 = var(10)>=2
x = 5+5*(var(10)>=3)

[State 1200, AD]
type = attackdist
trigger1 = 1
value = 0
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1200,0
channel = 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 1200, 1]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(3*ln(2)) + 0.5)),0,1) || var(13)
trigger1 = animelemtime(3)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
damage = ceil(ifelse(var(13),20,10+10*(var(10)=2)+20*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),20
guardflag =
hitflag = AF
priority = 4,Hit
pausetime = 0,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-101
hitsound = s1,2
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
fall.recover = cond(var(13),0,1);1
fall.recovertime = cond(var(13),99999,120);120
p2facing = 1
ID = 1200

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 421
[Statedef 1201]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1210
ctrl = 0
sprpriority = 1

[State 0, Width]
type = Width
trigger1 = 1
edge = 50,0
ignorehitpause = 1
;persistent = 

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1200,1
channel = 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 800,0
channel = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(1200)
value = 1250

[State 1201, TS]
type = targetbind
trigger1 = time = 0
trigger1 = numtarget(1200)
id = 1200
pos = 44,-101

[State 1201, TS]
type = targetstate
trigger1 = animelemtime(3)=0
trigger1 = numtarget(1200)
value = 1251

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(3)=0
trigger1 = numtarget(1200)
id = 1200
pos = 44,0

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 0,1

[State 1201, TS]
type = targetstate
trigger1 = animelemtime(7)=0
trigger1 = numtarget(1200)
value = 351;1252

[State 1201, HA]
type = hitadd
trigger1 = animelemtime(7)=0
value = 1

[State 1201, TLA]
type = targetlifeadd
trigger1 = animelemtime(7)=0
id = 1200
value = ceil((-ceil(ifelse(var(13),40.0,70.0)*fvar(11)))*0.91)

[State 1201, TLA]
type = poweradd
trigger1 = animelemtime(7)=0
value = 160

[State 1201, TLA]
type = targetpoweradd
trigger1 = animelemtime(7)=0
id = 1200
value = 80

[State 0, Explod]
type = Explod
trigger1 = animelemtime(7)=0
anim = 8020+(random%2)
ID = 8000
pos = 51,-41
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

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(7)=0
fvar(10) = fvar(10)*0.75*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 1,10

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 421
[Statedef 1250]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 1250, CA]
type = changeanim2
trigger1 = time = 0
value = 1250

;---------------------------------------------------------------------------
; 421
[Statedef 1251]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 1250, CA]
type = changeanim2
trigger1 = time = 0
value = 1251

;---------------------------------------------------------------------------
; 421
[Statedef 1252]
type = A
movetype = H
physics = S
velset = -5,0
ctrl = 0
sprpriority = 0

[State 1250, CA]
type = changeanim2
trigger1 = time = 0
value = 1252

[State 1252, SS]
type = selfstate
trigger1 = animtime=0
value = ifelse(alive,5120,5150)

;---------------------------------------------------------------------------
; 623p: Flowers in the Wind
[Statedef 1300]
type = S
movetype = A
physics = S
velset = 0,0
anim = cond(prevstateno=1900,1305,1300+1*(var(10)=2)+2*(var(10)>=3))+0*floor(var(24):=0)+0*floor(var(25):=cond(var(10)<=2,3,9))+0*floor(var(57):=0)
poweradd = 45*(prevstateno!=1900)
ctrl = 0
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

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0 && (prevstateno=1900)
value = SCA,AA,AP,AT
time = 12
ignorehitpause = 1
[State 2000, NotHitBy]
type = NotHitBy
trigger1 = var(10)>=3
trigger1 = time=0 && (prevstateno!=1900)
value = SCA,AA,AP,AT
time = 24
ignorehitpause = 1

[State 1300, VS]
type = velset
trigger1 = var(10)<=1
trigger1 = animelemno(0)=[3,8]
trigger2 = var(10)=2
trigger2 = animelemno(0)=[3,19]
x = 2.0

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1300,10
[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1300,11

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
trigger2 = var(10)>=2 && (animelemtime(9)=0||animelemtime(15)=0)
trigger3 = var(10)>=3 && animelemtime(21)=0
anim = 21300
ID = 21300
pos = 0,-56
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
bindtime=-1
scale = 1,1.5
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
trigger2 = var(10)>=2 && (animelemtime(9)=0||animelemtime(15)=0)
trigger3 = var(10)>=3 && animelemtime(21)=0
anim = 21301
ID = 21301
pos = 0,0;-56
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1.5
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1300,0
channel = 0

[State 1300, MHR]
type = movehitreset
triggerall = var(25)>0
trigger1 = animelemtime(5)=0||animelemtime(7)=0
trigger2 = var(10)>=2
trigger2 = animelemtime(9)=0||animelemtime(11)=0||animelemtime(13)=0||animelemtime(15)=0||animelemtime(17)=0||animelemtime(19)=0

[State 1200, HITDEF]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(4*ln(2)) + 0.5)),0,1)||var(24)
triggerall = !movecontact && !movereversed
trigger1 = animelemno(0)=3||animelemno(0)=5||animelemno(0)=7
trigger2 = var(10)>=2
trigger2 = animelemno(0)=9||animelemno(0)=11||animelemno(0)=13||animelemno(0)=15||animelemno(0)=17||animelemno(0)=19
attr = S,SA
animtype = heavy
damage = ceil((33-16*(var(10)>=3))*(fvar(11)/cond(var(57)=1,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),6-3*(var(10)>=3)
priority = 4,hit
hitflag = MAF
guardflag = MA
pausetime = 6-2*(var(10)>=3),6-2*(var(10)>=3)
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-52
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.slidetime = 26+3*((var(42)=1))
ground.hittime = 26+3*((var(42)=1))
air.hittime = 26+3*((var(42)=1))
guard.hittime = 20
guard.slidetime = 20
ground.velocity = -(2.0-cond((var(10)>=3),cond(animelemno(0)=19,1.5,2.0),0))*ifelse(p2dist x<0,-1,1),-8.0+cond((var(10)>=3),cond(animelemno(0)=19,-6.0,8.0),0.0)
air.velocity = -(2.0-cond((var(10)>=3),cond(animelemno(0)=19,1.5,2.0),0))*ifelse(p2dist x<0,-1,1),-8.0+cond((var(10)>=3),cond(animelemno(0)=19,-6.0,6.0),0.0)
getpower = (26-13*(var(10)>=3))*(prevstateno!=1900),(26-13*(var(10)>=3))*(prevstateno!=1900)
givepower = (13-7*(var(10)>=3)),(13-7*(var(10)>=3))
yaccel = 0.5
fall = 1-cond((var(10)>=3),cond(animelemno(0)=19,0,1),0)
air.fall = 1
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
var(57) = 1;Change index
ignorehitpause = 1
persistent = 0

[State 1200, Multihit]
type = varadd
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(3)>=0 && animelemtime(4)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(5)>=0 && animelemtime(6)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(7)>=0 && animelemtime(8)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = var(10)>=2 && var(25)>0
trigger1 = animelemtime(9)>=0 && animelemtime(10)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = var(10)>=2 && var(25)>0
trigger1 = animelemtime(11)>=0 && animelemtime(12)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = var(10)>=2 && var(25)>0
trigger1 = animelemtime(13)>=0 && animelemtime(14)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = var(10)>=2 && var(25)>0
trigger1 = animelemtime(15)>=0 && animelemtime(16)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = var(10)>=2 && var(25)>0
trigger1 = animelemtime(17)>=0 && animelemtime(18)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = var(10)>=2 && var(25)>0
trigger1 = animelemtime(19)>=0 && animelemtime(20)<1
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.9085,0.968)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(3)>=0 && animelemtime(4)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0
[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(5)>=0 && animelemtime(6)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0
[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(7)>=0 && animelemtime(8)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0

[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(9)>=0 && animelemtime(10)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0
[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(11)>=0 && animelemtime(12)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0
[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(13)>=0 && animelemtime(14)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0

[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(15)>=0 && animelemtime(16)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0
[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(17)>=0 && animelemtime(18)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0
[State 1200, Multihit]
type = varadd
trigger1 = animelemtime(19)>=0 && animelemtime(20)<1
trigger1 = movecontact
var(25) = -1
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = var(10)<=1 && (animelemtime(8)=0 || ((animelemno(0)=7 && (movecontact||movereversed))))
trigger2 = var(10)>=2 && (animelemtime(20)=0 || ((animelemno(0)=19 && (movecontact||movereversed))))
trigger3 = var(25)<=0
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Creeping Thyme
[Statedef 1400]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1400+10*(var(10)=2)+20*(var(10)>=3)+0*floor(var(11):=0)
poweradd = 45
ctrl = 0
sprpriority = 1
facep2 = 1

[State 800, CS]
type = changestate
trigger1 = numtarget(1000)
trigger1 = movehit
value = ifelse(var(62) = 1, 1010, 1001) ;Abstract Reordered: grab cancelled from 236 goes straight into the throw up
ignorehitpause = 1
persistent = 0

[State 1400, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1400,0
channel = 0

[State 1400, VS]
type = velset
trigger1 = animelemtime(5)>=0
x = 3.0+3.0*(var(10)=2)+6.0*(var(10)>=3)

[State 1400, PSND]
type = playsnd
trigger1 = animelemtime(5)=0||animelemtime(7)=0||animelemtime(9)=0
value = 40,0
channel = 2

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(5)>=0
trigger1 = !movecontact && !movereversed
trigger1 = var(30)=0 ;Throw Limited
attr = S,ST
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
id = 1000
numhits = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 1400, CS]
type = changestate
trigger1 = animtime = 0
value = 1401

[State 1406, Timer]
type = varadd
trigger1 = 1
var(11) = 1

;---------------------------------------------------------------------------
; Creeping Thyme Whiff
[Statedef 1401]
type = S
movetype = I
physics = S
anim = 1401
poweradd = 0
ctrl = 0
sprpriority = 1
;facep2 = 1

[State 1400, VS]
type = velset
trigger1 = animelemtime(3)<0
x = 4.0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 0,1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 220,0
channel = 0

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Grab - Part 2
[Statedef 1402]
type = A
movetype = A
physics = N
ctrl = 0
anim = 830
velset = 0,0
sprpriority = 1

[State 830, PSND]
type = playsnd
trigger1 = time = 0
value = 1,0

[State 0, Width]
type = Width
trigger1 = 1
edge = 38,0
ignorehitpause = 1
;persistent = 

[State 801, TS]
type = targetstate
trigger1 = time = 0
id = 1400
value = 860

[State 801, TF]
type = targetfacing
trigger1 = time = 0
trigger2 = animelemtime(2)=0
value = -1
id = 1400

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(2)<0
id = 1400
pos = 44,0

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(2)>=0
id = 1400
pos = 50,-25

[State 4110, VS]
type = velset
trigger1 = animelemtime(2)=0
x = 3.0
y = -6.0

[State 4110, Grav]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.5

[State 4110, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= (-vel y)
value = 1403

;---------------------------------------------------------------------------
; "Air Grab"
[Statedef 1403]
type = S
movetype = A
physics = N
velset = 0,0
anim = 4111
ctrl = 0
sprpriority = 1

[State 810, TS]
type = poweradd
trigger1 = animelemtime(1)=0
value = 160

[State 810, TS]
type = targetpoweradd
trigger1 = animelemtime(1)=0
id = 1400
value = 80

[State 810, TS]
type = targetlifeadd
trigger1 = animelemtime(1)=0
id = 1400
value = ceil((-ceil((160+25*(var(10)=2)+50*(var(10)>=3))*fvar(11))+0*floor(var(4):=1))*0.91)

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

[State 0, Width]
type = Width
trigger1 = 1
edge = 40,0
ignorehitpause = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(1400)
id = 1400
value = 861

[State 1201, TS]
type = targetbind
trigger1 = time = 0
id = 1400
pos = 30,0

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
value = 1404

;---------------------------------------------------------------------------
; Air Grab
[Statedef 1404]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1011
ctrl = 0
sprpriority = 1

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
value = 1405

;---------------------------------------------------------------------------
; Air Grab
[Statedef 1405]
type = S
movetype = I
physics = N
velset = 0,0
anim = 47
ctrl = 0
sprpriority = 1

[State -3, Landing Sound]
type = PlaySnd
trigger1 = Time = 0
value = s40,0

[State 1405, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(1400)
id = 1400
value = 862

[State 1002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Fantastic Spring Flowers
[Statedef 1500]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1500+1*(var(10)=2)+2*(var(10)>=3)
poweradd = 30
ctrl = 0
sprpriority = 1
facep2 = 1

[State 0, AttackDist]
type = AttackDist
trigger1 = time>=0
value = 90+60*(var(10)=2)+120*(var(10)>=3)
ignorehitpause = 1
;persistent = 

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1400,0
channel = 0

; Abstract Reordered: 22 tracks the opponent.
;  L: tracks when they are close (within 170), otherwise the usual spot.
;  M: slower startup; tracks ONLY when they are far (full screen), otherwise the usual spot.
;  H: two flowers, one after the other, both tracking (a barrage).
[State 1500, M slower startup]
type = ChangeAnim
trigger1 = var(10) = 2 && AnimElemNo(0) = 4 && Time < 26
value = Anim
elem = 4
ignorehitpause = 1

[State 2000, Spellcard Effect L]
type = helper
trigger1 = animelemtime(5)=0 && var(10)<=1
helpertype = normal
name = "VinesNStuff"
id = 21500
stateno = 21500
pos = ifelse(P2Dist X <= 170, ifelse(P2Dist X<40,40,ifelse(P2Dist X>170,170,P2Dist X)), 90),0
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect M]
type = helper
trigger1 = animelemtime(5)=0 && var(10)=2
helpertype = normal
name = "VinesNStuff"
id = 21500
stateno = 21500
pos = ifelse(P2Dist X >= 240, ifelse(P2Dist X<240,240,ifelse(P2Dist X>520,520,P2Dist X)), 180),0
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect H 1]
type = helper
trigger1 = animelemtime(5)=0 && var(10)>=3
helpertype = normal
name = "VinesNStuff"
id = 21500
stateno = 21500
pos = ifelse(P2Dist X<60,60,ifelse(P2Dist X>450,450,P2Dist X)),0
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect H 2]
type = helper
trigger1 = animelemtime(5)=14 && var(10)>=3
helpertype = normal
name = "VinesNStuff"
id = 21500
stateno = 21500
pos = ifelse(P2Dist X<60,60,ifelse(P2Dist X>450,450,P2Dist X)),0
postype = p1
ownpal = 1
facing = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Fantastic Spring Flower
[Statedef 21500]
movetype = A
physics = N
ctrl = 0
anim = 21500
sprpriority = 5

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1100,10

[State 1010, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,0
ignorehitpause = 1

[State 0, AttackDist]
type = AttackDist
trigger1 = 1
value = 80

[State 1102, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AP,AT
ignorehitpause = 1

[State 1102, HOR]
type = HitOverride
trigger1 = time = 0
attr = SCA,AA,AP,AT
slot = 0
stateno = 21501
time = -1
ignorehitpause = 1

[State 1010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(32) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(32)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(32) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1012, HD]
type = HitDef
trigger1 = ifelse((root,var(34)&floor(exp(5*ln(2)) + 0.5)),ifelse((root,var(10))>=3,1,0),1) ;Abstract Reordered: both heavy flowers can hit
trigger1 = animelemtime(1)>=0 && animelemtime(3)<0
trigger1 = !((enemynear,statetype = L) && (root,var(60) = 1))
trigger1 = !movecontact && !movereversed
attr = S,SP
animtype = medium
damage = ceil(root,fvar(11)*70.0),14
hitflag = MAFD
guardflag = L
getpower = 60,60
givepower = 30,30
sparkno = s8020+(random%2)
guard.sparkno = S8030
pausetime = 0,6
guard.pausetime = 0,6
sparkxy = -10,0
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 24
ground.hittime = 24
guard.slidetime = 21
guard.hittime = 21
ground.velocity = -1.2,-12.5-0.5*((root,var(10)) >= 2)-0.5*((root,var(10)) >= 3)
air.animtype = Back
airguard.velocity = -1.0,-2.0
air.velocity = -1.2,-12.5-0.5*((root,var(10)) >= 2)-0.5*((root,var(10)) >= 3)
yaccel = 0.5
fall = 1
air.fall = 1
fall.recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
p2facing = 1
id = 1500

[State 22L, remember lying]
type = VarSet
trigger1 = animelemtime(1) >= 0 && animelemtime(3) < 0
var(5) = (enemynear,statetype = L)
ignorehitpause = 1

[State 22L, OTG spent]
type = ParentVarSet
trigger1 = movehit = 1 && var(5) = 1
var(60) = 1
ignorehitpause = 1

[State 22L, cancel into supers]
type = ParentVarSet
trigger1 = movehit = 1
var(1) = 1
ignorehitpause = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(3)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
trigger1 = 0 ;Abstract Reordered: no hard knockdown, so she can extend
value = 6020
ID = 1500
ignorehitpause = 1

[State 1012, PVA]
type = parentvarset
trigger1 = movehit = 1
fvar(10) = root,fvar(10)*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)

[State 1010, Zeeky]
type = changestate
trigger1 = animelemtime(7)=0
trigger2 = root,stateno != 1500
ignorehitpause = 1
value = 21501

[State 1010, Zeeky]
type = destroyself
trigger1 = frontedgedist <= -80
trigger2 = backedgedist <= -80

;--------------------------
; Fantastic Spring Flower
[Statedef 21501]
movetype = I
physics = N
ctrl = 0
sprpriority = 5
velset = 0,0
movehitpersist = 1

[State 1102, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AP,AT
ignorehitpause = 1

[State 1102, HOR]
type = HitOverride
trigger1 = time = 0
attr = SCA,AA,AP,AT
slot = 0
stateno = 21501
time = -1
ignorehitpause = 1

[State 1011, T]
type = trans
trigger1 = animelemtime(7)>=0
ignorehitpause = 1
trans = addalpha
alpha = 256-floor(256.0*animelemtime(7)/10.0),floor(256.0*animelemtime(7)/10.0)

[State 1011, ASS]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1011, Zeeky]
type = changestate;destroyself
trigger1 = animelemtime(7)>=10
value = 999

;---------------------------------------------------------------------------
; AirThrow
[Statedef 1600]
type = A
movetype = A
physics = N
velset = 0,0
anim = 1600+1*(var(10)=2)+2*(var(10)>=3)
poweradd = 45
ctrl = 0
sprpriority = 1
facep2 = 1

[State 800, CS]
type = changestate
trigger1 = numtarget(1600)
trigger1 = movehit
value = 1602
ignorehitpause = 1
persistent = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
trigger1 = var(10)>=2
value = 1100,10

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(3)=0
trigger1 = var(10)>=2
helpertype = normal
name = "Petals"
id = 21110
stateno = 21110
pos = 100,-53
postype = p1
ownpal = 1
facing = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
trigger1 = var(10)>=2
anim = 7000
ID = 7000
pos = 20,0
postype = p1 ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1000, PSND]
type = velset
trigger1 = animelemtime(3)=0
trigger1 = var(10)>=2
x = 6.5

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 0,1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 220,0
channel = 0

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = A,NA ;Abstract Reordered: a normal-attack hit that binds, so the grab also catches opponents in hitstun (combos)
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
id = 1600
numhits = 0

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
trigger1 = var(30)=0 ;Throw Limited
trigger1 = ((enemynear(0),stateno=[350,351]) && (p2movetype=H))

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(6)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 1600, VelMul]
type = velmul
trigger1 = animelemtime(6)=0
x = 0.9

[State 1600, VS]
type = veladd
trigger1 = animelemtime(7)>=0
y = 0.5

[State 1000, CS]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1601

;---------------------------------------------------------------------------
; Air Grab
[Statedef 1601]
type = S
movetype = I
physics = N
velset = 0,0
anim = 47
ctrl = 0
sprpriority = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State -3, Landing Sound]
type = PlaySnd
trigger1 = time = 0
value = 40,0

[State 1002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Grab - Part 2
[Statedef 1602]
type = A
movetype = A
physics = N
ctrl = 0
anim = 830
velset = 0,0
sprpriority = 1

[State 830, PSND]
type = playsnd
trigger1 = time = 0
value = 1,0

[State 0, Width]
type = Width
trigger1 = 1
edge = 38,0
ignorehitpause = 1
;persistent = 

[State 801, TS]
type = targetstate
trigger1 = time = 0
id = 1600
value = 860

[State 801, TF]
type = targetfacing
trigger1 = time = 0
trigger2 = animelemtime(2)=0
value = -1
id = 1600

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(2)<0
id = 1600
pos = 44,0

[State 1201, TS]
type = targetbind
trigger1 = animelemtime(2)>=0
id = 1600
pos = 50,-25

[State 4110, VS]
type = velset
trigger1 = animelemtime(2)=0
x = 3.0
y = -6.0

[State 4110, Grav]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.5

[State 4110, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= (-vel y)
value = ifelse(var(10) >= 3, 7802, 1603)

;---------------------------------------------------------------------------
; "Air Grab"
[Statedef 1603]
type = S
movetype = A
physics = N
velset = 0,0
anim = 4111
ctrl = 0
sprpriority = 1

[State 810, TS]
type = poweradd
trigger1 = animelemtime(1)=0
value = 160

[State 810, TS]
type = targetpoweradd
trigger1 = animelemtime(1)=0
id = 1400
value = 80

[State 810, TS]
type = targetlifeadd
trigger1 = animelemtime(1)=0
id = 1600
value = ceil((-ceil((170+25*(var(10)=2)+50*(var(10)>=3))*fvar(11))+0*floor(var(4):=1))*0.91)

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

[State 0, Width]
type = Width
trigger1 = 1
edge = 40,0
ignorehitpause = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(1600)
id = 1600
value = 861

[State 1201, TS]
type = targetbind
trigger1 = time=0
id = 1600
pos = 30,0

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
value = 1604

;---------------------------------------------------------------------------
; Air Grab
[Statedef 1604]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1011
ctrl = 0
sprpriority = 1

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
value = 1605

;---------------------------------------------------------------------------
; Air Grab
[Statedef 1605]
type = S
movetype = I
physics = N
velset = 0,0
anim = 47
ctrl = 0
sprpriority = 1

[State -3, Landing Sound]
type = PlaySnd
trigger1 = Time = 0
value = s40,0

[State 1405, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1201, TS]
type = targetstate
trigger1 = time = 0
trigger1 = numtarget(1600)
id = 1600
value = 7803 ;Abstract Reordered: stays down longer so 22L can follow

[State 1002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 623p: Flower Parasol Charge
[Statedef 1700]
type    = S
movetype = A
physics = S
ctrl = 0
poweradd = 45
anim = 1700+1*(var(10)=2)+2*(var(10)>=3)
velset = 0,0
juggle = 0
facep2 = 1

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(11):=80)||1
trigger1 = (var(12):=16)||1
trigger2 = var(10)=2
trigger2 = (var(11):=90)||1
trigger2 = (var(12):=18)||1
trigger3 = var(10)>=3
trigger3 = (var(11):=100)||1
trigger3 = (var(12):=20)||1

[State 1400, CS]
type = changestate
trigger1 = 1
value = 1701

;---------------------------------------------------------------------------
; 623p: Flower Parasol Charge
[Statedef 1701]
type    = S
movetype = A
physics = U;S
ctrl = 0
poweradd = 0
velset = 0,0
sprpriority = 1
movehitpersist=1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 2000, Spellcard Effect]
type = helper
trigger1 = prevstateno=1700
trigger1 = animelemtime(5)=0
helpertype = normal
name = "Petals"
id = 21110
stateno = 21110
pos = 100,-53
postype = p1
ownpal = 1
facing = 1
[State 0, Explod]
type = Explod
trigger1 = prevstateno=1700
trigger1 = animelemtime(5)=0
anim = 7000
ID = 7000
pos = 20,0
postype = p1  ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1400, Armor Damage Reduction]
type = VarSet
triggerall = prevstateno = 1700
trigger1 = var(10)<=1
trigger1 = animelemtime(6)>=0 && animelemtime(12)<0
trigger2 = var(10)=2
trigger2 = animelemtime(6)>=0 && animelemtime(16)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(6)>=0 && animelemtime(15)<0
fvar(8) = life
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
triggerall = prevstateno = 1700
trigger1 = var(10)=2
trigger1 = animelemtime(6)>=0 && animelemtime(16)<0
attr = SCA,AA,AP
slot = 0
stateno = 1702
time = 1
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
;triggerall = prevstateno = 1700
trigger1 = var(10)>=3
trigger1 = animelemtime(6)>=0 && animelemtime(15)<0
attr = SCA,AP
slot = 0
stateno = 1702
time = 1
ignorehitpause = 1

[State 100, Effect]
type = helper
triggerall = animelemtime(6)%4=0
trigger1 = var(10)<=1
trigger1 = animelemtime(6)>=0 && animelemtime(12)<0
trigger2 = var(10)=2
trigger2 = animelemtime(6)>=0 && animelemtime(16)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(6)>=0 && animelemtime(15)<0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = 38,-42
postype = p1
stateno = 10100
ownpal = 1
facing = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(1) = 0
value = 1100,0
channel = 0

[State 1300, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1100,10

[State 1400, STS]
type = statetypeset
trigger1 = var(10)<=1
trigger1 = AnimElemtime(6)>=0 && animelemtime(12)<0
trigger2 = var(10)=2
trigger2 = animelemtime(6)>=0 && animelemtime(16)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(6)>=0 && animelemtime(15)<0
physics = N
ignorehitpause = 1

[State 1400, STS]
type = statetypeset
trigger1 = var(10)<=1
trigger1 = AnimElemtime(12)>=0
trigger2 = var(10)=2
trigger2 = animelemtime(16)>=0
trigger3 = var(10)>=3
trigger3 = animelemtime(14)>=0
physics = S
ignorehitpause = 1

[State 1300, VS]
type = velset
trigger1 = var(10)<=1
trigger1 = AnimElemtime(6)>=0 && animelemtime(12)<0
trigger2 = var(10)=2
trigger2 = animelemtime(6)>=0 && animelemtime(16)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(6)>=0 && animelemtime(15)<0
x = 6.0+3.0*(var(10)>=2)+3.0*(var(10)>=3)

[State 1000, Hitdef]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
triggerall = movecontact = 0 && movereversed=0
trigger1 = var(10)<=1
trigger1 = animelemtime(6)>=0 && animelemtime(12)<0
trigger2 = var(10)=2
trigger2 = animelemtime(6)>=0 && animelemtime(16)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(6)>=0 && animelemtime(15)<0
attr = S, SA
animtype  = Back;hard
damage = ceil(var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),var(12)
priority = 4,hit
hitflag = MAF
guardflag = MA
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-50
hitsound   = s1,2
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 27+3*((var(42)=1))
ground.hittime = 27+3*((var(42)=1))
air.hittime = 27+3*((var(42)=1))
guard.hittime = 21-8*(var(10)=2)-9*(var(10)>=3);21-1*(var(10)=2)-2*(var(10)>=3)
guard.slidetime = 21-8*(var(10)=2)-9*(var(10)>=3);21-1*(var(10)=2)-2*(var(10)>=3)
ground.velocity = -6.0-4.0*(var(42)!=0),-(6.0+2.0*(var(42)!=0))*(var(10)>=3||(var(42)!=0))
air.velocity = -6.0-4.0*(var(42)!=0),-6.0-2.0*(var(42)!=0)
getpower = 60,60
givepower = 30,30
yaccel = 0.5
fall = 0+1*(var(10)>=3||(var(42)!=0))
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=29+20*(var(42)!=0)+3*(var(42)!=0)+var(34)*cond((var(42)!=0),2,1))<=1,1,var(32))+10;hitstun+pausetime value
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 1700

[State 420, Dizzy]
type = TargetState
triggerall = numtarget(1700)
trigger1 = movehit=1 && !movereversed
trigger1 = !target(1700),ishelper
trigger1 = (var(42)!=0)
value = 260
ID = 1700
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1400, STS]
type = statetypeset
trigger1 = movecontact||movereversed
trigger2 = var(10)<=1
trigger2 = animelemtime(12)>=0
trigger3 = var(10)=2
trigger3 = animelemtime(16)>=0
trigger4 = var(10)>=3
trigger4 = animelemtime(15)>=0
movetype = I
ignorehitpause = 1
;persistent=0

[State 1400, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 623p: Flower Parasol Charge - Armor State
[Statedef 1702]
type    = S
movetype= H;A
physics = S
ctrl = 0
sprpriority = 1
movehitpersist=1
hitdefpersist=1

;Armor Flag
[State -2, Armor Flag]
type = varset
trigger1 = 1
sysvar(3) = 1
ignorehitpause = 1

[State 1105, CS]
type = changestate
trigger1 = life<=0
value = 5000
ignorehitpause = 1

[State -2, DefenseMulSet]
type = LifeAdd
triggerall = Alive && MoveType = H
trigger1 = (fvar(8) - life)>0
value = floor((0.2-1.0)*ifElse((fvar(8)-life) < life,-(fvar(8)-life),0))

[State 1401, Armor Damage Reduction]
type = VarSet
trigger1 = 1
fvar(8) = life
ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = 1400,12
channel = 6

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 8030
ID = 8030
pos = 20,-55
postype = p1  ;p2,front,back,left,right
facing = -1
bindtime = 1
removetime = -2
scale = 2.0,2.0
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = 1
value = anim
elem = animelemno(0)-1
ignorehitpause = 1 
;persistent = 

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = ,AA,AP
time = 1
ignorehitpause = 1
;persistent = 

[State 1201, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0

[State 0, PosFreeze]
type = PosFreeze
trigger1 = 1
value = 1
ignorehitpause = 1

[State 1105, CS]
type = changestate
trigger1 = time
trigger1 = gethitvar(hitshaketime)<=1
value = 1701
ignorehitpause = 1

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
time = 50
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
trigger1 = (var(46):=1)||1
value = 1300

;-----------------------
; Guard Cancel Use Effect
[Statedef 21900]
anim = 1999
velset = 0,0
sprpriority = 3

[State 24000, ASS]
type = assertspecial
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