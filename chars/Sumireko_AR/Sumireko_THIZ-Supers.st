;---------------------------------------------------------------------------
; Lvl 1: 3D Printed Gun
[Statedef 2000]
type    = S
movetype = A
physics = S
ctrl = 0
velset = 0, 0
anim = 2000+0*floor(var(19):=cond((var(57)>0 && var(52)=2)||(prevstateno=[2000,2999]),1,0))
sprpriority = 1
facep2 = 1
juggle = 0

[State 2000, IKEMEN BUGFIX]
type = NotHitBy
trigger1 = animelemno(0)=5;time<=50
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = animelemtime(5)=0;time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 50
supermovetime = 50

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0;time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 50
supermovetime = 50

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = animelemtime(5)=0;time = 0
time = 50
anim = -1
sound = S4,0
p2defmul = 1
;poweradd = -1000*!(var(57)>0 && var(52)=1)*!(var(57)>0 && var(52)=2)*(prevstateno!=2002)
unhittable = 1
movetime = 50
darken = 0

[State 2000, PS]
type = poweradd
trigger1 = time = 0
value = -1000*!(var(57)>0 && var(52)=1)*!(var(57)>0 && var(52)=2)

[State 2000, Spell Trance Power Cost]
type = varadd
trigger1 = time = 0
trigger1 = (var(57)>0 && var(52)=1)
var(57)=-250
[State 2000, Spell Overdrive End]
type = varset
triggerall = time = 0
trigger1 = (var(57)>0 && var(52)=2)
var(57)=0

;---System Stuff end---

[State 2100, Damage Calc]
type = Null
trigger1 = time = 0
trigger1 = (var(11):=240)||1
trigger1 = (var(12):=48)||1

[State 2000, VS]
type = velset
trigger1 = animelemtime(7)=0
x = -8.0
y = 0.0

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 2000,10

[State 2000, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 2000,11

[State 0, AttackDist]
type = AttackDist
trigger1 = 1
value = 320
ignorehitpause = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(6)=0
time = 20
freq = 240
ampl = -4
phase = 90
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(6)=0
anim = 22000
ID = 22000
pos = 41,-62
postype = p1  ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

;==========
; HITDEF
;==========
[State 2100, Hitdef]
type = HitDef
triggerall = !movecontact && !movereversed
trigger1 = animelemno(0)=6
attr = S,HA                     ;Attribute: Standing, Normal Attack
damage = ceil(var(11)*fvar(11)*ifelse(var(42),1.25,1.0)*cond(var(19)=1,0.85,1.0)),ceil(var(12)*fvar(11)*cond(var(19)=1,0.85,1.0));35,5
animtype = Back                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = MA                  ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4, Hit
pausetime = 0,30                 ;Time attacker pauses, time opponent shakes
guard.pausetime = 0,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-60
hitsound = s1,2       ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=27+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=27+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=34+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.velocity = -15.0,-8.0
air.velocity = -15.0,-8.0
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
getpower = 0,0
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)*cond(var(19)=1,0.85,1.0)),ceil(var(11)*0.2*cond(var(19)=1,0.85,1.0))
yaccel = 0.5
p2facing = 1
fall = 1
air.fall = 1
fall.recover = 0
id = 2000
p2stateno = cond(var(15)=0&&sysvar(4)=0,260,-1)
p2getp1state = cond(var(15)=0&&sysvar(4)=0,1,0)
;==========
; /HITDEF
;==========

[State -2, Groundbounce]
type = varset
trigger1 = movehit
trigger1 = numtarget(2000)
trigger1 = var(15)=0
var(15)=1
persistent=0
ignorehitpause = 1

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)*cond(var(19)=1,0.85,1.0)),ceil(var(11)*0.15*cond(var(19)=1,0.85,1.0)))
persistent=0
ignorehitpause = 1

[State 2000, VS]
type = varset
trigger1 = WinKO && movecontact
var(20) = 1
ignorehitpause = 1
persistent = 0


[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.96
ignorehitpause = 1
persistent = 0

;[State 2000, Hard Knockdown]
;type = TargetState
;trigger1 =p2statetype= A && movehit && (p2stateno!=[6020,6110])
;value =6020
;ID = 2000
;ignorehitpause =1


[State 2000, STS]
type = statetypeset
trigger1 = movecontact||movereversed
trigger2 = animelemtime(7)>=0
movetype = I
persistent = 0
ignorehitpause = 1

[State 1002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Lvl 1: Psychokinesis App
[Statedef 2100]
type    = S
movetype = A
physics = S
ctrl = 0
velset = 0, 0
anim = 2100+0*floor(var(19):=cond((var(57)>0 && var(52)=2)||(prevstateno=[2000,2999]),1,0))
sprpriority = 1
facep2 = 1
juggle = 0

[State 210, PSND]
type = playsnd
trigger1 = time = 0
value = 2100,0
channel = 0

[State 2000, IKEMEN Nothitby]
type = NotHitBy
trigger1 = animelemtime(4)<0
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = animelemtime(1)=0;time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 50
supermovetime = 50

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(1)=0;time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 50
supermovetime = 50

[State 2100, PowerAdd]
type = poweradd
trigger1 = time = 0
value = -1000*!(var(57)>0 && var(52)=1)*!(var(57)>0 && var(52)=2)

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = animelemtime(1)=0;time = 0
time = 50
anim = -1
sound = S4,0
p2defmul = 1
poweradd = 0
unhittable = 1
movetime = 50
darken = 0

[State 2000, Spell Trance Power Cost]
type = varadd
trigger1 = time = 0
trigger1 = (var(57)>0 && var(52)=1)
var(57)=-250
[State 2000, Spell Rage/Overdrive End]
type = varset
triggerall = time = 0
trigger1 = (var(57)>0 && var(52)=2)
var(57)=0
;---System Stuff end---

[State 2100, Damage Calc]
type = Null
trigger1 = time = 0
trigger1 = (var(11):=280)||1
trigger1 = (var(12):=280)||1

; PROJECTILE SPAWN ON 62f STARTUP (ELEM 7)
[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0||animelemtime(8)=0||animelemtime(11)=0||animelemtime(14)=0||animelemtime(20)=0||animelemtime(23)=0
value = 2100,10

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "Orb"
ID = 22100
pos = 40,-50
postype = p1
stateno = 22100
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(8)>1
movetype = I
ignorehitpause = 1

[State 2002, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Psychokinesis App Proj
[Statedef 22100]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 22100
ctrl = 0
sprpriority = 5
; Var(0) - Timer
; Var(1) - Hitcount
; Var(3) - Directional Angle

; Var(11) - Damage
; Var(12) - Chip Damage
; fvar(0) - Scale

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(40) = (random*1000)+random ;6-Digit Unique Identifier.

[State 21200, PSND]
type = playsnd
trigger1 = time = 0
value = 2100,10
channel = 6

[State 21200, Set Damage]
type = null
triggerall = time = 0
trigger1 = (var(11):=29)||1
trigger1 = (var(12):=5)||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 22102
IgnoreHitPause = 1

[State 21200, CS]
type = changestate
trigger1 = 1
value = 22101

[State 21300, AS]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

;--------------------------
; Orb Proj
[Statedef 22101]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
;movehitpersist = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 22102
IgnoreHitPause = 1

[State 1010, Effect]
type =helper
trigger1 = numhelper(22110)=0 && var(0)=0
trigger2 = numhelper(22111)=0 && var(0)=5
trigger3 = numhelper(22112)=0 && var(0)=10
trigger4 = numhelper(22113)=0 && var(0)=15
trigger5 = numhelper(22114)=0 && var(0)=20
trigger6 = numhelper(22115)=0 && var(0)=25
helpertype = normal
name = "Junk"
ID = 22110+1*(var(0)=5)+2*(var(0)=10)+3*(var(0)=15)+4*(var(0)=20)+5*(var(0)=25)
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 21101, Scale]
type = null
trigger1 = var(0)=[0,4]
trigger1 = (fvar(0):=0.2*var(0))||1
trigger2 = var(0)=5
trigger2 = (fvar(0):=1.0)||1

[State 22101, AngleSet]
type = null
trigger1 = (root,command="holdup")&&(root,command!="holddown")&&(root,command!="holdback")&&(root,command!="holdfwd")
trigger1 = (var(3):=90)||1
trigger2 = (root,command="holdup")&&(root,command!="holddown")&&(root,command!="holdback")&&(root,command="holdfwd")
trigger2 = (var(3):=45)||1
trigger3 = (root,command!="holdup")&&(root,command!="holddown")&&(root,command!="holdback")&&(root,command="holdfwd")
trigger3 = (var(3):=0)||1
trigger4 = (root,command!="holdup")&&(root,command="holddown")&&(root,command!="holdback")&&(root,command="holdfwd")
trigger4 = (var(3):=315)||1
trigger5 = (root,command!="holdup")&&(root,command="holddown")&&(root,command!="holdback")&&(root,command!="holdfwd")
trigger5 = (var(3):=270)||1
trigger6 = (root,command!="holdup")&&(root,command="holddown")&&(root,command="holdback")&&(root,command!="holdfwd")
trigger6 = (var(3):=225)||1
trigger7 = (root,command!="holdup")&&(root,command!="holddown")&&(root,command="holdback")&&(root,command!="holdfwd")
trigger7 = (var(3):=180)||1
trigger8 = (root,command="holdup")&&(root,command!="holddown")&&(root,command="holdback")&&(root,command!="holdfwd")
trigger8 = (var(3):=135)||1
trigger9 = 1;Default
trigger9 = (var(3):=-1)||1;Sentinel Value = No change in direction

[State 21101, VelS]
type = velset
trigger1 = 1
x = 4.0*cond(var(3)<0,1.0,cos(var(3)*pi/180.0))
y = 0.0-cond((pos y >= -20)&&(4.0*cond(var(3)<0,0,sin(var(3)*pi/180.0))<0),0,4.0*cond(var(3)<0,0,sin(var(3)*pi/180.0)))

;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
trigger1 = movecontact = 0 && movereversed = 0
attr = A,HP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,8
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = -4.0,-4.0
guard.velocity = -4.0
air.velocity = -4.0,-4.0
airguard.velocity = -4.0,-4.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=32+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=32+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=27+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=27+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=34+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 0
id = 2100

[State 2011, Helper Hit Flag]
type = parentvarset
trigger1 = MoveHit=1
trigger1 = p2stateno != [120,159]
var(35)=2
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = movecontact || movereversed
movetype = I
ignorehitpause = 1

[State -2, Spirit Gauge Increase]
type = parentvaradd
trigger1 = root,var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = root,var(54)<ceil(root,lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*root,fvar(11)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1
;===============
; END HITDEF
;===============

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.95
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
trigger1 = var(0)>90||var(1)>=10||(root,stateno!=2100)
value = 22103

[State 21101, CS]
type = changestate
trigger1 = movecontact||movereversed
value = 22102

[State 21100, AD]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 21300, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
;Orb Projectile
[Statedef 22102]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
velset = 0,0
facep2 = 0
movehitpersist = 1

[State 22102, Hitcount]
type = varadd
trigger1 = time = 0
var(1) = 1

[State 1010, Effect]
type =helper
trigger1 = numhelper(22110)=0 && var(0)=0
trigger2 = numhelper(22111)=0 && var(0)=5
trigger3 = numhelper(22112)=0 && var(0)=10
trigger4 = numhelper(22113)=0 && var(0)=15
trigger5 = numhelper(22114)=0 && var(0)=20
trigger6 = numhelper(22115)=0 && var(0)=25
helpertype = normal
name = "Junk"
ID = 22110+1*(var(0)=5)+2*(var(0)=10)+3*(var(0)=15)+4*(var(0)=20)+5*(var(0)=25)
pos = 0,0
postype = p1
stateno = 22110
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time>=6
value = 22101+2*(var(0)>90||var(1)>=10)

[State 21200, AD]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 21300, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
;Orb Projectile End
[Statedef 22103]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
anim = 22101
velset = 0,0
facep2 = 0
movehitpersist = 1

[State 21200, PSND]
type = playsnd
trigger1 = time = 0
value = 2100,11
channel = 6

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = animtime=0
value = 999

[State 21200, AD]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

;---------------------------------------------------------------------------
; Psychokinesis Junk
[Statedef 22110]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 22110+floor(4.0*random/1000.0)
ctrl = 0
sprpriority = 6

[State 301, Parent Destruct Safeguard]
type = varset
trigger1 = time = 0
var(10) = parent,id ;Set to parent's PlayerID
[State 301, Parent Destruct Safeguard]
type = varset
trigger1 = time = 0
trigger1 = playeridexist(var(10))
var(40) = playerid(var(10)),var(40) ;Set to Parent's unique random identifier
[State 301, Parent Destruct Safeguard]
type = destroyself
;Scenario 1: Parent no longer exists, Helper with Parent's Player ID doesn't exist
trigger1 = !playeridexist(var(10))
;Scenario 2: Helper with Parent's Player ID exists, but unique identifiers don't match
trigger2 = playeridexist(var(10))
trigger2 = playerid(var(10)),var(40) != var(40)
trigger3 = playeridexist(var(10))
trigger3 = playerid(var(10)),stateno = 999

[State 301, Fire]
type = changestate
trigger1 = playeridexist(var(10))
trigger1 = playerid(var(10)),stateno = 22103
value = 22111

[State 22110, VS]
type = varset
trigger1 = time = 0
fvar(0) = 1.0

[State 221100, Initialize Rotation Angle]
type = null
trigger1 = ishelper(22110)
trigger1 = (var(1):=0)||1
trigger2 = ishelper(22111)
trigger2 = (var(1):=60+50)||1
trigger3 = ishelper(22112)
trigger3 = (var(1):=120+100)||1
trigger4 = ishelper(22113)
trigger4 = (var(1):=180+150)||1
trigger5 = ishelper(22114)
trigger5 = (var(1):=240+200)||1
trigger6 = ishelper(22115)
trigger6 = (var(1):=300+250)||1

[State 301, BTP]
type = BindToParent
trigger1 = playeridexist(var(10))
trigger1 = playerid(var(10)),var(40) = var(40)
facing = 1
pos = floor(40.0*cos((var(1)+var(0)*10.0)*pi/180.0)),floor(40.0*sin((var(1)+var(0)*10.0)*pi/180.0))

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 221100, AS]
type = angleset
trigger1 = 1
value = -(var(1)+var(0)*10.0)

[State 21300, AS]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 21300, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
; Psychokinesis Junk
[Statedef 22111]
type    = A
movetype= I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 6

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22111, VS]
type = velset
trigger1 = time = 0
x = 5.0*cos((var(1)+var(0)*10.0)*pi/180.0)
y = 5.0*sin((var(1)+var(0)*10.0)*pi/180.0)

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22111, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*(time**2)/(24**2)),floor(256.0*(time**2)/(24**2))
ignorehitpause = 1

[State 22111, Zeeky]
type = destroyself
trigger1 = time>=24

[State 21300, AS]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

;---------------------------------------------------------------------------
; Last Word: Visions of the Other World's Lunacy
[Statedef 4000]
poweradd = -3000   ;AR: Level 3
type    = S
movetype = A
physics = S
ctrl = 0
velset = 0, 0
anim = 4000+0*floor(var(11):=1)+0*floor(var(12):=0)+0*floor(var(19):=cond((var(57)>0 && var(52)=2),1,0))
sprpriority = 1
facep2 = 1
juggle = 0

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = animelemtime(24)<0
value = SCA,AA,AP,AT
time = 1
ignorehitpause = 1

[State 2000, VS]
type = varset
trigger1 = time = 0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 2000, Spellcard Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Bomb_FX"
id = 24000
stateno = 24000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 70
supermovetime = 70
[State 2000, Spellcard Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Bomb_FX"
id = 24001
stateno = 24000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 70
supermovetime = 70
[State 2000, Spellcard Effect]
type = helper
trigger1 = time=0
helpertype = normal
name = "Bomb_FX"
id = 24002
stateno = 24000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 70
supermovetime = 70

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 4000;2999+1000*(var(52)=2)
stateno = 1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 70
supermovetime = 70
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
pausemovetime = 70
supermovetime = 70

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 70
anim = -1
sound = S4,1
p2defmul = 1
poweradd = -1000*(var(52)=2)*!(var(52)=2&&var(57)>0);Deplete Power only if Type-B and not EX Shielded
unhittable = 1
movetime = 70
darken=0

[State 2000, Spell Trance End]
type = varset
trigger1 = time = 0
trigger1 = (var(57)>0 && var(52)=1)
var(57)=0
[State 2000, Type-a Deplete Spirit]
type = varset
trigger1 = time = 0
trigger1 = var(52)=1
var(54)=0

;--End System Stuff---

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=45)||1 
trigger1 = (var(12):=0)||1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 4000,10
channel = 2

[State 0, AttackDist]
type = AttackDist
trigger1 = 1
value = 320
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(6)=0
helpertype = normal
name = "Screen FX"
id = 24010
stateno = 24010
pos = 0,0
postype = p1
ownpal = 1
facing = 1

[State 200, 1]
type = HitDef
trigger1 = animelemno(0)=6
trigger1 = !movecontact && !movereversed 
attr = S,HA                     ;Attribute: Standing, Normal Attack
damage = 0,102
kill = 0
guard.kill = 1
animtype = Hard                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = MA                   ;Flags on how move is to be guarded against
hitflag = MAFD                    ;Flags of conditions that move can hit
priority = 4, Hit
pausetime = 0,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-50+cond(numenemy,floor(p2dist y),0)
hitsound = s4000,11                 ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 32
ground.hittime  = 32
guard.slidetime = 27
guard.hittime = 27
air.hittime  = 34
ground.velocity = -0.6,-12             ;Velocity at which opponent is pushed
airguard.velocity = -2,-3     ;Guard velocity in air (def: (air.xvel*1.5, air.yvel/2))
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -0.6,-12
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
getpower = 0,0
;givepower = 0,600
givepower = 0,102
yaccel = 0.5
p2facing = 1
fall = 1
fall.recover = 0
id = 4000
p1stateno = 4001
p2stateno = 4050

[State 1100, Flag Recovery]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
persistent = 0
ignorehitpause = 1

[State 2000, Land]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Lvl 3: SVotOWL Success
[Statedef 4001]
type    = S
movetype = A
physics = S
ctrl = 0
velset = 0, 0
anim = 4001
sprpriority = 1
facep2 = 0

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = var(13):=floor(p2dist x), 0
id = 4000

[State 810, Bind]
type = TargetBind
trigger1 = time
pos = p2dist x, p2dist y
id = 4000

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = animelemno(0)=2
flag = nobardisplay
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(1)=20
helpertype = normal
name = "Screen FX"
id = 24011
stateno = 24011
pos = -floor(pos x),-floor(screenpos y)-40
postype = p1
ownpal = 1
facing = 1

;[State 4001, PSND]
;type = playsnd
;trigger1 = animelemtime(2)=0
;value = 4000,12
;channel = 7

[State 4001, CS]
type = changestate
trigger1 = animelemtime(2)>=30
value = 4002

[State 0, AllPalFX]
type = AllPalFX
trigger1 = animelemno(0)=2
time = 1
add = floor(256.0*animelemtime(2)/30.0),floor(256.0*animelemtime(2)/30.0),floor(256.0*animelemtime(2)/30.0)
color = 256
ignorehitpause = 1

;---------------------------------------------------------------------------
; Lvl 3: SVotOWL Success
[Statedef 4002]
type    = S
movetype = A
physics = S
ctrl = 0
velset = 0, 0
anim = 4002
sprpriority = 6
facep2 = 0

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 24010
ID = 24010
pos = 160,120
postype = left
facing = facing
bindtime = -1
vel = 0,0
;accel = 0,0
removetime = -1
pausemovetime = 0
scale = 0.25,0.25
sprpriority = -5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 24013
ID = 24011
pos = floor(p2dist x),-50-floor(screenpos y)
postype = p1
facing = 1
bindtime = -1
vel = 0,0
;accel = 0,0
removetime = -1
pausemovetime = 0
scale = 0.5,0.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 24014
ID = 24012
pos = floor(p2dist x),-floor(screenpos y)+220
postype = p1
facing = 1
vel = 0,-0.2
;accel = 0,0
removetime = -1
pausemovetime = 0
scale = 0.33,0.33
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
triggerall = NumTarget(4000)
trigger1 = time=0
value = 4051
ID = 4000

[State 810, Bind]
type = TargetBind
trigger1 = anim=4002
trigger2 = anim=4003 && animelemtime(7)<0
pos = floor(p2dist x),-100-floor(time*0.4)
id = 4000

[State 0, Offset]
type = Offset
trigger1 = 1
x = 0;-floor(pos x)-100*facing
y = -floor(screenpos y)+220
ignorehitpause = 1

[State 810, Bind]
type = TargetBind
trigger1 = anim=4003 && animelemtime(7)>=0
pos = floor(p2dist x), floor(p2dist y)
id = 4000

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = nobg
flag3 = nofg
ignorehitpause = 1

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time<16
time = 1
add = 256-floor(256.0*time/16.0),256-floor(256.0*time/16.0),256-floor(256.0*time/16.0)
ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
triggerall = anim=4003
trigger1 = animelemtime(7)=0
value = 4000,13

[State 0, PlaySnd]
type = PlaySnd
triggerall = anim=4003
trigger1 = animelemtime(7)=0
value = 4000,14

[State 4002, CA]
type = changeanim
trigger1 = time=76
value = 4003

[State 0, Explod]
type = Explod
triggerall = anim=4003
trigger1 = animelemtime(7)=0
anim = 24013
ID = 24015
pos = floor(p2dist x),-100-floor(screenpos y)
postype = p1
facing = 1
bindtime = -1
vel = 0,0
;accel = 0,0
removetime = -1
pausemovetime = 0
scale = 0.2,0.75
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = anim=4003
trigger1 = animelemtime(7)>=0
ID = 24015
scale = cond(animelemtime(7)<10,0.02*animelemtime(7),0.2),0.75
ignorehitpause =1


[State 0, EnvShake]
type = EnvShake
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
time = 10
freq = 240
ampl = -2
phase = 90

[State 0, Explod]
type = Explod
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
anim = 8020+(random%2)
ID = 8000
pos = 0,-12;50
postype = p2  ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.2,0.2
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1


[State 4202, TLA]
type = targetlifeadd
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
value = -ceil(var(11)*cond(fvar(11)<0.5,0.5,fvar(11)))
id = 4000
kill = cond(animelemtime(7)=240,1,0)

[State 4202, TLA]
type = targetpoweradd
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
value = ceil(var(11)*cond(fvar(11)<0.5,0.5,fvar(11)))
id = 4000

[State 4003, Hitadd]
type = hitadd
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
value = 1

[State 200, Damage Dampen]
type = varset
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
fvar(10) = fvar(10)*0.95
ignorehitpause = 1

[State 4002, HitSound]
type = playsnd
triggerall = anim=4003
trigger1 = animelemtime(7)=0||animelemtime(7)=16||animelemtime(7)=32||animelemtime(7)=48
trigger2 = animelemtime(7)=64||animelemtime(7)=80||animelemtime(7)=96||animelemtime(7)=112
trigger3 = animelemtime(7)=128||animelemtime(7)=144||animelemtime(7)=160||animelemtime(7)=176
trigger4 = animelemtime(7)=192||animelemtime(7)=208||animelemtime(7)=224||animelemtime(7)=240
value = 1,14
channel = 7

[State 0, Explod]
type = ModifyExplod
trigger1 = anim=4003 && animelemtime(7)>=240
ID = 24013
scale = 0.5-(0.5*(animelemtime(7)-240)/16.0),0.5
ignorehitpause =1

[State 0, PlaySnd]
type = PlaySnd
triggerall = anim=4003
trigger1 = animelemtime(7)=240
value = 4000,12

[State 0, AllPalFX]
type = AllPalFX
trigger1 = anim=4003 && animelemtime(7)>=240
time = 1
add = floor(256.0*(animelemtime(7)-240)/16.0),floor(256.0*(animelemtime(7)-240)/16.0),floor(256.0*(animelemtime(7)-240)/16.0)
ignorehitpause = 1

[State 4001, CS]
type = changestate
trigger1 = anim=4003 && animelemtime(7)>=256
value = 4003

;---------------------------------------------------------------------------
; Lvl 3: SVotOWL Success
[Statedef 4003]
type    = S
movetype = I
physics = S
ctrl = 0
velset = 0, 0
anim = 4004
sprpriority = 1
facep2 = 0

[State 4003, REX]
type = removeexplod
trigger1 = time = 0
id = 24010
[State 4003, REX]
type = removeexplod
trigger1 = time = 0
id = 24011
[State 4003, REX]
type = removeexplod
trigger1 = time = 0
id = 24012

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time<=48
ID = 24015
scale = 0.75-cond(time<38,0,(0.75*(time-38)/10.0)),1.0
ignorehitpause =1

[State 4003, REX]
type = removeexplod
trigger1 = time = 48
id = 24015

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = var(13), 0
id = 4000

[State 0, TargetState]
type = TargetState
triggerall = NumTarget(4000)
trigger1 = time=0
value = 4052
ID = 4000

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, AllPalFX]
type = AllPalFX
trigger1 = time<48
time = 1
add = 256-floor(256.0*(time**2)/(48.0**2)),256-floor(256.0*(time**2)/(48.0**2)),256-floor(256.0*(time**2)/(48.0**2))
ignorehitpause = 1

[State 1300, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;-----------------------
; Last Word Effect
[Statedef 24000]
anim = 24000
velset = 0,0
sprpriority = 5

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

[State 21920, AD]
type = angledraw
trigger1 = 1
value = cond(ishelper(24000),0,cond(ishelper(24001),45,-45))
scale = 0.75*(time*0.3)*0.667,0.35*(time*0.3)*0.667
ignorehitpause = 1

[State 700, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/30.0),256
ignorehitpause = 1

[State 700, Zeeky]
type = destroyself
trigger1 = time >= 30

;-----------------------
; Last Word Effect
[Statedef 24010]
anim = 1998;24011
velset = 0,0
sprpriority = 5

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 24011
ID = 24020
pos = 160,120
postype = left
facing = facing
bindtime = -1
vel = 0,0
removetime = 16
scale = 0.667,0.667
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 0
removeongethit = 0
ignorehitpause = 1

[State 24010, Scale]
type = modifyexplod
trigger1 = 1
id = 24020
scale = 0.75+0.05*time,0.75+0.05*time

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
mul = 256-floor(256.0*(time**2)/(16.0**2)),256-floor(256.0*(time**2)/(16.0**2)),256-floor(256.0*(time**2)/(16.0**2))
color = 256
ignorehitpause = 1

[State 24010, Zeeky]
type = destroyself
trigger1 = time>=16

;-----------------------
; Last Word Effect
[Statedef 24011]
anim = 24012
velset = 0,0
sprpriority = 5

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 24011, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = cond(time<20,floor(256.0*time/20),256),256

[State 24011, AS]
type = angleset
trigger1 = time = 0
value = -2

[State 24011, AS]
type = angleadd
trigger1 = time > 20
value = -0.0625

[State 24010, Zeeky]
type = destroyself
trigger1 = root,stateno!=4001

[State 24011, AD]
type = angledraw
trigger1 = 1
scale = 0.5,0.5
ignorehitpause = 1

;-------------------------------
; SVotOWL Hit
[Statedef 4050]
type    = S
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 4050, PosSet]
type = PosSet
trigger1 = 1
y = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 4050, CA2]
type = changeanim2
trigger1 = time = 0
value = 4050

;-------------------------------
; SVotOWL Hit
[Statedef 4051]
type    = A
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 4050, CA2]
type = changeanim2
trigger1 = time = 0
value = 4051

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 4050, CA2]
type = changeanim2
trigger1 = time = 100
value = 4052

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
mul = 64,64,64
color = 64

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = 0
scale = 0.2,0.2
ignorehitpause = 1

;-------------------------------
; SVotOWL Hit
[Statedef 4052]
type    = L
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 4050, PosSet]
type = PosSet
trigger1 = 1
y = 0

[State 5110, 1]
type = ChangeAnim
persistent = 0
trigger1 = SelfAnimExist(5110)
value = 5110

[State 4050, CA2]
type = changeanim2
trigger1 = !SelfAnimExist(5110)
value = 4053

[State 6110, SS]
type = selfstate
trigger1 = !alive
value = 5150

[State 6110, SS]
type = selfstate
trigger1 = alive
trigger1 = time >= 90
value = 5120
