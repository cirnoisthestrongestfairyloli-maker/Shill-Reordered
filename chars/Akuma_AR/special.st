;=============================== GOU HADOKEN ===================================
[Statedef 1000]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 1000
sprpriority = 1
facep2 = 1
poweradd = 80

[State 1000, Strength]
type = varset
trigger1 = !time && !AIlevel
var(10) = ifelse(command = "QCF_z", 3, ifelse(command = "QCF_y", 2, 1))

[State 0, ChangeState]
type = ChangeState
trigger1 = !AIlevel
trigger1 = animelemtime(3) >= 0
trigger1 = animelemtime(3) <= 3
trigger1 = command = "holdp"
;trigger2 = AIlevel
value = 1001
ctrl = 0

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(5) = 0
helpertype = normal
stateno = 1080
ID = 1080
name = "Hadoken"
postype = p1
pos = 60, -65
size.xscale = 1;.25
size.yscale = 1;.25
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(5) = 0
value = s1000,0
channel = 0
volumescale = 200

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(5) = 0
value = s1080,0
channel = 5
volumescale = 75

[State -2, Width]
type = Width
trigger1 = animelemtime(1) >= 0
trigger1 = animelemtime(2) < 0
edge = 0,ceil(3*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(3) < 0
edge = 0,ceil(11*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(3) >= 0
trigger1 = animelemtime(4) < 0
edge = 0,ceil(13*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(4) >= 0
trigger1 = animelemtime(5) < 0
edge = 0,ceil(15*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(5) >= 0
trigger1 = animelemtime(6) < 0
edge = 0,ceil(18*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(6) >= 0
trigger1 = animelemtime(13) < 0
edge = 0,ceil(19*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(13) >= 0
trigger1 = animelemtime(14) < 0
edge = 0,ceil(15*const(size.xscale))

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
trigger2 = animelemtime(5) = 0
x = 3*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(2) = 0
x = 8*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
trigger2 = animelemtime(4) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(6) = 0
x = 1*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(13) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(14) = 0
x = -15*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(12) >= 0
movetype = I

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;========================== SHAKUNETSU HADOKEN =================================
[Statedef 1001]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 1001
sprpriority = 1
facep2 = 1
poweradd = 80

;[State 1000, Strength]
;type = varset
;trigger1 = !time && !AIlevel
;var(10) = ifelse(command = "QCF_z", 3, ifelse(command = "QCF_y", 2, 1))

[State 1001, AR charge reset]
type = MapSet
trigger1 = Time = 0
map = "ar_chg"
value = 0

[State 1001, AR charge count]
type = MapAdd
trigger1 = !AIlevel && AnimElemTime(8) = 0 && command = "holdp" && map(ar_chg) < 13
map = "ar_chg"
value = 1

[State 1001, AR charge hold]
type = ChangeAnim
trigger1 = !AIlevel && AnimElemTime(8) = 0 && command = "holdp" && map(ar_chg) < 13
value = 1001
elem = 7

[State 1001, AR charge full]
type = PalFX
trigger1 = map(ar_chg) >= 13 && AnimElemTime(9) < 0
time = 1
add = 160, -40, -40

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(9) = 0
helpertype = normal
stateno = 1780
ID = 1089
name = "Hadoken"
postype = p1
pos = 60, -65
size.xscale = 1;.25
size.yscale = 1;.25
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(1) = 0
anim = 1789
ID = 1089
pos = -27,-47
postype = p1
bindtime = 1
removetime = -2
scale = .25,.25
sprpriority = 2
ownpal = 1
removeongethit = 1
pausemovetime = 999
supermovetime = 999
trans = add

[State 0, Explod]
type = Explod
trigger1 = animelemtime(1) = 0
anim = 1789
ID = 1089
pos = 41,-47
postype = p1
bindtime = 1
removetime = -2
scale = .25,.25
sprpriority = 2
ownpal = 1
removeongethit = 1
pausemovetime = 999
supermovetime = 999
trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 1089
scale = .125+(.025*time),.125+(.025*time)
trans = add

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animelemtime(8) = 0

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(1) = 0
value = s3,0
channel = 0

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(9) = 0
value = s1000,5
channel = 0
volumescale = 200

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(1) = 0
value = s1080,6
channel = 4
volumescale = 150

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(9) = 0
value = s1080,5
channel = 5
volumescale = 75

[State -2, Width]
type = Width
trigger1 = animelemtime(9) <= 0
edge = 0,ceil(11*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(8) >= 0
trigger1 = animelemtime(9) < 0
edge = 0,ceil(15*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(9) >= 0
trigger1 = animelemtime(10) < 0
edge = 0,ceil(18*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(10) >= 0
trigger1 = animelemtime(17) < 0
edge = 0,ceil(19*const(size.xscale))

[State -2, Width]
type = Width
trigger1 = animelemtime(17) >= 0
trigger1 = animelemtime(18) < 0
edge = 0,ceil(15*const(size.xscale))

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(8) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(9) = 0
x = 3*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(10) = 0
x = 1*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(17) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(18) = 0
x = -15*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(17) >= 0
movetype = I

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;============================== ZANKU HADOKEN ==================================
[StateDef 1010]
type = A
movetype = A
physics = N
;velset = 0,0
ctrl = 0
anim = 1010
sprpriority = 1
poweradd = 80

[State 1000, Strength]
type = varset
trigger1 = !time && !AIlevel
var(10) = ifelse(command = "QCF_z", 3, ifelse(command = "QCF_y", 2, 1))

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(3) = 0
value = s1000,4
channel = 0
volumescale = 200

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(3) = 0
trigger2 = animelemtime(5) = 0
value = s1080,0
channel = 5
volumescale = 75

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(3) = 0
helpertype = normal
stateno = 1085
ID = 1085
name = "Hadoken"
postype = p1
pos = 52,-58
size.xscale = .375
size.yscale = .375
ownpal = 1

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(6) = 0
helpertype = normal
stateno = 1085
ID = 1085
name = "Hadoken"
postype = p1
pos = 52,-58
size.xscale = .375
size.yscale = .375
ownpal = 1

[State -2, Gravity]
type = veladd
trigger1 = animelemtime(1) = 0
y = -.5

[State -2, Gravity]
type = veladd
trigger1 = animelemtime(1) >= 0
y = .5*const(size.yscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(8) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(1) > 0
value = 52


;============================ LIGHT GOU SHORYUKEN ==============================
[Statedef 1100]
type = S
movetype = A
physics = S
juggle = 1
ctrl = 0
poweradd = 80
velset = 0,0
anim = 1100
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(4) < 0
value = SCA
time = 1

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1100, Voice]
type = PlaySnd
trigger1 = AnimElem = 1
value = s1000,1
channel = 0
volumescale = 200

[State 1100, Effect]
type = PlaySnd
trigger1 = AnimElem = 1
value = s1080,2
channel = 1

[State 1100, HitDef]
type = HitDef
triggerall = movehit <=0
trigger1 = AnimElem = 3
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 110,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 12,12
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-70
hitsound = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime = 20
guard.ctrltime = 20
ground.velocity = -1.3,-9
guard.velocity = -16
air.velocity = -1.25,-8
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 160,80
givepower = 80,40
forcestand = 1
id = 1100

[State 1100, HitDef]
type = HitDef
triggerall = movehit <=0
trigger1 = AnimElem = 4
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 110,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 12,12
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=30), var(36):=-120
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-9
guard.velocity = -16
air.velocity = -1.25,-8
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 160,80
givepower = 80,40
forcestand = 1
id = 1100

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 5*const(size.xscale)

[State 1100, StateType]
type = StateTypeSet
trigger1 = AnimElemTime(4) = 0
StateType = A

[State 1100, Velocity]
type = VelSet
trigger1 = AnimElemTime(4) = 0
x = 7*const(size.xscale)
y = -7.5*const(size.yscale)

[State 1110, Gravity]
type = Veladd
trigger1 = AnimElemTime(4) >= 0
y = .5*const(size.yscale)

[State 1110, Velocity]
type = VelMul
trigger1 = AnimElemTime(4) >= 0
x = .85

[State 920]
type = StateTypeSet
trigger1 = AnimElemTime(6) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(4) > 0
value = 1105
;=========================== MEDIUM GOU SHORYUKEN ==============================
[Statedef 1101]
type = S
movetype = A
physics = S
juggle = 1
ctrl = 0
poweradd = 80
velset = 0,0
anim = 1101
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(4) < 0
value = SCA
time = 1

[State 3001, Width]
type = Width
trigger1 = 1
player = 4,0
edge = 1,0

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1100, Voice]
type = PlaySnd
trigger1 = AnimElem = 1
value = s1000,1
channel = 0
volumescale = 200

[State 1100, Effect]
type = PlaySnd
trigger1 = AnimElem = 1
value = s1080,2
channel = 1

[State 1100, HitDef]
type = HitDef
;triggerall = movehit <=0
trigger1 = AnimElem = 3
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 65,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 12,12
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-70
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-10
guard.velocity = -8
air.velocity = -1.25,-9
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 160,80
givepower = 80,40
forcestand = 1
id = 1101

[State 1100, HitDef]
type = HitDef
;triggerall = movehit <=0
trigger1 = AnimElem = 4
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 65,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 6,6
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=30), var(36):=-120
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-10
guard.velocity = -8
air.velocity = -1.25,-9
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 160,80
givepower = 80,40
forcestand = 1
id = 1101

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 5*const(size.xscale)

[State 1110, StateType]
type = StateTypeSet
trigger1 = AnimElemTime(4) = 0
StateType = A

[State 1110, Velocity]
type = VelSet
trigger1 = AnimElemTime(4) = 0
x = 12*const(size.xscale)
y = -9*const(size.yscale)

[State 1110, Gravity]
type = Veladd
trigger1 = AnimElemTime(4) >= 0
y = .5*const(size.yscale)

[State 1110, Velocity]
type = VelMul
trigger1 = AnimElemTime(4) >= 0
x = .85

[State 920]
type = StateTypeSet
trigger1 = AnimElemTime(6) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(4) > 0
value = 1105
;============================ HEAVY GOU SHORYUKEN ==============================
[Statedef 1102]
type = S
movetype = A
physics = S
juggle = 1
ctrl = 0
poweradd = 80
velset = 0,0
anim = 1102
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(4) < 0
value = SCA
time = 1

[State 3001, Width]
type = Width
trigger1 = 1
player = 4,0
edge = 1,0

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1100, Voice]
type = PlaySnd
trigger1 = AnimElem = 1
value = s1000,1
channel = 0
volumescale = 200

[State 1100, Effect]
type = PlaySnd
trigger1 = AnimElem = 4
value = s1080,3
channel = 4
volumescale = 35

[State 1100, Effect]
type = PlaySnd
trigger1 = AnimElem = 1
value = s1080,2
channel = 1

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 2
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 50,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 8,8
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-40
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-11
guard.velocity = -8
air.velocity = -1.25,-10
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 80,40
givepower = 40,20
forcestand = 1
id = 1102

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 3
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 50,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 8,8
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-70
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-11
guard.velocity = -8
air.velocity = -1.25,-10
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 80,40
givepower = 40,20
forcestand = 1
id = 1102

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 4
attr = S, SA
animtype  = Back
air.animtype  = Back
damage = 50,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 6,6
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=30), var(36):=-120
hitsound   = S1,0
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-11
guard.velocity = -8
air.velocity = -1.25,-10
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 80,40
givepower = 40,20
forcestand = 1
id = 1102

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 5*const(size.xscale)

[State 1120, StateType]
type = StateTypeSet
trigger1 = AnimElemTime(4) = 0
StateType = A

[State 1120, Velocity]
type = VelSet
trigger1 = AnimElemTime(4) = 0
x = 16*const(size.xscale)
y = -10*const(size.yscale)

[State 1110, Gravity]
type = Veladd
trigger1 = AnimElemTime(4) >= 0
y = .5*const(size.yscale)

[State 1110, Velocity]
type = VelMul
trigger1 = AnimElemTime(4) >= 0
x = .85

[State 105, 1]
type = statetypeset
trigger1 = AnimElem = 7
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(4) > 0
value = 1105
;============================ SHORYUKEN LAND ===================================
[Statedef 1105]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1105
velset = 0,0
sprpriority = 1

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1150, 2]
type = PosAdd
trigger1 = Time = 0
x = 5*const(size.xscale)

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S52,0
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

[State 52, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;====================== LIGHT TATSUMAKI ZANKU-KYAKU ============================
[Statedef 1200]
type = S
physics = N
movetype = A
anim = 1200
ctrl = 0
velset = 0, 0
poweradd = 80
juggle = 1
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(7) < 0
value = SCA,NP,SP
time = 1

[State 1200, Snd]
type = playsnd
trigger1 = animelem = 1
value = s1000,2
channel = 0
volumescale = 200

[State 1200, spin]
type = playsnd
trigger1 = animelem = 3
value = s0,5
channel = 1

[State 1200, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(2) = 0
x = 16*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 8*const(size.xscale)

[State 1200, Velocity]
type = VelSet
trigger1 = AnimElemtime(4) = 0
x = 5*const(size.xscale)
y = -4*const(size.yscale)

[State 1200, veladd]
type = veladd
trigger1 = animelemtime(4) >= 0
y = .40*const(size.yscale)

[State 1200, StateType]
type = StateTypeSet
trigger1 = AnimElem = 4
StateType = A

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 3
attr = A, SA
damage = 60,0
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -1.5,-8
air.velocity = -1.5,-7
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 160,80
givepower = 80,40
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .55
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1200

[State Idle]
type = statetypeset
trigger1 = AnimElemTime(8) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(9) > 0
value = 1205
;====================== MEDIUM TATSUMAKI ZANKU-KYAKU ===========================
[Statedef 1201]
type = S
physics = N
movetype = A
anim = 1201
ctrl = 0
velset = 0, 0
poweradd = 80
juggle = 1
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(13) < 0
value = SCA,NP,SP
time = 1

[State 1200, Snd]
type = playsnd
trigger1 = animelem = 2
value = s1000,2
channel = 0
volumescale = 200

[State 1200, spin]
type = playsnd
trigger1 = (animelem = 2 || animelem = 9)
value = s0,5
channel = -1

[State 1200, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(2) = 0
x = 16*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 8*const(size.xscale)

[State 1200, StateType]
type = StateTypeSet
trigger1 = animelemtime(4) = 0
StateType = A

[State 1200, Velocity]
type = VelSet
trigger1 = animelemtime(4) = 0
x = 5.5*const(size.xscale)
y = -3*const(size.yscale)

[State 1200, Velocity]
type = VelSet
trigger1 = animelemtime(6) = 2
x = 5.5*const(size.xscale)
y = 0

[State 1200, veladd]
type = veladd
trigger1 = animelemtime(16) >= 0
y = .55

[State 1200, Hit]
type = hitdef
trigger1 = (animelem = 6 || animelem = 12)
attr = A, SA
damage = 50,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -5.5,-3.5
air.velocity = -5.5,-2.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 80,40
givepower = 40,20
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .375
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1201

[State Idle]
type = statetypeset
trigger1 = AnimElemTime(14) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(5) >= 0
value = 1205
;====================== HEAVY TATSUMAKI ZANKU-KYAKU ============================
[Statedef 1202]
type = S
physics = N
movetype = A
anim = 1202
ctrl = 0
velset = 0, 0
poweradd = 75
juggle = 1
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(7) < 0
value = SCA,NP,SP
time = 1

[State 1200, Snd]
type = playsnd
trigger1 = animelem = 2
value = s1000,2
channel = 0
volumescale = 200

[State 1200, spin]
type = playsnd
trigger1 = (animelem = 4 || animelem = 9 || animelem = 14 || animelem = 24)
value = s0,5
channel = -1

[State 1200, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(2) = 0
x = 16*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 8*const(size.xscale)

[State 1200, StateType]
type = StateTypeSet
trigger1 = animelemtime(4) = 0
StateType = A

[State 1200, Velocity]
type = VelSet
trigger1 = animelemtime(4) = 0
x = 2*const(size.xscale)
y = -4*const(size.yscale)

[State 1200, veladd]
type = veladd
trigger1 = animelemtime(20) >= 0
y = .425

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animelemtime(24) >= 1
ignorehitpause = 1

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 6
attr = A, SA
damage = 40,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -.5,-8
air.velocity = -2,-5.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 55,20
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .425
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1202

[State 1200, Hit]
type = hitdef
trigger1 = (animelem = 12 || animelem = 18)
attr = A, SA
damage = 40,0
animtype = medium
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 4,4
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -2,-9
air.velocity = -2,-5.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 55,20
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .425
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1202

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 25
attr = A, SA
damage = 40,0
animtype = diagup
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 14,14
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=70), var(36):=-92
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -4.5,-1
air.velocity = -4.5,-.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 55,20
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .425
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
envshake.time = 8
envshake.freq = 60
envshake.ampl = -4
fall.envshake.time = 8
fall.envshake.freq = 60
fall.envshake.ampl = -4
id = 1202

[State Idle]
type = statetypeset
trigger1 = animelemtime(30) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 8 && Vel Y > 0
trigger1 = AnimElemTime(4) >= 1
value = 1205
;============================== TATSUMAKI LAND =================================
[Statedef 1205]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1205
velset = 0,0
sprpriority = 1

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1250, 2]
type = PosAdd
trigger1 = Time = 0
x = 4*const(size.xscale)

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S52,0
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

[State 52, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;==================== AERIAL LIGHT TATSUMAKI ZANKU-KYAKU =======================
[Statedef 1210]
type = A
physics = N
movetype = A
anim = 1210
ctrl = 0
;velset = 0, 0
poweradd = 80
juggle = 1
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 1200, Snd]
type = playsnd
trigger1 = animelem = 2
value = s1000,2
channel = 0
volumescale = 200

[State 1200, spin]
type = playsnd
trigger1 = animelem = 1
value = s0,5
channel = 1

[State 1050, Velocity]
type = VelAdd
trigger1 = time = 0
x = 0.9*const(size.xscale)
y = -3.0*const(size.yscale)

[State -2, veladd]
type = veladd
trigger1 = 1
y = Const(movement.yaccel);*const(size.yscale)

[State 1200, hitb]
type = hitdef
trigger1 = animelem = 5
attr = A, SA
damage = 90,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=55), var(36):=-66
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -1.5,-6.5
air.velocity = -1.5,-5.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 160,80
givepower = 80,40
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .55
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1210

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 1205
;==================== AERIAL MEDIUM TATSUMAKI ZANKU-KYAKU ======================
[Statedef 1211]
type = A
physics = N
movetype = A
anim = 1211
ctrl = 0
;velset = 0, 0
poweradd = 80
juggle = 1
sprpriority = 1
;facep2 = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 1200, Snd]
type = playsnd
trigger1 = animelem = 3
value = s1000,2
channel = 0
volumescale = 200

[State 1200, spin]
type = playsnd
trigger1 = animelem = 2 || animelem = 9
value = s0,5
channel = -1

[State 1050, Velocity]
type = VelAdd
trigger1 = time = 0
x = 0.9*const(size.xscale)
y = -3.0*const(size.yscale)

[State -2, veladd]
type = veladd
trigger1 = 1
y = Const(movement.yaccel)*const(size.yscale)

[State 1200, hitb]
type = hitdef
trigger1 = (animelem = 5 || animelem = 11)
attr = A, SA
damage = 90,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=55), var(36):=-66
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -1.5,-6.5
air.velocity = -1.5,-5.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 160,80
givepower = 80,40
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .55
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1211

[State Idle]
type = statetypeset
trigger1 = animelemtime(13) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 1205
;==================== AERIAL HEAVY TATSUMAKI ZANKU-KYAKU =======================
[Statedef 1212]
type = A
physics = N
movetype = A
anim = 1212
ctrl = 0
;velset = 0, 0
poweradd = 75
juggle = 1
sprpriority = 1
;facep2 = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 1200, Snd]
type = playsnd
trigger1 = animelem = 3
value = s1000,2
channel = 0
volumescale = 200

[State 1200, spin]
type = playsnd
trigger1 = (animelem = 2 || animelem = 9 || animelem = 14)
value = s0,5
channel = -1

[State 1050, Velocity]
type = VelAdd
trigger1 = time = 0
x = 0.9*const(size.xscale)
y = -3.0*const(size.yscale)

[State -2, veladd]
type = veladd
trigger1 = 1
y = Const(movement.yaccel)*const(size.yscale)

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animelemtime(20) >= 1
ignorehitpause = 1

[State 1200, hitb]
type = hitdef
trigger1 = (animelem = 5 || animelem = 11 || animelem = 17)
attr = A, SA
damage = 90,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=55), var(36):=-66
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = -1.5,-6.5
air.velocity = -1.5,-5.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 160,80
givepower = 80,40
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .55
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 1212

[State Idle]
type = statetypeset
trigger1 = animelemtime(19) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 1205
;============================= LIGHT DEMON RAID ================================
[Statedef 1300]
type = A
movetype = I
physics = N
juggle = 1
ctrl = 0
poweradd = 80
velset = 0,0
anim = 1300
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 1.125
y = -12

[State 0, VelSet]
type = Veladd
trigger1 = animelemtime(2) >= 0
y = .9

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = s1000,3
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 5
value = s1080,7
channel = 5

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(4) > 0
value = 1310
;============================= MEDIUM DEMON RAID ===============================
[Statedef 1301]
type = A
movetype = I
physics = N
juggle = 1
ctrl = 0
poweradd = 80
velset = 0,0
anim = 1300
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 3.5
y = -12

[State 0, VelSet]
type = Veladd
trigger1 = animelemtime(2) >= 0
y = .9

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = s1000,3
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 5
value = s1080,7
channel = 5

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(4) > 0
value = 1310
;============================= HEAVY DEMON RAID ================================
[Statedef 1302]
type = A
movetype = I
physics = N
juggle = 1
ctrl = 0
poweradd = 80
velset = 0,0
anim = 1300
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 6
y = -12

[State 0, VelSet]
type = Veladd
trigger1 = animelemtime(2) >= 0
y = .9

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = s1000,3
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 5
value = s1080,7
channel = 5

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(4) > 0
value = 1310
;============================== DEMON SLASH ====================================
[Statedef 1310]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 1310
sprpriority = 1
facep2 = 1

;---------------------------------
[State 0, Dampener]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = s1000,6
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,5
channel = 1

[State 240, hit]
type=hitdef
trigger1 = time = 0
attr = C,SA
damage = 100,0
hitflag = MAF
guardflag = LA
animtype = Heavy
air.animtype = up
fall.animtype = up
priority = 4,Hit
pausetime = 12,12
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=75), var(36):=-5
hitsound = s1,5
guardsound = s2,0
ground.type = Trip
air.type = High
ground.slidetime = 29
ground.hittime = 29
guard.hittime = 29
air.hittime = 120
ground.velocity = -1*const(size.xscale),-6.5*const(size.yscale)
air.velocity = -1*const(size.xscale),-8.5*const(size.yscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .875
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 240,120
givepower = 120,60
id = 1310

[State 1110, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(2) = 0
x = 24*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(3) = 0
x = 4*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(7) = 0
x = -24*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(8) = 0
trigger2 = animelemtime(9) = 0
x = -4*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(10) = 0
x = -8*const(size.xscale)

[State 1110, Velocity]
type = VelSet
trigger1 = AnimElemTime(2) = 0
x = 2.22*const(size.xscale)

[State 1100, Velocity]
type = VelSet
trigger1 = AnimElemtime(4) = 0
x = 0

[State Idle]
type = statetypeset
trigger1 = animelemtime(5) >= 0
movetype = I

[State 420, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================== DEMON BLADE ====================================
[Statedef 1320]
type = A
movetype = A
physics = N
juggle = 1
velset = 0,0
ctrl = 0
anim = 1320
sprpriority = 1

;---------------------------------
[State 0, Dampener]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = s1000,8
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,1
channel = 1

[State 265, hit]
type=hitdef
trigger1 = time = 0
attr = A,SA
damage = 75,0
hitflag = MAF
guardflag = HA
air.animtype = back
fall.animtype = back
priority = 3,Hit
pausetime = 12,12
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=40), var(36):=-18
hitsound = s1,5
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 22
ground.hittime = 22
guard.hittime = 22
air.hittime = 120
ground.velocity = -7*const(size.xscale)
air.velocity = -5*const(size.xscale), (vel y)-.25;-5.5*const(size.yscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 160,80
givepower = 80,40
id = 1320

[State 910]
type = velset
trigger1 = animelemtime(5) = 0
x = 7*const(size.xscale)
y = 4.5*const(size.yscale)

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;============================ DEMON GUILLOTINE =================================
[Statedef 1350]
type = A
movetype = A
physics = N
juggle = 1
;velset = 0,0
ctrl = 0
anim = 1350
sprpriority = 1

;---------------------------------
[State 0, Dampener]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = s1000,7
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,5
channel = 1

[State 910]
type = velset
trigger1 = animelemtime(1) = 0
x = 2
y = .3

;[State 0, VelAdd]
;type = VelAdd
;trigger1 = animelemtime(2) <= 0
;y = -.775

[State 0, VelMul]
type = VelMul
trigger1 = animelemtime(1) >= 4
x = .75

[State 920, 0]
type = VelAdd
trigger1 = animelemtime(2) >= 0
y = 1.4

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 4*const(size.xscale)

[State 265, hit]
type=hitdef
trigger1 = time = 0
attr = A,SA
damage = 110,0
guardflag = HA
hitflag = MAF
animtype = Heavy
air.animtype = back
fall.animtype = back
priority = 3,Hit
pausetime = 8,8
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=60), var(36):=-50
hitsound = s1,1
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = 0*const(size.xscale),5
air.velocity = 0*const(size.xscale), (vel y)-.25;-5.5*const(size.yscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 1
fall.recover = 0
down.bounce = 1
getpower = 160,80
givepower = 80,40
id = 1350

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 1351
;================================== LAND =======================================
[Statedef 1351]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1351
velset = 0,0
sprpriority = 1

[State 240, posadd]
type = posadd
trigger1 = time = 0
x = -12*const(size.xscale)

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 1250, 2]
type = PosAdd
trigger1 = Time = 0
x = 4*const(size.xscale)

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S52,0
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

[State 52, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;=========================== ASHURA SENKU FWD ==================================
[Statedef 1400]
type = S
movetype = I
physics = N
juggle = 0
velset = 0,0
ctrl = 0
anim = 1400
sprpriority = 0
facep2 = 2
poweradd = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s3,3
volumescale = 200
channel = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = s1080,8
channel = 1

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 3
x = -1

[State 0, VelSet]
type = VelSet
trigger1 = animelemtime(4) = 0
x = 8.5

[State 0, VelSet]
type = Veladd
trigger1 = animelemtime(4) > 20
x = -2

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 5
x = 0

[State 1400, Push]
type = playerpush
trigger1 = time > 0
trigger1 = animelemtime(4) >= 0
value = 0

[State 1400, NHB]
type = nothitby
;triggerall = animelemtime(4) < ifelse((var(10) = 3 || var(10) = -3), 32, 20)
trigger1 = animelemtime(4) < 0
trigger2 = animelemtime(4) >= 0
trigger2 = backedgebodydist > (-2 * vel x)
value = SCA, AA, AP, AT
time = 1

[State 0, PalFX]
type = PalFX
trigger1 = time = [6,16]
time = 1
add = 0-(25*(time-6)),0-(25*(time-6)),0-(25*(time-6))
;color = 0

[State 0, PalFX]
type = PalFX
trigger1 = animelemtime(4) >= 0
trigger1 = animelemtime(5) <= 0
time = 1
add = -256,-256,-256
color = 0

[State 0, Explod];eye
type = Explod
trigger1 = animelemtime(4) = 0
anim = 1450
ID = 1450
pos = 0,-10
postype = p1
bindtime = -1
removetime = -2
scale = .95*const(size.xscale),.9*const(size.yscale)
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = addalpha
alpha = 235,256

[State 0, Explod];shadow
type = Explod
trigger1 = animelemtime(4) = 0
anim = 1470
ID = 1470
pos = 0,0
postype = p1
bindtime = -1
removetime = -2
scale = .5*const(size.xscale),.5*const(size.yscale)
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = sub

[State 1000, End]
type = changestate
trigger1 = !animtime
trigger2 = animelemtime(4) > 0 && vel x < 0 && backedgebodydist <= 0
trigger3 = animelemtime(4) > 0 && vel x > 0 && frontedgebodydist <= 0
value = 1410
ctrl = 0
;=========================== ASHURA SENKU BACK =================================
[Statedef 1401]
type = S
movetype = I
physics = N
juggle = 0
velset = 0,0
ctrl = 0
anim = 1401
sprpriority = 0
facep2 = 2
poweradd = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s3,3
volumescale = 200
channel = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = s1080,8
channel = 1

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 3
x = 1

[State 0, VelSet]
type = VelSet
trigger1 = animelemtime(4) = 0
x = -8.5

[State 0, VelSet]
type = Veladd
trigger1 = animelemtime(4) > 12
x = 2

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 5
x = 0

[State 1400, Push]
type = playerpush
trigger1 = time > 0
trigger1 = animelemtime(4) >= 0
value = 0

[State 1400, NHB]
type = nothitby
;triggerall = animelemtime(4) < ifelse((var(10) = 3 || var(10) = -3), 32, 20)
trigger1 = animelemtime(4) < 0
trigger2 = animelemtime(4) >= 0
trigger2 = backedgebodydist > (-2 * vel x)
value = SCA, AA, AP, AT
time = 1

[State 0, PalFX]
type = PalFX
trigger1 = time = [6,16]
time = 1
add = 0-(25*(time-6)),0-(25*(time-6)),0-(25*(time-6))
;color = 0

[State 0, PalFX]
type = PalFX
trigger1 = animelemtime(4) >= 0
trigger1 = animelemtime(5) <= 0
time = 1
add = -256,-256,-256
color = 0

[State 0, Explod];eye
type = Explod
trigger1 = animelemtime(4) = 0
anim = 1450
ID = 1450
pos = 0,-10
postype = p1
bindtime = -1
removetime = -2
scale = .95*const(size.xscale),.9*const(size.yscale)
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = addalpha
alpha = 235,256

[State 0, Explod];shadow
type = Explod
trigger1 = animelemtime(4) = 0
anim = 1470
ID = 1470
pos = 0,0
postype = p1
bindtime = -1
removetime = -2
scale = .5*const(size.xscale),.5*const(size.yscale)
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = sub

[State 1000, End]
type = changestate
trigger1 = !animtime
trigger2 = animelemtime(4) > 0 && vel x < 0 && backedgebodydist <= 0
trigger3 = animelemtime(4) > 0 && vel x > 0 && frontedgebodydist <= 0
value = 1410
ctrl = 0
;================================= THROW =======================================
[Statedef 1402]
type = S
movetype = A
physics = S
juggle = 15
velset = 0, 0
ctrl = 0
anim = 1402
sprpriority = 1
facep2 = 1

[State 810, Playerpush]
type = Playerpush
trigger1 = 1
value = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s1000,9
channel = 0
volumescale = 200

[State 800, Do not guard]
type = attackdist
trigger1 = 1
value = 0

[State 0, PalFX]
type = PalFX
trigger1 = time <= 10
time = 1
add = -256+(time*25),-256+(time*25),-256+(time*25)

[State 800, Hit]
type = hitdef
trigger1 = !time
attr = S, NT
hitflag = M-
priority = 1, Miss
sparkno = -1
hitsound = s800,0
p1facing = 1
p2facing = 1
p1stateno = 1403
p2stateno = 14030
guard.dist = 0
fall = 0
fall.recover = 1
fall.recovertime = 120
id = 1400

[State Idle]
type = statetypeset
trigger1 = animelemtime(4) >= 0
movetype = I

[State 800, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;============================= THROW FORWARD ===================================
[Statedef 1403]
type = S
movetype = A
physics = N
anim = 1403
poweradd = 0

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(.01*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,50]
;pos = 0,0
;postype = p1
;scale = 1.1
;ignorehitpause = 1

[State 810, Playerpush]
type = Playerpush
trigger1 = 1
value = 0

[State 0, PalFX]
type = PalFX
trigger1 = time <= 5
time = 1
add = -256+(time*50),-256+(time*50),-256+(time*50)

[State 0, PosAdd]
type = PosAdd
trigger1 = anim = 1403
trigger1 = frontedgebodydist <= 75
x = -20
ignorehitpause = 1

[State 801, Bind 11]
type = TargetBind
trigger1 = anim = 1403
;trigger1 = time = 0;AnimElem = 1
pos = 50*const(size.xscale), 0

[State 801, Bind 11]
type = TargetBind
trigger1 = anim = 1405
trigger1 = time = 1;AnimElem = 1
pos = 50*const(size.xscale), 0

[State 0, Explod];shadow
type = Explod
trigger1 = anim = 1403
trigger1 = animelemtime(1) = 14
anim = 1470
ID = 1475
pos = 0,-10
vel = 9,0
postype = p1
bindtime = 1
removetime = 10
scale = .45*const(size.xscale),.4*const(size.yscale)
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = sub

[State 0, Explod];shadow
type = Explod
trigger1 = anim = 1405
trigger1 = animelemtime(11) = 3
anim = 1470
ID = 1475
facing = 1
pos = 0,-10
vel = 9,-4
postype = p1
bindtime = 1
removetime = 10
scale = .45*const(size.xscale),.4*const(size.yscale)
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = sub

[State 0, PlaySnd]
type = PlaySnd
trigger1 = anim = 1403
trigger1 = animelemtime(1) = 15
trigger2 = anim = 1405
trigger2 = animelemtime(11) = 3
value = s1080,9
channel = 6
volumescale = 75

[State 0, PlaySnd]
type = PlaySnd
trigger1 = anim = 1407 ;&& time = 1
value = s1000,7
channel = 0
volumescale = 200
persistent = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = anim = 1405
trigger1 = animelem = 3
trigger2 = anim = 1405
trigger2 = animelem = 8
value = s1,2
channel = 5

[State 0, EnvShake]
type = EnvShake
trigger1 = anim = 1405
trigger1 = animelem = 3
trigger2 = anim = 1405
trigger2 = animelem = 8
trigger3 = anim = 1407
trigger3 = animelem = 3
time = 10
freq = 120
ampl = -2

[State 1006, Spark]
type = helper
trigger1 = anim = 1405
trigger1 = animelem = 3
;trigger1 = (target, movetype = H) && !(target, time)
helpertype = normal
stateno = 8053;ifelse(moveguarded, 8305, 8052)
ID = 8000
name = "Spark"
facing = ifelse(moveguarded,1,ifelse(random < 500,1,-1))
postype = p1
pos = 45,-90
ownpal = 1
size.xscale = .45
size.yscale = .45
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = anim = 1405
trigger1 = animelem = 8
;trigger1 = (target, movetype = H) && !(target, time)
helpertype = normal
stateno = 8053;ifelse(moveguarded, 8305, 8052)
ID = 8000
name = "Spark"
facing = ifelse(moveguarded,1,ifelse(random < 500,1,-1))
postype = p1
pos = 45,-60
ownpal = 1
size.xscale = .45
size.yscale = .45
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = anim = 1405
trigger1 = animelem = 3
trigger2 = anim = 1405
trigger2 = animelem = 8
value = -60
ID = 1400
kill = 0
absolute = 0
ignorehitpause = 1

[State 270, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 80,0
hitflag = MAF
guardflag = HA
animtype = Heavy
air.animtype = back
fall.animtype = back
priority = 4,Hit
pausetime = 6,6
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=73), var(36):=-55
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.cornerpush.veloff = 0
ground.velocity = -6*const(size.xscale),6*const(size.xscale)
air.velocity = -6*const(size.xscale),6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 1
fall.recover = 0
fall.recoverTime = 120
getpower = 240,120
givepower = 120,60
id = 1400

[State 0, PosAdd]
type = PosAdd
trigger1 = anim = 1403 && animtime = 0
x = 80

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = anim = 1403 && animtime = 0
value = 1405

[State 0, Turn]
type = Turn
trigger1 = anim = 1405 && animelemtime(1) = 0

[State 0, Turn]
type = Turn
trigger1 = anim = 1405 && animtime = 0

[State 0, PosAdd]
type = PosAdd
trigger1 = anim = 1405 && animtime = 0
x = -85
y = -25

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = anim = 1405 && animtime = 0
value = 1407

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = anim = 1407
statetype = A
physics = N

[State 0, StateTypeSet]
type = veladd
trigger1 = anim = 1407 && animelemtime(7) >= 0
y = .55

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = anim = 1407 && animelemtime(7) >= 0
value = 52

;[State 801, State End]
;type = ChangeState
;trigger1 = anim = 1407 && AnimTime = 0
;value = 0
;ctrl = 1
;=================================== P2 ========================================
[Statedef 14030]
type = S
movetype = H
physics = S
velset = 0,0

[State 810, Playerpush]
type = Playerpush
trigger1 = 1
value = 0

;[State 820, ScreenBound]
;type = ScreenBound
;trigger1 = 1;animelemtime(8) < 0
;value = 0

[State 820, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 14030

[State 820, End]
type = Selfstate
trigger1 = animtime = 0
value = 5000
;=================================== END =======================================
[Statedef 1410]
type = S
movetype = I
physics = N
velset = 0,0
ctrl = 0
anim = 1410
sprpriority = 1

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -256+(time*50),-256+(time*50),-256+(time*50)

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1



