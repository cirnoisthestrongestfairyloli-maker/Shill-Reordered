;---------------------------------------------------------------------------
; Demon Lord Walk
[Statedef 1000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1000+10*(var(10)=2)+20*(var(10)>=3)+0*floor(var(24):=0)+0*floor(var(57):=0)
poweradd = 45
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, Hitflag]
type = varset
trigger1 = time = 0
var(11)=0
ignorehitpause = 1

[State 1000, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(8)=0
statetype = A
physics = N
ignorehitpause = 1 

[State 1000, Displacement]
type = posadd
trigger1 = animelemtime(4)=0
x = 14
[State 1000, Displacement]
type = posadd
trigger1 = animelemtime(6)=0
x = 24

[State 1000, VelS]
type = velset
trigger1 = var(10)<=1
trigger1 = animelemtime(8)=0
x = 21.0
y = -9.0
[State 1000, VelS]
type = velset
trigger1 = var(10)=2
trigger1 = animelemtime(8)=0
x = 10.0
y = -9.0 
[State 1000, VelS]
type = velset
trigger1 = var(10)>=3
trigger1 = animelemtime(8)=0
x = 6.0
y = -9.0

[State 1000, Push]
type = playerpush
trigger1 = animelemtime(8)>=0
value = 0
ignorehitpause = 1

[State 1000, Grav/Air Resistance]
type = veladd
trigger1 = var(10)<=1
trigger1 = animelemtime(8)>0
y = 1.5
x = -1.0
[State 1000, Grav/Air Resistance]
type = veladd
trigger1 = var(10)=2
trigger1 = animelemtime(8)>0
y = 1.5
x = -0.1
[State 1000, Grav/Air Resistance]
type = veladd
trigger1 = var(10)>=3
trigger1 = animelemtime(8)>0
y = 1.5
x = -0.06

[State 4000, Effect]
type = helper
trigger1 = animelemtime(8)=0
helpertype = normal
name = "SmokeMachine"
ID = 21000
pos = 0,0
postype = p1
stateno = 21000
ownpal = 1
facing = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = animelemtime(8)>=0
value = ,AP
time = 1
ignorehitpause = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 200,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 1000,10
channel = 1

[State 200, 1]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(1*ln(2)) + 0.5)),0,1) || var(24)
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(8)>=0
attr = S,SA
damage = ceil((81-25*(var(10)=2)-38*(var(10)>=3))*(fvar(11)/cond(var(57)=3,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),16-5*(var(10)=2)-7*(var(10)>=3)
animtype = Back
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 8,8
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-36
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 19
guard.hittime = 19
ground.velocity = -12.0+5.5*(var(10)=2)+7.5*(var(10)>=3),-8.5+2.0*(var(10)=2)+0.0*(var(10)>=3)
air.type = Low
air.velocity = -12.0+5.5*(var(10)=2)+7.5*(var(10)>=3),-8.5+2.0*(var(10)=2)+0.0*(var(10)>=3)
getpower = 80-20*(var(10)=2)-40*(var(10)>=3),80-20*(var(10)=2)-40*(var(10)>=3)
givepower = 40-10*(var(10)=2)-20*(var(10)>=3),40-10*(var(10)=2)-20*(var(10)>=3)
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1000

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State -2, DMG]
type = varset
trigger1 = movehit
trigger1 = var(50)>0
var(49) = ceil((81-25*(var(10)=2)-38*(var(10)>=3))*0.5*fvar(11))
ignorehitpause = 1
persistent = 0

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(1000)
trigger1 = target(1000),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State Here they go pew pew boom]
type = TargetState
trigger1 = movehit
trigger1 = numtarget(1000)
trigger1 = var(42)!=0
trigger1 = !(target(1000),ishelper) || (PlayerIDExist((target(1000),id)))
value = 260 ;661
ID = 1000
ignorehitpause = 1
persistent = 0

[State 1000, Hitflag]
type = varset
trigger1 = movecontact
var(11)=1
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=1,0.70,cond(var(10)<=2,0.775,0.825))*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1005*(var(10)<=1)+1001*(var(10)>=2)

;---------------------------------------------------------------------------
; Demon Lord Walk - Hit 2
[Statedef 1001]
type = S
movetype = A
physics = S
;velset = 0,0
anim = 1011;+10*(var(10)>=3);+10*(statetype=A)
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 0

[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(8)=0
statetype = A
physics = N
ignorehitpause = 1 

[State 1000, Displacement]
type = posadd
trigger1 = animelemtime(2)=0
x = 14
[State 1000, Displacement]
type = posadd
trigger1 = animelemtime(6)=0
x = 24

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = Veladd
trigger1 = animelemtime(8)<0
trigger1 = abs(vel x) >= Const(movement.stand.friction.threshold)
x = -1

[State 52, 4]
type = VelSet
trigger1 = animelemtime(8)<0
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State 1000, VelS]
type = velset
trigger1 = var(10)=2
trigger1 = animelemtime(8)=0
x = 10.0
y = -9.0
[State 1000, VelS]
type = velset
trigger1 = var(10)>=3
trigger1 = animelemtime(8)=0
x = 6.0
y = -9.0

[State 1000, Push]
type = playerpush
trigger1 = animelemtime(8)>=0
value = 0
ignorehitpause = 1

[State 1000, Grav/Air Resistance]
type = veladd
trigger1 = var(10)=2
trigger1 = animelemtime(8)>0
y = 1.5
x = -0.1
[State 1000, Grav/Air Resistance]
type = veladd
trigger1 = var(10)>=3
trigger1 = animelemtime(8)>0
y = 1.5
x = -0.06

[State 4000, Effect]
type = helper
trigger1 = animelemtime(8)=0
helpertype = normal
name = "SmokeMachine"
ID = 21000
pos = 0,0
postype = p1
stateno = 21000
ownpal = 1
facing = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = animelemtime(8)>=0
value = ,AP
time = 1
ignorehitpause = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 210,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 1000,10
channel = 1

[State 200, 1]
type = HitDef
triggerall = !ifelse((var(34)&floor(exp(1*ln(2)) + 0.5)),cond(var(11)=1,0,1),0) || var(24)
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(8)>=0
attr = S,SA
damage = ceil((61-13*(var(10)>=3))*(fvar(11)/cond(var(57)=3,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),12-2*(var(10)=3)
animtype = Back
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 8,8
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-36
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 19
guard.hittime = 19
ground.velocity = -12.0+7.0*(var(10)>=3),-8.5+1.0*(var(10)>=3)
air.type = Low
air.velocity = -12.0+7.0*(var(10)>=3),-8.5+1.0*(var(10)>=3)
getpower = 80-20*(var(10)=2)-40*(var(10)>=3),80-20*(var(10)=2)-40*(var(10)>=3)
givepower = 40-10*(var(10)=2)-20*(var(10)>=3),40-10*(var(10)=2)-20*(var(10)>=3)
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1000

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State -2, DMG]
type = varset
trigger1 = movehit
trigger1 = var(50)>0
var(49) = ceil((61-13*(var(10)>=3))*0.5*fvar(11))
ignorehitpause = 1
persistent = 0

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(1000)
trigger1 = target(1000),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State Here they go pew pew boom]
type = TargetState
trigger1 = movehit
trigger1 = numtarget(1000)
trigger1 = var(42)!=0
trigger1 = !(target(1000),ishelper) || (PlayerIDExist((target(1000),id)))
value = 260 ;661
ID = 1000
ignorehitpause = 1
persistent = 0

[State 1000, Hitflag]
type = varset
trigger1 = movecontact
var(11)=1
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*cond(var(10)<=2,0.775,0.825)*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1005*(var(10)<=2)+1002*(var(10)>=3)

;---------------------------------------------------------------------------
; Demon Lord Walk - Hit 3
[Statedef 1002]
type = S
movetype = A
physics = S
;velset = 0,0
anim = 1011
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 0

[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(8)=0
statetype = A
physics = N
ignorehitpause = 1 

[State 1000, Displacement]
type = posadd
trigger1 = animelemtime(2)=0
x = 14
[State 1000, Displacement]
type = posadd
trigger1 = animelemtime(6)=0
x = 24

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = Veladd
trigger1 = animelemtime(8)<0
trigger1 = abs(vel x) >= Const(movement.stand.friction.threshold)
x = -1

[State 52, 4]
type = VelSet
trigger1 = animelemtime(8)<0
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State 1000, VelS]
type = velset
trigger1 = animelemtime(8)=0
x = 6.0
y = -9.0

[State 1000, Push]
type = playerpush
trigger1 = animelemtime(8)>=0
value = 0
ignorehitpause = 1

[State 1000, Grav/Air Resistance]
type = veladd
trigger1 = animelemtime(8)>0
y = 1.5
x = -0.06

[State 4000, Effect]
type = helper
trigger1 = animelemtime(8)=0
helpertype = normal
name = "SmokeMachine"
ID = 21000
pos = 0,0
postype = p1
stateno = 21000
ownpal = 1
facing = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = animelemtime(8)>=0
value = ,AP
time = 1
ignorehitpause = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 220,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 1000,10
channel = 1

[State 200, 1]
type = HitDef
triggerall = !ifelse((var(34)&floor(exp(1*ln(2)) + 0.5)),cond(var(11)=1,0,1),0) || var(24)
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(8)>=0
attr = S,SA
damage = ceil(53.0*(fvar(11)/cond(var(57)=3,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),11
animtype = Back
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 8,8
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-36
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 19
guard.hittime = 19
ground.velocity = -12.0,-8.5
air.type = Low
air.velocity = -12.0,-8.5
getpower = 40,40
givepower = 20,20
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1000

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State -2, DMG]
type = varset
trigger1 = movehit
trigger1 = var(50)>0
var(49) = ceil(53*0.5*fvar(11))
ignorehitpause = 1
persistent = 0

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(1000)
trigger1 = target(1000),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State Here they go pew pew boom]
type = TargetState
trigger1 = movehit
trigger1 = numtarget(1000)
trigger1 = var(42)!=0
trigger1 = !(target(1000),ishelper) || (PlayerIDExist((target(1000),id)))
value = 260 ;661
ID = 1000
ignorehitpause = 1
persistent = 0

[State 1000, Hitflag]
type = varset
trigger1 = movecontact
var(11)=1
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.825*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1002, AR hit flag reset]
type = VarSet
trigger1 = Time = 0
var(53) = 0

[State 1002, AR hit flag]
type = VarSet
trigger1 = movehit
var(53) = 1
ignorehitpause = 1

[State 1002, AR no endlag on hit]
type = ChangeState
trigger1 = var(53) = 1 && statetype = A && vel y > 0 && pos y >= -(vel y)
value = 0
ctrl = 1

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1005

;---------------------------------------------------------------------------
; Aerial Down Strong Attack
[Statedef 1005]
type = S
movetype = I
physics = N
ctrl = 0
anim = 1005+10*(var(10)=2)+20*(var(10)>=3)
movehitpersist=1
facep2 = 0

[State 1001, PA]
type = posadd
trigger1 = animelemtime(2)=0
x = 14

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = Veladd
trigger1 = abs(vel x) >= Const(movement.stand.friction.threshold)
x = -1

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, VS]
type = varset
trigger1 = 1
var(1)=1

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;--------------------------
; Demon Lord Walk Smoke Generator
[Statedef 21000]
type = A
movetype = I
physics = N
juggle = 0
anim = 1998
velset = 0,0
sprpriority = 5

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21001
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21002
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21003
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21004
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21005
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21006
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21007
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21008
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Smoke"
ID = 21009
stateno = 21001
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0

[State 0, PalFX]
type = PalFX
trigger1 = 1 
time = 2
mul = 256-floor(256.0*time/50.0),256-floor(256.0*time/50.0),256-floor(256.0*time/50.0)
invertall = 0
color = 256

[State 1420, CS]
type = Destroyself
trigger1 = time>=50

;--------------------------
; Demon Lord Walk Smoke Generator
[Statedef 21001]
type = A
movetype = I
physics = N
juggle = 0
anim = 21000
velset = 0,0
sprpriority = 5

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, Helper]
type = null
triggerall = time = 0
trigger1 = ishelper(21001)
trigger1 = (var(0):=-15)||1
trigger2 = ishelper(21002)
trigger2 = (var(0):=-35)||1
trigger3 = ishelper(21003)
trigger3 = (var(0):=-55)||1
trigger4 = ishelper(21004)
trigger4 = (var(0):=-65)||1
trigger5 = ishelper(21005)
trigger5 = (var(0):=-95)||1
trigger6 = ishelper(21006)
trigger6 = (var(0):=-115)||1
trigger7 = ishelper(21007)
trigger7 = (var(0):=-135)||1
trigger8 = ishelper(21008)
trigger8 = (var(0):=-155)||1
trigger9 = ishelper(21009)
trigger9 = (var(0):=-170)||1

[State 21001, VS]
type = velset
trigger1 = time = 0
x = 9.0*cos(var(0)*pi/180.0)
y = 9.0*sin(var(0)*pi/180.0)

[State 21001, Wind Resistance]
type = velmul
trigger1 = time=[2,10]
x = 0.98
y = 0.75

[State 21001, Wind Resistance]
type = velmul
trigger1 = time>10
x = 0.98
y = 0.98

[State 0, PalFX]
type = PalFX
trigger1 = 1 
time = 2
mul = 256-floor(256.0*time/50.0),256-floor(256.0*time/50.0),256-floor(256.0*time/50.0)
invertall = 0
color = 256

[State 1420, CS]
type = Destroyself
trigger1 = time>=50

;---------------------------------------------------------------------------
; Demon Lord Cradle
[Statedef 1100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1100+1*(var(10)=2)+2*(var(10)>=3);+10*(statetype=A)
poweradd = 45*(prevstateno!=1900)
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1


[State DP, AR hit flag reset]
type = VarSet
trigger1 = Time = 0
var(53) = 0

[State DP, AR hit flag]
type = VarSet
trigger1 = movehit
var(53) = 1
ignorehitpause = 1
[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = var(10)<=1 && (prevstateno!=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 7
[State 0, NotHitBy]
type = NotHitBy
trigger1 = (prevstateno=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 26
ignorehitpause = 1
[State 0, NotHitBy]
type = NotHitBy
trigger1 = var(10)=2 && (prevstateno!=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 5
ignorehitpause = 1
[State 0, NotHitBy]
type = NotHitBy
trigger1 = var(10)>=3 && (prevstateno!=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 3
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1100,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1100,10
channel = 1

[State 4000, Effect]
type = helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "Aura"
ID = 21100+1*(var(10)>=2)
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1

[State 0, Width]
type = Width
triggerall = animelemtime(4)>=0
trigger1 = var(10)<=1
trigger1 = animelemtime(16)<0
trigger2 = var(10)=2
trigger2 = animelemtime(19)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(21)<0
edge = 30,3
ignorehitpause = 1
;persistent = 

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
statetype = A
physics = N
ignorehitpause = 1

[State 1100, VelS]
type = velset
trigger1 = animelemtime(5)=0
x = 5.0+1.25*(var(10)=2)+2.5*(var(10)>=3)
y = -5.0+1.1*(var(10)=2)+1.8*(var(10)>=3)

[State 1100, VelS]
type = velset
trigger1 = var(10)<=1
trigger1 = animelemtime(15)=0
trigger2 = var(10)=2
trigger2 = animelemtime(18)=0
trigger3 = var(10)>=3
trigger3 = animelemtime(20)=0
x = 2.5
y = -2.5

[State 1100, Grav]
type = veladd
trigger1 = var(10)<=1
trigger1 = animelemtime(15)>0
trigger2 = var(10)=2
trigger2 = animelemtime(18)>0
trigger3 = var(10)>=3
trigger3 = animelemtime(20)>0
y = 0.5

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
damage = ceil((100+20*(var(10)=2)+40*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),20+4*(var(10)=2)+8*(var(10)>=3)
animtype = Back
guardflag = M
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
air.type = Low
air.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
getpower = 80*(prevstateno!=1900),80*(prevstateno!=1900)
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1100
[State 200, 1]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
triggerall = !movecontact && !movereversed
triggerall = animelemtime(5)>=0
trigger1 = var(10)<=1 && animelemtime(14)<0
trigger2 = var(10)=2 && animelemtime(17)<0
trigger3 = var(10)>=3 && animelemtime(19)<0
attr = S,SA
damage = ceil((100+20*(var(10)=2)+40*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),20+4*(var(10)=2)+8*(var(10)>=3)
animtype = Back
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
air.type = Low
air.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
getpower = 80*(prevstateno!=1900),80*(prevstateno!=1900)
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1100

[State -2, DMG]
type = varset
trigger1 = movehit
trigger1 = var(50)>0
var(49) = ceil((100+20*(var(10)=2)+40*(var(10)>=3))*0.5*fvar(11))
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.75*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
trigger2 = (var(10)<=1) && (animelemtime(14)=0)
trigger3 = (var(10)=2) && (animelemtime(17)=0)
trigger4 = (var(10)>=3) && (animelemtime(19)=0)
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1101

;---------------------------------------------------------------------------
; Aerial Down Strong Attack
;Abstract Reordered: EX Demon Lord Cradle in the air (copy of 1100)
[Statedef 1190]
type = A
movetype = A
physics = N
velset = 0,0
anim = 1100+1*(var(10)=2)+2*(var(10)>=3);+10*(statetype=A)
poweradd = 45*(prevstateno!=1900)
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1


[State DP, AR hit flag reset]
type = VarSet
trigger1 = Time = 0
var(53) = 0

[State DP, AR hit flag]
type = VarSet
trigger1 = movehit
var(53) = 1
ignorehitpause = 1
[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = var(10)<=1 && (prevstateno!=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 7
[State 0, NotHitBy]
type = NotHitBy
trigger1 = (prevstateno=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 26
ignorehitpause = 1
[State 0, NotHitBy]
type = NotHitBy
trigger1 = var(10)=2 && (prevstateno!=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 5
ignorehitpause = 1
[State 0, NotHitBy]
type = NotHitBy
trigger1 = var(10)>=3 && (prevstateno!=1900)
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 3
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1100,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1100,10
channel = 1

[State 4000, Effect]
type = helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "Aura"
ID = 21100+1*(var(10)>=2)
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1

[State 0, Width]
type = Width
triggerall = animelemtime(4)>=0
trigger1 = var(10)<=1
trigger1 = animelemtime(16)<0
trigger2 = var(10)=2
trigger2 = animelemtime(19)<0
trigger3 = var(10)>=3
trigger3 = animelemtime(21)<0
edge = 30,3
ignorehitpause = 1
;persistent = 


[State 1100, VelS]
type = velset
trigger1 = animelemtime(5)=0
x = 5.0+1.25*(var(10)=2)+2.5*(var(10)>=3)
y = -5.0+1.1*(var(10)=2)+1.8*(var(10)>=3)

[State 1100, VelS]
type = velset
trigger1 = var(10)<=1
trigger1 = animelemtime(15)=0
trigger2 = var(10)=2
trigger2 = animelemtime(18)=0
trigger3 = var(10)>=3
trigger3 = animelemtime(20)=0
x = 2.5
y = -2.5

[State 1100, Grav]
type = veladd
trigger1 = var(10)<=1
trigger1 = animelemtime(15)>0
trigger2 = var(10)=2
trigger2 = animelemtime(18)>0
trigger3 = var(10)>=3
trigger3 = animelemtime(20)>0
y = 0.5

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
damage = ceil((100+20*(var(10)=2)+40*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),20+4*(var(10)=2)+8*(var(10)>=3)
animtype = Back
guardflag = M
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
air.type = Low
air.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
getpower = 80*(prevstateno!=1900),80*(prevstateno!=1900)
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1100
[State 200, 1]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
triggerall = !movecontact && !movereversed
triggerall = animelemtime(5)>=0
trigger1 = var(10)<=1 && animelemtime(14)<0
trigger2 = var(10)=2 && animelemtime(17)<0
trigger3 = var(10)>=3 && animelemtime(19)<0
attr = S,SA
damage = ceil((100+20*(var(10)=2)+40*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),20+4*(var(10)=2)+8*(var(10)>=3)
animtype = Back
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
air.type = Low
air.velocity = -2.0-4.0*(var(10)=2)-8.0*(var(10)>=3),-10.5
getpower = 80*(prevstateno!=1900),80*(prevstateno!=1900)
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 1100

[State -2, DMG]
type = varset
trigger1 = movehit
trigger1 = var(50)>0
var(49) = ceil((100+20*(var(10)=2)+40*(var(10)>=3))*0.5*fvar(11))
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.75*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
trigger2 = (var(10)<=1) && (animelemtime(14)=0)
trigger3 = (var(10)=2) && (animelemtime(17)=0)
trigger4 = (var(10)>=3) && (animelemtime(19)=0)
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1101

;---------------------------------------------------------------------------
; Aerial Down Strong Attack

[Statedef 1101]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1105
movehitpersist=1
facep2 = 0


[State DP, AR hit flag reset]
type = VarSet
trigger1 = Time = 0
var(53) = 0

[State DP, AR hit flag]
type = VarSet
trigger1 = movehit
var(53) = 1
ignorehitpause = 1
[State 1101, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, VS]
type = varset
trigger1 = movecontact
var(1)=1

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;--------------------------
; Demon Lord Cradle Aura
[Statedef 21100]
type = A
movetype = I
physics = N
juggle = 0
anim = 21100
velset = 0,0
sprpriority = 5

[State 21100, VS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21100, BTR]
type = bindtoroot
trigger1 = var(0)=0
trigger1 = root,stateno = 1100 || root,stateno = 1190
trigger1 = ishelper(21100)
pos = -24,0

[State 21100, BTR]
type = bindtoroot
trigger1 = var(0)=0
trigger1 = root,stateno = 1100 || root,stateno = 1190
trigger1 = ishelper(21101)
pos = -26,-10

[State 21100, AD]
type = angledraw
trigger1 = 1
value = -15*ishelper(21101)
scale = 1.5,1.5
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*var(1)/13.0),256
ignorehitpause =1 

[State 21100, Zeeky]
type = destroyself
trigger1 = root,stateno != 1100 && root,stateno != 1190
trigger2 = var(0)>=13

[State 21100, Timer]
type = varset
trigger1 = var(10)<=1 && (root,animelemtime(14)>=0)
trigger2 = var(10)=2 && (root,animelemtime(17)>=0)
trigger3 = var(10)>=3 && (root,animelemtime(19)>=0)
var(0) = 1
persistent = 0

[State 21100, Timer]
type = varadd
trigger1 = var(0)
var(1) = 1

;---------------------------------------------------------------------------
; Vampire Kiss
[Statedef 1200]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1200+1*(var(10)=2)+2*(var(10)>=3);+10*(statetype=A)
poweradd = 45
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State 1200, AR combo skip startup]
type = ChangeAnim
trigger1 = Time = 0 && p2movetype = H
value = anim
elem = 6

[State 800, CS]
type = changestate
trigger1 = numtarget(1200)
trigger1 = movehit
value = 1201
ignorehitpause = 1
persistent = 0

[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 800, AttackDist]
type = AttackDist
trigger1 = 1
value = 0

[State 1200, PSND]
type = playsnd
trigger1 = time = 0
value = 1200,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1200,10
channel = 1

[State 1200, VS]
type = velset
triggerall = animelemtime(6)>=0
;trigger1 = var(10)<=1
trigger1 = animelemtime(12)<0
x = (3.0+3.0*(var(10)=2)+6.0*(var(10)>=3))/0.85

[State 1604, HD]
type = hitdef
triggerall = ifelse((var(34)&floor(exp(3*ln(2)) + 0.5)),0,1)
triggerall = !movecontact
trigger1 = animelemtime(6)>=0 && animelemtime(12)<0 
attr = S,ST
hitflag = MAF
guardflag = 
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
id = 1200
guard.dist = 0
numhits = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(12)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1300, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Vampire Kiss - Hit
[Statedef 1201]
type = S
movetype = A
physics = S
ctrl = 0
velset = 0,0
anim = 1205+0*floor(fvar(10):=fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0))+0*(var(4):=1)
sprpriority = 1
facep2 = 0
movehitpersist = 1

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1,0

[State 1401, TS]
type = targetstate
trigger1 = time=0
ID = 1200
value = 1250
ignorehitpause = 1
persistent = 0

[State 1201, TB]
type = targetbind
trigger1 = time = 0
id = 1200
pos = 27,0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(5)=0
anim = 8005+(random%2)
ID = 8000
pos = 34,-65
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 9999
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1,10

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1200,11

[State 1201, HitAdd]
type = hitadd
trigger1 = animelemtime(5)=0
trigger2 = animelemtime(38)=0
value = 1

[State 1201, TLA]
type = targetlifeadd
trigger1 = animelemtime(6)>=1 && animelemtime(36)<0
value = -1
kill = 0

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)=0 && animelemtime(36)<0
trigger1 = target(1200),life>1
;persistent = 2
value = cond((target,life)>(5+10*(var(10)=2)+20*(var(10)>=3)),(5+10*(var(10)=2)+20*(var(10)>=3)),(target,life)-1)

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)=0 && animelemtime(36)<0
trigger1 = target(1200),life>1
trigger1 = var(50)>0
;persistent = 2
value = cond((target,life)>(5+10*(var(10)=2)+20*(var(10)>=3)),(5+10*(var(10)=2)+20*(var(10)>=3)),(target,life)-1)

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)>0 && animelemtime(36)<0
trigger1 = target(1200),life>1
persistent = 2
value = 1

[State 1201, TLA]
type = lifeadd
trigger1 = animelemtime(6)>0 && animelemtime(36)<0
trigger1 = target(1200),life>1
trigger1 = var(50)>0
persistent = 2
value = 1

[State 1201, PSND]
type = playsnd
trigger1 = animelemtime(38)=0
value = 1,2

[State 0, Explod]
type = Explod
trigger1 = animelemtime(38)=0
anim = 8010+(random%2)
ID = 8000
pos = 48,-41
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 9999
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 1201, TLA]
type = targetlifeadd
trigger1 = animelemtime(38)=0
value = -11-20*(var(10)=2)-40*(var(10)>=3)
kill = 1

[State 1201, TLA]
type = poweradd
trigger1 = animelemtime(38)=0
value = 80*cond(var(50)>0,0,1)

[State 1201, TLA]
type = targetpoweradd
trigger1 = animelemtime(38)=0
value = 40

[State 1201, STS]
type = statetypeset
trigger1 = animelemtime(39)=0
statetype = A
physics = N

[State 1201, VS]
type = velset
trigger1 = animelemtime(39)=0
x = -5.5
y = -5.5

[State 1401, TS]
type = targetstate
trigger1 = animelemtime(39)=0
ID = 1200
value = 1251
ignorehitpause = 1
persistent = 0

[State 1201, Grav]
type = veladd
trigger1 = animelemtime(39)>0
y = 0.5

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !NumTarget(1200)
trigger1 = animelemtime(39)<0
value = 890

[State 1201, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1202

;---------------------------------------------------------------------------
; Vampire Kiss Land
[Statedef 1202]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1206
movehitpersist=1
facep2 = 0

[State 1202, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1250, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1200,1
channel = 0

[State 1000, VS]
type = varset
trigger1 = 1
var(1)=1

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;------------------------------------------
; Vampire Kiss Grabbed
[Statedef 1250]
type = S
movetype = H
physics = N
sprpriority = 0

[State 1450, CA2]
type = changeanim2
trigger1 = time = 0
value = 1250

;-------------------------------------------
; Vampire Kiss Thrown
[Statedef 1251]
type = A
movetype = H
physics = N
sprpriority = 1

[state 4250, CA2]
type = changeanim2
trigger1 = time = 0
value = 1251

[State 810, Bind]
type = velset
trigger1 = animelemtime(1)=0
x = -12.5
y = -6.0

[State 807, Accel]
type = veladd ;Gravity
trigger1 = animelemtime(1)>0
y = 0.5

[State 807, hitground]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 854

;---------------------------------------------------------------------------
; Chain Gang
[Statedef 1300]
type = U
movetype = A
physics = N
velset = 0,0
anim = 1300+1*(var(10)>=3)+10*(statetype=A)+0*(var(11):=0)+0*(var(36):=0);+2*(var(10)>=3);+10*(statetype=A)
poweradd = 15
ctrl = 0
velset = 0,0
sprpriority = 1

[State 4000, Facep2]
type = turn
trigger1 = time = 0
trigger1 = statetype != A
trigger1 = p2dist x < 0

[State 4000, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S

[State 1300, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1300,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1300,10
channel = 1

[State 4000, Effect]
type = helper
trigger1 = animelemtime(6)=0
helpertype = normal
name = "Chain"
ID = 21300+1*(var(10)>=3)
pos = 10,-47
postype = p1
stateno = 21300
ownpal = 1
facing = 1

[State 1300, CS]
type = null
trigger1 = projhit21301=1
trigger1 = (var(11):=0)||1
trigger2 = projcontact21301=1 && projhit21301=0
trigger2 = (var(11):=1)||1
persistent = 0

[State 1300, CS]
type = changestate
trigger1 = projhit21301=1
trigger1 = numtarget
trigger1 = target,ishelper = 0
trigger1 = cond(numhelper(21301),cond((helper(21301),stateno=21303),0,1),1)
value = 1301

[State 1300, CS]
type = changestate
trigger1 = statetype != A
trigger1 = animtime = 0
value = 0
ctrl = 1

[State 1300, Grav]
type = veladd
trigger1 = statetype = A
trigger1 = animelemtime(12)>=0
y = 0.5

[State 1300, CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1303

;---------------------------------------------------------------------------
; Chain Gang
[Statedef 1301]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1305
poweradd = 0
ctrl = 0
sprpriority = 1
facep2 = 1

[State 1301, TS]
type = targetstate
trigger1 = time = 0
id = 1301
value = 1350

[State Juggle Points Set]
type = VarSet
;trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1301, PS]
type = posset
trigger1 = animelemtime(4)>=0
trigger1 = numhelper(21311)
x = floor(helper(21311),pos x)-10*facing
y = floor(helper(21311),pos y)+47

[State 1301, PS]
type = posset
trigger1 = pos y > 0
y = 0

[State 1301, PS]
type = changestate
trigger1 = animelemtime(4)>0
trigger1 = numhelper(21311)=0
value = 1302

;---------------------------------------------------------------------------
; Chain Gang
[Statedef 1302]
type = A
movetype = I
physics = N
velset = 0,0
poweradd = 0
ctrl = 0
sprpriority = 1
facep2 = 0

[State 1301, TS]
type = targetstate
trigger1 = time = 0
id = 1301
value = 1351

[State 1302, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1303

[State 1302, VS]
type = veladd
trigger1 = 1
y = 0.5

;---------------------------------------------------------------------------
; Aerial Down Strong Attack
[Statedef 1303]
type = S
movetype = I
physics = N
ctrl = 0
anim = 1306
movehitpersist=1
facep2 = 0

[State 1303, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = Veladd
trigger1 = abs(vel x) >= Const(movement.stand.friction.threshold)
x = -1

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, VS]
type = varset
trigger1 = 1
var(1)=1

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;------------------------------------------
; Chain Gang Grabbed
[Statedef 1350]
type = U
movetype = H
physics = N
velset = 0,0
sprpriority = 0

[State 1350, PS]
type = posset
trigger1 = pos y > 0
y = 0

[State 1450, CA2]
type = changeanim2
trigger1 = time = 0
value = 1350

;-------------------------------------------
; Chain Gang Thrown
[Statedef 1351]
type = A
movetype = H
physics = N
sprpriority = 0

[State 1350, SS]
type = changestate
trigger1 = time>=16
value = 1352

;-------------------------------------------
; Chain Gang Thrown
[Statedef 1352]
type = A
movetype = H
physics = N
sprpriority = 0

[State 1350, SS]
type = selfstate
trigger1 = 1
value = 5000

;--------------------------
; Chain Gang Chain Head
[Statedef 21300]
type = A
movetype = I
physics = N
juggle = 0
anim = 21300
velset = 0,0
sprpriority = 5

[State 21100, VS]
type = varset
trigger1 = time = 0
var(50) = root,var(10)

[State 21300, CA]
type = changeanim
trigger1 = time = 0
trigger1 = var(50)>=0
value = 21305

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = var(50)<=2
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = var(50)>=3
value = ,AA,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = var(50)>=3
attr = SCA,AA,AP,AT
slot = 0
stateno = 21303
time = -1
ignorehitpause = 1
;persistent = 

[State 24010, CondVarset]
type = null
triggerall = time < 16
trigger1 = numenemy
trigger1 = (fvar(20):= (enemynear(0),pos x - pos x) * facing) || 1
trigger1 = (fvar(21):= enemynear(0),pos y - pos y + enemynear(0),const(size.mid.pos.y)) || 1
trigger1 = (fvar(22):=((fvar(20)**2.0)+(fvar(21)**2.0))**0.5) || 1
trigger2 = !numenemy
trigger2 = (fvar(20):= 320.0) || 1
trigger2 = (fvar(21):= 0.0) || 1
trigger2 = (fvar(22):=((fvar(20)**2.0)+(fvar(21)**2.0))**0.5) || 1
persistent = 0

[State 21300, AA]
type = varset;add
trigger1 = time<2;16
trigger1 = numenemy
trigger1 = p2dist y+enemynear,const(size.mid.pos.y) != 0
persistent = 0
fvar(30) = ceil(atan(fvar(21)/fvar(20))*180.0/pi)

[State 21300, Set High/Low Bound]
type = varset
trigger1 = fvar(30)<0
trigger2 = fvar(30)>=360
fvar(30) = ceil(360+fvar(30))%360

[State 21300, VelS]
type = velset
trigger1 = time<16
x = cond((fvar(23):=(12.5*fvar(20)/fvar(22)))<1,-fvar(23),fvar(23));cos(fvar(30)*pi/180.0)
y = 12.5*fvar(21)/fvar(22);sin(fvar(30)*pi/180.0)

[State 2010, AS]
type = angleset
trigger1 = time=0
trigger1 = vel x != 0
value = atan(vel y/vel x)*(-180.0/pi)+((vel x<0)*180)
[State 2010, AS]
type = angleset
trigger1 = time = 0
trigger1 = vel x = 0
value = ifelse(vel y<0,90,-90)

[State 21300, AD]
type = angledraw
trigger1 = 1
;value = -fvar(30)
ignorehitpause = 1

[State 21300, Store All This Shit]
type = null
trigger1 = time<16
trigger1 = (var(0):=var(2))||1 ;X-pos 1
trigger1 = (var(1):=var(3))||1 ;Y-pos 1
trigger1 = (var(2):=var(4))||1 ;X-pos 2
trigger1 = (var(3):=var(5))||1 ;Y-pos 2
trigger1 = (var(4):=var(6))||1 ;X-pos 3
trigger1 = (var(5):=var(7))||1 ;Y-pos 3
trigger1 = (var(6):=var(8))||1 ;X-pos 4
trigger1 = (var(7):=var(9))||1 ;Y-pos 4
trigger1 = (var(8):=var(10))||1 ;X-pos 5
trigger1 = (var(9):=var(11))||1 ;Y-pos 5
trigger1 = (var(10):=var(12))||1 ;X-pos 6
trigger1 = (var(11):=var(13))||1 ;Y-pos 6
trigger1 = (var(12):=var(14))||1 ;X-pos 7
trigger1 = (var(13):=var(15))||1 ;Y-pos 7
trigger1 = (var(14):=var(16))||1 ;X-pos 8
trigger1 = (var(15):=var(17))||1 ;Y-pos 8
trigger1 = (var(16):=var(18))||1 ;X-pos 9
trigger1 = (var(17):=var(19))||1 ;Y-pos 9
trigger1 = (var(18):=var(20))||1 ;X-pos 10
trigger1 = (var(19):=var(21))||1 ;Y-pos 10
trigger1 = (var(20):=var(22))||1 ;X-pos 11
trigger1 = (var(21):=var(23))||1 ;Y-pos 11
trigger1 = (var(22):=var(24))||1 ;X-pos 12
trigger1 = (var(23):=var(25))||1 ;Y-pos 12
trigger1 = (var(24):=var(26))||1 ;X-pos 13
trigger1 = (var(25):=var(27))||1 ;Y-pos 13
trigger1 = (var(26):=var(28))||1 ;X-pos 14
trigger1 = (var(27):=var(29))||1 ;Y-pos 14
trigger1 = (var(28):=var(30))||1 ;X-pos 15
trigger1 = (var(29):=var(31))||1 ;Y-pos 15
;trigger1 = (var(30):=floor(pos x))||1 ;X-pos 16
;trigger1 = (var(31):=floor(pos y))||1 ;Y-pos 16
trigger1 = (var(30):=(var(30)-ceil(vel x)))||1 ;X-pos 16
trigger1 = (var(31):=(var(31)-ceil(vel y)))||1 ;Y-pos 16

[State 21300, VelS]
type = velset
trigger1 = time>=16
x = 0.0
y = 0.0

[State 0, Explod]
type = Explod
trigger1 = time<16
persistent=2
anim = 31000+floor(fvar(30))*(floor(fvar(30))=[0,90])+floor(fvar(30)-180)*(floor(fvar(30))=[181,270])+(180-floor(fvar(30)))*(floor(fvar(30))=[91,180])+(360-floor(fvar(30)))*(floor(fvar(30))=[271,359])
ID = (31000+var(49))
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = (1-2*(floor(fvar(30))=[91,270]))*cond(fvar(23)<1,-1,1)
vfacing = 1-2*(floor(fvar(30))=[181,359])
removetime = 90-54*(var(50)>=3);-1
pausemovetime = 0
scale = 0.5,0.5
sprpriority = 5
ownpal = 0
;removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time<16
trigger1 = time
persistent=2
anim = 32000+floor(fvar(30))*(floor(fvar(30))=[0,90])+floor(fvar(30)-180)*(floor(fvar(30))=[181,270])+(180-floor(fvar(30)))*(floor(fvar(30))=[91,180])+(360-floor(fvar(30)))*(floor(fvar(30))=[271,359])
ID = (31000+var(49))
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = (1-2*(floor(fvar(30))=[91,270]))*cond(fvar(23)<1,-1,1)
vfacing = 1-2*(floor(fvar(30))=[181,359])
removetime = 90-54*(var(50)>=3);-1
pausemovetime = 0
scale = 0.5,0.5
sprpriority = 5
ownpal = 0
;removeongethit = 1

[State 21300, T]
type = trans
trigger1 = var(50)<=2
trans = addalpha
alpha = 256-cond(time<100,0,floor(256.0*(time-100)/7.0)),256
ignorehitpause = 1
[State 21300, T]
type = trans
trigger1 = var(50)>=3
trans = addalpha
alpha = 256-cond(time<46,0,floor(256.0*(time-46)/7.0)),256
ignorehitpause = 1

[State 21300, CS]
type = changestate
trigger1 = root,stateno = 1301
value = 21302

[State 21300, VS]
type = varset
trigger1 = time = 0
trigger1 = ifelse((root,var(34)&floor(exp(4*ln(2)) + 0.5)),2,0) ;use Juggle
var(32)=1

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(33) = ifelse((movehit=1||root,projhit21300=1||root,projhit21301=1)&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Juggle Points Set]
type = VarSet
trigger1 = var(33) = [1,2]
trigger1 = root,projhit21300=1||root,projhit21301=1
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
;persistent = 0

[State 1000, 5]
type = Projectile
trigger1 = var(32)=0
trigger1 = var(50)>=3
trigger1 = time <= 16
trigger1 = root,var(11)!=1
trigger1 = root,stateno = 1300
trigger1 = numenemy
attr = A,SA;P
projanim = cond((p2stateno != [5020,5040]),21302,1998)
projid = 21301
projremove = 0
projremovetime = 4
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Back
damage = ceil(20.0*root,fvar(11)),4
priority = 4,Hit
hitflag = MAFD;P
guardflag = MA
pausetime = 0,6
sparkxy = -10+floor(p2dist x),floor(p2dist y)+(enemynear,const(size.mid.pos.y))
sparkno = s8000+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,9
guardsound = s2,0
ground.type = High
ground.slidetime = 29
ground.hittime = 29
guard.slidetime = 19;11
ground.slidetime = 19;11
ground.velocity = -2.0,-5.0
guard.velocity = -2.0
air.velocity = -4.5,-5.0
airguard.velocity = -2.0,-5.0
fall = 1
fall.recover=1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 80,80
givepower = 40,40
ownpal = 1
id = 1301
p2facing = 1

[State 4000, Effect]
type = helper
trigger1 = var(50)<=2
trigger1 = time=90
trigger2 = var(50)>=3
trigger2 = time=36
helpertype = normal
name = "Chain"
ID = 21301+10*(var(50)>=3)
pos = 10,-47
postype = p1
stateno = 21301
ownpal = 1
facing = 1

[State 21300, REX]
type = removeexplod
triggerall = time<90
trigger1 = var(50)<=2
trigger1 = root,movetype=H
trigger1 = root,stateno!=[120,155]
trigger2 = var(50)<=2
trigger2 = root,alive=0

[State 21300, Zeeky]
type = destroyself
trigger1 = var(50)<=2
trigger1 = time >= 107
trigger2 = var(50)>=3
trigger2 = time >= 53
trigger3 = time<90
trigger3 = var(50)<=2
trigger3 = root,movetype=H
trigger3 = root,stateno!=[120,155]
trigger4 = time<90
trigger4 = var(50)<=2
trigger4 = root,alive=0

[State 21300, Timer]
type = varadd
trigger1 = time<16
var(49) = 1

;--------------------------
; Chain Gang Chain Head
[Statedef 21302]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
anim = 21300
sprpriority = 5

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21300, AD]
type = angledraw
trigger1 = time
value = -fvar(30)
ignorehitpause = 1

[State 4000, Effect]
type = helper
trigger1 = time = 10
helpertype = normal
name = "Chain"
ID = 21301+10*(var(50)>=3)
pos = 10,-47
postype = p1
stateno = 21301
ownpal = 1
facing = 1

[State 21300, REX]
type = removeexplod
trigger1 = time = 10+1
id = 31000
[State 21300, REX]
type = removeexplod
trigger1 = time = 11+1
id = 31001
[State 21300, REX]
type = removeexplod
trigger1 = time = 12+1
id = 31002
[State 21300, REX]
type = removeexplod
trigger1 = time = 13+1
id = 31003
[State 21300, REX]
type = removeexplod
trigger1 = time = 14+1
id = 31004
[State 21300, REX]
type = removeexplod
trigger1 = time = 15+1
id = 31005
[State 21300, REX]
type = removeexplod
trigger1 = time = 16+1
id = 31006
[State 21300, REX]
type = removeexplod
trigger1 = time = 17+1
id = 31007
[State 21300, REX]
type = removeexplod
trigger1 = time = 18+1
id = 31008
[State 21300, REX]
type = removeexplod
trigger1 = time = 19+1
id = 31009
[State 21300, REX]
type = removeexplod
trigger1 = time = 20+1
id = 31010
[State 21300, REX]
type = removeexplod
trigger1 = time = 21+1
id = 31011
[State 21300, REX]
type = removeexplod
trigger1 = time = 22+1
id = 31012
[State 21300, REX]
type = removeexplod
trigger1 = time = 23+1
id = 31013
[State 21300, REX]
type = removeexplod
trigger1 = time = 24+1
id = 31014
[State 21300, REX]
type = removeexplod
trigger1 = time = 25+1
id = 31015

[State 21300, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21300, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-cond(time<(20-(15-var(49))),0,floor(256.0*(time-(20-(15-var(49))))/7.0)),256
ignorehitpause = 1

[State 21300, Zeeky]
type = destroyself
trigger1 = time >= 27-(15-var(49))

;--------------------------
; Chain Gang Chain Projectile
[Statedef 21301]
type = A
movetype = I
physics = N
juggle = 0
anim = 1998;21300;1
velset = 0,0
sprpriority = 5

[State 21300, Store All This Shit]
type = null
trigger1 = time=0
trigger1 = (var(0):=parent,var(0))||1 ;X-pos 1
trigger1 = (var(1):=parent,var(1))||1 ;Y-pos 1
trigger1 = (var(2):=parent,var(2))||1 ;X-pos 2
trigger1 = (var(3):=parent,var(3))||1 ;Y-pos 2
trigger1 = (var(4):=parent,var(4))||1 ;X-pos 3
trigger1 = (var(5):=parent,var(5))||1 ;Y-pos 3
trigger1 = (var(6):=parent,var(6))||1 ;X-pos 4
trigger1 = (var(7):=parent,var(7))||1 ;Y-pos 4
trigger1 = (var(8):=parent,var(8))||1 ;X-pos 5
trigger1 = (var(9):=parent,var(9))||1 ;Y-pos 5
trigger1 = (var(10):=parent,var(10))||1 ;X-pos 6
trigger1 = (var(11):=parent,var(11))||1 ;Y-pos 6
trigger1 = (var(12):=parent,var(12))||1 ;X-pos 7
trigger1 = (var(13):=parent,var(13))||1 ;Y-pos 7
trigger1 = (var(14):=parent,var(14))||1 ;X-pos 8
trigger1 = (var(15):=parent,var(15))||1 ;Y-pos 8
trigger1 = (var(16):=parent,var(16))||1 ;X-pos 9
trigger1 = (var(17):=parent,var(17))||1 ;Y-pos 9
trigger1 = (var(18):=parent,var(18))||1 ;X-pos 10
trigger1 = (var(19):=parent,var(19))||1 ;Y-pos 10
trigger1 = (var(20):=parent,var(20))||1 ;X-pos 11
trigger1 = (var(21):=parent,var(21))||1 ;Y-pos 11
trigger1 = (var(22):=parent,var(22))||1 ;X-pos 12
trigger1 = (var(23):=parent,var(23))||1 ;Y-pos 12
trigger1 = (var(24):=parent,var(24))||1 ;X-pos 13
trigger1 = (var(25):=parent,var(25))||1 ;Y-pos 13
trigger1 = (var(26):=parent,var(26))||1 ;X-pos 14
trigger1 = (var(27):=parent,var(27))||1 ;Y-pos 14
trigger1 = (var(28):=parent,var(28))||1 ;X-pos 15
trigger1 = (var(29):=parent,var(29))||1 ;Y-pos 15
trigger1 = (var(30):=parent,var(30))||1 ;X-pos 16
trigger1 = (var(31):=parent,var(31))||1 ;Y-pos 16
trigger1 = (var(49):=parent,var(49))||1 ;Y-pos 16

[State 21301, PSND]
type = playsnd
trigger1 = time<17-16+var(49)
value = 1300,11
channel = 2

[State 21301, PS]
type = bindtoparent
trigger1 = time = 16-16+var(49)
pos = 0,0
[State 21301, PS]
type = bindtoparent
trigger1 = time = 15-16+var(49)
pos = var(0),var(1)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 14-16+var(49)
pos = var(2),var(3)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 13-16+var(49)
pos = var(4),var(5)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 12-16+var(49)
pos = var(6),var(7)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 11-16+var(49)
pos = var(8),var(9)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 10-16+var(49)
pos = var(10),var(11)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 9-16+var(49)
pos = var(12),var(13)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 8-16+var(49)
pos = var(14),var(15)
[State 21301, PS]
type =bindtoparent
trigger1 = time = 7-16+var(49)
pos = var(16),var(17)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 6-16+var(49)
pos = var(18),var(19)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 5-16+var(49)
pos = var(20),var(21)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 4-16+var(49)
pos = var(22),var(23)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 3-16+var(49)
pos = var(24),var(25)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 2-16+var(49)
pos = var(26),var(27)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 1-16+var(49)
pos = var(28),var(29)
[State 21301, PS]
type = bindtoparent
trigger1 = time = 0-16+var(49)
pos = var(30),var(31)

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time<17-16+var(49)
anim = 21301
ID = 21301
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 0
removeongethit = 1

[State 21300, VS]
type = varset
;trigger1 = time = 0
trigger1 = root,var(36)>0 ;use Juggle
var(35)=1
persistent=0

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(33) = ifelse((movehit=1||root,projhit21300=1||root,projhit21301=1)&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Juggle Points Set]
type = VarSet
trigger1 = var(33) = [1,2]
trigger1 = root,projhit21300=1||root,projhit21301=1
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1

[State 21300, VS]
type = varset
;trigger1 = time = 0
trigger1 = ifelse((root,var(34)&floor(exp(4*ln(2)) + 0.5)),2,0) ;use Juggle
var(32)=1
persistent=0

[State 1000, 5]
type = Projectile
trigger1 = var(32)=0 && var(35)=0
trigger1 = ishelper(21301)
trigger1 = time
trigger1 = time <= 17
trigger1 = numenemy
persistent=2
attr = A,SA;P
projanim = 21302
projid = 21300
projremove = 0
projremovetime = 4
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Back
damage = ceil(70.0*root,fvar(11)),14
priority = 4,Hit
hitflag = MAFDP
guardflag = MA
pausetime = 0,6
sparkxy = -10+floor(p2dist x),floor(p2dist y)+(enemynear,const(size.mid.pos.y))
sparkno = s8000+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,9
guardsound = s2,0
ground.type = High
ground.slidetime = 29
ground.hittime = 29
guard.slidetime = 11
ground.slidetime = 11
ground.velocity = -2.0,-5.0
guard.velocity = -2.0
air.velocity = -4.5,-5.0
airguard.velocity = -2.0,-5.0
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 60,60
givepower = 30,30
ownpal = 1
id = 1300
p2facing = 1

[State 21300, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21300, Zeeky]
type = destroyself
trigger1 = time>=18-16+var(49)

;--------------------------
; Chain Gang Chain Head
[Statedef 21303]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
anim = 21300
sprpriority = 5

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21300, AD]
type = angledraw
trigger1 = time
value = -fvar(30)
ignorehitpause = 1

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Chain"
ID = 21301+10*(var(50)>=3)
pos = 10,-47
postype = p1
stateno = 21301
ownpal = 1
facing = 1

[State 21300, REX]
type = removeexplod
trigger1 = time = 0+1
id = 31000
[State 21300, REX]
type = removeexplod
trigger1 = time = 1+1
id = 31001
[State 21300, REX]
type = removeexplod
trigger1 = time = 2+1
id = 31002
[State 21300, REX]
type = removeexplod
trigger1 = time = 3+1
id = 31003
[State 21300, REX]
type = removeexplod
trigger1 = time = 4+1
id = 31004
[State 21300, REX]
type = removeexplod
trigger1 = time = 5+1
id = 31005
[State 21300, REX]
type = removeexplod
trigger1 = time = 6+1
id = 31006
[State 21300, REX]
type = removeexplod
trigger1 = time = 7+1
id = 31007
[State 21300, REX]
type = removeexplod
trigger1 = time = 8+1
id = 31008
[State 21300, REX]
type = removeexplod
trigger1 = time = 9+1
id = 31009
[State 21300, REX]
type = removeexplod
trigger1 = time = 10+1
id = 31010
[State 21300, REX]
type = removeexplod
trigger1 = time = 11+1
id = 31011
[State 21300, REX]
type = removeexplod
trigger1 = time = 12+1
id = 31012
[State 21300, REX]
type = removeexplod
trigger1 = time = 13+1
id = 31013
[State 21300, REX]
type = removeexplod
trigger1 = time = 14+1
id = 31014
[State 21300, REX]
type = removeexplod
trigger1 = time = 15+1
id = 31015

[State 21300, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21300, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-cond(time<(10-(15-var(49))),0,floor(256.0*(time-(10-(15-var(49))))/7.0)),256
ignorehitpause = 1

[State 21300, Zeeky]
type = destroyself
trigger1 = time >= 17-(15-var(49))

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
value = 1100

;-----------------------
; Guard Cancel Use Effect
[Statedef 21900]
anim = 1999
velset = 0,0
sprpriority = 3;-1

[State 10100, NoShadow]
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