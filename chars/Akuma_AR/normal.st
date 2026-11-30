;============================================================= STAND LIGHT =====
[Statedef 200]
type = S
movetype = A
physics = S
juggle = 1
anim = 200
velset = 0,0
poweradd = 0
sprpriority = 1
ctrl = 0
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,0
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,0
channel = 1

[State 200, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 30,0
animtype = Light
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 8,8
sparkno = -1+0*(var(33):=8050)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10+0*(var(35):=70),var(36):=-82
hitsound = s1,0
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 12
ground.hittime = 12
guard.hittime = 12
air.hittime = 120
ground.velocity = -5.5*const(size.xscale),0
air.velocity = -3.5*const(size.xscale),-5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 60
getpower = 80,40
givepower = 40,20
id = 200

[State Idle]
type = statetypeset
trigger1 = animelemtime(4) >= 0
movetype = I

[State 200, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================================================ STAND MEDIUM =====
[Statedef 210]
type = S
movetype = A
physics = S
juggle = 1
anim = 210
velset = 0,0
poweradd = 0
sprpriority = 1
ctrl = 0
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,1
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,4
channel = 1

[State 205, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 70,0
animtype = Medium
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 10,10
sparkno = -1+0*(var(33):=8051)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10+0*(var(35):=50),var(36):=-60
hitsound = s1,4
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -8*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 120
getpower = 160,80
givepower = 80,40
id = 210

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 210, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================================================= STAND HEAVY =====
[Statedef 220]
type = S
movetype = A
physics = S
juggle = 1
anim = 220
velset = 0,0
poweradd = 0
sprpriority = 1
ctrl = 0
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,2
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S0,2
channel = 1

[State 210, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 100,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8052)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=79), var(36):=-76
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -10*const(size.xscale),0
air.velocity = -5.5*const(size.xscale),-7*const(size.xscale)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 240,120
givepower = 120,60
id = 220

[State Idle]
type = statetypeset
trigger1 = animelemtime(6) >= 0
movetype = I

[State 220, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================ F + STAND HEAVY ==================================
[Statedef 225]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 225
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
;trigger1 = random <= 600
trigger1 = time = 1
value = s3,6
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S0,2
channel = 1

[State 210, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 100,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8052)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=79), var(36):=-68
hitsound = s1,2
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -10*const(size.xscale),0
air.velocity = -5.5*const(size.xscale),-7*const(size.xscale)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 240,120
givepower = 120,60
id = 225

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 16*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
x = 8*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(2) = 0
trigger2 = animelemtime(4) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(10) = 0
trigger2 = animelemtime(11) = 0
x = -10*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(12) = 0
x = -6*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(10) >= 0
movetype = I

[State 220, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;=============================== LAUNCHER ======================================
[Statedef 230]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 230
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,3
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,0
channel = 1

[State 200, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 30,0
animtype = Light
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 8,8
sparkno = -1+0*(var(33):=8050)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10+0*(var(35):=70),var(36):=-22
hitsound = s1,0
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 12
ground.hittime = 12
guard.hittime = 12
air.hittime = 120
ground.velocity = -5.5*const(size.xscale),0
air.velocity = -3.5*const(size.xscale),-5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 60
getpower = 80,40
givepower = 40,20
id = 230

[State Idle]
type = statetypeset
trigger1 = animelemtime(4) >= 0
movetype = I

[State 210, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================ F + STAND MEDIUM =================================
[Statedef 245]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 245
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
value = s3,9
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,4
channel = 1

[State 205, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 70,0
animtype = Medium
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 10,10
sparkno = -1+0*(var(33):=8051)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10+0*(var(35):=65),var(36):=-62
hitsound = s1,4
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -8*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 120
getpower = 160,80
givepower = 80,40
id = 245

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(8) = 0
x = -4*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 210, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================== STAND MEDIUM ===================================
[Statedef 240]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 240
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,4
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,4
channel = 1

[State 205, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 70,0
animtype = Medium
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 10,10
sparkno = -1+0*(var(33):=8051)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10+0*(var(35):=50),var(36):=-68
hitsound = s1,4
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -8*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 120
getpower = 160,80
givepower = 80,40
id = 240

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(8) = 0
x = -4*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(6) >= 0
movetype = I

[State 210, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;================================ AXE KICK =====================================
[Statedef 246]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 246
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
trigger1 = animelem = 6
value = S3,8
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = S0,2
channel = 1

[State 0, VelSet]
type = posadd
trigger1 = time = 0
x = 10

[State 210, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 60,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8051)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=35), var(36):=-35
hitsound = s1,2
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -8*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 160,80
givepower = 80,40
id = 246

[State 240, posadd]
type = posadd
trigger1 = animelemtime(2) = 0
x = 33*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(8) = 0
x = 4*const(size.xscale)
persistent = 0

[State 240, posadd]
type = posadd
trigger1 = animelemtime(12) = 0
x = -9*const(size.xscale)
persistent = 0

[State 240, posadd]
type = posadd
trigger1 = animelemtime(13) = 0
x = -9*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(14) = 0
trigger2 = animelemtime(15) = 0
trigger3 = animelemtime(16) = 0
x = -7*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(12) >= 0
movetype = I

[State 220, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================== STAND HEAVY ====================================
[Statedef 250]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 250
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,5
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S0,2
channel = 1

[State 210, Hit]
type = hitdef
trigger1 = time = 0
attr = S, NA
damage = 100,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8052)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=60), var(36):=-87
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -10*const(size.xscale),0
air.velocity = -5.5*const(size.xscale),-7*const(size.xscale)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 240,120
givepower = 120,60
id = 250

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 12*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
trigger2 = animelemtime(6) = 0
x = 6*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
trigger2 = animelemtime(5) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(10) = 0
trigger2 = animelemtime(13) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(11) = 0
trigger2 = animelemtime(14) = 0
trigger3 = animelemtime(15) = 0
x = -2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(12) = 0
x = -6*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(9) >= 0
movetype = I

[State 220, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;================================ OVERHEAD =====================================
[Statedef 300]
type = S
movetype = A
physics = S
juggle = 1
velset = 0,0
ctrl = 0
anim = 300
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
trigger1 = random <= 700
trigger1 = animelem = 3
value = S3,7
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = S0,2
channel = 1

[State 210, Hit]
type = hitdef
trigger1 = animelem = 5
attr = S, NA
damage = 40,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 8,8
sparkno = -1+0*(var(33):=8051)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=70), var(36):=-65
hitsound = s1,1
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -7*const(size.xscale),0
air.velocity = -3.5*const(size.xscale),-5*const(size.yscale)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 160,80
givepower = 80,40
id = 300

[State 210, Hit]
type = hitdef
trigger1 = animelem = 6
attr = S, NA
damage = 60,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8051)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=70), var(36):=-35
hitsound = s1,1
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -7*const(size.xscale),0
air.velocity = -3.5*const(size.xscale),-5*const(size.yscale)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 160,80
givepower = 80,40
id = 300

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 18*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(2) = 0
x = 2*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 220, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;============================ CROUCHING LIGHT ==================================
[Statedef 400]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 400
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,0
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,3
channel = 1

[State 230, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = C,NA
damage = 30,0
hitflag = MAF
guardflag = LA
animtype = Light
air.animtype = back
fall.animtype = back
priority = 2,Hit
pausetime = 8,8
sparkno = -1 +0* (var(33):=8050)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=60), var(36):=-50
hitsound = s1,3
guardsound = s2,0
ground.type = Low
air.type = High
ground.slidetime = 12
ground.hittime = 12
guard.hittime = 12
air.hittime = 120
ground.velocity = -5.5*const(size.xscale), 0
air.velocity = -3.5*const(size.xscale),-5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 80,40
givepower = 40,20
id = 400

[State Idle]
type = statetypeset
trigger1 = animelemtime(4) >= 0
movetype = I

[State 400, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1
;============================ CROUCHING MEDIUM =================================
[Statedef 410]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 410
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,1
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,4
channel = 1

[State 235, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = C,NA
damage = 70,0
hitflag = MAF
guardflag = LA
animtype = Medium
air.animtype = back
fall.animtype = back
priority = 3,Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8051)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=60), var(36):=-50
hitsound = s1,4
guardsound = s2,0
ground.type = Low
air.type = High
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -8*const(size.xscale), 0
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 160,80
givepower = 80,40
id = 410

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 410, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1
;============================ CROUCHING HEAVY ==================================
[Statedef 420]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 420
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,2
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S0,5
channel = 1

[State 210, Hit]
type = hitdef
trigger1 = animelemtime(3) = 0
attr = S, NA
damage = 100,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8052)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=38), var(36):=-60
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -1, -9.5   ;Abstract Reordered: launcher
air.velocity = -1, -8
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 1
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 240,120
forcestand = 1
givepower = 120,60
id = 420

[State 210, Hit]
type = hitdef
trigger1 = movehit <= 0
trigger1 = animelemtime(4) = 0
attr = S, NA
damage = 100,0
animtype = Hard
air.animtype = Back
fall.animtype = Back
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 12,12
sparkno = -1+0*(var(33):=8052)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=15), var(36):=-110
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -1, -9.5   ;Abstract Reordered: launcher
air.velocity = -1, -8
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .55
fall = 1
air.fall = 0
fall.recover = 1
fall.recovertime = 180
getpower = 240,120
forcestand = 1
givepower = 120,60
id = 420

[State 240, posadd]
type = posadd
trigger1 = animelemtime(2) = 0
trigger2 = animelemtime(5) = 0
x = 1*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(10) = 0
x = -1*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(11) = 0
x = -3*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(5) >= 0
movetype = I

[State 420, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1
;============================ CROUCHING LIGHT ==================================
[Statedef 430]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 430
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,3
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,3
channel = 1

[State 230, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = C,NA
damage = 30,0
hitflag = MAF
guardflag = LA
animtype = Light
air.animtype = back
fall.animtype = back
priority = 2,Hit
pausetime = 8,8
sparkno = -1 +0* (var(33):=8050)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=75), var(36):=-5
hitsound = s1,3
guardsound = s2,0
ground.type = Low
air.type = High
ground.slidetime = 12
ground.hittime = 12
guard.hittime = 12
air.hittime = 120
ground.velocity = -5.5*const(size.xscale), 0
air.velocity = -3.5*const(size.xscale),-5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 80,40
givepower = 40,20
id = 430

[State Idle]
type = statetypeset
trigger1 = animelemtime(4) >= 0
movetype = I

[State 400, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1
;============================ CROUCHING MEDIUM =================================
[Statedef 440]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 440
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,4
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,4
channel = 1

[State 235, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = C,NA
damage = 70,0
hitflag = MAF
guardflag = LA
animtype = Medium
air.animtype = back
fall.animtype = back
priority = 3,Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8051)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=70), var(36):=-5
hitsound = s1,4
guardsound = s2,0
ground.type = Low
air.type = High
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -8*const(size.xscale), 0
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 160,80
givepower = 80,40
id = 440

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 16*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(2) = 0
x = 12*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(9) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(11) = 0
trigger2 = animelemtime(12) = 0
x = -12*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 410, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1
;============================ CROUCHING HEAVY ==================================
[Statedef 450]
type = C
movetype = A
physics = C
juggle = 1
velset = 0,0
ctrl = 0
anim = 450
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,5
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S0,5
channel = 1

[State 240, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = animelem = 3
attr = C,NA
damage = 100,0
hitflag = MAF
guardflag = LA
animtype = Heavy
air.animtype = up
fall.animtype = up
priority = 4,Hit
pausetime = 12,12
sparkno = -1 +0* (var(33):=8052)**0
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
id = 450

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
trigger2 = animelemtime(2) = 0
x = 16*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
trigger2 = animelemtime(7) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(10) = 0
x = -3*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(11) = 0
x = -11*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(12) = 0
trigger2 = animelemtime(13) = 0
x = -13*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(6) >= 0
movetype = I

[State 420, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1
;============================= JUMPING LIGHT ===================================
[Statedef 600]
type = A
movetype = A
physics = N
juggle = 1
ctrl = 0
anim = 600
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,0
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,3
channel = 1

[State 260, hit]
type = hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 30,0
hitflag = MAF
guardflag = HA
animtype = Light
air.animtype = back
fall.animtype = back
priority = 2,Hit
pausetime = 8,8
sparkno = -1 +0* (var(33):=8050)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=45), var(36):=-65
hitsound = s1,3
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 12
ground.hittime = 12
guard.hittime = 12
air.hittime = 120
ground.velocity = -5*const(size.xscale),0
air.velocity = -3.5*const(size.xscale),-5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 80,40
givepower = 40,20
id = 600

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;============================ JUMPING MEDIUM ===================================
[Statedef 610]
type = A
movetype = A
physics = N
juggle = 1
ctrl = 0
anim = 610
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,1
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
attr = A,NA
damage = 70,0
hitflag = MAF
guardflag = HA
animtype = Medium
air.animtype = up
fall.animtype = up
priority = 3,Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8051)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=65), var(36):=-93
hitsound = s1,1
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -6*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-5.5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 160,80
givepower = 80,40
id = 610

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State Idle]
type = statetypeset
trigger1 = animelemtime(6) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;============================ JUMPING HEAVY ====================================
[Statedef 620]
type = A
movetype = A
physics = N
juggle = 1
ctrl = 0
anim = 620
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
trigger1 = random <= 600
trigger1 = time = 1
value = s3,2
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,5
channel = 1

[State 270, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 100,0
hitflag = MAF
guardflag = HA
animtype = Heavy
air.animtype = back
fall.animtype = back
priority = 4,Hit
pausetime = 12,12
sparkno = -1 +0* (var(33):=8052)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=73), var(36):=-55
hitsound = s1,5
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.cornerpush.veloff = 0
ground.velocity = -7*const(size.xscale)
air.velocity = -5.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 240,120
givepower = 120,60
id = 620

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State Idle]
type = statetypeset
trigger1 = animelemtime(6) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;============================= JUMPING LIGHT ===================================
[Statedef 630]
type = A
movetype = A
physics = N
juggle = 1
ctrl = 0
anim = 630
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,3
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,3
channel = 1

[State 260, hit]
type = hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 30,0
hitflag = MAF
guardflag = HA
animtype = Light
air.animtype = back
fall.animtype = back
priority = 2,Hit
pausetime = 8,8
sparkno = -1 +0* (var(33):=8050)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=45), var(36):=-40
hitsound = s1,3
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 12
ground.hittime = 12
guard.hittime = 12
air.hittime = 120
ground.velocity = -5*const(size.xscale),0
air.velocity = -3.5*const(size.xscale),-5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 80,40
givepower = 40,20
id = 630

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;============================ JUMPING MEDIUM ===================================
[Statedef 640]
type = A
movetype = A
physics = N
juggle = 1
ctrl = 0
anim = 640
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,4
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,1
channel = 1

[State 265, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 70,0
hitflag = MAF
guardflag = HA
animtype = Medium
air.animtype = up
fall.animtype = up
priority = 3,Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8051)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=62), var(36):=-51
hitsound = s1,1
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -6*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-5.5*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 160,80
givepower = 80,40
id = 640

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;=============================== DIVE KICK =====================================
[Statedef 646]
type = A
movetype = A
physics = N
juggle = 1
velset = 0,0
ctrl = 0
anim = 646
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
value = s3,10
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,1
channel = 1

[State 265, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 75,0
hitflag = MAF
guardflag = HA
animtype = Medium
air.animtype = up
fall.animtype = up
priority = 3,Hit
pausetime = 10,10
sparkno = -1 +0* (var(33):=8052)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=52), var(36):=-20
hitsound = s1,1
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.velocity = -6*const(size.xscale)
air.velocity = -3*const(size.xscale), (vel y)-.25;-5.5*const(size.yscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 160,80
givepower = 80,40
id = 646

[State 910]
type = velset
trigger1 = animelemtime(3) = 0
x = 8*const(size.xscale)
y = 6.5*const(size.yscale)

[State 920, 0]
type = VelAdd
trigger1 = animelemtime(3) >= 0
y = Const(movement.yaccel)

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;============================ JUMPING HEAVY ====================================
[Statedef 650]
type = A
movetype = A
physics = N
juggle = 1
ctrl = 0
anim = 650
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
trigger1 = random <= 700
trigger1 = time = 1
value = s3,5
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 1
value = S0,5
channel = 1

[State 270, hit]
type=hitdef
;triggerall = !var(19)
trigger1 = time = 0
attr = A,NA
damage = 100,0
hitflag = MAF
guardflag = HA
animtype = Heavy
air.animtype = back
fall.animtype = back
priority = 4,Hit
pausetime = 12,12
sparkno = -1 +0* (var(33):=8052)**0
guard.sparkno = -1 + 0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=70), var(36):=-92
hitsound = s1,5
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 18
ground.hittime = 18
guard.hittime = 18
air.hittime = 120
ground.cornerpush.veloff = 0
ground.velocity = -7*const(size.xscale)
air.velocity = -5.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
fall.recover = 1
fall.recoverTime = 120
getpower = 240,120
givepower = 120,60
id = 620

[State 920, 0]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52
;================================= THROW =======================================
[Statedef 800]
type = S
movetype = A
physics = S
juggle = 15
velset = 0, 0
ctrl = 0
anim = 800
sprpriority = 1
facep2 = 1

[State 800, Do not guard]
type = attackdist
trigger1 = 1
value = 0

[State 800, Hit]
type = hitdef
trigger1 = Time = 2   ;Abstract Reordered: grab startup 3 frames
attr = S, NT
hitflag = M-
priority = 1, Miss
sparkno = -1
hitsound = s800,0
p1facing = 1
p2facing = 1
p1stateno = ifelse(command = "holdback", 820, 805)
guard.dist = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 801

[State 800, misssnd]
type = playsnd
trigger1 = animelem = 3
value = s0,0
channel = 1

[State 800, misssnd]
type = playsnd
trigger1 = animelem = 4
value = s800,3
channel = 0
volumescale = 200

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
[Statedef 805]
type    = S
movetype= A
physics = N
anim = 805
poweradd = 0

[State 800, misssnd]
type = playsnd
trigger1 = animelem = 1
value = s800,2
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 7
value = S0,2
channel = 1

[State Throw]
type = targetstate
trigger1 = !time
value = 807

[State 810, Playerpush]
type = Playerpush
trigger1 = 1
value = 0

[State 1200, 9]
type = Width
trigger1 = animelemtime(8) >= 0
trigger1 = animelemtime(12) < 0
edge = 80,0

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 1
pos = 60*const(size.xscale), 0*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 2
pos = 20*const(size.xscale), 0*const(size.yscale)

[State 801, Bind 2-4]
type = TargetBind
trigger1 = AnimElem = 3
pos = -20*const(size.xscale), -0*const(size.yscale)

[State 801, Bind 5]
type = TargetBind
trigger1 = AnimElem = 4
pos = -30*const(size.xscale), -90*const(size.yscale)

[State 801, Bind 6]
type = TargetBind
trigger1 = AnimElem = 5
pos = -35*const(size.xscale), -95*const(size.yscale)

[State 801, Bind 8]
type = TargetBind
trigger1 = AnimElem = 6
pos = -40*const(size.xscale), -96*const(size.yscale)

[State 801, Bind 9]
type = TargetBind
trigger1 = AnimElem = 7
pos = 5*const(size.xscale), -90*const(size.yscale)

[State 801, Bind 10]
type = TargetBind
trigger1 = AnimElem = 8
pos = 10*const(size.xscale), -50*const(size.yscale)

[State 801, Bind 11]
type = TargetBind
trigger1 = AnimElem = 9
pos = 15*const(size.xscale), -40*const(size.yscale)

[State 801, Bind 11]
type = TargetBind
trigger1 = AnimElem = 10
pos = 18*const(size.xscale), -30*const(size.yscale)

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = animelem = 10
value = -130
ID = 801
kill = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = animelem = 10
time = 10
freq = 90
ampl = -4
ignorehitpause = 1


[State 0, PowerAdd]
type = PowerAdd
trigger1 = animelem = 10
value = 160

[State 810, posadd]
type = posadd
trigger1 = AnimElem = 12
x = ceil(36*const(size.xscale))

[State 801, State End]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
;-------------------------------- TARGET ---------------------------------------
[Statedef 807]
type    = A
movetype= H
physics = N
velset = 0,0

[State 820, ScreenBound]
type = ScreenBound
trigger1 = 1;animelemtime(8) < 0
value = 0

[State 820, Vel]
type = Velset
trigger1 = time >= 38
x = 20
y = 10

[State 820, Pos]
type = Posadd
trigger1 = Pos Y >= -20 && Vel Y > 0 && time > 38
x = 80

[State 820, Vel]
type = Velset
trigger1 = Pos Y >= -20 && Vel Y > 0 && time > 38
x = 2

[State 820, turn]
type = turn
Trigger1 = time = 13

[State 820, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 807

[State 820, End]
type = Selfstate
trigger1 = Pos Y >= -20 && Vel Y > 0 && time > 38
value = 5100

;============================== THROW BACK =====================================
[Statedef 820]
type    = S
movetype = A
physics = N
anim = 820
SprPriority = 1

[State 800, misssnd]
type = playsnd
trigger1 = animelem = 1
value = s800,2
channel = 0
volumescale = 200

[State -2, TargetState]
type = TargetState
Trigger1 = time = 0
value = 821

[State 820, Anim]
type = SprPriority
trigger1 = AnimElem = 3
trigger2 = AnimElem = 5
value = -1

[State 820, Anim]
type = SprPriority
trigger1 = AnimElem = 4
value = 1

[State 820, Playerpush]
type = Playerpush
trigger1 = 1
value = 0

[State 1200, 9]
type = Width
trigger1 = animelemtime(6) >= 0
trigger1 = animelemtime(7) < 0
edge = 0,80

[State 820, AnimElem = 1]
type = TargetBind
trigger1 = AnimElem = 1
pos = ceil(50*const(size.xscale)), 0*const(size.yscale)

[State 820, AnimElem = 2]
type = TargetBind
trigger1 = AnimElem = 2
pos = ceil(45*const(size.xscale)), 0*const(size.yscale)

[State 820, AnimElem = 3]
type = TargetBind
trigger1 = AnimElem = 3
pos = ceil(45*const(size.xscale)), 0*const(size.yscale)

[State 820, AnimElem = 11]
type = TargetBind
trigger1 = AnimElem = 4
pos = ceil(40*const(size.xscale)), 0*const(size.yscale)

[State 820, AnimElem = 11]
type = TargetBind
trigger1 = AnimElem = 5
pos = 0, ceil(-55*const(size.yscale))

[State 820, AnimElem = 11]
type = TargetBind
trigger1 = AnimElem = 6
pos = ceil(-50*const(size.xscale)), ceil(-80*const(size.yscale))

[State 820, Turn]
type = Turn
trigger1 = AnimElem = 10

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = animelem = 6
;trigger2 = animelem = 9
;trigger3 = animelem = 14
value = -130
ID = 801
kill = 1

[State 0, PowerAdd]
type = PowerAdd
trigger1 = animelem = 6
value = 160

[State 820, State End]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;-------------------------------- TARGET ---------------------------------------
[Statedef 821]
type = A
movetype = H
physics = N
velset = 0,0
facep2 = 1
ctrl = 0
SprPriority = 0

[State 810, 0]
type = ScreenBound
trigger1 = animelemtime(7) < 0
value = 0
movecamera = 0,0

[State 811, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 821

[State 811, Vel]
type = Velset
trigger1 = animelemtime(7) = 0
x = 5.5
y = -6.5

[State 811, Veladd]
type = veladd
trigger1 = animelemtime(7) >= 0
y = .575

[State 811, Vel]
type = Velset
trigger1 = (Pos Y >= -20) && (Vel Y > 0) && animelemtime(7) > 0
x = 2.0

[State 811, SelfState]
type = Selfstate
trigger1 = (Pos Y >= -20) && (Vel Y > 0) && animelemtime(7) > 0
value = 5100



