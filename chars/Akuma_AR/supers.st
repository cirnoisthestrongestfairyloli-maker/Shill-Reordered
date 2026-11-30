;========================== MESSATSU GOU HADOU =================================
[Statedef 3000]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3000
sprpriority = 1
facep2 = 1
poweradd = 0

[State 0, Width]
type = Width
trigger1 = time = 0
edge = 0,15

;Superpause fx ---------------------------------
;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(time*.01)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,59]
;pos = 0,0
;postype = p1
;scale = 1.05
;ignorehitpause = 1

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = -1
pos = 9999,9999
movetime = 60
darken = 0
p2defmul = 1
poweradd = -1000
unhittable = 1

[State 3000, carga]
type = helper
triggerall = numhelper(8500) = 0
trigger1 = time = 0
helpertype = normal
stateno = 8500
ID = 8500
name = "Carga"
postype = p1
pos = -13,-70
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(8501) <= 0
trigger1 = time = 0
anim = 8501
ID = 8501
pos = 0,-50
postype = p1
facing = -1
bindtime = 1
removetime = 8
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = -6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 8501
scale = .5-(.05*time),.5-(.05*time)

[State 0, PalFXWiz];white flash
type = PalFX
trigger1 = time = [8,18]
time = 1
add = 250-((time-8)*25),250-((time-8)*25),250-((time-8)*25)
invertall = 0
color = 0+((time-8)*25)
ignorehitpause = 1

;Superpause fx ---------------------------------

;Voice with echo--------------------------------
[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,0
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,0
channel = 18
volumescale = 100
;Voice with echo--------------------------------

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(65) < 1
time = 1
value = SCA

[State -2, Envshake]
type = Envshake
trigger1 = AnimElem = 6
time = 10
freq = 80
ampl = -2

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(22) = 1
value = s1080,0
channel = 5

[State 0, Explod]
type = Explod
trigger1 = animelemtime(6) = 1
anim = 3001
ID = 3001
pos = ifelse(facing = 1,8,0),-8
postype = p1
facing = 1*facing
bindtime = -1
removetime = -2
supermovetime = 999
scale = 1,1
sprpriority = 2
ownpal = 1
removeongethit = 1

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(22) = 0
helpertype = normal
stateno = 3070
ID = 3070
name = "Hadoken"
postype = p1
pos = 70, -66
size.xscale = 1
size.yscale = 1
ownpal = 1

[State -2, Width]
type = Width
trigger1 = animelemtime(1) >= 0
trigger1 = animelemtime(2) < 0
edge = 0,ceil(10*const(size.xscale))
player = 0,ceil(10*const(size.xscale))

[State 240, posadd]
type = posadd
trigger1 = animelemtime(1) = 0
x = 8*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 32*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
x = -16*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(5) = 0
x = -12*const(size.xscale)

[State -2, posadd]
type = posadd
trigger1 = animelemtime(6) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(21) = 0
x = 8*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(22) = 0
x = 3*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(23) = 0
x = 1*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(30) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(31) = 0
x = -15*const(size.xscale)

[State Idle]
type = statetypeset
trigger1 = animelemtime(30) >= 0
movetype = I

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;============================ TENMA GOU ZANKUU =================================
[StateDef 3010]
type = A
movetype = A
physics = N
velset = 0,0
ctrl = 0
anim = 3010
sprpriority = 1
poweradd = 0

[State 0, Width]
type = Width
trigger1 = time = 0
edge = 0,15

;Superpause fx ---------------------------------
;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(time*.01)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,59]
;pos = 0,0
;postype = p1
;scale = 1.05
;ignorehitpause = 1

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = -1
pos = 9999,9999
movetime = 60
darken = 0
p2defmul = 1
poweradd = -1000
unhittable = 1

[State 3000, carga]
type = helper
triggerall = numhelper(8500) = 0
trigger1 = time = 0
helpertype = normal
stateno = 8500
ID = 8500
name = "Carga"
postype = p1
pos = -13,-70
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(8501) <= 0
trigger1 = time = 0
anim = 8501
ID = 8501
pos = -5,-65
postype = p1
facing = -1
bindtime = 1
removetime = 8
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = -6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 8501
scale = .5-(.05*time),.5-(.05*time)

[State 0, PalFXWiz];white flash
type = PalFX
trigger1 = time = [8,18]
time = 1
add = 250-((time-8)*25),250-((time-8)*25),250-((time-8)*25)
invertall = 0
color = 0+((time-8)*25)
ignorehitpause = 1

;Superpause fx ---------------------------------

;Voice with echo--------------------------------
[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,1
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,1
channel = 18
volumescale = 100
;Voice with echo--------------------------------

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(65) < 1
time = 1
value = SCA

[State 1000, Snd]
type = playsnd
trigger1 = animelemtime(22) = 1
value = s1080,0
channel = 5

[State 0, Explod]
type = Explod
trigger1 = animelemtime(7) = 1
anim = 3001
ID = 3001
pos = ifelse(facing = 1,9,0),-36
postype = p1
facing = 1*facing
bindtime = -1
removetime = -2
supermovetime = 999
scale = 1,1
sprpriority = 2
ownpal = 1
removeongethit = 1

[State -2, Envshake]
type = Envshake
trigger1 = AnimElem = 23
time = 8
freq = 80
ampl = -2

[State 1000, Hadouken]
type = helper
trigger1 = animelemtime(23) = 0
helpertype = normal
stateno = 3075
ID = 3075
name = "Hadoken"
postype = p1
pos = 52,-52
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 0, VelAdd]
type = VelAdd
trigger1 = animelemtime(24) = 0
x = -3
y = -6

[State 0, VelMul]
type = VelMul
trigger1 = animelemtime(24) >= 0
x = .98

[State -2, Gravity]
type = veladd
trigger1 = animelemtime(24) >= 0
y = .6

[State Idle]
type = statetypeset
trigger1 = animelemtime(23) >= 0
movetype = I

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(23) > 0
value = 52

;============================= EMPYREAN'S END ==================================
[Statedef 3100]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3100
sprpriority = 1
facep2 = 1
poweradd = 0

[State 0, Width]
type = Width
trigger1 = time = 0
edge = 0,15

;Superpause fx ---------------------------------
;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(time*.01)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,59]
;pos = 0,0
;postype = p1
;scale = 1.05
;ignorehitpause = 1

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = -1
pos = 9999,9999
movetime = 60
darken = 0
p2defmul = 1
poweradd = -2000
unhittable = 1

[State 3000, carga]
type = helper
triggerall = numhelper(8500) = 0
trigger1 = time = 0
helpertype = normal
stateno = 8500
ID = 8500
name = "Carga"
postype = p1
pos = -8,-63
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(8501) <= 0
trigger1 = time = 0
anim = 8501
ID = 8501
pos = 0,-50
postype = p1
facing = -1
bindtime = 1
removetime = 8
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = -6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 8501
scale = .5-(.05*time),.5-(.05*time)

[State 0, PalFXWiz];white flash
type = PalFX
trigger1 = time = [8,18]
time = 1
add = 250-((time-8)*25),250-((time-8)*25),250-((time-8)*25)
invertall = 0
color = 0+((time-8)*25)
ignorehitpause = 1

;Superpause fx ---------------------------------

;Voice with echo--------------------------------
[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,2
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,2
channel = 18
volumescale = 100

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 6
value = s3000,2
channel = 19
volumescale = 75

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 6
value = s3000,2
channel = 20
volumescale = 50
;Voice with echo--------------------------------

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(63) < 1
time = 1
value = SCA

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 50
value = s3080,2
volumescale = 200
channel = 5

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3170
ID = 3170
pos = -30,-44
postype = p1
facing = 1
bindtime = -1
removetime = -2
supermovetime = 999
scale = .25,.25
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 3170
trans = add
scale = .45-(.012*time),.45-(.012*time)

[State 0, Explod]
type = Explod
trigger1 = time = 25
anim = 3171
ID = 3171
pos = -30,-44
postype = p1
facing = 1
bindtime = -1
removetime = -2
supermovetime = 999
scale = .3,.3
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = add

;[State 240, posadd]
;type = posadd
;trigger1 = animelemtime(1) = 0
;x = 3*const(size.xscale)

;[State 240, posadd]
;type = posadd
;trigger1 = animelemtime(2) = 0
;x = 8*const(size.xscale)

;[State 240, posadd]
;type = posadd
;trigger1 = animelemtime(3) = 0
;trigger2 = animelemtime(4) = 0
;x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(8) = 0
x = -13*const(size.xscale)

[State 205, Hit]
type = hitdef
trigger1 = time = 0
attr = S, HA
damage = 80,0
snap = 55,0
animtype = Medium
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 1,100
guard.pausetime = 12,12
sparkno = -1+0*(var(33):=8053)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=79), var(36):=-76
hitsound = -1;s1,4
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
getpower = 0,0
givepower = 80,40
forcestand = 1
palfx.time = 16
palfx.add = 7,-120,-250
palfx.mul = 256,256,256
palfx.sinadd = 60,30,-50,6
palfx.color = 0
envshake.time = 12
envshake.freq = 120
envshake.ampl = 4
id = 3100

[State 0, Explod]
type = Explod
trigger1 = animelemtime(5) = 0
anim = 3172
ID = 3172
pos = 52,-70
postype = p1
facing = -1
bindtime = -1
removetime = -2
pausemovetime = 999
scale = .5,.5
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State Idle]
type = statetypeset
trigger1 = animelemtime(7) >= 0
movetype = I

[State 1000, End]
type = changestate
trigger1 = movehit && numtarget
value = 3101
ctrl = 0

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0;3101
ctrl = 1;0

;================================== PUNCH ======================================
[Statedef 3101]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3101
sprpriority = 1
facep2 = 1

[State 4000, Snd]
type = playsnd
trigger1 = animelem = 1
value = s3000,3
channel = 9
volumescale = 150

[State 0, PosAdd]
type = PosAdd
trigger1 = animelemtime(1) <= 10
trigger1 = frontedgebodydist <= 65
x = -12
ignorehitpause = 1

[State 801, Bind 11]
type = TargetBind
trigger1 = animelemtime(2) <= 0
pos = 55*const(size.xscale),0
id = 3100

;[State 0, Zoom]
;type = Zoom
;trigger1 = animelemtime(5) >= 0
;trigger1 = animelemtime(10) <= 0
;pos = 0,0
;postype = p2
;scale = 1.175
;ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(1) = 0
value = s3000,3
volumescale = 100
channel = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(8) = 0
value = s3000,4
volumescale = 150
channel = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(5) = 0
value = s3080,3
volumescale = 150
channel = 6

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(9) = 0
value = s3080,2
volumescale = 200
channel = 7

[State 205, Hit]
type = hitdef
trigger1 = animelem = 5
attr = S, HA
damage = 120,0
snap = 55,0
animtype = Medium
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 6,60
guard.pausetime = 12,12
sparkno = -1+0*(var(33):=8053)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=79), var(36):=-68
hitsound = -1;s1,4
guardsound = s2,0
ground.type = High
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
getpower = 0,0
givepower = 80,40
palfx.time = 16
palfx.add = 7,-120,-250
palfx.mul = 256,256,256
palfx.sinadd = 60,30,-50,6
palfx.color = 0
envshake.time = 12
envshake.freq = 90
envshake.ampl = 4
id = 3101

[State 205, Hit]
type = hitdef
trigger1 = animelem = 10
attr = S, HA
damage = 140,0
animtype = Heavy
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 2,2
sparkno = -1+0*(var(33):=8053)**0
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=79), var(36):=-68
hitsound = -1;s1,4
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -9*const(size.xscale),-8*const(size.xscale)
air.velocity = -9*const(size.xscale),-8*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .5
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 0,0
givepower = 80,40
palfx.time = 18
palfx.add = 7,-120,-250
palfx.mul = 256,256,256
palfx.sinadd = 60,30,-50,6
palfx.color = 0
envshake.time = 14
envshake.freq = 90
envshake.ampl = -6
fall.envshake.time = 8
fall.envshake.freq = 90
fall.envshake.ampl = -4
id = 3101

[State 0, Explod]
type = Explod
trigger1 = animelemtime(5) = 0
anim = 3174
ID = 3174
pos = 50,-63
postype = p1
facing = -1
bindtime = -1
removetime = -2
pausemovetime = 999
scale = .45,.45
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State 0, Explod]
type = Explod
trigger1 = animelemtime(10) = 0
anim = 3173
ID = 3173
pos = 60,-63
postype = p1
facing = 1
bindtime = -1
removetime = -2
pausemovetime = 999
scale = .35,.65
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State 240, posadd]
type = posadd
trigger1 = animelemtime(3) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(5) = 0
x = 6*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(4) = 0
x = 2*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(12) = 0
trigger2 = animelemtime(13) = 0
x = -10*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(14) = 0
x = -6*const(size.xscale)

;[State Idle]
;type = statetypeset
;trigger1 = animelemtime(10) >= 0
;movetype = I

[State 220, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;============================= SIP OF CALAMITY =================================
[Statedef 3200]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3200
sprpriority = 1
facep2 = 1
poweradd = 0

;---------------------------------
[State 0, Dampener]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(3) < 1
time = 1
value = SCA

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 55
flag = nobardisplay
flag2 = nofg

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 2
value = s0,2
volumescale = 200
channel = 1

[State 0, Width]
type = Width
trigger1 = time = 0
edge = 0,15

;Superpause fx ---------------------------------
;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(time*.01)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,59]
;pos = 0,0
;postype = p1
;scale = 1.05
;ignorehitpause = 1

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = -1
pos = 9999,9999
movetime = 60
darken = 0
p2defmul = 1
poweradd = -3000
unhittable = 1

[State 3000, carga]
type = helper
triggerall = numhelper(8500) = 0
trigger1 = time = 0
helpertype = normal
stateno = 8500
ID = 8500
name = "Carga"
postype = p1
pos = -8,-63
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(8501) <= 0
trigger1 = time = 0
anim = 8501
ID = 8501
pos = 0,-50
postype = p1
facing = -1
bindtime = 1
removetime = 8
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = -6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 8501
scale = .5-(.05*time),.5-(.05*time)

[State 0, PalFXWiz];white flash
type = PalFX
trigger1 = time = [8,18]
time = 1
add = 250-((time-8)*25),250-((time-8)*25),250-((time-8)*25)
invertall = 0
color = 0+((time-8)*25)
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3272
ID = 3272
postype = back
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 120)
facing = 1*facing
bindtime = 1
removetime = 60
supermovetime = 999
pausemovetime = 999
scale = .25,.25
sprpriority = -27
ownpal = 1
removeongethit = 1
ignorehitpause = 1
;trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [0,10]
ID = 3272
scale = .25,.25
trans = addalpha
alpha = 0+ceil(25*(time)),256
sprpriority = -27

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [11,49]
ID = 3272
scale = .25,.25
trans = add
sprpriority = -27

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time >= 50
ID = 3272
scale = .25+(.1*(time-50)),.25+(.1*(time-50))
trans = addalpha
alpha = 256 -ceil(25.6 * (time -50)), 256
sprpriority = -27
;Superpause fx ---------------------------------

;Voice with echo--------------------------------
[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,6
channel = 0
volumescale = 120

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,6
channel = 18
volumescale = 25

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 6
value = s3000,6
channel = 19
volumescale = 75

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 6
value = s3000,2
channel = 20
volumescale = 25
;Voice with echo--------------------------------

[State 205, Hit]
type = hitdef
trigger1 = time = 0
attr = S, HA
damage = 40,0
;snap = 55*const(size.xscale),0
animtype = Medium
air.animtype = Back
fall.animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 0,0
guard.pausetime = 12,12
sparkno = -1 + 0 * (var(33) := 0)
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=79), var(36):=-76
hitsound = -1;s1,4
guardsound = s2,0
ground.type = High
air.type = Low
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = -2*const(size.xscale)
air.velocity = -4.5*const(size.xscale),-6*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 0
air.fall = 0
fall.recover = 1
fall.recovertime = 120
getpower = 0,0
givepower = 80,40
forcestand = 1
;envshake.time = 12
;envshake.freq = 120
;envshake.ampl = 4
p1stateno = 3201
;p2stateno = 32010
kill = 0
id = 3200

;[State 1000, End]
;type = changestate
;trigger1 = movehit && numtarget
;value = 3201
;ctrl = 0

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;============================= SIP OF CALAMITY =================================
[Statedef 3201]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3201
sprpriority = 0
facep2 = 1
poweradd = 0

;---------------------------------
[State 0, Dampener]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

;[State 0, Zoom]
;type = Zoom
;trigger1 = time >= 45
;pos = 0,0
;postype = p1
;scale = 1.2
;ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s800,0
volumescale = 150
channel = 5

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s0,2
volumescale = 200
channel = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 5
value = s0,5
volumescale = 200
channel = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 6
value = s800,1
volumescale = 150
channel = 6

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(4) = 10
value = s3000,9
volumescale = 100
channel = 0

[State 0, PosAdd]
type = PosAdd
;triggerall = movehit ;&& numtarget
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(2) <= 4
trigger1 = frontedgebodydist <= 65
x = -20
ignorehitpause = 1

[State 801, Bind 11]
type = TargetBind
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(2) <= 4
pos = -10*const(size.xscale),0
id = 3200
ignorehitpause = 1

[State 1000, Throw]
type = targetstate
trigger1 = time = 0
value = 32010

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 1
pos = 55*const(size.xscale), 0*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 2
pos = -10*const(size.xscale), 0*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 3
pos = -30*const(size.xscale), 0*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 4
pos = -35*const(size.xscale), -90*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 5
pos = 0*const(size.xscale), -75*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElem = 6
pos = 50*const(size.xscale), -45*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElemtime(7) = 0
pos = 55*const(size.xscale), -20*const(size.yscale);70;pos = 40*const(size.xscale), -45*const(size.yscale)

[State 801, Bind 1]
type = TargetBind
trigger1 = AnimElemtime(8) = 0
pos = 70*const(size.xscale), 5;*const(size.yscale);70;pos = 40*const(size.xscale), -45*const(size.yscale)

[State 0, EnvShake]
type = EnvShake
trigger1 = AnimElemtime(8) = 0
time = 8
freq = 60
ampl = -4
phase = 90

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 7100
ID = 1;
pos = -5,0
postype = p1
bindtime = 1
removetime = -2
scale = .55,.475
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = addalpha
alpha = 170,256

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 3202

;-================================== TARGET ====================================
[Statedef 32010]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0
sprpriority = 2

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 4001, Push]
type = playerpush
trigger1 = 1
value = 0

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 32010

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000

[State 1000, End]
type = selfstate;changestate
trigger1 = !animtime;animelemtime(7) = 0;!animtime
value = 5100;3202

;[State 1000, End]
;type = changestate
;trigger1 = !animtime
;value = 3202
;ctrl = 0

;============================= SIP OF CALAMITY =================================
[Statedef 3202]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3202
sprpriority = -1
facep2 = 1
poweradd = 0

;---------------------------------
[State 0, Dampener]
type=attackmulset
trigger1 = time = 0
value = fvar(12)
ignorehitpause = 1
persistent = 1
;---------------------------------

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 44
;pos = 0,0
;postype = p1
;scale = 1.2
;ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 7
value = s3000,10
volumescale = 200
channel = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 8
value = s3080,0
volumescale = 200
channel = 7

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 8
value = s3080,0
volumescale = 100
channel = 8

[State 0, PosAdd]
type = PosAdd
trigger1 = time = 0
x = 8

[State 0, Turn]
type = Turn
trigger1 = time = 0

[State 0, Turn]
type = Turn
trigger1 = animtime = 0

[State 0, Explod]
type = Explod
trigger1 = animelem = 8
anim = 3280
ID = 3280
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.75
sprpriority = -3
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State -2, Envshake]
type = Envshake
trigger1 = AnimElemtime(8) = 0
time = 30
freq = 80
ampl = -4

[State 205, Hit]
type = hitdef
trigger1 = time = 0
attr = S, HA
damage = 380,0
animtype = Up
air.animtype = Back
fall.animtype = Back
hitflag = MAFD
guardflag = MA
priority = 4, Hit
pausetime = 14,4
sparkno = -1 + 0 * (var(33) := 0)
guard.sparkno= -1+0*(var(34):=8300)
sparkxy = -10 + 0*(var(35):=-10), var(36):=-5
hitsound = -1;s1,4
guardsound = s2,0
ground.type = Low
air.type = Low
ground.slidetime = 15
ground.hittime = 15
guard.hittime = 15
air.hittime = 120
ground.velocity = 2*const(size.xscale),-17*const(size.xscale)
air.velocity = 2*const(size.xscale),-17*const(size.xscale)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = .55
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 0,0
givepower = 80,40
forcestand = 1
envshake.time = 12
envshake.freq = 120
envshake.ampl = 4
fall.envshake.time = 12
fall.envshake.freq = 120
fall.envshake.ampl = 4
sprpriority = -1
id = 3202

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0;3101
ctrl = 1;0

;============================= ADAMANT CLEAVER =================================
[Statedef 3300]
type = S
movetype = A
physics = S
juggle = 0
velset = 0,0
ctrl = 0
anim = 3300
sprpriority = 1
facep2 = 1
poweradd = 0

;Superpause fx ---------------------------------
;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(time*.01)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,59]
;pos = 0,0
;postype = p1
;scale = 1.05
;ignorehitpause = 1

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = -1
pos = 9999,9999
movetime = 60
darken = 0
p2defmul = 1
poweradd = -2000
unhittable = 1

[State 3000, carga]
type = helper
triggerall = numhelper(8500) = 0
trigger1 = time = 0
helpertype = normal
stateno = 8500
ID = 8500
name = "Carga"
postype = p1
pos = -8,-63
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(8501) <= 0
trigger1 = time = 0
anim = 8501
ID = 8501
pos = 0,-50
postype = p1
facing = -1
bindtime = 1
removetime = 8
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = -6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 8501
scale = .5-(.05*time),.5-(.05*time)

;[State 0, PalFXWiz];white flash
;type = PalFX
;trigger1 = time = [8,18]
;time = 1
;add = 250-((time-8)*25),250-((time-8)*25),250-((time-8)*25)
;invertall = 0
;color = 0+((time-8)*25)
;ignorehitpause = 1
;Superpause fx ---------------------------------

[State 0, PlayerPush]
type = PlayerPush
trigger1 = animelemtime(30) < 0
value = 0
ignorehitpause = 1


;Voice with echo--------------------------------
[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 5
value = s3000,7
channel = 0
volumescale = 200

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 5
value = s3000,7
channel = 18
volumescale = 150

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 15
value = s3000,7
channel = 19
volumescale = 125

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 15
value = s3000,7
channel = 20
volumescale = 50
;Voice with echo--------------------------------

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(65) < 1
time = 1
value = SCA

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(22) = 0
value = s3080,11
volumescale = 175
channel = 5

[State -2, explod]
type = explod
trigger1 = animelemtime(5) = 3
anim = 3380
pos = 0,0
postype = p1
facing = 1
bindtime = -1
supermove = 1
sprpriority = 2
removeongethit = 1
scale = const(size.xscale),const(size.yscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(13) = 0
x = 16*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(14) = 0
x = 3*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(15) = 0
trigger2 = animelemtime(16) = 0
trigger3 = animelemtime(17) = 0
trigger4 = animelemtime(18) = 0
x = 1*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(19) = 0
x = 5*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(20) = 0
x = 4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(33) = 0
x = -20*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(34) = 0
x = -4*const(size.xscale)

[State 240, posadd]
type = posadd
trigger1 = animelemtime(35) = 0
x = -8*const(size.xscale)

[State -2, Envshake]
type = Envshake
trigger1 = animelemtime(22) = 0
time = 50
freq = 80
ampl = -2

[State 0, Explod]
type = Explod
trigger1 = animelemtime(22) = 0
anim = 3381
ID = 3381
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .4,.5
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = addalpha
alpha = 110,256

[State 0, Explod]
type = Explod
trigger1 = animelemtime(22) = 0
anim = 3381
ID = 3381
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .4,.5
sprpriority = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = addalpha
alpha = 156,256

[State 0, Explod]
type = Explod
trigger1 = animelemtime(23) = 4
anim = 3382
ID = 3382
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .45,.5
sprpriority = -1
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(22) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(24) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(25) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(26) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(27) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(28) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 0, Explod]
type = Explod
trigger1 = animelemtime(29) = 0
anim = 3383
ID = 3383
pos = 0,5
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub

[State 4200, shockwave1]
type = helper
trigger1 = time = 65
trigger2 = time = 75
trigger3 = time = 85
trigger4 = time = 95
helpertype = normal
stateno = 3380
ID = 3380
name = "KKZ"
postype = p1
facing = 1
pos = 5, 0
ownpal = 1

[State 4200, shockwave1]
type = helper
trigger1 = time = 105
helpertype = normal
stateno = 3381
ID = 3381
name = "KKZ"
postype = p1
facing = 1
pos = 5, 0
ownpal = 1

[State Idle]
type = statetypeset
trigger1 = animelemtime(33) >= 0
movetype = I

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0;3101
ctrl = 1;0
;============================= RAGING DEMON ====================================
[Statedef 4000]
type = S
physics = S
movetype = A
anim = 4000
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 82
flag = nobardisplay
flag2 = nofg

;Superpause fx ---------------------------------
;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p1
;scale = 1.0+(time*.01)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [6,50]
;pos = 0,0
;postype = p1
;scale = 1.05
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time = [51,59]
;pos = 0,0
;postype = p1
;scale = 1.05-((time-51)*.005)
;ignorehitpause = 1

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 0
time = 60
anim = -1
sound = -1
pos = 9999,9999
movetime = 60
darken = 0
p2defmul = 1
poweradd = -3000
unhittable = 1

[State 3000, carga]
type = helper
triggerall = numhelper(8500) = 0
trigger1 = time = 0
helpertype = normal
stateno = 8600
ID = 8600
name = "Carga"
postype = p1
pos = -13,-70
ownpal = 1
persistent = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(8501) <= 0
trigger1 = time = 0
anim = 8501
ID = 8501
pos = 0,-50
postype = p1
facing = -1
bindtime = 1
removetime = 8
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = -6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1
ID = 8501
scale = .5-(.05*time),.5-(.05*time)

[State 0, BGPalFX]
type = BGPalFX
trigger1 = time >= 10
time = 1
add = -256,-256,-256

[State 0, Explod]
type = Explod
trigger1 = time = 10
anim = 4071
ID = 4071
postype = back
pos = 260, floor((1.3333333 * gameheight / gamewidth) * 120)
facing = 1*facing
bindtime = 1
removetime = 50
supermovetime = 999
pausemovetime = 999
scale = .25,.25
sprpriority = -7
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [10,20]
ID = 4071
scale = .25,.25
trans = addalpha
alpha = 0+ceil(25*(time-10)),256

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time >= 50
ID = 4071
trans = addalpha
alpha = 256 -ceil(25.6 * (time -50)), 256

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4072
ID = 4072
postype = back
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 120)
facing = 1*facing
bindtime = 1
removetime = 60
supermovetime = 999
pausemovetime = 999
scale = .25,.25
sprpriority = -7
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [0,10]
ID = 4072
scale = .25,.25
trans = addalpha
alpha = 0+ceil(25*(time)),256

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time >= 50
ID = 4072
scale = .25+(.1*(time-50)),.25+(.1*(time-50))
trans = addalpha
alpha = 256 -ceil(25.6 * (time -50)), 256

[State 0, Explod]
type = Explod
trigger1 = time = 6
anim = 4073
ID = 4073
postype = p1
pos = 7,-73
facing = -1
bindtime = -1
removetime = 54
supermovetime = 999
pausemovetime = 999
scale = .25,.25
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 61
anim = 4073
ID = 4073
postype = p1
pos = 4,-98
facing = -1
bindtime = -1
removetime = 21
supermovetime = 999
pausemovetime = 999
scale = .25,.25
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

;Superpause fx ---------------------------------
;Voice with echo--------------------------------
[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,5
channel = 0
volumescale = 100

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,5
channel = 18
volumescale = 100

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 8
value = s3000,5
channel = 19
volumescale = 75

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 8
value = s3000,5
channel = 20
volumescale = 50
;Voice with echo--------------------------------

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(5) < 1
time = 1
value = SCA

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(5) >= 0
trigger1 = animelemtime(6) < 1
time = 1
value = SCA, NP,SP,NT,ST

[State 0, PalFX]
type = PalFX
trigger1 = time <= 20
time = 1
add = ceil(0-(2*time)),ceil(0-(2*time)),ceil(0-(2*time))
color = ceil(256-(8.5*time))

[State 0, PalFX]
type = PalFX
trigger1 = time > 20
time = 1
add = -40,-40,-40
color = 0

[State 0, BGPalFX]
type = BGPalFX
trigger1 = time = [82,87]
time = 1
add = -256+(51*(time-82)),-256+(51*(time-82)),-256+(51*(time-82))

[State 0, PalFX]
type = PalFX
trigger1 = time = [82,90]
time = 1
add = -50+(10*(time-82)),-50+(10*(time-82)),-50+(10*(time-82))
color = 0+(51*(time-82))

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 60
value = s1080,8
channel = 17

[State 4000, Vel]
type = velset
trigger1 = animelemtime(4) >= 0 && animelemtime(6) < 0
x = 7

[State 4000, Vel]
type = velset
trigger1 = animelem = 6
x = 0

[State 4000, Miss]
type = hitdef
trigger1 = animelemtime(5) >= 0 && animelemtime(6) < 0
attr = S, HT
hitflag =

[State 4000, Hit]
type = hitdef
trigger1 = animelemtime(4) >= 0 && animelemtime(6) < 0
trigger1 = p2dist x >= ifelse((facing = enemynear, facing), -(enemynear, const(size.ground.front)), -(enemynear, const(size.ground.back)))
attr = S, HT
hitflag = M
priority = 6, Miss
numhits = 0
sparkno = -1 + 0 * (var(33) := 0)
hitsound = -1 + 0 * (var(31) := 800)
p1facing = 1
p1stateno = 4001
fall = 0;1
fall.recover = 0

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;========================== RAGING DEMON DARKEN ================================
[Statedef 4001]
type = S
physics = S
movetype = A
anim = 4001
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s4000,0
volumescale = 200
channel = 17

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40010

[State 4001, Throw]
type = targetfacing
trigger1 = !time
value = -1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 801, Bind 11]
type = TargetBind
trigger1 = 1
pos = 55*const(size.xscale),0

;[State 0, Turn]
;type = Turn
;trigger1 = time = 0
;trigger1 = facing != 1

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 47*(ifelse(facing = 1,-1,1))

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4002
ctrl = 0

;-================================== TARGET ====================================
[Statedef 40010]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = invisible

;[State 0, Turn]
;type = Turn
;trigger1 = time = 0
;trigger1 = facing = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 4001, Push]
type = playerpush
trigger1 = 1
value = 0

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40010

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000
;========================== RAGING DEMON DARKEN ================================
[Statedef 4002]
type = S
physics = S
movetype = A
anim = 4002
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s4000,1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 60
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,100
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 60
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4077
pos = 120,20
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 60
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [0,10]
ID = 4075
scale = .375*Const(size.xscale),.375*Const(size.yscale)
trans = addalpha
alpha = 0+ceil(25*(time)),256

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [0,10]
ID = 4076
scale = .375*Const(size.xscale),.375*Const(size.yscale)
trans = addalpha
alpha = 0+ceil(25*(time)),256

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time = [0,10]
ID = 4077
scale = .375*Const(size.xscale),.375*Const(size.yscale)
trans = addalpha
alpha = 0+ceil(25*(time)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40020

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4003
ctrl = 0

;-================================== TARGET ====================================
[Statedef 40020]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time = 0
flag = invisible

[State 0, PalFX]
type = PalFX
trigger1 = time <= 5
time = 1
add = -256+(50*time),-256+(50*time),-256+(50*time)

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim;2
trigger1 = time = 0;anim != 5300;!time
value = 5300;40020

[State 1114002, Anim]
type = changeanim2;2
trigger1 = time = 50;anim != 5300;!time
value = 40020

[State 1114002, Safety]
type = selfstate
trigger1 = time > 60;animtime = 0
value = 5000

;=========================== RAGING DEMON ATTACK ===============================
[Statedef 4003]
type = S
physics = S
movetype = A
anim = 4003
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,2
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p2
;scale = 1+(.06*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 30
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 30
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 30
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 30
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4003
ID = 4003
pos = 135,0
postype = p1
facing = -1
bindtime = 1
vel = -5,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4053
ID = 4003
pos = 110,0
postype = p1
facing = -1
bindtime = 1
vel = -.01,0
removetime = 25
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4003
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40030

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 45, -70
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4004
ctrl = 0

;-================================== TARGET ====================================
[Statedef 40030]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, Turn]
type = Turn
trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40030

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000
;========================== RAGING DEMON DARKEN ================================
[Statedef 4004]
type = S
physics = S
movetype = A
anim = 4004
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, Explod];kanji
type = Explod
trigger1 = time = 0
anim = 4076
ID = 40760
pos = 40,floor((1.3333333 * gameheight / gamewidth) * 120)
postype = back
facing = 1*facing
bindtime = 1
vel = 0,0
removetime = 50
scale = .3125,.3125
sprpriority = 5
ownpal = 1
removeongethit = 1
trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 40760
scale = .3125,.3125
trans = addalpha
alpha = 0+ceil(50*(time)),256

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3000,8
channel = 0
volumescale = 200

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,5
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p2
;scale = 1+(.06*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 30
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 30
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 30
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 30
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4004
ID = 4004
pos = -105,-160
postype = p1
facing = 1
bindtime = 1
vel = 20,20
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4054
ID = 4004
pos = -5,-60
postype = p1
facing = 1
bindtime = 1
vel = .01,.01
removetime = 25
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4004
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40040

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 35, -75
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4005
ctrl = 0

;-================================== TARGET ====================================
[Statedef 40040]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, Turn]
type = Turn
trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40040

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000
;========================== RAGING DEMON DARKEN ================================
[Statedef 4005]
type = S
physics = S
movetype = A
anim = 4005
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,2
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p2
;scale = 1+(.06*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

;-----------------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 25
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 25
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 25
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 25
sprpriority = -5
ownpal = 1
removeongethit = 1
;-----------------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4005
ID = 4005
pos = -20,0
postype = p1
facing = 1
bindtime = 1
vel = 5,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4055
ID = 4005
pos = 10,0
postype = p1
facing = 1
bindtime = 1
vel = .01,0
removetime = 20
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4005
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40050

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 55, -80
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4006

;-================================== TARGET ====================================
[Statedef 40050]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

;[State 0, Turn]
;type = Turn
;trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40050

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000
;=========================== RAGING DEMON ATTACK ===============================
[Statedef 4006]
type = S
physics = S
movetype = A
anim = 4006
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,2
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p2
;scale = 1.1+(.04*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

;--------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1
;-----------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4006
ID = 4006
pos = 135,0
postype = p1
facing = -1
bindtime = 1
vel = -5,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4056
ID = 4006
pos = 110,0
postype = p1
facing = -1
bindtime = 1
vel = -.01,0
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4006
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40060

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 45, -70
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4007

;-================================== TARGET ====================================
[Statedef 40060]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, Turn]
type = Turn
trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40060

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000

;========================== RAGING DEMON DARKEN ================================
[Statedef 4007]
type = S
physics = S
movetype = A
anim = 4007
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,5
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p2
;scale = 1.2+(.02*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

;--------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1
;--------------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4007
ID = 4007
pos = -25,0
postype = p1
facing = 1
bindtime = 1
vel = 5,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4057
ID = 4007
pos = -5,0
postype = p1
facing = 1
bindtime = 1
vel = .01,0
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4007
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40070

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 35, -75
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4008

;-================================== TARGET ====================================
[Statedef 40070]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, Turn]
type = Turn
trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40070

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000

;========================== RAGING DEMON DARKEN ================================
[Statedef 4008]
type = S
physics = S
movetype = A
anim = 4008
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, Explod];kanji
type = Explod
trigger1 = time = 0
anim = 4077
ID = 40770
pos = 270,floor((1.3333333 * gameheight / gamewidth) * 120)
postype = back
facing = 1*facing
bindtime = 1
vel = 0,0
removetime = 50
scale = .3125,.3125
sprpriority = 5
ownpal = 1
removeongethit = 1
trans = add

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 40770
scale = .3125,.3125
trans = addalpha
alpha = 0+ceil(50*(time)),256

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,5
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = 1;time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

;--------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animtime = 0
id = 4075

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animtime = 0
id = 4076
;--------------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4008
ID = 4008
pos = -25,0
postype = p1
facing = 1
bindtime = 1
vel = 5,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4058
ID = 4008
pos = -5,0
postype = p1
facing = 1
bindtime = 1
vel = .01,0
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4008
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40080

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 40, -95
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4009

;-================================== TARGET ====================================
[Statedef 40080]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

;[State 0, Turn]
;type = Turn
;trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40080

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000

;=========================== RAGING DEMON ATTACK ===============================
[Statedef 4009]
type = S
physics = S
movetype = A
anim = 4009
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 5
time = 6
freq = 60
ampl = -4
phase = 90

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -20,-20,-20
color = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 3
value = s1,2
channel = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 5
;pos = 0,0
;postype = p2
;scale = 1.2+(.02*time)
;ignorehitpause = 1

;[State 0, Zoom]
;type = Zoom
;trigger1 = time > 5
;pos = 0,0
;postype = p2
;scale = 1.3
;ignorehitpause = 1

;--------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,65
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 20
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4075
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 4076
scale = (.375*Const(size.xscale))+(.03*time),(.375*Const(size.yscale))+(.03*time)
removetime = 20
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animtime = 0
id = 4075

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = animtime = 0
id = 4076
;-----------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4009
ID = 4009
pos = 100,0
postype = p1
facing = -1
bindtime = 1
vel = 0,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 5
anim = 4059
ID = 4009
pos = 100,0
postype = p1
facing = -1
bindtime = 1
vel = -.01,0
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 20
ID = 4009
trans = addalpha
alpha = 256-(12*(time-20)),256

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40090

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 1006, Spark]
type = helper
trigger1 = time = 5
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 55, -58
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4010

;-================================== TARGET ====================================
[Statedef 40090]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, Turn]
type = Turn
trigger1 = time = 5

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40090

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000
;=========================== RAGING DEMON ATTACK ===============================
[Statedef 4010]
type = S
physics = S
movetype = A
anim = 4010
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = -1

;----------------------------------------
[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 47*(ifelse(facing = 1,-1,1))

[State 801, Bind 11]
type = TargetBind
trigger1 = 1
pos = ceil(55*const(size.xscale)),0
;----------------------------------------

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = -15,-15,-15
color = 0

;--------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4075
pos = 120,180
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 60
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4076
pos = 120,100
postype = back
facing = -1
bindtime = 1
vel = -.75,0
removetime = 60
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4075
ID = 4077
pos = 120,20
postype = back
facing = 1
bindtime = 1
vel = .75,0
removetime = 60
scale = .375*Const(size.xscale),.375*Const(size.yscale)
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 10
ID = 4075
scale = (.525*Const(size.xscale))-(.016*time),(.525*Const(size.yscale))-(.015*time)
removetime = 70
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 10
ID = 4076
scale = (.525*Const(size.xscale))-(.015*time),(.525*Const(size.yscale))-(.015*time)
removetime = 70
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 10
ID = 4077
scale = (.525*Const(size.xscale))-(.015*time),(.525*Const(size.yscale))-(.015*time)
removetime = 70
sprpriority = -5
ownpal = 1
removeongethit = 1

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40100

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = invisible
flag3 = nofg

[State 0, BGPalFX]
type = BGPalFX
trigger1 = 1
time = 1
add = -256,-256,-256
ignorehitpause = 1

;Background 1-------------------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4011
ID = 4011
pos = 15,-120
postype = p1
facing = 1
bindtime = 1
vel = 1.3*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 8
anim = 4011
ID = 4011
pos = -25,-120
postype = p1
facing = 1
bindtime = 1
vel = 3.4*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 16
anim = 4011
ID = 4011
pos = -65,-120
postype = p1
facing = 1
bindtime = 1
vel = 5.5*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 24
anim = 4011
ID = 4011
pos = -105,-120
postype = p1
facing = 1
bindtime = 1
vel = 7.6*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1
;2-------------------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 4
anim = 4011
ID = 4011
pos = 75,-120
postype = p1
facing = -1
bindtime = 1
vel = -1.3*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 12
anim = 4011
ID = 4011
pos = 115,-120
postype = p1
facing = -1
bindtime = 1
vel = -3.4*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 20
anim = 4011
ID = 4011
pos = 155,-120
postype = p1
facing = -1
bindtime = 1
vel = -5.5*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 28
anim = 4011
ID = 4011
pos = 195,-120
postype = p1
facing = -1
bindtime = 1
vel = -7.6*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

;3-------------------------------------------------
[State 0, Explod]
type = Explod
trigger1 = time = 20
anim = 4011
ID = 4011
pos = 15,-120
postype = p1
facing = 1
bindtime = 1
vel = 1.3*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 28
anim = 4011
ID = 4011
pos = -25,-120
postype = p1
facing = 1
bindtime = 1
vel = 3.4*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 36
anim = 4011
ID = 4011
pos = -65,-120
postype = p1
facing = 1
bindtime = 1
vel = 5.5*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 44
anim = 4011
ID = 4011
pos = -105,-120
postype = p1
facing = 1
bindtime = 1
vel = 7.6*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1
;4-------------------------------------------------

[State 0, Explod]
type = Explod
trigger1 = time = 24
anim = 4011
ID = 4011
pos = 75,-120
postype = p1
facing = -1
bindtime = 1
vel = -1.3*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 32
anim = 4011
ID = 4011
pos = 115,-120
postype = p1
facing = -1
bindtime = 1
vel = -3.4*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 40
anim = 4011
ID = 4011
pos = 155,-120
postype = p1
facing = -1
bindtime = 1
vel = -5.5*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 48
anim = 4011
ID = 4011
pos = 195,-120
postype = p1
facing = -1
bindtime = 1
vel = -7.6*1.5,5.6*1.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 52
anim = 4013
ID = 4013
pos = 48,-150
postype = p1
facing = 1
bindtime = 1
vel = 0,10.5
removetime = 15
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 67
anim = 4014
ID = 4014
pos = 48,0
postype = p1
facing = 1
bindtime = 1
vel = 0,0
removetime = 4
scale = 1*Const(size.xscale),1*Const(size.yscale)
sprpriority = 3
ownpal = 0
removeongethit = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 15
trigger2 = time = 19
trigger3 = time = 23
trigger4 = time = 27
trigger5 = time = 31
trigger6 = time = 35
trigger7 = time = 39
trigger8 = time = 43
trigger9 = time = 47
trigger10 = time = 51
trigger11 = time = 55
trigger12 = time = 59
trigger13 = time = 63
trigger14 = time = 66
value = s1,7
channel = 1
volumescale = 200

[State 0, StopSnd]
type = StopSnd
trigger1 = time = 68
channel = 1

[State 1006, Spark]
type = helper
trigger1 = time = 15
trigger2 = time = 19
trigger3 = time = 23
trigger4 = time = 27
trigger5 = time = 31
trigger6 = time = 35
trigger7 = time = 39
trigger8 = time = 43
trigger9 = time = 47
trigger10 = time = 51
trigger11 = time = 55
trigger12 = time = 59
trigger13 = time = 63
;trigger14 = time = 66
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 40+(random%15),-40-(random%30)
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .35
size.yscale = .35

[State 1006, Spark]
type = helper
trigger1 = time = 66
helpertype = normal
stateno = 8053
ID = 8000
name = "Spark"
postype = p1
pos = 42,-10
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .35
size.yscale = .35

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 15
trigger2 = time = 19
trigger3 = time = 23
trigger4 = time = 27
trigger5 = time = 31
trigger6 = time = 35
trigger7 = time = 39
trigger8 = time = 43
trigger9 = time = 47
trigger10 = time = 51
trigger11 = time = 55
trigger12 = time = 59
trigger13 = time = 63
trigger14 = time = 66
time = 4
freq = 60
ampl = -4
phase = 90

;--------------------------------------
[State 0, TargetLifeAdd]
type = targetlifeadd
triggerall = numtarget
trigger1 = !animtime
value = ceil(-470*fvar(12))
kill = 1
absolute = 1
;--------------------------------------

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 4012
;-================================== TARGET ====================================
[Statedef 40100]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 0, AngleDraw]
type = AngleDraw
trigger1 = time <= 10
scale = 1-(.025*time),1-(.025*time)

[State 0, AngleDraw]
type = AngleDraw
trigger1 = time > 10
scale = .75,.75

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40100

[State 1114002, Safety]
type = selfstate
trigger1 = animtime = 0
value = 5000

;=========================== RAGING DEMON ATTACK ===============================
[Statedef 4012]
type = S
physics = S
movetype = A
anim = 4012
ctrl = 0
velset = 0, 0
facep2 = 1
sprpriority = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 110
flag = nobardisplay
flag2 = nofg

;[State 0, Zoom]
;type = Zoom
;trigger1 = time <= 110
;pos = 0,0
;postype = p1
;scale = 1.1
;ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3080,9
channel = 5
volumescale = 100

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s3080,10
channel = 6
volumescale = 100

[State 0, PlaySnd]
type = PlaySnd
trigger1 = winko
trigger1 = time = 1
value = s4000,2
channel = 11
;volumescale = 100

[State 0, Explod];kanji
type = Explod
trigger1 = time = 1
anim = 4078
ID = 4078
pos = 0,0
postype = p1
facing = 1*facing
bindtime = 1
vel = 0,0
removetime = 109
scale = .4,.4
sprpriority = -6
ownpal = 1
removeongethit = 1
trans = add

[State 0, Explod];kanji
type = Explod
trigger1 = winko
trigger1 = time = 1
anim = 40780
ID = 40780
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 140)
postype = back
facing = 1*facing
bindtime = 1
vel = 0,0
removetime = 109
scale = .5,.5
sprpriority = -5
ownpal = 1
removeongethit = 1
trans = add

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = winko
id = 4078

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time <= 5
ID = 40770
scale = .3125,.3125
trans = addalpha
alpha = 0+ceil(50*(time)),256

[State 0, Explod];kanji
type = Explod
trigger1 = time = 0
anim = 4079
ID = 4079
pos = -2,-78
postype = p1
facing = 1*facing
bindtime = 1
vel = 0,0
removetime = 110
scale = .1,.1
sprpriority = 3
ownpal = 1
removeongethit = 1
trans = add

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 0

[State 0, PosAdd]
type = PosAdd
trigger1 = animelemtime(2)=0
x = -8

[State 0, PosAdd]
type = PosAdd
trigger1 = animelemtime(3)=0
x = -30

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 0
time = 10
freq = 60
ampl = -4
phase = 90

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 4012
ID = 4012
pos = 0,0
postype = p1
facing = 1
bindtime = 1
vel = 0,0
removetime = 5
scale = 1*Const(size.xscale),1*Const(size.yscale)
ownpal = 0
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 4001, Throw]
type = targetstate
trigger1 = !time
value = 40120

[State 0, PalFX]
type = PalFX
trigger1 = time <= 110
time = 1
add = -20,-20,-20
color = 0

[State 0, PalFX]
type = PalFX
trigger1 = time > 110
time = 1
add = -20+(2*(time-110)),-20+(2*(time-110)),-20+(2*(time-110))
color = 0+(25*(time-110))

[State 0, BGPalFX]
type = BGPalFX
trigger1 = time <= 110
time = 1
add = -256,-256,-256
ignorehitpause = 1

[State 0, BGPalFX]
type = BGPalFX
trigger1 = time > 110
time = 1
add = -256+(25*(time-110)),-256+(25*(time-110)),-256+(25*(time-110))
ignorehitpause = 1

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1

;-================================== TARGET ====================================
[Statedef 40120]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0
sprpriority = 3

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 110
flag = nobardisplay
flag2 = nofg

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 110
flag = nokosnd

[State 0, Turn]
type = Turn
trigger1 = time = 0

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 1114002, Anim]
type = changeanim2
trigger1 = !time
value = 40120

[State 1114003, End]
type = selfstate
trigger1 = !alive
value = 5150

[State 1114003, End]
type = selfstate
trigger1 = time >= 140 && alive
value = 5120






