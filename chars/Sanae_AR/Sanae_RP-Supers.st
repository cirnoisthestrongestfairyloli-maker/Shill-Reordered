;---------------------------------------------------------------------------
; Prayer "Charm of Good Commerce"
[Statedef 2000]
type = U
movetype = A
physics = N
velset = 0,0
anim = 2000+1*(statetype=A)+0*floor(var(57):=0)
ctrl = 0
sprpriority = 1
facep2 = 0

[State 2000, Sanaes been a bad girl so shes Grounded]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S

[State 2000, Facep2]
type = turn
trigger1 = time = 0
trigger1 = statetype != A
trigger1 = p2dist x < 0

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2000,0
channel = 0

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 40
;ignorehitpause = 
;persistent = 

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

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

[State Tampon]
type = helper
trigger1 = animelemtime(8)=-10
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -106+40,-56;+10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=-5
trigger2 = animelemtime(8)=35
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -108+40,-40-5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=-4;5
trigger2 = animelemtime(8)=36;5
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -108+40,-72+5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=0
trigger2 = animelemtime(8)=30
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -112+40,-20-10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=1;0
trigger2 = animelemtime(8)=31;0
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -112+40,-92+10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=5
trigger2 = animelemtime(8)=25
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -118+40,-16-10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=6;5
trigger2 = animelemtime(8)=26;5
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -118+40,-96+10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=10
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -122+40,-27-10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=11;10
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -122+40,-85+10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=20
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -122+40,-20-5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=21;0
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -122+40,-92+5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=15
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -126+40,-49-5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=16;5
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -126+40,-61+5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=40
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -106+40,-49-5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=41;0
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -106+40,-61+5
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State Tampon]
type = helper
trigger1 = animelemtime(8)=45
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -108+40,-40-10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75
[State Tampon]
type = helper
trigger1 = animelemtime(8)=46;5
helpertype = normal
name = "Sanae's Tampon"
id = 22000
stateno = 22000
pos = -108+40,-72+10
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(8)=56
movetype = I

[State 2002, CS]
type = changestate
trigger1 = statetype != A
trigger1 = animtime=0
value = 0
ctrl = 1

[State 2000, Grav]
type = veladd
trigger1 = statetype = A
trigger1 = animelemtime(11)>=0
y = 0.5

[State 2002, CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 2001
ctrl = 0

;---------------------------------------------------------------------------
; Charm Land
[Statedef 2001]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1010
velset = 0,0
poweradd = 0
sprpriority = 1 
movehitpersist=1

[State 1002, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1002, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;----------------------
;Charm Projectile
[Statedef 22000]
type = A
movetype = A
physics = N
anim = 22000
juggle = 0
sprpriority = 5

[State 2001, HItsoundflag]
type = parentvarset
trigger1 = time=0
persistent = 0
ignorehitpause = 1
var(37)=20000

[State MORE LIKE LAMER]
type = Explod
trigger1 = Time = 0
anim = 22001
ID = 22001
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = 1.0,1.0
sprpriority = 6
ontop = 0
ownpal = 1
removeongethit = 1

[State 1215, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0
attr = SCA,AA,AP
slot = 0
stateno = 22001
time = -1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AT
ignorehitpause = 1

[State 22001, CS]
type = changestate
trigger1 = 1
value = 22001

;----------------------
;Charm Projectile
[Statedef 22001]
type = A
movetype = A
physics = N
juggle = 0
sprpriority = 5
movehitpersist = 1

[State 1000, Helper]
type = Helper
trigger1 = prevstateno=22000
trigger1 = time=0
helpertype = normal
name = "Tail"
ID = 22005
pos = 0,0
postype = p1
stateno = 22005
keyctrl = 0
ownpal = 0
supermovetime = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0
attr = SCA,AA,AP
slot = 0
stateno = 22001
time = -1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State Hitdef for Up & Neutral]
type = HitDef
triggerall = vel y <= 0
trigger1 = !movecontact && !movereversed
attr = A,HP
hitflag = MAF
guardflag = MA
animtype = Hard
fall.animtype = Diagup
priority = 7,Hit
damage = ceil(12*(root,fvar(11)/cond(root,var(57)=5,(root,fvar(30)),1))),2
pausetime = 0,10
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -4,0
hitsound = -1;S1,10
guardsound = -1;S2,0
ground.type = High
ground.slidetime = 10
guard.slidetime = 10
ground.hittime = 10
guard.hittime = 10
air.fall = 1
yaccel = 0.5
ground.velocity = -4,-5
guard.velocity = -3
air.velocity = -6,-5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
id = 2000
getpower = 0,0
givepower = 13,13

[State Hitdef for downward]
type = HitDef
triggerall = vel y > 0
trigger1 = !movecontact && !movereversed
attr = A,HP
hitflag = MAFD
guardflag = MA
animtype = Hard
fall.animtype = Diagup
priority = 7,Hit
damage = ceil(12*(root,fvar(11)/cond(root,var(57)=1,(root,fvar(30)),1))),2
pausetime = 0,10
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -4,0
hitsound = -1;S1,10
guardsound = -1;S2,0
ground.type = High
ground.slidetime = 10
guard.slidetime = 10
ground.hittime = 10
guard.hittime = 10
air.fall = 1
yaccel = 0.5
ground.velocity = -4,-5
down.velocity = 0,0
guard.velocity = -3
air.velocity = -6,-5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
id = 2000
getpower = 0,0
givepower = 13,13

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(2000)
trigger1 = target(2000),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 5;Change index
ignorehitpause = 1
persistent = 0

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.98*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2000
ignorehitpause = 1

[State 2001, HItsoundflag]
type = parentvarset
trigger1 = movecontact
persistent = 0
ignorehitpause = 1
var(37)=ifelse(movehit,20001,2)

[State bornimen r terrorsits]
type = VelMul
trigger1 = animelemtime(2)=[0,2]
x = 1.2

[State 1310, Wind Trajectory Alter]
type = varadd;veladd
;triggerall = animelemtime(2)>=0
trigger1 = root,numhelper(31000)
trigger1 = var(0)=0
;trigger1 = (var(0):=1)||1
fvar(20) = 0.125*(helper(31000),fvar(0))*ifelse(facing=(helper(31000),facing),1,-1)
[State 1310, Wind Trajectory Alter]
type = varadd;veladd
;triggerall = animelemtime(2)>=0
trigger1 = root,numhelper(31000)
trigger1 = var(1)=0
;trigger1 = (var(1):=1)||1
fvar(21) = 0.125*(helper(31000),fvar(1))

[State 22001, VS]
type = varset
trigger1 = fvar(20)>3.0
fvar(20)=3.0
[State 22001, VS]
type = varset
trigger1 = fvar(20)<-3.0
fvar(20)=-3.0
[State 22001, VS]
type = varset
trigger1 = fvar(21)>3.0
fvar(21)=3.0
[State 22001, VS]
type = varset
trigger1 = fvar(21)<-3.0
fvar(21)=-3.0

[State ASSASSIN]
type = VelSet
trigger1 = animelemtime(2)>=0
x = 8.0+fvar(20)
y = 0.0+fvar(21)

[State 2011, AS]
type = AngleSet
trigger1 = vel x != 0
value = ATan(vel y/vel x)*(-180.0/Pi)+((Vel X<0)*180)
ignorehitpause = 1

[State 2011, AS]
type = angleset
trigger1 = vel x = 0
value = IfElse(Vel Y<0,90,-90)
ignoreHitPause = 1

[State 22001, AD]
type = angledraw
trigger1 = animelemtime(2)>=0
trigger1 = time
ignorehitpause = 1

[State BUT HES GAY]
type = changestate
trigger1 = frontedgedist < -60
trigger2 = movecontact||movereversed
;trigger3 = root,movetype = H; || root,stateno != 2000
value = 22002

[State 1215, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

;----------------------
;Charm Projectile
[Statedef 22002]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
anim = 1998
sprpriority = 5
movehitpersist = 1

[State 1215, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
flag2 = invisible
ignorehitpause = 1

[State MORE LIKE LAMER]
type = Explod
trigger1 = Time = 0
anim = 22002
ID = 22002
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = 1.0,1.0
sprpriority = 6
ontop = 0
ownpal = 1
removeongethit = 1

[State 22002, CS]
type = changestate
trigger1 = time>=6
value = 999

;-----------------------
; Spirits Tail
[Statedef 22005]
type = A
movetype = I
physics = N
anim = 22003
sprpriority = 5
velset = 0,0

[State 1010, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 1010, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1215, Tail]
type = AfterImage
trigger1 = time=0
trans = add
length = 5
timegap = 1
framegap = 1
time = 9999999
palbright = 0,0,0
palcontrast = 90,90,90
paladd = 0,0,0
palmul = 0.9,0.9,0.9
ignorehitpause = 1

[State 1215, PFX]
type = Palfx
trigger1 = 1
time = 1
add = -50,-20,-20
mul = 256,256,256
invertall = 0
color = 256
ignorehitpause = 1

[State 1215, BTP]
type = bindtoparent
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 1200, AngleS]
type = angleset
trigger1 = parent,vel x != 0
trigger1 = parent,vel y != 0
value = -atan(parent,vel y/parent,vel x)*180/pi+270

[State 1200, AngleS]
type = angleset
trigger1 = parent,vel x = 0
value = -270-(parent,vel y <= 0)*180+270

[State 1200, AngleS]
type = angleset
trigger1 = parent,vel y = 0
value = 0+(parent,vel x < 0)*180+270

[State 1200, AngleS]
type = Varset
trigger1 = Parent,Vel x != 0
trigger1 = Parent,Vel y != 0
fvar(0) = Parent,Vel x/(cos((atan(Parent,Vel y/Parent,Vel x)*180/pi)*pi/180))/12.8

[State 1200, AngleS]
type = Varset
trigger1 = Parent,Vel x = 0
trigger1 = Parent,Vel y > 0
fvar(0) = Parent,Vel x/(cos(270*pi/180))/12.8

[State 1200, AngleS]
type = Varset
trigger1 = Parent,Vel x = 0
trigger1 = Parent,Vel y < 0
fvar(0) = Parent,Vel x/(cos(90*pi/180))/12.8

[State 1200, AngleS]
type = Varset
trigger1 = Parent,Vel x > 0
trigger1 = Parent,Vel y = 0
fvar(0) = Parent,Vel x/(cos(360*pi/180))/12.8

[State 1200, AngleS]
type = Varset
trigger1 = Parent,Vel x < 0
trigger1 = Parent,Vel y = 0
fvar(0) = Parent,Vel x/(cos(180*pi/180))/12.8

[State 1200, AD]
type = angledraw
trigger1 = 1
scale = 2,fvar(0)
ignorehitpause = 1

[State 1210, VS]
type = destroyself
trigger1 = frontedgedist < -100
trigger2 = backedgedist < -100
trigger3 = parent,stateno != [22000,22001]

;---------------------------------------------------------------------------
; Esoterica "Forgotten Ritual"
[Statedef 2100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2100+0*floor(var(57):=0)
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
time = 64
;ignorehitpause = 
;persistent = 

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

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
type = PlaySnd
triggerall = anim = 2100
trigger1 = animelemtime(8)=0
trigger1 = (var(10):=0)||1
trigger1 = (var(11):=-134)||1
trigger2 = animelemtime(11)=0
trigger2 = (var(10):=-58)||1
trigger2 = (var(11):=0)||1
trigger3 = animelemtime(14)=0
trigger3 = (var(10):=70)||1 
trigger3 = (var(11):=-76)||1 
trigger4 = animelemtime(17)=0
trigger4 = (var(10):=-70)||1 
trigger4 = (var(11):=-76)||1 
trigger5 = animelemtime(20)=0
trigger5 = (var(10):=58)||1 
trigger5 = (var(11):=0)||1 
value = 2100,10
channel = 1

[State 3200]
type = Explod
triggerall = anim = 2100
trigger1 = animelemtime(8)=0||animelemtime(11)=0||animelemtime(14)=0||animelemtime(17)=0||animelemtime(20)=0
anim = 22100
ID = 22100
pos = var(10),var(11)
postype = p1
bindtime = -1
removetime = -2
ontop = 1
facing = 1
pausemovetime = 60
supermovetime = 60
scale = 1,1
ignorehitpause = 1
removeongethit = 1

[State 2100, PSND]
type = PlaySnd
triggerall = anim = 2100
trigger1 = animelemtime(22)=0
value = 2100,11

[State 4000, Effect]
type = helper
triggerall = anim = 2100
trigger1 = animelemtime(22)=0
helpertype = normal
name = "Star FX"
ID = 22100
pos = 0,0
postype = p1
stateno = 22100
ownpal = 1
facing = 1

[State 2000, PSND]
type = playsnd
trigger1 = projhit22100=1
value = 1,7
channel = 4

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(2100)
trigger1 = target(2100),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 6;Change index
ignorehitpause = 1
persistent = 0

[State 2000, PSND]
type = varset
trigger1 = projhit22100=1
fvar(10) = fvar(10)*0.98*cond(fvar(10)>=1.0,(fvar(30)),1.0)

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && (projhit22100 = 1) && (p2stateno!=[6020,6110])
value = 6020
ID = 2100
ignorehitpause = 1

[State 2000, PSND]
type = playsnd
trigger1 = projguarded22100=1
value = 2,0
channel = 4

[State 2100, CA]
type = changeanim
trigger1 = anim=2100
trigger1 = time>=201
value = 2101
persistent=0

[State 2000, STS]
type = statetypeset
trigger1 = time=165
movetype = I
ignorehitpause = 1
persistent = 0

[State 2002, CS]
type = changestate
triggerall = anim = 2101
trigger1 = animtime=0
value = 0
ctrl = 1

;----------------------
;Charm Projectile
[Statedef 22100]
type = A
movetype = A
physics = N
anim = 1998;22000
juggle = 0
sprpriority = 5

[State 22100, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 4000, Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Star FX"
ID = 22110
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Star FX"
ID = 22111
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Star FX"
ID = 22112
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Star FX"
ID = 22113
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
ignorehitpause = 1
persistent = 0

[State 4000, Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Star FX"
ID = 22114
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
ignorehitpause = 1
persistent = 0

[State 22100, BTR]
type = BindtoRoot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 1000, 5]
type = Projectile
trigger1 = time<117
persistent = 3
attr = A,HA
projanim = 22110+1*(time>=40)+1*(time>=80)+1*(time>=120)
projid = 22100
projremove = 1
projremovetime = 2
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Hard
damage = ceil(8.25*(root,fvar(11)/cond(root,var(57)=6,(root,fvar(30)),1))*ifelse((root,var(42)),1.25,1.0)),2
priority = 4,Hit
hitflag = MAF
guardflag = M
pausetime = 0,6
sparkxy = floor(p2dist x),floor(p2dist y)-50
sparkno = s8010+(random%2)
guard.sparkno = s8030
hitsound = -1
guardsound = -1
ground.type = High
ground.slidetime = 29+3*(root,var(42))
ground.hittime = 29+3*(root,var(42))
air.hittime = 29+3*(root,var(42))
guard.slidetime = 11
guard.hittime = 11
ground.velocity = -3.0*ifelse(p2dist x<0,-1,1),-4.5
guard.velocity = -3.0*ifelse(p2dist x<0,-1,1)
air.velocity = -3.0*ifelse(p2dist x<0,-1,1),-4.5
airguard.velocity = -3.0*ifelse(p2dist x<0,-1,1),-4.5
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 0,0
givepower = 8,8
id = 2100
p2facing = 1

[State 2000, STS]
type = statetypeset
trigger1 = time=116
movetype = I
ignorehitpause = 1
persistent = 0

[State 22100, Zeeky]
type = DestroySelf
trigger1 = time >= 123
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100

;----------------------
;Charm Projectile
[Statedef 22110]
type = A
movetype = I
physics = N
anim = 22101
juggle = 0
sprpriority = 5

[State 22100, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22110, VS]
type = null
triggerall = time = 0
trigger1 = ishelper(22110)
trigger1 = (var(0):=0)||1
trigger2 = ishelper(22111)
trigger2 = (var(0):=36)||1
trigger3 = ishelper(22112)
trigger3 = (var(0):=72)||1
trigger4 = ishelper(22113)
trigger4 = (var(0):=-36)||1
trigger5 = ishelper(22114)
trigger5 = (var(0):=-72)||1

[State 22110, AS]
type = AngleSet
trigger1 = 1
value = var(0)
ignorehitpause = 1

[State 22110, VS]
type = varset
trigger1 = 1
fvar(0) = 1 + 0.015*0.25*time

[State 22110, VS]
type = AngleDraw
trigger1 = time <= 10
scale = fvar(0),0.2*(time)*fvar(0)
ignorehitpause = 1

[State 3260]
type = AngleDraw
trigger1 = time = [11,112]
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 3260]
type = AngleDraw
trigger1 = time = [113,122]
scale = fvar(0),0.1*(123-time)*fvar(0)
ignorehitpause = 1

[State 3260]
type = BindtoRoot
trigger1 = IsHelper(22110)
pos = 0,-54-ceil(34*fvar(0))
ignorehitpause = 1

[State 3260]
type = BindtoRoot
trigger1 = IsHelper(22111)
pos = ceil(19*fvar(0)),-54+ceil(21*fvar(0))
ignorehitpause = 1

[State 3260]
type = BindtoRoot
trigger1 = IsHelper(22112)
pos = ceil(-30*fvar(0)),-54-ceil(2*fvar(0))
ignorehitpause = 1

[State 3260]
type = BindtoRoot
trigger1 = IsHelper(22113)
pos = ceil(-19*fvar(0)),-54+ceil(21*fvar(0))
ignorehitpause = 1

[State 3260]
type = BindtoRoot
trigger1 = IsHelper(22114)
pos = ceil(30*fvar(0)),-54-ceil(2*fvar(0))
ignorehitpause = 1

[State 22110, T]
type = trans
trigger1 = time<106
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 22110, T]
type = trans
trigger1 = time>=106
trans = addalpha
alpha = 256-floor(256.0*(time-106)/16.0),256
ignorehitpause = 1

[State 22110, Explod]
type = Explod
trigger1 = ishelper(22110)
trigger1 = time = 0
anim = 22102
ID = 22110
pos = 0,-70
postype = p1
bindtime = -1
removetime = -2
facing = 1
scale = 1,1
ignorehitpause = 1
removeongethit = 1

[State 22110, Explod]
type = Explod
trigger1 = ishelper(22110)
trigger1 = time = 0
anim = 22102
ID = 22111
pos = 96,0
postype = p1
bindtime = -1
removetime = -2
facing = 1
scale = 1,1
ignorehitpause = 1
removeongethit = 1

[State 22110, Explod]
type = Explod
trigger1 = ishelper(22110)
trigger1 = time = 0
anim = 22102
ID = 22112
pos = -96,0
postype = p1
bindtime = -1
removetime = -2
facing = 1
scale = 1,1
ignorehitpause = 1
removeongethit = 1

[State 22110, Explod]
type = Explod
trigger1 = ishelper(22110)
trigger1 = time = 0
anim = 22102
ID = 22113
pos = 52,115
postype = p1
bindtime = -1
removetime = -2
facing = 1
scale = 1,1
ignorehitpause = 1
removeongethit = 1

[State 22110, Explod]
type = Explod
trigger1 = ishelper(22110)
trigger1 = time = 0
anim = 22102
ID = 22114
pos = -52,115
postype = p1
bindtime = -1
removetime = -2
facing = 1
scale = 1,1
ignorehitpause = 1
removeongethit = 1

[State 22110, MEX]
type = modifyexplod
trigger1 = 1
id = 22110
postype = p1
pos = 0,-70-floor(1.44*0.125*time)
[State 22110, MEX]
type = modifyexplod
trigger1 = 1
id = 22111
postype = p1
pos = 96+floor(1.44*0.25*time),0;+floor(0.51*0.5*time)
[State 22110, MEX]
type = modifyexplod
trigger1 = 1
id = 22112
postype = p1
pos = -96-floor(1.44*0.25*time),0;+floor(0.51*0.5*time)
[State 22110, MEX]
type = modifyexplod
trigger1 = 1
id = 22113
postype = p1
pos = 56+floor(1.0*0.3*time),115+floor(1.22*0.375*time)
[State 22110, MEX]
type = modifyexplod
trigger1 = 1
id = 22114
postype = p1
pos = -56-floor(1.0*0.3*time),115+floor(1.22*0.375*time)

[State 22100, REX]
type = removeexplod
trigger1 = time >= 122
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100
id = 22110
[State 22100, REX]
type = removeexplod
trigger1 = time >= 122
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100
id = 22111
[State 22100, REX]
type = removeexplod
trigger1 = time >= 122
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100
id = 22112
[State 22100, REX]
type = removeexplod
trigger1 = time >= 122
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100
id = 22113
[State 22100, REX]
type = removeexplod
trigger1 = time >= 122
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100
id = 22114

[State 22100, Zeeky]
type = DestroySelf
trigger1 = time >= 122
trigger2 = root,alive = 0
trigger3 = root,movetype = H
trigger4 = root,stateno != 2100

;---------------------------------------------------------------------------
; Miracle "Night of the Supernova Storm"
[Statedef 4000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4000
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
time = 40
;ignorehitpause = 
;persistent = 

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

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

[State 2000, Spellcard Effect]
type = helper
triggerall = anim=4000
trigger1 = animelemtime(23)=0
helpertype = normal
name = "Spellcard_FX"
id = 24000
stateno = 24000
pos = 3,-138
postype = p1
ownpal = 1
facing = 1

[State 2000, PSND]
type = playsnd
trigger1 = projhit24000=1
value = 1,7
channel = 4

[State 2000, PSND]
type = varset
trigger1 = projhit24000=1
fvar(10) = fvar(10)*0.98*cond(fvar(10)>=1.0,(fvar(30)),1.0)

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype= A && (projhit24000 = 1) && (p2stateno!=[6020,6110])
value = 6020
ID = 4000
ignorehitpause =1

[State 2000, PSND]
type = playsnd
trigger1 = projguarded24000=1
value = 2,0
channel = 4

[State 2100, CA]
type = changeanim
triggerall = anim=4000
trigger1 = time>=201
value = 4001
persistent=0

[State 2000, STS]
type = statetypeset
trigger1 = time=201
movetype = I
ignorehitpause = 1
persistent = 0

[State 2002, CS]
type = changestate
triggerall = anim = 4001
trigger1 = animtime = 0
value = 0
ctrl = 1

;----------------------
;Supernova
[Statedef 24000]
type = A
movetype = I
physics = N
anim = 24000
juggle = 0
sprpriority = 5

[State 24000, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,10
channel = 3

[State 22100, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 24000, AS]
type = angleset
trigger1 = time = 0
value = floor(360.0*random/1000.0)

[State 24000, Velset]
type = velset
trigger1 = 1
x = 0
y = -11.0

[State 24000, Scale]
type = angledraw
trigger1 = 1
scale = 0.25,0.25
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, CS]
type = changestate
triggerall = root,stateno = 4000
trigger1 = pos y <= -360
trigger2 = screenpos y <= -120
value = 24001

[State 24000, Destroyself]
type = destroyself
triggerall = time >= 120
trigger1 = root,stateno != 4000
trigger2 = root,stateno = 4000
trigger2 = root,anim != 4000

;----------------------
;Supernova
[Statedef 24001]
type = A
movetype = I
physics = N
anim = 1998
velset = 0,0
juggle = 0
sprpriority = 5

[State 24000, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,11
;channel = 3

[State 24001, Bind in Place]
type = posset
trigger1 = 1
x = 0
y = -160

[State 24001, Explod]
type = Explod
trigger1 = time = 0
anim = 24001
ID = 24001
pos = 160,0
postype = Left
bindtime = -1
removetime = -1
ownpal = 1
ontop = 1
sprpriority = 5
facing = 1
scale = 4.0,2.0
pausemovetime = 99999
supermovetime = 99999
ignorehitpause = 1
persistent = 0

[State 1000, 5]
type = Projectile
trigger1 = 1
persistent = 3
attr = A,HP
projanim = 24010
projid = 24000
projremove = 1
projremovetime = 2
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,60
animtype = Hard
damage = 10,2
priority = 4,Hit
hitflag = AFP
guardflag = ;M
pausetime = 0,6;10
sparkxy = floor(p2dist x),floor(p2dist y)-100
sparkno = s8020+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,6
guardsound = -1;s2,0
ground.type = High
ground.slidetime = 29
ground.hittime = 29
guard.slidetime = 11
ground.slidetime = 11
ground.velocity = 0,-6.25
guard.velocity = 0
air.velocity = 0,-6.25
airguard.velocity = 0,-6.25
guard.dist = 0
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 0,0
givepower = 15,15
id = 4000
p2facing = 1

[State 24000, Destroyself]
type = changestate;destroyself
trigger1 = root,stateno != 4000
trigger2 = root,stateno = 4000
trigger2 = root,anim != 4000
value = 24002

;----------------------
;Supernova
[Statedef 24002]
type = A
movetype = I
physics = N
anim = 1998
velset = 0,0
juggle = 0
sprpriority = 5

[State 24000, PSND]
type = playsnd
trigger1 = time = 0
value = 4000,12

[State 24002, MEX]
type = ModifyExplod
trigger1 = time <= 16
ID = 24001
trans = addalpha
alpha = 256-floor(256.0*time/160.0),256
ignorehitpause = 1

[State 24002, REX]
type = RemoveExplod
trigger1 = time = 16
ID = 24001

[State 24002, Zeeky]
type = DestroySelf
trigger1 = time >= 31

;---------------------------------------------------------------------------
; Sea Opening "Moses's Miracle"
[Statedef 4100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 4100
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
time = 40
;ignorehitpause = 
;persistent = 

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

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

[State ASS]
type = NotHitBy
trigger1 = animelemtime(4)>=0
value = SCA,AA,AT,AP

[State skrillex scary monsters and nice sprites midi]
type = AssertSpecial
trigger1 = animelemtime(5)>=0
flag = invisible
flag2 = noshadow

[State DF is like WHY]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = S1200,13

;FRONT
[State ASSASSIN]
type = Helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24100
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999
[State ASSASSIN]
type = Helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24101
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999
[State ASSASSIN]
type = Helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24102
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999

;BACK
[State ASSASSIN]
type = Helper
trigger1 = Animelem=5
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24103
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999
[State ASSASSIN]
type = Helper
trigger1 = Animelem=5
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24104
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999
[State ASSASSIN]
type = Helper
trigger1 = Animelem=5
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24105
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999

[State ASSASSIN]
type = Helper
trigger1 = Animelem=5
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24106
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999
[State ASSASSIN]
type = Helper
trigger1 = Animelem=5
helpertype = normal
name = "WACKY EFFECTS OUGH"
ID = 24107
stateno = 24100
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 9999999999
pausemovetime = 9999999999

[State DEDIL VS SANAE]
type = Changestate
trigger1 = Animtime = 0
value = 4101

;-------------------
; Moses Misogi
[Statedef 4101]
type = A
movetype = A
physics = N
ctrl = 0
anim = 4101+0*(var(10):=0)
sprpriority = 1
velset = 0,0
juggle = 0

[State ASS]
type = NotHitBy
trigger1 = 1
value = SCA,AA,AT,AP

[State DF is like WHY]
type = PlaySnd
trigger1 = Time = 0
value = S1300,10

[State FUCK]
type = VelSet
trigger1 = Time = 0
x = 0
y = 15

[State AHAHAHAHAHA]
type = VelAdd
trigger1 = Time
y = 0.5

[State Super Toad 67]
type = PosAdd
trigger1 = Time = 0
x = ceil(p2bodydist X/1.0)

[State Super Toad 67]
type = PosSet
trigger1 = Time = 0
y = -700

[State GODDAMMIT JACOB]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0

[State COCK]
type = HitDef
trigger1 = !movecontact && !movereversed
attr = A,HA
hitflag = MAFD
guardflag = H
fall.animtype = Diagup
priority = 4,Hit
damage = ceil(455*ifelse(var(42),1.25,1.0)),91
pausetime = 1,8
sparkno = S8020+random%2
guard.sparkno = S8030
sparkxy = -12,-9
hitsound = S1,8
guardsound = S2,0
ground.type = High
ground.slidetime = 24+3*(var(42)>=1)
ground.hittime = 24+3*(var(42)>=1)
air.hittime = 24+3*(var(42)>=1)
guard.slidetime = 21
guard.hittime = 21
yaccel = 0.5
ground.velocity = -1,17.5
guard.velocity = -5
air.velocity = -1,17.5
down.velocity = -1,17.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p2facing = 1
fall = 1
fall.xvelocity = -0.5
fall.yvelocity = -10;-12.75
fall.recover = 0
down.bounce = 1
id = 4100
getpower = 0,0
givepower = 600,600
envshake.time = 25
envshake.freq = 170
envshake.ampl = -12
envshake.phase = 90

[State 200, Damage Proration]
type = varset
trigger1 = Movehit
fvar(10) = fvar(10)*0.45*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 200, Varset]
type = varset
trigger1 = Movehit
var(10) = 1
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 4100
ignorehitpause = 1

[State DEDIL VS SANAE]
type = Changestate
trigger1 = vel y > 0
trigger1 = POS Y >= -vel y
value = 4102

;----------------
; Moses Misogi
[Statedef 4102]
type = S
movetype = A
physics = N
ctrl = 0
anim = 4102
sprpriority = 1
velset = 0,0
juggle = 0
movehitpersist = 1

[State I want to stab my own throat to not be able to speak ever again]
;Lol Dan what the fuck is wrong with you and these comments? lol ~ RP
;I changed it into something more appropiate then. -D9x7
type = Explod
trigger1 = Time = 0
anim = F62
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = 2,2

[State FAP]
type = PosSet
trigger1 = Time = 0
y = 0

[State OLOLOLOL]
type = NotHitBy
trigger1 = time < 2
value = SCA,AA,AT,AP
ignorehitpause = 1

[State COCK]
type = HitDef
trigger1 = animelemtime(2)<0
trigger1 = !movecontact && !movereversed
attr = A,HA
hitflag = MAFD
guardflag = H
fall.animtype = Diagup
priority = 4,Hit
damage = ceil(455*ifelse(var(42),1.25,1.0)),91
pausetime = 1,8
sparkno = S8020+random%2
guard.sparkno = S8030
sparkxy = -12,-9
hitsound = S1,8
guardsound = S2,0
ground.type = High
ground.slidetime = 15+3*(var(42)>=1)
ground.hittime = 15+3*(var(42)>=1)
air.hittime = 15+3*(var(42)>=1)
guard.slidetime = 15
guard.hittime = 15
yaccel = 0.5
ground.velocity = -0.5,14.5
guard.velocity = -5
air.velocity = -0.5,14.5
down.velocity = -0.5,14.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p2facing = 1
fall = 1
fall.xvelocity = -0.5
fall.yvelocity = -12.75
fall.recover = 0
down.bounce = 1
id = 4100
getpower = 0,0
givepower = 600,600
envshake.time = 25
envshake.freq = 170
envshake.ampl = -12
envshake.phase = 90

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 4100
ignorehitpause = 1
persistent = 0

[State 200, Damage Proration]
type = varset
trigger1 = var(10)!=1
trigger1 = Movehit
fvar(10) = fvar(10)*0.45
ignorehitpause = 1
persistent = 0

[State Stop / center]
type = Helper
trigger1 = Time = 0
helpertype = normal
name = "Tidal"
ID = 2414
stateno = 24120
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 0
supermovetime = 0
pausemovetime = 0
size.xscale = 1.5*1.5
size.yscale = 2*1.5
[State Stop / right A]
type = Helper
trigger1 = Time = 0
helpertype = normal
name = "Tidal"
ID = 2413
stateno = 24120 
pos = 5,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 0
pausemovetime = 0
size.xscale = 1.5*1.5
size.yscale = 1.8*1.5
[State Stop / right B]
type = Helper
trigger1 = Time = 0
helpertype = normal
name = "Tidal"
ID = 2411
stateno = 24120
pos = 10,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 0
pausemovetime = 0
size.xscale = 1.5*1.5
size.yscale = 1.7*1.5
[State Stop / left A]
type = Helper
trigger1 = Time = 0
helpertype = normal
name = "Tidal"
ID = 2412
stateno = 24120
pos = -5,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 0
pausemovetime = 0
size.xscale = 1.5*1.5
size.yscale = 1.8*1.5
[State Stop / right B]
type = Helper
trigger1 = Time = 0
helpertype = normal
name = "Tidal"
ID = 2410
stateno = 24120
pos = -10,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 0
pausemovetime = 0
size.xscale = 1.5*1.5
size.yscale = 1.7*1.5

[State DIS ASS]
type = StateTypeSet
trigger1 = animelem = 2
movetype = I

[State DEDIL VS SANAE]
type = Changestate
trigger1 = Animtime = 0
value = 0
ctrl = 1

;------------------
; Misogi FX
[Statedef 24100]
type = A
movetype = I
physics = N
ctrl = 0
anim = 24100
sprpriority = 5
velset = 0,0

[State MOST MESTERUMS]
type = VelSet
trigger1 = IsHelper(24100)||IsHelper(24101)||IsHelper(24102)
trigger1 = Time = 0
x = 2*(1.5-0.5*(IsHelper(24100)||Ishelper(24102)))
y = -0.1*(IsHelper(24100)-0.1*Ishelper(24102))
[State MOST MESTERUMS 2]
type = VelSet
trigger1 = IsHelper(24103)||IsHelper(24104)||IsHelper(24105)
trigger1 = Time = 0
x = 2*(-1.5+0.5*(IsHelper(24103)||Ishelper(24105)))
y = -0.1*(IsHelper(24103)-0.1*Ishelper(24105))
[State MOST MESTERUMS 3]
type = VelSet
trigger1 = IsHelper(24106)||IsHelper(24107)
trigger1 = Time = 0
x = 0
y = -0.2*(IsHelper(24106));;-1*Ishelper(2407))

[State spaghatti]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State Time]
type = null;VelMul
trigger1 = Time
x = 0.74
y = 0.8

[State U SUK]
type = Trans
trigger1 = Time
trans = addalpha
alpha = floor(256*(1-Time/29.0)),floor(256*(Time/29.0))

[State EXPAND DONG]
type = DestroySelf
trigger1 = Time>28

;------------------
; Tidal Wave
[Statedef 24120]
type = S
movetype = I
physics = N
ctrl = 0
anim = 24101
sprpriority = 5
velset = 0,0
juggle = 0

[State oijriopgbvre fbv o]
type = VelSet
trigger1 = Time = 0
x = 2.5*(-1.5*(IsHelper(2410)-1*IsHelper(2411)+0.85*IsHelper(2412)-0.85*IsHelper(2413)))

[State the end]
type = DestroySelf
trigger1 = animtime = 0

[State no]
type = AssertSpecial
trigger1 = 1
flag = noshadow