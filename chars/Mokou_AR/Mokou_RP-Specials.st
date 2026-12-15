;---------------------------------------------------------------------------
; Resurrection
[Statedef 1000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1000+1*(var(10)=2)+2*(var(10)>=3)+0*(var(8):=0)+0*floor(var(18):=cond(((var(34)&floor(exp(2*ln(2)) + 0.5))),0,1))+0*floor(var(57):=0)
poweradd = (45+35*(var(16)=2))*(prevstateno!=1900)
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State 1001, VS]
type = varset
trigger1 = time=0
trigger1 = (var(55):=var(56))||1
var(56)=cond(var(16)=2,0,var(55))

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget(1000)
;trigger1 = (target,statetype = A) || (target,statetype = L)
trigger1 = projhit21010=1
trigger1 = target,stateno!=[120,155]
var(34) = var(34) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, NHB]
type = nothitby
trigger1 = var(10)<=1
trigger2 = var(10)>=2
trigger2 = animelemtime(5)>=0
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 1000,0
channel = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1000,10

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
statetype = A
physics = N

[State 1000, VS]
type = velset
trigger1 = animelemtime(5)=0
y = -3;-5+1*(var(10)>=2)+2*(var(10)>=2)

[State 1000, Friction Grav]
type = veladd
trigger1 = animelemtime(5)>0
trigger1 = vel y < 0
y = 0.05

[State 220, Explod]
type = Explod
trigger1 = animelemtime(4)>=0
persistent=12
anim = 21000
ID = 21000
pos = 0,floor(-pos y)
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = 1
removetime = -2
scale = cond(var(10)>=3,2.0,cond(var(10)<=1,1.2,1.6)),2.0;2.0+ifelse(var(16)=2,2.0*(var(55)/(1.0*lifemax)),1.0),2.0+ifelse(var(16)=2,2.0*(var(55)/(1.0*lifemax)),1.0)
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 1000, Damage Calc]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(17):=25+floor(25.0*var(55)/(1.0*lifemax))*(var(16)=2))||1
trigger1 = (var(19):=5+floor(5.0*var(55)/(1.0*lifemax))*(var(16)=2))||1
trigger2 = var(10)=2
trigger2 = (var(17):=30+floor(25.0*var(55)/(1.0*lifemax))*(var(16)=2))||1
trigger2 = (var(19):=6+floor(5.0*var(55)/(1.0*lifemax))*(var(16)=2))||1
trigger3 = var(10)>=3
trigger3 = (var(17):=35+floor(25.0*var(55)/(1.0*lifemax))*(var(16)=2))||1
trigger3 = (var(19):=7+floor(5.0*var(55)/(1.0*lifemax))*(var(16)=2))||1

[State 1100, HITDEF]
type = Projectile
trigger1 = !((var(34)&floor(exp(2*ln(2)) + 0.5))) || var(18)
trigger1 = animelemtime(5)>=0
persistent = 8
projanim = 21010+1*(var(10)=2)+2*(var(10)>=3)
projid = 21010
projremove = 1
projremovetime = 4
projscale = 1.0,1.0
projpriority = 9999
velocity = 0,0
offset = 0,0
attr = S,SA
animtype = back
damage = ceil(var(17)*(fvar(11)/cond(var(57)=2,(fvar(30)),1))*ifelse(var(42),1.25,1.0)*ifelse(var(16)=2,1.2,1.0)),var(19)
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 6,8
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-56
hitsound = s1,2
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 20+3*((var(42)=1))
ground.hittime = 20+3*((var(42)=1))
air.hittime = 20+3*((var(42)=1))
guard.hittime = 25
guard.slidetime = 25
ground.velocity = -1.0*ifelse(p2dist x<0,-1,1),-14.0
air.velocity = -1.0*ifelse(p2dist x<0,-1,1),-14.0
getpower = 20*(prevstateno!=1900),20*(prevstateno!=1900)
givepower = 10,10
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 1000

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(1000)
trigger1 = target(1000),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 2;Change index
ignorehitpause = 1
persistent = 0

;[State 200, Damage Dampen]
;type = varset
;trigger1 = projhittime(21010)=1
;fvar(10) = fvar(10)*0.911
;[State 200, Damage Dampen]
;type = varset
;trigger1 = projcontacttime(21010)=1
;fvar(12) = fvar(12)*0.911

[State 200, Damage Dampen]
type = varset
trigger1 = projcontacttime(21010)=1
var(8) = 1

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 1001

;---------------------------------------------------------------------------
; Pillar Resurrect
[Statedef 1001]
type = A
movetype = I
physics = N
;velset = 0,0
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

[State 220, Explod]
type = Explod
trigger1 = time = 5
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
trigger1 = var(16)!=2
trigger1 = animelemtime(2)=0
value = var(56)
[State 1001, VS]
type = varset
trigger1 = animelemtime(2)=0
var(56)=0

[State 1001, VS]
type = velset
trigger1 = animelemtime(2)=0
y = -4.5-2.0*(var(10)=2)-4.0*(var(10)<=1)

[State 1001, VA]
type = veladd
trigger1 = animelemtime(2)>0
y = 0.5

[State 1001, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1002

;---------------------------------------------------------------------------
; Pillar Resurrect
[Statedef 1002]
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
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Blazing Bamboo Tube
[Statedef 1100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1100
poweradd = 20
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 1100,0
channel = 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 1100, STS]
type = statetypeset
trigger1 = animelemtime(3)=0
statetype = A
physics = N

[State 1100, VS]
type = velset
trigger1 = animelemtime(3)=0
x = -2.0
y = -7.0

[State 1100, VA]
type = veladd
trigger1 = animelemtime(3)>0
y = 0.5

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(13) = ceil(18*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 1000, Helper]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "Packet"
ID = 21101
pos = 36,-47
postype = p1
stateno = 21101
keyctrl = 0
ownpal = 1

;Abstract Reordered: 214C throws two tubes, one on the 214A arc and one on the 214B arc
[State 1000, Helper]
type = Helper
triggerall = var(10) >= 3
trigger1 = animelemtime(3)=0
helpertype = normal
name = "Packet2"
ID = 21103
pos = 36,-47
postype = p1
stateno = 21103
keyctrl = 0
ownpal = 1

[State 1100, Flag Recovery Frames]
type = statetypeset
trigger1 = animelemtime(3)>1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1100, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1101
ctrl = 0

;---------------------------------------------------------------------------
; Blazing Bamboo Tube
[Statedef 1101]
type = S
movetype = I
physics = S
velset = 0,0
anim = 47
poweradd = 0
ctrl = 0
sprpriority = 1

[State -3, Landing Sound]
type = PlaySnd
trigger1 = Time = 0
value = 40,0

[State 1101, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1101, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Tube
[Statedef 21100]
type = A
movetype = A
physics = N
velset = 0,0
;anim = 21100
sprpriority=5
ctrl = 0
juggle = 0

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 21102
ID = 21102
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP
slot = 0
time = -1
Stateno = 21105
IgnoreHitPause = 1

[State 21100, VS]
type = varset
trigger1 = prevstateno != 21105
trigger1 = time = 0
var(10)=ifelse(root,var(10)=3,var(10),root,var(10))

[State 21100, CA]
type = changeanim
trigger1 = time = 0
trigger1 = prevstateno != 21105
value = 21100
elem = 2

[State 21000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21000, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1000,10

[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L) || (target,stateno=[260,262])
var(34) = (root,var(34)) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1010, HitDef]
type = Hitdef
triggerall = !((root,var(34))&floor(exp(3*ln(2)) + 0.5))
trigger1 = animelemtime(2)>=0 && animelemtime(3)<0
trigger1 = !movecontact && !movereversed
attr = S,SP
animtype = Hard
damage = ceil((50+12*(root,var(16)=2))*root,fvar(11)),10+2*(root,var(16)=2)
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 1,6
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = s1,2
guardsound = s2,0
ground.type = Low
ground.slidetime = 19
ground.hittime = 19
air.hittime = 19
guard.slidetime = 15
guard.hittime = 15
ground.velocity = -8.0,-5.5
guard.velocity = -8.0
air.velocity = -8.0,-5.5
airguard.velocity = -8.0,-5.5
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 80,80
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 1100

[State -5, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(3)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movehit
fvar(10) = (root,fvar(10))*0.75*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movecontact
fvar(12) = (root,fvar(12))*0.75*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 220, Wallslam]
type = targetstate
trigger1 = movehit
ignorehitpause = 1
persistent = 0
id = 1100
value = 260

[State 21100, CS]
type = changestate
;trigger1 = movecontact||movereversed
trigger1 = frontedgedist < -100
value = 21105

[State 1015, Destroyself]
type = changestate
trigger1 = animelemtime(3)=16
value = 999

;---------------------------------------------------------------------------
; Tube
[Statedef 21103]
type = A
movetype = A
physics = N
anim = 21101
sprpriority = 5

[State 21103, Go]
type = ChangeState
trigger1 = 1
value = 21101

[Statedef 21101]
type = A
movetype = A
physics = N
velset = 0,0
anim = 21101
sprpriority=5
ctrl = 0

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21101, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21101, AD]
type = angledraw
trigger1 = animelemtime(2)<0
value = -15*time
scale = 0.75,0.75
ignorehitpause = 1

[State 21100, VS]
type = varset
trigger1 = time = 0
var(10)=ifelse(root,var(10)=3,ifelse(prevstateno=21103,2,1),root,var(10))

[State 21100, VS]
type = velset
trigger1 = time = 0
x = 2.5*cos(ifelse((var(10)<=1),0,ifelse((var(10)>=3),90,45))*pi/180.0)
y = -5.0-2.5*(var(10)=2)-5.0*(var(10)>=3)

[State 21100, VA]
type = veladd
trigger1 = time
trigger1 = animelemtime(2)<0
y = 0.5

[State 21100, VS]
type = velset
trigger1 = animelemtime(2)=0
x = 0
y = 0

[State 21100, Zeeky]
type = changestate;destroyself
trigger1 = animelemtime(2)=0
trigger2 = time>=10
trigger2 = numenemy
trigger2 = abs(p2dist x) < 40 
trigger2 = abs(p2dist y + enemynear(0),const(size.mid.pos.y)) < 40
trigger2 = enemynear(0),statetype!=L
value = 21100

;---------------------------------------------------------------------------
; Tube
[Statedef 21105]
type = A
movetype = I
physics = N
velset = 0,0
anim = 1998
sprpriority=5
ctrl = 0
movehitpersist=1

[State 1999, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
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
trigger1 = (target,statetype = A) || (target,statetype = L) || (target,stateno=[260,262])
var(34) = (root,var(34)) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1015, Destroyself]
type = changestate
trigger1 = time>=8
value = 999

;---------------------------------------------------------------------------
; Self-Harming Fire Talons
[Statedef 1200]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1200+1*(var(10)=2)+2*(var(10)=3)
poweradd = 15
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

[State 1200, PA]
type = posadd
trigger1 = animelemtime(3)=0
x = 20
[State 1200, PA]
type = posadd
trigger1 = animelemtime(4)=0
x = 10

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 210,0
channel = 0

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1200,10

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
var(13) = ceil(18*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "SlashFX"
ID = 21200
pos = 39,-56
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1
[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "SlashFX"
ID = 21201
pos = 29,-46
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1
[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "SlashFX"
ID = 21202
pos = 19,-36
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1

[State 1200, Damage Set]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(17):=40+10*(var(16)=2))||1
trigger1 = (var(19):=8+2*(var(16)=2))||1
trigger2 = var(10)=2
trigger2 = (var(17):=45+11*(var(16)=2))||1
trigger2 = (var(19):=9+2*(var(16)=2))||1
trigger3 = var(10)>=3
trigger3 = (var(17):=50+12*(var(16)=2))||1
trigger3 = (var(19):=10+2*(var(16)=2))||1

[State 1200, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(4*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
animtype = Hard
damage = ceil(var(17)*fvar(11)*ifelse(var(42),1.25,1.0)),var(19)
priority = 4,Hit
hitflag = MAF
guardflag = M
pausetime = 8,8
sparkno = S8015+(random%2)
guard.sparkno = S8030
sparkxy = -15,-35
hitsound = s1,3
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 23+3*((var(42)=1))
ground.hittime = 23+3*((var(42)=1))
air.hittime = 23+3*((var(42)=1))
guard.hittime = 19
guard.slidetime = 19
ground.velocity = -3.0
air.velocity = -3.0,-4.0
getpower = 40,40
givepower = 20,20
yaccel = 0.5
fall = 0
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1200, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1200, CS]
type = changestate
triggerall = animelemtime(6)>=1||movecontact
trigger1 = command="z"
trigger1 = (var(10):=3)||1
trigger2 = command="y"
trigger2 = (var(10):=2)||1
trigger3 = command="x"
trigger3 = (var(10):=1)||1
trigger4 = AILevel > 0
trigger4 = movehit
trigger4 = (var(10):=3)||1
value = 1201
ctrl = 0

[State 1200, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Talons 2nd Hit
[Statedef 1201]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1210+1*(var(10)=2)+2*(var(10)=3)
poweradd = 15
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1200, PA]
type = posadd
trigger1 = animelemtime(3)=0
x = 20
[State 1200, PA]
type = posadd
trigger1 = animelemtime(4)=0
x = 10

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1200,10

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(13) = ceil(18*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 1000, Helper]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "SlashFX"
ID = 21210
pos = 39,-56
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1
[State 1000, Helper]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "SlashFX"
ID = 21211
pos = 29,-46
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1
[State 1000, Helper]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "SlashFX"
ID = 21212
pos = 19,-36
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1

[State 1200, Damage Set]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(17):=40+10*(var(16)=2))||1
trigger1 = (var(19):=8+2*(var(16)=2))||1
trigger2 = var(10)=2
trigger2 = (var(17):=45+11*(var(16)=2))||1
trigger2 = (var(19):=9+2*(var(16)=2))||1
trigger3 = var(10)>=3
trigger3 = (var(17):=50+12*(var(16)=2))||1
trigger3 = (var(19):=10+2*(var(16)=2))||1

[State 1200, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(5*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
animtype = Hard
damage = ceil(var(17)*fvar(11)*ifelse(var(42),1.25,1.0)),var(19)
priority = 4,Hit
hitflag = MAF
guardflag = M
pausetime = 8,8
sparkno = S8015+(random%2)
guard.sparkno = S8030
sparkxy = -15,-95
hitsound = s1,3
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 24+3*((var(42)=1))
ground.hittime = 24+3*((var(42)=1))
air.hittime = 24+3*((var(42)=1))
guard.hittime = 18
guard.slidetime = 18
ground.velocity = -3.0,-6.0
air.velocity = -3.0,-6.0
getpower = 40,40
givepower = 20,20
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1200, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(5)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1200, CS]
type = changestate
triggerall = animelemtime(5)>=1||movecontact
trigger1 = command="z"
trigger1 = (var(10):=3)||1
trigger2 = command="y"
trigger2 = (var(10):=2)||1
trigger3 = command="x"
trigger3 = (var(10):=1)||1
trigger4 = AILevel > 0
trigger4 = movehit
trigger4 = (var(10):=3)||1
value = 1202
ctrl = 0

[State 1200, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Talons final Hit
[Statedef 1202]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1220+1*(var(10)=2)+2*(var(10)=3)
poweradd = 15
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(6*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1202, STS]
type = statetypeset
trigger1 = animelemtime(3)=0
statetype = A
physics = N

[State 1202, VS]
type = velset
trigger1 = animelemtime(3)=0
x = 3.0
y = -6.5-2.0*(var(10)=2)-4.0*(var(10)>=3)

[State 1202, VA]
type = veladd
trigger1 = animelemtime(3)>0
y = 0.5

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 1000,0
channel = 0

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1200,10

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
var(13) = ceil(18*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 220, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
value = -var(13)
kill = 0
ignorehitpause = 1
persistent = 0

[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "SlashFX"
ID = 21220
pos = 39,-56
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1
[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "SlashFX"
ID = 21221
pos = 29,-46
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1
[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "SlashFX"
ID = 21222
pos = 19,-36
postype = p1
stateno = 21200
keyctrl = 0
ownpal = 1

[State 1200, Damage Set]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(17):=45+11*(var(16)=2))||1
trigger1 = (var(19):=9+2*(var(16)=2))||1
trigger2 = var(10)=2
trigger2 = (var(17):=50+12*(var(16)=2))||1
trigger2 = (var(19):=10+2*(var(16)=2))||1
trigger3 = var(10)>=3
trigger3 = (var(17):=55+13*(var(16)=2))||1
trigger3 = (var(19):=11+2*(var(16)=2))||1

[State 1200, HITDEF]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(6*ln(2)) + 0.5)),0,1)
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = S,SA
animtype = Hard
damage = ceil(var(17)*fvar(11)*ifelse(var(42),1.25,1.0)),var(19)
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 10,10
sparkno = S8015+(random%2)
guard.sparkno = S8030
sparkxy = -15,-95
hitsound = s1,3
guardsound = s2,0
ground.type = High
air.type = High
ground.slidetime = 24+3*((var(42)=1))
ground.hittime = 24+3*((var(42)=1))
air.hittime = 24+3*((var(42)=1))
guard.hittime = 18
guard.slidetime = 18
ground.velocity = -2.5,-6.0-4.0*(var(37)=1)
air.velocity = -2.5,-6.0-4.0*(var(37)=1)
getpower = 40,40
givepower = 20,20
yaccel = 0.5-0.05*(var(37)=1)
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.745*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.745*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1200, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;Abstract Reordered: EX Talons launches high and gives control back after the hit for an air combo (air normals, double jump)
[State 1202, AR EX air follow-up]
type = CtrlSet
trigger1 = var(37) = 1 && movehit && vel y > -1
value = 1
ignorehitpause = 1

[State 1200, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1203

;---------------------------------------------------------------------------
; Talons Landing
[Statedef 1203]
type = S
movetype = I
physics = S
velset = 0,0
anim = 47
ctrl = 0
sprpriority = 1
movehitpersist=1

[State 1205, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1202, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1205, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Talons FX
[Statedef 21200]
type = A
movetype = I
physics = N
anim = 21200+1*(root,stateno=1201)+1*(root,stateno=1202)
sprpriority = 5

[State 21200, Conditional Varset]
type = null
triggerall = time = 0
trigger1 = ishelper(21200)
trigger1 = (var(0):=-35)||1
trigger1 = (var(1):=39)||1
trigger1 = (var(2):=-56)||1
trigger2 = ishelper(21201)
trigger2 = (var(0):=-40)||1
trigger2 = (var(1):=19)||1
trigger2 = (var(2):=-46)||1
trigger3 = ishelper(21202)
trigger3 = (var(0):=-45)||1
trigger3 = (var(1):=-1)||1
trigger3 = (var(2):=-36)||1
; Y Version
trigger4 = ishelper(21210)
trigger4 = (var(0):=30)||1
trigger4 = (var(1):=-1)||1
trigger4 = (var(2):=-66)||1
trigger5 = ishelper(21211)
trigger5 = (var(0):=35)||1
trigger5 = (var(1):=19)||1
trigger5 = (var(2):=-46)||1
trigger6 = ishelper(21212)
trigger6 = (var(0):=40)||1
trigger6 = (var(1):=39)||1
trigger6 = (var(2):=-26)||1
; Z Version
trigger7 = ishelper(21220)
trigger7 = (var(0):=55)||1
trigger7 = (var(1):=-1)||1
trigger7 = (var(2):=-66)||1
trigger8 = ishelper(21221)
trigger8 = (var(0):=60)||1
trigger8 = (var(1):=19)||1
trigger8 = (var(2):=-46)||1
trigger9 = ishelper(21222)
trigger9 = (var(0):=65)||1
trigger9 = (var(1):=39)||1
trigger9 = (var(2):=-26)||1

[State 21200, AD]
type = angledraw
trigger1 = 1
value = var(0)
ignorehitpause = 1

[State 621, CA]
type = changeanim
trigger1 = root,hitpausetime
value = anim
elem = animelemno(-1)

[State 21200, NoShadow]
type = assertspecial
trigger1 = 1
ignorehitpause = 1
flag = noshadow

[State 21200, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21200, Bind]
type = bindtoroot
trigger1 = 1
pos = var(1),var(2)

[State 21201, AD]
type = angledraw
trigger1 = 1
scale = 1.5,1.5
ignorehitpause = 1

[State 21200, Zeeky]
type = destroyself
trigger1 = animtime = 0
trigger2 = root,stateno=[5000,5999]
trigger3 = root,movetype = H

;---------------------------------------------------------------------------
; Mt Fuji Eruption
[Statedef 1300]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1300+1*(var(16)=2&&var(52)=2)
poweradd = 45
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget(1300)
trigger1 = projhit21300=1
trigger1 = target,stateno!=[120,155]
;trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(7*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 0, AttackDist]
type = AttackDist
trigger1 = var(10)=3
value = 260
ignorehitpause = 1

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(6)=0
var(13) = ceil(24*fvar(13))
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
trigger1 = animelemtime(4)=0
value = 1300,0
channel = 0

[State 1300, Sound]
type = playsnd
trigger1 = animelemtime(6)=0
value = 225,10

[State 220, Explod]
type = Explod
trigger1 = animelemtime(6)=0
anim = 21000
ID = 21000
pos = 70+70*(var(10)=2)+140*(var(10)>=3),0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = 1
removetime = -2
scale = 1.0+0.5*(var(16)=2),1.0+1.0*(var(16)=2)
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 1100, HITDEF]
type = Projectile
trigger1 = !((var(34)&floor(exp(7*ln(2)) + 0.5)))
trigger1 = animelemtime(6)=0
projanim = 21300+1*(var(16)=2)
projid = 21300
projremove = 1
projremovetime = 8
projscale = 1.0,1.0
projpriority = 9999
velocity = 0,0
offset = 70+70*(var(10)=2)+140*(var(10)>=3),0
attr = S,SA
animtype = back
damage = ceil((70+17*(var(16)=2))*fvar(11)),14+3*(var(16)=2)
priority = 4,Hit
hitflag = MAFD
guardflag = LA
pausetime = 0,5
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-56
hitsound = s1,2
guardsound = s2,0
ground.type = Low
air.type = low
ground.slidetime = 20
ground.hittime = 20
air.hittime = 20
guard.hittime = 15
guard.slidetime = 15
ground.velocity = -1.0*ifelse(p2dist x<0,-1,1),-11.0
air.velocity = -1.0*ifelse(p2dist x<0,-1,1),-11.0
getpower = 80,80
givepower = 40,40
yaccel = 0.5
fall = 1
fall.recover = 1
fall.recovertime = 120
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 1300

[State 200, Damage Dampen]
type = varset
trigger1 = projhittime(21300)=1
fvar(10) = fvar(10)*0.592*cond(fvar(10)>=1.0,(fvar(30)),1.0)
[State 200, Damage Dampen]
type = varset
trigger1 = projcontacttime(21300)=1
fvar(12) = fvar(12)*0.592*cond(fvar(10)>=1.0,(fvar(30)),1.0)

[State 200, Recovery Flag]
type = statetypeset
trigger1 = animelemtime(6)>=1
trigger1 = (var(1):=1)||1
movetype = I

[State 1300, JumpCancel]
type = changestate
triggerall = animelemtime(6)>=2
triggerall = projhittime(21300)>=1
trigger1 = AILevel<=0
trigger1 = command="U"
value = 40

[State 1100, CS]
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
time = 40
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
value = 1000

;-----------------------
; Guard Cancel Use Effect
[Statedef 21900]
anim = 1999
velset = 0,0
sprpriority = 3

[State 1999, ASS]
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