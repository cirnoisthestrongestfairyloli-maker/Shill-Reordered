;========================================================== EX GOU HADOKEN =====
[Statedef 2000]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 2000
facep2 = 1
poweradd = -500
sprpriority = 1

;---------------------------------
[State 3000, carga]
type = helper
triggerall = anim = 2000
triggerall = numhelper(8700) = 0
trigger1 = animelem = 1
helpertype = normal
stateno = 8700
ID = 8700
name = "Carga"
postype = p1
pos = -16,-65
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = .4
size.yscale = .4

[State 0, palfx];yellow flash
type = palfx
trigger1 = movehit = 0
trigger1 = time <= 10
time = 1
;add = 255-(time*25),155-(time*15),0
add = 0,0,255-(time*25)
invertall = 0
color = 0+(time*25)
ignorehitpause = 1

[State 3050, Corner Push Off]
type = VarSet
trigger1 = 1;Time <= 10
fvar(5) = 0
;---------------------------------

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(5) = 0
helpertype = normal
stateno = 2085
ID = 2085
name = "ExHadoken"
postype = p1
pos = 60, -65
size.xscale = .475
size.yscale = .5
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

;==================================================== EX AIR ZANKU HADOKEN =====
[Statedef 2010]
type = A
movetype = A
physics = N
juggle = 0
velset = 0,0
ctrl = 0
anim = 2010
facep2 = 1
poweradd = -500
sprpriority = 1

;---------------------------------
[State 3000, carga]
type = helper
triggerall = anim = 2010
triggerall = numhelper(8700) = 0
trigger1 = animelem = 1
helpertype = normal
stateno = 8700
ID = 8700
name = "Carga"
postype = p1
pos = -20,-90
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = .4
size.yscale = .4

[State 0, palfx];yellow flash
type = palfx
trigger1 = movehit = 0
trigger1 = time <= 10
time = 1
;add = 255-(time*25),155-(time*15),0
add = 0,0,255-(time*25)
invertall = 0
color = 0+(time*25)
ignorehitpause = 1

[State 3050, Corner Push Off]
type = VarSet
trigger1 = 1;Time <= 10
fvar(5) = 0
;---------------------------------

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(3) = 0
value = s1000,4
channel = 0
volumescale = 200

[State 1000, Snd]
type = playsnd
trigger1 = animelem = 3
trigger2 = animelem = 6
trigger3 = animelem = 9
trigger4 = animelem = 13
value = s1080,0
channel = 5
volumescale = 75

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 3
trigger2 = animelem = 6
trigger3 = animelem = 9
trigger4 = animelem = 13
x = -6
y = -4

[State 0, VelSet]
type = Velmul
trigger1 = animelemtime(14) < 0
x = .6
y = .6

[State 0, VelAdd]
type = VelAdd
trigger1 = animelemtime(15) >= 0
y = .45

[State 1000, Hadouken]
type = helper
trigger1 = animelem = 6
trigger2 = animelem = 13
helpertype = normal
stateno = 2087
ID = 2087
name = "Hadoken"
postype = p1
pos = 52,-48
size.xscale = .375
size.yscale = .375
ownpal = 1

[State 1000, Hadouken]
type = helper
trigger1 = animelem = 3
trigger2 = animelem = 9
helpertype = normal
stateno = 2087
ID = 2087
name = "Hadoken"
postype = p1
pos = 52,-68
size.xscale = .375
size.yscale = .375
ownpal = 1

[State Idle]
type = statetypeset
trigger1 = animelemtime(16) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(12) > 0
value = 52

;======================================================== EX GOU SHORYUKEN =====
[Statedef 2100]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 2100
facep2 = 1
poweradd = -500
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

;---------------------------------
[State 3000, carga]
type = helper
triggerall = anim = 2100
triggerall = numhelper(8700) = 0
trigger1 = animelem = 1
helpertype = normal
stateno = 8700
ID = 8700
name = "Carga"
postype = p1
pos = 6,-35
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = .4
size.yscale = .4

[State 0, palfx];yellow flash
type = palfx
trigger1 = movehit = 0
trigger1 = time <= 10
time = 1
;add = 255-(time*25),155-(time*15),0
add = 0,0,255-(time*25)
invertall = 0
color = 0+(time*25)
ignorehitpause = 1

[State 3050, Corner Push Off]
type = VarSet
trigger1 = 1;Time <= 10
fvar(5) = 0
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(5) < 0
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
trigger1 = AnimElem = 9
value = s1000,1
channel = 0
volumescale = 200

[State 1100, Effect]
type = PlaySnd
trigger1 = AnimElem = 12
value = s1080,3
channel = 4
volumescale = 35

[State 1100, Effect]
type = PlaySnd
trigger1 = AnimElem = 10
value = s1080,2
channel = 1

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 2
attr = S, HA
animtype  = Back
air.animtype  = Back
damage = 34,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 4,4
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-40
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,0
guard.velocity = -8
air.velocity = -1.25,-7
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 0
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 0,0
givepower = 40,20
forcestand = 1
id = 2100

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 3
attr = S, HA
animtype  = Back
air.animtype  = Back
damage = 34,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 4,4
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-70
hitsound   = S1,2
guardsound = S2,1
ground.type = High
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,0
guard.velocity = -8
air.velocity = -1.25,-7
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 0
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 0,0
givepower = 40,20
forcestand = 1
id = 2100

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 10
attr = S, HA
animtype  = Back
air.animtype  = Back
damage = 34,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 4,4
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-40
hitsound   = S1,2
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,0
guard.velocity = -8
air.velocity = -1.25,-7
airguard.velocity = -1.25,-1.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = -20
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 0
fall.recover = 0
air.fall = 1
air.recover = 0
yaccel = .55
persistent = 0
getpower = 0,0
givepower = 40,20
forcestand = 1
id = 2100

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 11
attr = S, HA
animtype  = Back
air.animtype  = Back
damage = 34,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 4,4
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=47), var(36):=-70
hitsound   = S1,2
guardsound = S2,1
ground.type = High
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -1.3,-11
guard.velocity = -8
air.velocity = -1.25,-7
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
getpower = 0,0
givepower = 40,20
forcestand = 1
id = 2100

[State 1100, HitDef]
type = HitDef
trigger1 = AnimElem = 12
attr = S, HA
animtype  = Back
air.animtype  = Back
damage = 34,0
priority  = 6, Hit
hitflag = MAF
guardflag = MA
pausetime = 4,4
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=30), var(36):=-120
hitsound   = S1,0
guardsound = S2,1
ground.type = Low
ground.slidetime = 20
ground.hittime  = 20
guard.ctrltime = 20
ground.velocity = -2,-12
guard.velocity = -8
air.velocity = -2,-11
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
getpower = 0,0
givepower = 40,20
forcestand = 1
envshake.time = 12
envshake.freq = 90
envshake.ampl = -4
fall.envshake.time = 8
fall.envshake.freq = 90
fall.envshake.ampl = -2
id = 2100

;-----------------------------------
[State 3050, VelSet]
type = VelSet
trigger1 = AnimElem = 2
trigger2 = AnimElem = 10
x = 11

[State 3050, VelAdd]
type = VelAdd
triggerAll = vel x >= 0
trigger1 = AnimElemTime(2) > 0 && AnimElemTime(10) < 0
trigger2 = AnimElemTime(10) > 0
x = -0.78

[State 3050, VelSet]
type = VelSet
trigger1 = vel x < 0
x = 0

[State 3050, VelSet]
type = VelSet
trigger1 = AnimElemTime(12) = 0
y = -10

[State 3050, VelAdd]
type = VelAdd
trigger1 = AnimElemTime(12) > 1
y = 0.6

[State 3050, None]
type = StateTypeSet
trigger1 = AnimElem = 12
stateType = A
physics = N

[State 105, 1]
type = statetypeset
trigger1 = AnimElem = 16
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(12) > 0
value = 1105

;================================================ EX TATSUMAKI ZANKU-KYAKU =====
[Statedef 2200]
type = S
movetype = A
physics = N
anim =  2200
ctrl = 0
velset = 0, 0
poweradd = -500
juggle = 0
sprpriority = 1
facep2 = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

;---------------------------------
[State 3000, carga]
type = helper
triggerall = anim = 2200
triggerall = numhelper(8700) = 0
trigger1 = animelem = 1
helpertype = normal
stateno = 8700
ID = 8700
name = "Carga"
postype = p1
pos = -20,-35
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = .4
size.yscale = .4

[State 0, palfx];yellow flash
type = palfx
trigger1 = movehit = 0
trigger1 = time <= 10
time = 1
;add = 255-(time*25),155-(time*15),0
add = 0,0,255-(time*25)
invertall = 0
color = 0+(time*25)
ignorehitpause = 1

[State 3050, Corner Push Off]
type = VarSet
trigger1 = 1;Time <= 10
fvar(5) = 0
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
x = 8*const(size.xscale)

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

[State 1200, Velocity]
type = VelSet
trigger1 = animelemtime(10) = 0
y = -.75

[State 0, VelMul]
type = VelMul
trigger1 = animelemtime(6) >= 0
x = .85
ignorehitpause =

[State 1200, veladd]
type = veladd
trigger1 = animelemtime(30) >= 0
y = .425

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 6
attr = A, HA
damage = 35,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 4,5
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = .25,-7
air.velocity = .25,-5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .425
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 2200

[State 1200, Hit]
type = hitdef
trigger1 = (animelem = 12 || animelem = 18 || animelem = 24)
attr = A, HA
damage = 35,0
animtype = medium
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 4,6
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = 0,-4
air.velocity = 0,-2
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .4
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 2200

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 31
attr = A, HA
damage = 35,0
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
ground.velocity = -.75,-5.5
air.velocity = -.75,-6.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .55
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
envshake.time = 14
envshake.freq = 90
envshake.ampl = -4
fall.envshake.time = 8
fall.envshake.freq = 90
fall.envshake.ampl = -4
id = 2200

[State Idle]
type = statetypeset
trigger1 = animelemtime(33) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 8 && Vel Y > 0
trigger1 = AnimElemTime(4) >= 1
value = 1205

;================================================ EX TATSUMAKI ZANKU-KYAKU =====
[Statedef 2210]
type = A
movetype = A
physics = N
anim =  2210
ctrl = 0
velset = 0, 0
poweradd = -500
juggle = 0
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

;---------------------------------
[State 3000, carga]
type = helper
triggerall = anim = 2210
triggerall = numhelper(8700) = 0
trigger1 = animelem = 1
helpertype = normal
stateno = 8700
ID = 8700
name = "Carga"
postype = p1
pos = -15,-55
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = .4
size.yscale = .4

[State 0, palfx];yellow flash
type = palfx
trigger1 = movehit = 0
trigger1 = time <= 10
time = 1
;add = 255-(time*25),155-(time*15),0
add = 0,0,255-(time*25)
invertall = 0
color = 0+(time*25)
ignorehitpause = 1

[State 3050, Corner Push Off]
type = VarSet
trigger1 = 1;Time <= 10
fvar(5) = 0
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
trigger1 = (animelem = 4 || animelem = 9 || animelem = 14 || animelem = 24)
value = s0,5
channel = -1

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(2) = 0
x = 8*const(size.xscale)

[State 1200, Position]
type = Posadd
trigger1 = animelemtime(4) = 0
x = 8*const(size.xscale)

[State 1200, Velocity]
type = VelSet
trigger1 = animelemtime(4) = 0
x = 2*const(size.xscale)
y = -2*const(size.yscale)

[State 1200, Velocity]
type = VelSet
trigger1 = animelemtime(10) = 0
y = -.75

[State 0, VelMul]
type = VelMul
trigger1 = animelemtime(6) >= 0
x = .85
ignorehitpause =

[State 1200, veladd]
type = veladd
trigger1 = animelemtime(30) >= 0
y = .425

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 6
attr = A, HA
damage = 35,0
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 4,5
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = .25,-7
air.velocity = .25,-5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .425
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 2200

[State 1200, Hit]
type = hitdef
trigger1 = (animelem = 12 || animelem = 18 || animelem = 24)
attr = A, HA
damage = 35,0
animtype = medium
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 4,6
sparkno = -1 +0* (var(33):=8053)**0
guard.sparkno = -1 + 0*(var(34):=8305)
sparkxy = -10 + 0*(var(35):=45), var(36):=-63
hitsound   = S1,5
guardsound = S2,1
ground.type = High
air.type = Low
ground.slidetime = 16
ground.hittime = 16
ground.velocity = 0,-4
air.velocity = 0,-2
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .4
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
id = 2200

[State 1200, Hit]
type = hitdef
trigger1 = animelem = 31
attr = A, HA
damage = 35,0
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
ground.velocity = -.75,-5.5
air.velocity = -.75,-6.5
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.velocity = -10
guard.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,10
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = .55
airguard.ctrltime = 16
airguard.velocity = -8, -1.5
forcestand = 1
airguard.cornerpush.veloff = 0
envshake.time = 14
envshake.freq = 90
envshake.ampl = -4
fall.envshake.time = 8
fall.envshake.freq = 90
fall.envshake.ampl = -4
id = 2200

[State Idle]
type = statetypeset
trigger1 = animelemtime(33) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 8 && Vel Y > 0
trigger1 = AnimElemTime(4) >= 1
value = 1205

;=========================================================== EX DEMON RAID =====
[Statedef 2300]
type = A
movetype = I
physics = N
juggle = 0
ctrl = 0
poweradd = -500
velset = 0,0
anim = 2300
sprpriority = 1

;---------------------------------
[State 0, Dampener itself]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

;---------------------------------
[State 3000, carga]
type = helper
triggerall = anim = 2300
triggerall = numhelper(8700) = 0
trigger1 = animelem = 1
helpertype = normal
stateno = 8700
ID = 8700
name = "Carga"
postype = p1
pos = 6,-35
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = .4
size.yscale = .4

[State 0, palfx];yellow flash
type = palfx
trigger1 = movehit = 0
trigger1 = time <= 10
time = 1
;add = 255-(time*25),155-(time*15),0
add = 0,0,255-(time*25)
invertall = 0
color = 0+(time*25)
ignorehitpause = 1

[State 3050, Corner Push Off]
type = VarSet
trigger1 = 1;Time <= 10
fvar(5) = 0
;---------------------------------

[State 0, NotHitBy]
type = NotHitBy
trigger1 = AnimElemTime(10) < 0
value = SCA,NP,SP
time = 1

[State 220, Position]
type = PosSet
trigger1 = Time = 0
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = ifelse(p2dist x / 30 > 6.70391061453, 6.70391061453, ifelse(p2dist x / 30 < 2.23463687151, 2.23463687151, p2dist x / 30))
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



