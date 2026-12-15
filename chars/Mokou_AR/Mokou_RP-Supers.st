;---------------------------------------------------------------------------
; Hourai "South Wind Clear Sky -Mt. Fuji Volcano-"
[Statedef 2000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2000+0*floor(var(57):=0)
ctrl = 0
sprpriority = 1
facep2 = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2000,0
channel = 0

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 50
;ignorehitpause = 
;persistent = 

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.868
[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(12)<1.0
fvar(12)=fvar(12)*0.868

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

[State 2001, Ow The Edge]
type = width
trigger1 = statetype=A
edge = 50,0
ignorehitpause = 1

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

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(14)=0
value = 210,0
channel = 0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(14)=0
value = 0,1
[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(14)=0
value = 2000,10

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(15)=1
statetype = A
physics = N
ignorehitpause = 1

[State 2000, VS]
type = velset
trigger1 = animelemtime(15)=1
x = 1.0
y = -12.5

[State 2000, Grav]
type = veladd
trigger1 = animelemtime(15)>0
y = 0.5

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(15)=0
var(13) = ceil(12*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(15)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(15)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 2100, HITDEF]
type = HitDef
trigger1 = animelemtime(15)>=0 && animelemtime(16)<0
trigger1 = !movecontact && !movereversed
attr = S,HA
animtype = diagup
damage = ceil((30+7*(var(16)=2))*(fvar(11)/cond(var(57)=3,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),6+1*(var(16)=2)
kill = 0
guard.kill = 0
priority = 4,hit
hitflag = MAF
guardflag = M
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-75
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.slidetime = 22+3*((var(42)=1))
ground.hittime = 22+3*((var(42)=1))
air.hittime = 22+3*((var(42)=1))
ground.velocity = -1.5,-12.0
air.velocity = -1.5,-12.0
getpower = 0,0
givepower = 0,0
yaccel = 0.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 2000

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(2000)
trigger1 = target(2000),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State -5, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(16)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 2000, PSND]
type = varset
trigger1 = movehit=1
fvar(10) = fvar(10)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact=1
fvar(12) = fvar(12)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && (movehit=1) && (p2stateno!=[6020,6110])
value = 6020
ID = 2000
ignorehitpause = 1

[State 2000, Land]
type = changestate
trigger1 = animtime = 0
value = 2001

;---------------------------------------------------------------------------
; Hourai "South Wind Clear Sky -Mt. Fuji Volcano-"
[Statedef 2001]
type = A
movetype = A
physics = N
velset = 0,0
anim = 2001+0*floor(var(24):=0)
ctrl = 0
sprpriority = 1

[State 2001, Invuln]
type = nothitby
trigger1 = movehit
trigger1 = numtarget(2001)
trigger2 = var(24)
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 2001, Reset Prorate Flag]
type = varset
trigger1 = prevstateno!=2000
trigger1 = time=0
var(57)=0
ignorehitpause = 1
persistent = 0

[State 2001, AS]
type = angledraw
trigger1 = 1
value = 45
ignorehitpause = 1

[State 2001, Ow The Edge]
type = width
trigger1 = 1
edge = 50,0
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
trigger1 = prevstateno!=2000
value = 2000,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = prevstateno!=2000
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.868
[State 2000, VS]
type = varset
trigger1 = prevstateno!=2000
trigger1 = time=0
trigger1 = fvar(12)<1.0
fvar(12)=fvar(12)*0.868

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0
trigger1 = prevstateno!=2000
value = SCA,AA,AP,AT
time = 40

[State 4000, Effect]
type = helper
trigger1 = prevstateno!=2000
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
trigger1 = prevstateno!=2000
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
trigger1 = prevstateno!=2000
trigger1 = time = 0
time = 40
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 0
darken = 0

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(2)=0
helpertype = normal
name = "Flamekick"
id = 22001
stateno = 22001
pos = 30,0
postype = p1
ownpal = 1
facing = 1

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 2000,11

[State 2001, VS]
type = velset
trigger1 = animelemtime(2)=0
x = 6.5;5.0
y = 6.5;5.0

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(2)=0
var(13) = ceil(12*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(2)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(2)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

;[State 2100, MHR]
;type = movehitReset
;trigger1 = animelemtime(2)=0||animelemtime(4)=0||animelemtime(6)=0||animelemtime(8)=0
;trigger1 = !(vel y > 0 && pos y >= -(vel y))

[State 2100, HITDEF]
type = HitDef
trigger1 = animelemno(0)=[2,8]
trigger1 = !movecontact && !movereversed
attr = A,HA
animtype = back
damage = ceil((20+5*(var(16)=2))*(fvar(11)/cond(var(57)=3,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),4+1*(var(16)=2)
kill = 0
guard.kill = 0
priority = 4,hit
hitflag = MAFD
guardflag = HA
pausetime = 6,6
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-10
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.slidetime = 22+3*((var(42)=1))
ground.hittime = 22+3*((var(42)=1))
air.hittime = 22+3*((var(42)=1))
ground.velocity = -5.0,5.0
air.velocity = -5.0,5.0
getpower = 0,0
givepower = 0,0
yaccel = 0.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 2001

[State 220, First Combo Hit]
type = varset
trigger1 = movehit
var(24) = 1
ignorehitpause = 1
persistent = 0

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(2001)
trigger1 = target(2001),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State 2000, PSND]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.859*cond(fvar(10)>=1.0,(fvar(30)),1.0)
persistent = 0
ignorehitpause = 1
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.859*cond(fvar(10)>=1.0,(fvar(30)),1.0)
persistent = 0
ignorehitpause = 1

[State 2001, TS]
type = targetstate
trigger1 = movehit=1
trigger1 = numtarget(2001)
trigger1 = target(2001),stateno != 2050+3*(var(16)=2)
id = 2001
value = 2050+3*(var(16)=2)
ignorehitpause = 1

[State 2001, TB]
type = targetbind
trigger1 = movehit
trigger1 = numtarget(2001)
id = 2001
pos = 30,0
ignorehitpause = 1

[State 2001, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 2002

;---------------------------------------------------------------------------
; Hourai "South Wind Clear Sky -Mt. Fuji Volcano-"
[Statedef 2002]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2002
ctrl = 0
sprpriority = 1
movehitpersist=1

[State 2001, Invuln]
type = nothitby
triggerall = animelemtime(8)<0
trigger1 = movehit
trigger1 = numtarget(2001)
trigger2 = var(24)
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 2002, PS]
type = posset
trigger1 = time = 0
y = 0

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2000,1
channel = 0

[State 2001, TS]
type = targetstate
trigger1 = time=0
trigger1 = numtarget(2001)
trigger1 = var(24)
id = 2001
value = 2051
ignorehitpause = 1

[State 2001, TB]
type = targetbind
trigger1 = animelemtime(6)<0
trigger1 = numtarget(2001)
trigger1 = var(24)
id = 2001
pos = 30,0
ignorehitpause = 1

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(6)=0
var(13) = ceil(104*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(6)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(6)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 220,0
channel = 0

[State 2001, TS]
type = targetstate
trigger1 = numtarget(2001)
trigger1 = animelemtime(6)=0
id = 2001
value = 2052
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=0
helpertype = normal
name = "Volcano"
id = 22000
stateno = 22000
pos = 30,0
postype = p1
ownpal = 1
facing = 1

[State 2002, STS]
type = statetypeset
trigger1 = animelemtime(6)=0
statetype=A
physics = N

[State 2002, VS]
type = velset
trigger1 = animelemtime(6)=0
x = -10.0
y = -15.0

[State 2002, STS]
type = statetypeset
trigger1 = animelemtime(6)>=2
movetype = I
ignorehitpause = 1
persistent = 0

[State 2002, Friction]
type = velmul
trigger1 = animelemtime(6)>0
x = 0.9

[State 2002, VA]
type = veladd
trigger1 = vel y < 0
trigger1 = animelemtime(6)>0
y = 0.5

[State 2002, VA]
type = veladd
trigger1 = vel y >= 0
trigger1 = animelemtime(6)>0
y = 0.25

[State 2002, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 2003

;---------------------------------------------------------------------------
; Hourai "South Wind Clear Sky -Mt. Fuji Volcano-"
[Statedef 2003]
type = S
movetype = I
physics = S
velset = 0,0
anim = 2003
ctrl = 0
sprpriority = 1

[State -3, Landing Sound]
type = PlaySnd
trigger1 = Time = 0
value = 40,0

[State 2002, PS]
type = posset
trigger1 = time = 0
y = 0

[State 2002, PS]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 2002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Dragged
[Statedef 2050]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2050

[State 0, PalFXWiz]
type = PalFX
trigger1 = time=0
time = -1
add = 240,50,0
mul = 250,224,120
sinadd = 110,55,85,10
invertall = 0
color = 0

[State 2001, Invuln]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1
;persistent = 

;---------------------------------------------------------------------------
; Dragged
[Statedef 2053]
type = A
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2050

[State 0, PalFXWiz]
type = PalFX
trigger1 = time=0
time = -1
add = 0,50,240
mul = 120,224,250
sinadd = 85,55,110,10
invertall = 0
color = 0

[State 2001, Invuln]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1
;persistent = 

;---------------------------------------------------------------------------
; Dragged
[Statedef 2051]
type = L;S
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 0, PalFXWiz]
type = PalFX
trigger1 = time=0
time = 0

[State 2050, CA]
type = changeanim2
trigger1 = time = 0
value = 2051

[State 2001, Invuln]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1
;persistent = 

;---------------------------------------------------------------------------
; Dragged
[Statedef 2052]
type = L;S
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1
;persistent = 

;---------------------------------------------------------------------------
; Volcano
[Statedef 22000]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1998
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 2000, PSND]
type = playsnd
trigger1 = time=0
value = 2000,12

[State 2000, PSND]
type = playsnd
trigger1 = time=0
value = 2000,13

[State 220, Explod]
type = Explod
trigger1 = time<64
persistent=12
anim = 21000
ID = 21000
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = 1
removetime = -2
scale = 2.5,3.0
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 1000, 5]
type = Projectile
trigger1 = time<64
persistent = 8
attr = S,HA
projanim = 21011
projid = 22000
projremove = 1
projremovetime = 6
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Hard
damage = ceil((34+8*(root,var(16)=2))*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),5+2*(root,var(16)=2)
p2stateno = 6020
priority = 7,Hit
hitflag = MAFPD
guardflag = MA
pausetime = 0,6
sparkxy = floor(p2dist x),floor(p2dist y)-50
sparkno = s8010+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,8
guardsound = s2,0
ground.type = High
ground.slidetime = 29
ground.hittime = 29
guard.slidetime = 11
ground.slidetime = 11
ground.velocity = -1.0,-5.5
guard.velocity = -1.0
air.velocity = -1.0,-5.5
airguard.velocity = -1.0,-5.5
down.velocity = -1.0,-5.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,20
id = 22000
guard.dist = 80
p2facing = 1

[State 220, First Combo Hit]
type = parentvarset
triggerall = root,numtarget(22000)
trigger1 = root,cond(target(22000),gethitvar(hitcount)=1,1,0);target(1200),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State 22000, PVS]
type = parentvarset
trigger1 = root,projhittime(22000)=1
fvar(10)=(root,fvar(10))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)

[State 200, Damage Dampen]
type = parentvarset
trigger1 = root,projcontacttime(22000)=1
fvar(12) = (root,fvar(12))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)

[State 22000, PVS]
type = playsnd
trigger1 = root,projhittime(22000)=1
value = 1,8
channel = 3

;[State 22000, PVS]
;type = playsnd
;trigger1 = root,projcontacttime(22000)=1
;trigger1 = root,projhittime(22000)=0
;value = 2,0
;channel = 3

[State 22000, CS]
type = destroyself
trigger1 = time >=66

;---------------------------------------------------------------------------
; FlameKick
[Statedef 22001]
type = A
movetype = I
physics = N
ctrl = 0
anim = 22001
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, Alpha]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 22001, BTR]
type = bindtoroot
trigger1 = 1
pos = 30,-20
ignorehitpause = 1

[State 22000, Scale]
type = angledraw
trigger1 = 1
value = -45
scale = 0.5,0.5
ignorehitpause = 1

[State 22001, Zeeky]
type = changestate;destroyself
trigger1 = root,stateno != 2001
value = 22002

;---------------------------------------------------------------------------
; FlameKick
[Statedef 22002]
type = A
movetype = I
physics = N
ctrl = 0
sprpriority = 5

[State 22001, BTR]
type = bindtoroot
trigger1 = time=0
pos = 30,-20
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, Alpha]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/12.0),256
ignorehitpause = 1

[State 22000, Scale]
type = angledraw
trigger1 = time
value = -45
scale = 0.5,0.5
ignorehitpause = 1

[State 22001, Zeeky]
type = destroyself
trigger1 = time>=12

;---------------------------------------------------------------------------
; Immortal "Fire Bird -Flying Phoenix-"
[Statedef 2100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2100+0*floor(var(57):=0)
ctrl = 0
sprpriority = 1
facep2 = 1

[State 2100, Skip Frame]
type = changeanim
triggerall = animelemtime(16)=0
trigger1 = numhelper(22100)=0
trigger2 = numhelper(22100)
trigger2 = (helper(22100),stateno=22110)||(helper(22100),stateno!=[22100,22102])
value = 2100
elem = 17
persistent=0

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2000,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.868
[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(12)<1.0
fvar(12)=fvar(12)*0.868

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

[State 2100, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 2100,11

[State 220, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 21001
ID = 22100
pos = 24,-51
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -1
scale = 1.5,1.5
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
supermovetime=999

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(12)=0
value = 1000,0
channel = 0

[State 2100, REX]
type = removeexplod
trigger1 = animelemtime(12)=0
id = 22100
ignorehitpause = 1

[State 220, Explod]
type = Explod
trigger1 = animelemtime(12)=0
anim = 22101
ID = 22101
pos = 24,-51
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1
supermovetime=999

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(12)=1;0
var(13) = ceil(96*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(12)=1;0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(12)=1;0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = animelemtime(12)=0
helpertype = normal
name = "Phoenix"
ID = 22100
pos = 24,-51
postype = p1
stateno = 22100
ownpal = 1
facing = 1
size.xscale=0.75
size.yscale=0.75

[State 200, Recovery Flag]
type = statetypeset
trigger1 = animelemtime(12)>=2
movetype = I
ignorehitpause = 1
persistent = 0

[State 2100, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Phoenix Projectile
[Statedef 22100]
type = A
movetype = A
physics = N
velset = 0,0
anim = 22100
ctrl = 0
sprpriority = 5

[State 2100, PSND]
type = playsnd
trigger1 = time=0
value = 2100,10
channel = 4
[State 2100, PSND]
type = playsnd
trigger1 = time=0
value = 2100,10
channel = 5

[State 22100, ASS]
type = assertspecial
trigger1 = 1
ignorehitpause = 1
flag = noshadow

[State 22100, Alpha]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 22100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT

[State 22100, Zeeky]
type = changestate
trigger1 = 1
value = 22101

;---------------------------------------------------------------------------
; Phoenix Projectile
[Statedef 22101]
type = A
movetype = A
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
movehitpersist=1

[State 21301, MHR]
type = movehitreset
trigger1 = var(20)=0
persistent = 0

[State 22101, HitOverride]
type = HitOverride
trigger1 = time=0
attr = SCA,AA,AP
slot = 0
stateno = 22102
time = -1
ignorehitpause = 1

[State 22101, VS]
type = velset
trigger1 = 1
x = ifelse(var(20),0.0,10.0)

[State 22100, ASS]
type = assertspecial
trigger1 = 1
ignorehitpause = 1
flag = noshadow

[State 22100, Alpha]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 22101, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AT
ignorehitpause = 1

[State 1010, HitDef]
type = Hitdef
trigger1 = var(20)=0
trigger1 = time
trigger1 = !movecontact && !movereversed
attr = S,HP
animtype = Hard
damage = ceil((29+7*(root,var(16)=2))*(root,fvar(11)/cond(root,var(57)=4,(root,fvar(30)),1))),5+2*(root,var(16)=2)
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 0,8
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = -1;s1,2
guardsound = -1;s2,0
ground.type = High
ground.slidetime = 19
ground.hittime = 19
air.hittime = 19
guard.slidetime = 11
guard.hittime = 11
ground.velocity = -10.0,-4.0
guard.velocity = -10.0
air.velocity = -10.0,-4.0
airguard.velocity = -10.0,-4.0
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 0,0
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 2100

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(2100)
trigger1 = target(2100),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 4;Change index
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movehit
fvar(10) = (root,fvar(10))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = parentvarset
trigger1 = movecontact
fvar(12) = (root,fvar(12))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && (movehit=1) && (p2stateno!=[6020,6110])
value = 6020
ID = 2100
ignorehitpause = 1

[State 21300, Hitsound]
type = playsnd
trigger1 = movehit=1
value = 1,10
channel = 2

[State 21300, Hitsound]
type = playsnd
trigger1 = moveguarded=1
value = 2,0
channel = 2

[State 21301, Destroy]
type = changestate
trigger1 = var(20)=0
trigger1 = movecontact=1;||movereversed
value = 22102

[State 21301, VA]
type = varadd
trigger1 = var(20)>0
var(20) = -1

[State 22101, CS]
type = changestate
trigger1 = frontedgedist < -60
value = 22110

;---------------------------------------------------------------------------
; Phoenix Projectile
[Statedef 22102]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
movehitpersist=1

[State 22100, ASS]
type = assertspecial
trigger1 = 1
ignorehitpause = 1
flag = noshadow

[State 22100, Alpha]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21302, Cooldown]
type = varset
trigger1 = time = 0
trigger1 = movecontact
var(20) = 8;4

[State 21302, Inc Counter]
type = varadd
trigger1 = time = 0
var(21) = 1

[State 21000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21302, CS]
type = changestate
trigger1 = 1
value = ifelse(var(21)<10,22101,22110)

;---------------------------------------------------------------------------
; Phoenix Projectile
[Statedef 22110]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
movehitpersist=1

[State 22100, ASS]
type = assertspecial
trigger1 = 1
ignorehitpause = 1
flag = noshadow

[State 22100, Alpha]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22110, Zeeky]
type = changestate
trigger1 = time >= 16
value = 999

;---------------------------------------------------------------------------
; "Immortality's Reckless Sacrifice"
[Statedef 4000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4010
ctrl = 0
sprpriority = 1
facep2 = 1

[State 4000, AR blaze flag]
type = VarSet
trigger1 = time = 0
trigger1 = var(53) > 0
var(54) = 1
ignorehitpause = 1

[State 4000, AR blaze theme stop]
type = StopSnd
trigger1 = time = 0
trigger1 = var(54) = 1
channel = 7
ignorehitpause = 1

[State 4000, AR blaze end]
type = VarSet
trigger1 = time = 0
trigger1 = var(54) = 1
var(53) = 0
ignorehitpause = 1

[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 24020,0
dest = cond(var(16)=2,24020,24021),0

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.868
[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(12)<1.0
fvar(12)=fvar(12)*0.868

[State 4000, ProjInv]
type = nothitby
trigger1 = time>40
trigger1 = animelemtime(17)<0
time = 1
value = ,AP
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 191,0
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
poweradd = -5000
unhittable = 1
movetime = 40
darken = 0

[State 4000, Effect]
type = helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "Blaze"
ID = 24030
pos = 0,0
postype = p1
stateno = 24030
ownpal = 1
facing = 1
supermovetime=32
size.xscale = 0.75;6
size.yscale = 0.75;6

[State 4000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 900,10
channel = 7

[State 4000, VelS]
type = velset
trigger1 = animelemtime(4)>=0 && animelemtime(17)<0
x = 10.0

[State 2100, HITDEF]
type = HitDef
trigger1 = animelemtime(4)>=0 && animelemtime(17)<0
trigger1 = !movecontact && !movereversed
attr = S,HA
animtype = diagup
damage = ceil((28+7*(var(16)=2))*ifelse(var(42),1.25,1.0)),80+16*(var(16)=2)+floor(30.0*var(56)/(1.0*lifemax))
priority = 4,hit
hitflag = MAF
guardflag = M
pausetime = 8,8
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-45
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.slidetime = 22+3*((var(42)=1))
ground.hittime = 22+3*((var(42)=1))
air.hittime = 22+3*((var(42)=1))
ground.velocity = -1.5,-6.0
air.velocity = -1.5,-6.0
getpower = 0,0
givepower = 0,600
yaccel = 0.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 4000

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.456*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.456*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 4000, CS]
type = changestate
trigger1 = movehit
trigger1 = numtarget(4000)
trigger1 = !(target(4000),ishelper)
value = 4001
ctrl = 0
ignorehitpause = 1

[State 200, Recovery Flag]
type = statetypeset
trigger1 = animelemtime(17)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 4000, CS]
type = changestate
trigger1 = animtime = 0
value = 7835*(var(54)=1)
ctrl = 1

;---------------------------------------------------------------------------
; "Immortality's Reckless Sacrifice"
[Statedef 4001]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4011
ctrl = 0
sprpriority = 1
facep2 = 0
movehitpersist = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 4011, TB]
type = targetbind
trigger1 = time = 0
id = 4000
pos = 30,0

[State 4011, TS]
type = targetstate
trigger1 = time = 0
id = 4000
value = 4050

[State 4000, CS]
type = changestate
trigger1 = animtime = 0
value = 4002
ctrl = 0

;---------------------------------------------------------------------------
; "Immortality's Reckless Sacrifice"
[Statedef 4002]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4000
ctrl = 0
sprpriority = 1
facep2 = 0

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 4000, VS]
type = varset
trigger1 = time = 0
var(22) = var(56)

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=-10
value = 4100,0
channel = 0

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "Burn"
id = 24000
stateno = 24000
pos = 5,-46
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 4000,10

[State 4000, INV]
type = nothitby
trigger1 = animelemtime(7)>=0
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 220, LifeDrain]
type = varadd
trigger1 = animelemtime(7)=0
var(56) = (life-1)-cond(var(16)=2,var(56),0)
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeset
trigger1 = animelemtime(7)=0
value = 1
ignorehitpause = 1
persistent = 0

[State 2000, PSND]
type = playsnd
trigger1 = projhit24000=1
value = 1,2
channel = 4

[State 2000, PSND]
type = varset
trigger1 = projhit24000=1
fvar(10) = fvar(10)*0.964*cond(fvar(10)>=1.0,(fvar(30)),1.0)
[State 2000, PSND]
type = varset
trigger1 = projcontact24000=1
fvar(12) = fvar(12)*0.964*cond(fvar(10)>=1.0,(fvar(30)),1.0)

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && (projhit24000=1) && (p2stateno!=[6020,6110])
value = 6020
ID = 24000
ignorehitpause = 1

[State 2000, PSND]
type = playsnd
trigger1 = projguarded24000=1
value = 2,0
channel = 4

[State 4000, ASS]
type = assertspecial
trigger1 = time>74-10-36
flag = invisible

[State 2000, Spellcard Effect]
type = helper
trigger1 = time=74-10-36
helpertype = normal
name = "Burnt_Flesh"
id = 24020
stateno = 24020
pos = 0,0
postype = p1
ownpal = 1
facing = 1

[State 4000, CS]
type = changestate
trigger1 = time>=210-10-36
value = 4003
ctrl = 1

;---------------------------------------------------------------------------
; Burn Resurrect
[Statedef 4003]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1010
ctrl = 0
movehitpersist = 1

[State 500, LifeDrain]
type = varset
trigger1 = time=0
trigger1 = var(53) <= 0   ;Eternal Blaze keeps the blue fire
var(16) = 0
ignorehitpause = 1

[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,7
dest = cond(var(16)=2,500,0),7
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,8
dest = cond(var(16)=2,500,0),8
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,9
dest = cond(var(16)=2,500,0),9
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,11
dest = cond(var(16)=2,500,0),11
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,14
dest = cond(var(16)=2,500,0),14
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,15
dest = cond(var(16)=2,500,0),15
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,16
dest = cond(var(16)=2,500,0),16
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,17
dest = cond(var(16)=2,500,0),17
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,20
dest = cond(var(16)=2,500,0),20
[State 0, RemapPal]
type = RemapPal
trigger1 = time=0
source = 0,21
dest = cond(var(16)=2,500,0),21

[State 4001, PA]
type = posadd
trigger1 = time = 0
y = -75

[State 220, Explod]
type = Explod
trigger1 = time=5
anim = 21001
ID = 21001
pos = 0,-50
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = 30
scale = 1.0,1.0
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = 1000,11

[State 220, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 21002
ID = 21002
pos = 0,-50
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -2
scale = 1.0,1.0
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 1000, VS]
type = velset
trigger1 = time = 0
;trigger1 = var(10)>=3
y = 0

;[State 1000, Friction Grav]
;type = veladd
;trigger1 = var(10)<=2
;trigger1 = animelemtime(2)<0
;trigger1 = vel y < 0
;y = 0.05-0.025*(var(10)<=1)

[State 1001, LifeAdd]
type = lifeadd
trigger1 = animelemtime(2)=0
value = var(56)
[State 1001, VS]
type = varset
trigger1 = animelemtime(2)=0
var(56)=0

[State 1001, VS]
type = velset
trigger1 = animelemtime(2)=0
y = -5.5

[State 1001, VA]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.5

[State 1001, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 4004

;---------------------------------------------------------------------------
; Pillar Resurrect
[Statedef 4004]
type = S
movetype = I
physics = S
velset = 0,0
anim = 47
ctrl = 0
movehitpersist = 1

[State 1001, VS]
type = posset
trigger1 = time = 0
y = 0

[State 1001, CS]
type = changestate
trigger1 = animtime = 0
value = 7835*(var(54)=1)
ctrl = 1

;------------------------------------------
; IRS - Hitstun
[Statedef 4050]
type = S
movetype = H
physics = N
sprpriority = 0
velset = 0,0

[State 4050, CA2]
type = changeanim2
trigger1 = time = 0
value = 4050

;---------------------------------------------------------------------------
; Burn FX
[Statedef 24000]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21001
ctrl = 0
sprpriority = 5

[State 24000, ASS]
type = assertspecial
trigger1 = time = 0
flag = invisible 
ignorehitpause = 1

[State 1999, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = 0,0,0
mul = 0,0,256
invertall = 0
color = 0
ignorehitpause = 1
;persistent = 

[State 24000, VS]
type = varset
trigger1 = time = 0
var(22) = root,var(22)

[State 24000, VS]
type = varset
trigger1 = time = 0
fvar(0) = 1.0
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4002
trigger1 = root,animelemtime(3)>=0 && root,animelemtime(5)<0
pos = 5,-46
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4002
trigger1 = root,animelemtime(5)>=0 && root,animelemtime(6)<0
pos = 3,-61
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4002
trigger1 = root,animelemtime(6)>=0
pos = 4,-88
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, AD]
type = angledraw
trigger1 = 1
scale = 1.0,1.0
ignorehitpause = 1

[State 24000, CS]
type = changestate
trigger1 = root,stateno = 4002
trigger1 = root,animelemtime(7)>=0
value = 24001

[State 24000, Zeeky]
type = destroyself
trigger1 = root,stateno != 4002
trigger2 = root,movetype = H

;---------------------------------------------------------------------------
; Burn FX
[Statedef 24001]
type = A
movetype = A
physics = N
velset = 0,0
ctrl = 0
anim = 24000
sprpriority = 4

[State 0, PalFX]
type = PalFX
trigger1 = time=0
time = 0
add = 0,0,0
mul = 256,256,256
invertall = 0
color = 256
ignorehitpause = 1
;persistent = 

[State 24000, BTR]
type = bindtoroot
trigger1 = 1
pos = 4,-88
ignorehitpause = 1

[State 24000, VS]
type = varset
trigger1 = fvar(0)<5.0
fvar(0) = 1.0+0.1*time
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, AD]
type = angledraw
trigger1 = time
scale = 3.0*fvar(0),3.0*fvar(0)
value = floor(360.0*random/1000.0)
ignorehitpause = 1

[State 1000, 5]
type = Projectile
trigger1 = time<120
persistent = 10
attr = S,HP
projanim = 24010
projid = 24000
projremove = 1
projremovetime = 4
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Hard
damage = ceil((33+floor(17*var(22)/900.0)*(root,var(16)=2))),ceil(6+floor(3.2*var(22)/900.0)*(root,var(16)=2));33,7
priority = 7,Hit
hitflag = MAFDP
guardflag = MA
pausetime = 0,11
sparkxy = floor(p2dist x),ceil(p2dist y)-50
sparkno = s8010+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,8
guardsound = -1;s2,0
ground.type = High
ground.slidetime = 29
ground.hittime = 29
guard.slidetime = 22;11
ground.slidetime = 22;11
ground.velocity = -10.5*ifelse(p2dist x<0,-1,1),-10.5
guard.velocity = -10*ifelse(p2dist x<0,-1,1)
air.velocity = -10.5*ifelse(p2dist x<0,-1,1),-10.5
airguard.velocity = -10.5*ifelse(p2dist x<0,-1,1),-10.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 0,0
givepower = 50,50
id = 24000
guard.dist = 320
p2facing = 1

[State 24001, Zeeky]
type = changestate
trigger1 = time >= 120
value = 24002

;---------------------------------------------------------------------------
; Burn FX
[Statedef 24002]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

[State 24000, AD]
type = angledraw
trigger1 = time
scale = 3.0*fvar(0),3.0*fvar(0)
value = floor(360.0*random/1000.0)
ignorehitpause = 1

[State 24001, Zeeky]
type = destroyself
trigger1 = time >= 16

;----------------------------
; Spark Debris
[Statedef 24010]
movetype = I
physics = N
anim = 24001
sprpriority = 5

[State 4015, VS]
type = varset
trigger1 = time = 0
fvar(0) = (random%21)/40.0

[State 4015, VS]
type = varset
trigger1 = time = 0
fvar(1) = 1.0-fvar(0)

[State 4015, VS]
type = velset
trigger1 = 1
y = -6*fvar(1)

[State 4015, VA]
type = veladd
trigger1 = time = 0
y = 0.5*fvar(1)

[State 4022, T]
Type = Trans
Trigger1 = 1
Trans = Addalpha
alpha = ifelse(time>16,128-floor(128.0*(time-16)/16.0),256),ifelse(time>16,floor(128.0+128.0*(time-16)/16.0),128)
ignorehitpause = 1

[State 4022, ASS]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
ignorehitpause = 1

[State 4022, Laser 1 Scale]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5+fvar(0),0.5+fvar(0)
ignorehitpause = 1

[State 4022, Zeeky]
type = DestroySelf
trigger1 = time >= 32

;---------------------------------------------------------------------------
; Burnt On Cheese
[Statedef 24020]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
anim = 1998

[State 24020, CA]
type = changeanim
trigger1 = time=0
value = 4000
elem = 8

[State 0, PalFX]
type = PalFX
trigger1 = time=0
time = -1
add = 0,0,0
mul = 0,0,0
invertall = 0
color = 0
ignorehitpause = 1 
;persistent = 

[State 2000, Spellcard Effect]
type = helper
trigger1 = time<26
persistent=2
name = "Debris"
id = 24010
stateno = 24010
pos = 10*(7-floor(15*random/1000.0)),-floor(pos y)
postype = p1
ownpal = 0
facing = 1
size.xscale = 0.66
size.yscale = 0.66

[State 24020, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24010, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24020, Trans]
type = trans
trigger1 = time<10
trans = addalpha
alpha = 256,128

[State 24020, Trans]
type = trans
trigger1 = time>=10
trigger1 = time<26
trans = addalpha
alpha = 256-floor(256.0*(time-10)/16.0),128+floor(128.0*(time-10)/16.0)

[State 24020, Trans]
type = trans
trigger1 = time>=26
trans = addalpha
alpha = 0,256

[State 24000, Destroyself]
type = destroyself
trigger1 = root,stateno!=4002

;---------------------------------------------------------------------------
; Soul Ablaze (Excellent track from Mega Man ZX Advent if you haven't heard it already)
[Statedef 24030]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
anim = 24020

[State 24030, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,-20
facing = 1
ignorehitpause = 1

[State 24030, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24030, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24030, Dissipate]
type = changestate
trigger1 = root,stateno = [4001,4002]
trigger2 = root,stateno = 4000
trigger2 = root,animelemtime(14)>=0
value = 24031

[State 24030, Zeeky]
type = destroyself
trigger1 = root,stateno != 4000

;---------------------------------------------------------------------------
; Soul Ablaze
[Statedef 24031]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
anim = 24021

[State 24030, BTR]
type = bindtoroot
trigger1 = root,stateno = 4000
pos = 0,-20
facing = 1
ignorehitpause = 1

[State 24030, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24030, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24030, Zeeky]
type = destroyself
trigger1 = animtime = 0

;---------------------------------------------------------------------------
; "Phoenix Rebirth"
[Statedef 4100]
type = A
movetype = A
physics = N
velset = 0,0
anim = 4100
ctrl = 0
sprpriority = 1

[State ]
type = changeanim
trigger1 = time = 0
trigger1 = prevstateno = [0,155]
value = 4100
elem = 7

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = animelemtime(1)=0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0;animelemtime(2)=0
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
trigger1 = animelemtime(1)=0
time = 40
anim = -1
sound = S4,2
p2defmul = 1
poweradd = -3000
unhittable = 1
movetime = 40
darken = 0

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Burn"
id = 24100
stateno = 24100
pos = 0,0
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(10)=0
value = 2100,10
channel = 3

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(10)=0
helpertype = normal
name = "Jukebox"
id = 24300
stateno = 24300
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
persistent = 0
pausemovetime=9999999999999
supermovetime=9999999999999

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(10)=0
helpertype = normal
name = "Wings"
id = 24110
stateno = 24110
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 999999
supermovetime = 999999
size.xscale=0.5*0.75
size.yscale=0.5
[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(10)=0
helpertype = normal
name = "Wings"
id = 24111
stateno = 24110
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 999999
supermovetime = 999999
size.xscale=0.5*0.75
size.yscale=0.5

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(10)=0
trigger1 = (var(56):=0)||1
value = 2100,10
channel = 4

[State 4100, CS]
type = changestate
trigger1 = life>=(lifemax)
trigger2 = time>=49+45
value = 4101

;---------------------------------------------------------------------------
; Phoenix Rebirth
[Statedef 4101]
type = S
movetype = I
physics = S
velset = 0,0
anim = 4101+0*floor(var(44):=1);Can only resurrect once per match
ctrl = 0
sprpriority = 1
movehitpersist=1

[State 4101, LS]
type = lifeadd
trigger1 = time = 0
value = lifemax

[State 4101, SSND]
type = stopsnd
trigger1 = time = 0
channel = 0

[State 0, HitBy]
type = HitBy
trigger1 = 1
value = SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT
;value2 = S,NA
time = 1
;ignorehitpause = 
;persistent = 

[State -2, VarSet]
type = VarSet
trigger1 = 1
var(16) = 2

[State 1205, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Phoenix Rebirth FX
[Statedef 24100]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21001
ctrl = 0
sprpriority = 5

[State 1999, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, VS]
type = varset
trigger1 = time = 0
fvar(0) = 1.0
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,animelemtime(5)<0
pos = 0,-20
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,animelemtime(5)>=0
pos = 0,-50
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, AD]
type = angledraw
trigger1 = 1
scale = 1.0,1.0
ignorehitpause = 1

[State 24000, CS]
type = changestate
trigger1 = root,animelemtime(9)>=0
value = 24101

;---------------------------------------------------------------------------
; Phoenix Rebirth FX
[Statedef 24101]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24100
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,-50
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, AD]
type = angledraw
trigger1 = time
scale = 1.0+0.3*time,1.0+0.3*time
ignorehitpause = 1

[State 22000, CS]
type = destroyself
trigger1 = animtime = 0

;---------------------------------------------------------------------------
; Phoenix Rebirth aka Red Bull gives you Wings!
[Statedef 24110]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24110+1*ishelper(24111)
ctrl = 0
sprpriority=0

[State 0, SprPriority]
type = SprPriority
trigger1 = 1
value = -1;+5*ishelper(24111)
ignorehitpause = 1

[State 24110, T]
type = turn
trigger1 = facing!=root,facing

[State 24000, VS]
type = varset
trigger1 = time = 0
fvar(0) = 1.0
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = 1
pos = -10,-30
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = root,movetype=H
trigger1 = root,stateno!=[5000,5999]
trigger2 = root,stateno=5120
trigger3 = root,stateno=1001
trigger3 = root,animelemtime(3)<0
flag = invisible
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, CS]
type = changestate
trigger1 = root,alive=0
trigger2 = root,stateno = 181
value = 24111

[State 24000, Destroy]
type = destroyself
trigger1 = root,var(16)!=2
trigger1 = root,stateno!=4100

;---------------------------------------------------------------------------
; Wings Vanish
[Statedef 24111]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

[State 24001, Zeeky]
type = destroyself
trigger1 = time >= 16

;---------------------------------------------------------------------------
; Feather Projectile
[Statedef 24120]
type = A
movetype = A
physics = N
anim = 24120
velset = 0,0
ctrl = 0

[State 24120, VS]
type = null
trigger1 = ishelper(24120)
trigger1 = (var(10):=1)||1
trigger2 = ishelper(24121)
trigger2 = (var(10):=2)||1
trigger3 = ishelper(24122)
trigger3 = (var(10):=3)||1

[State 24120, VS]
type = velset
trigger1 = time = 0
x = 6.0

[State 24120, Friction]
type = velmul
trigger1 = time
x = 0.9
y = 0.9

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 200, 1]
type = HitDef
trigger1 = (p2stateno != [5020,5040])
trigger1 = !movecontact && !movereversed
attr = S,NP
damage = 10,0
animtype = Light
guardflag = M
hitflag = MAF
priority = 4,Hit
pausetime = 8+2*(var(10)>=2),8+2*(var(10)>=2)
sparkno = S8000+(random%2)+10*(var(10)>=2)+20*(var(10)>=3)
guard.sparkno = S8030
sparkxy = -10,0
hitsound = s1,0
guardsound = s2,0
ground.type = High
ground.slidetime = 13
ground.hittime = 13
air.hittime = 13
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -2.5
air.type = Low
air.velocity = -2.5,-2.0
getpower = 0,0
givepower = 0,0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
p2facing = 1
ID = 555

;---------------------------
; Last Word BGM
[Statedef 24300]
type = A
movetype = I
physics = N
sprpriority = 0
anim = 1998
velset = 0,0

[State 0, AssertSpecial]
type = AssertSpecial
triggerall = 0   ;Abstract Reordered: supers no longer cut the music
trigger1 = 1
flag = nomusic
ignorehitpause = 1

[State 24300, PSND]
type = PlaySnd
trigger1 = time = 0
value = S4300,20
channel = 7
loop = 1
abspan = 0 
ignorehitpause = 1 

[State 24300, Pause Music]
type = changestate
trigger1 = enemy,name = "Marisa_RP"
trigger1 = (enemy,stateno = [4200,4299]) && (enemy,numhelper(24300))
trigger2 = enemy,name = "Yukari_RP"
trigger2 = (enemy,stateno = [4100,4199]) && (enemy,numhelper(24300))
trigger3 = enemy,name = "Koishi_RP"
trigger3 = (enemy,stateno = [4000,4099]) && (enemy,numhelper(24300))
trigger4 = enemy,name = "Reimu_RP"
trigger4 = (enemy,stateno = [4201,4299]); && (enemy,numhelper(24300))
trigger5 = enemy,name = "Utsuho_RP"
trigger5 = (enemy,stateno = [4000,4099]); && (enemy,numhelper(24300))
trigger6 = enemy,name = "Mokou_RP"
trigger6 = time && (enemy,numhelper(24300))
trigger7 = enemy,name = "Kanako_RP"
trigger7 = (enemy,stateno = [4101,4199]); && (enemy,numhelper(24300))
trigger8 = enemy,name = "Flandre_RP"
trigger8 = (enemy,numhelper(24300))
trigger9 = enemy,name = "Yuuka_RP"
trigger9 = (enemy,stateno = [4001,4099]); && (enemy,numhelper(24300))
trigger10 = enemy,name = "Byakuren_RP"
trigger10 = (enemy,numhelper(24300))
value = 24301

[State 24300, Stop Music]
type = changestate
trigger1 = root,life <= 0
trigger1 = roundstate != 2
value = 24302

;---------------------------
; Last Word BGM
[Statedef 24301]
type = A
movetype = I
physics = N
sprpriority = 0
anim = 1998
velset = 0,0

[State 24300, PSND]
type = stopSnd
trigger1 = time = 0
channel = 7
ignorehitpause = 1 

[State 24300, Resume]
type = Changestate;destroyself
trigger1 = enemy,name = "Marisa_RP"
trigger1 = !(enemy,numhelper(24300))
trigger2 = enemy,name = "Yukari_RP"
trigger2 = !(enemy,numhelper(24300))
trigger3 = enemy,name = "Koishi_RP"
trigger3 = !(enemy,numhelper(24300))
trigger4 = enemy,name = "Reimu_RP"
trigger4 = !(enemy,stateno = [4201,4299])
trigger5 = enemy,name = "Utsuho_RP"
trigger5 = !(enemy,stateno = [4000,4099])
trigger6 = enemy,name = "Mokou_RP"
trigger6 = !(time && (enemy,numhelper(24300)))
trigger7 = enemy,name = "Kanako_RP"
trigger7 = !(enemy,stateno = [4101,4199])
trigger8 = enemy,name = "Flandre_RP"
trigger8 = !(enemy,numhelper(24300))
trigger9 = enemy,name = "Yuuka_RP"
trigger9 = !(enemy,stateno = [4001,4099])
trigger10 = enemy,name = "Byakuren_RP"
trigger10 = !(enemy,numhelper(24300))
value = 24300

[State 24300, Stop Music]
type = changestate
trigger1 = root,life <= 0
trigger1 = roundstate != 2
value = 24302

;---------------------------
; Last Word BGM
[Statedef 24302]
type = A
movetype = I
physics = N
sprpriority = 0
anim = 1998
velset = 0,0

[State 24300, PSND]
type = stopSnd
trigger1 = time = 0
channel = 7
ignorehitpause = 1 

;---------------------------------------------------------------------------
; "Raging Eternal Volcanic Flame"
[Statedef 4200]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4200
ctrl = 0
sprpriority = 1
facep2 = 1

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.868
[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(12)<1.0
fvar(12)=fvar(12)*0.868

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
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

[State 4200, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 2000,11

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(6)=0
time = 20
freq = 60
ampl = -4
;phase = 90
ignorehitpause = 1
;persistent = 

[State 2100, HITDEF]
type = HitDef
trigger1 = animelemtime(6)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = S,HA
animtype = Back
damage = ceil((42+10*(var(16)=2))*ifelse(var(42),1.25,1.0)),82+20*(var(16)=2)
priority = 4,hit
hitflag = MAFPD
guardflag = M
pausetime = 8,8
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-5
hitsound = s1,2
guardsound = s2,0
ground.type = Low
air.type = low
ground.slidetime = 22+3*((var(42)=1))
ground.hittime = 22+3*((var(42)=1))
air.hittime = 22+3*((var(42)=1))
ground.velocity = -1.5,-6.0
air.velocity = -1.5,-6.0
down.velocity = 0,0
getpower = 0,0
givepower = 280,600
yaccel = 0.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 4200
guard.dist = 320

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.25*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.25*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 4000, CS]
type = changestate
trigger1 = movehit
trigger1 = numtarget(4200)
trigger1 = !(target(4200),ishelper)
value = 4201
ctrl = 0
ignorehitpause = 1

[State 200, Recovery Flag]
type = statetypeset
trigger1 = animelemtime(7)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 4000, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; "REVF Part 2"
[Statedef 4201]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4201
ctrl = 0
sprpriority = 1
facep2 = 0
movehitpersist = 1

[State 4200, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 2000,13

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(1)=0
time = 30
freq = 60
ampl = -8
;phase = 90
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = animelemtime(43)<0
flag = timerfreeze
ignorehitpause = 1

[State 4011, TB]
type = targetbind
trigger1 = time = 0
id = 4200
pos = floor(p2dist x),0

[State 4011, TS]
type = targetstate
trigger1 = time = 0
id = 4200
value = 4050

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(11)=0
helpertype = normal
name = "Volcano"
id = 24200
stateno = 24200
pos = floor(p2dist x),0
postype = p1
ownpal = 1
facing = 1

[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(11)>=0 && animelemtime(31)<0
var(56) = var(12):=ifelse(life-7<=0,life-1,7)
ignorehitpause = 1
persistent = 4
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(11)>=0 && animelemtime(31)<0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 4

[State 4000, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Volcano
[Statedef 24200]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1998
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 2000, PSND]
type = playsnd
trigger1 = time=0
value = 2000,12

[State 2000, PSND]
type = playsnd
trigger1 = time=0
value = 2000,13

[State 220, Explod]
type = Explod
trigger1 = time<64
persistent=12
anim = 21000
ID = 21000
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = 1
removetime = -2
scale = 3.0,3.5
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 1000, 5]
type = Projectile
trigger1 = time<64
persistent = 4
attr = S,HA
projanim = 21011
projid = 24200
projremove = 1
projremovetime = 6
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Hard
damage = 23+5*(root,var(16)=2),4+1*(root,var(16)=2)
p2stateno = 6020
priority = 7,Hit
hitflag = MAFPD
guardflag = M
pausetime = 0,6
sparkxy = floor(p2dist x),floor(p2dist y)-50
sparkno = s8010+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,8
guardsound = s2,0
ground.type = High
ground.slidetime = 29
ground.hittime = 29
guard.slidetime = 11
ground.slidetime = 11
ground.velocity = -1.0,-10.5
guard.velocity = -1.0
air.velocity = -1.0,-10.5
airguard.velocity = -1.0,-10.5
down.velocity = -1.0,-10.5
yaccel = 0.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 0,0
givepower = 20,20
id = 24200
guard.dist = 80
p2facing = 1

;[State 22000, PVS]
;type = parentvarset
;trigger1 = root,projhittime(22000)=1
;fvar(10)=(root,fvar(10))*0.95

[State 22000, PVS]
type = playsnd
trigger1 = root,projhittime(24200)=1
value = 1,8
channel = 3

;[State 22000, PVS]
;type = playsnd
;trigger1 = root,projcontacttime(22000)=1
;trigger1 = root,projhittime(22000)=0
;value = 2,0
;channel = 3

[State 22000, CS]
type = destroyself
trigger1 = time >=66