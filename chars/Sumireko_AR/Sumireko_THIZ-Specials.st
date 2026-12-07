;---------------------------------------------------------------------------
; 421p: Telekinesis - Telephone Pole
[Statedef 1000]
type    = S
movetype= A
physics = S
velset = 0,0
anim = 1000+1*(var(10)=2)+2*(var(10)>=3)
poweradd = ceil(30.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1XXX, Special Counter]
type = varadd
trigger1 = time = 0
var(3) = 1
persistent = 0
ignorehitpause = 1

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 1000,10

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(8)=0
value = 0,2

[State 1000, Velset]
type = velset
trigger1 = animelemtime(7)=0
x = -3.5

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(6)=0
trigger1 = facing=1
helpertype = normal
name = "Phone Pole"
ID = 21000
pos = 10,50
postype = right
stateno = 21000
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.4
size.shadowoffset = 50

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(6)=0
trigger1 = facing=-1
helpertype = normal
name = "Phone Pole"
ID = 21000
pos = -10,50
postype = left
stateno = 21000
ownpal = 1
facing = -1
size.xscale = 0.5
size.yscale = 0.4
size.shadowoffset = 50

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(6)>=2
trigger2 = movecontact||movereversed
movetype = I
persistent = 0
ignorehitpause = 1

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 421p: Phone Pole

[State AR, free early when the pole hits]
type = ChangeState
triggerall = numhelper(21000) && numenemy
triggerall = enemynear, movetype = H && enemynear, stateno != [120,155]
triggerall = animelemtime(6) > 2
trigger1 = (helper(21000), var(1)) >= 3
trigger2 = (helper(21000), var(1)) >= 1 && animelemtime(11) >= 10
value = 0
ctrl = 1

[Statedef 21000]
type    = A
movetype= I
physics = N
juggle  = 0
anim = 21000
sprpriority = 5
; Var(0) = Timer
; Var(1) = Hitcount
; Var(10) = Version
; Var(11) = Damage
; Var(12) = Chip Damage

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 21000, PS]
type = posset
trigger1 = time = 0
x = 170*cond(root,facing=1,1,-1)

[State 21200, CVS]
type = null
triggerall = time = 0
trigger1 = (var(11):=26)||1
trigger1 = (var(12):=5)||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21002
IgnoreHitPause = 1

[State 21200, CS]
type = changestate
trigger1 = 1
value = 21001

;--------------------------
; 421p: Phone Pole
[Statedef 21001]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1
;hitcountpersist = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21002
IgnoreHitPause = 1

[State 21001, Attack Range]
type = attackdist
trigger1 = 1
value = 30
ignorehitpause = 1

[State 21000, MHR]
type = movehitreset
trigger1 = var(1)<3
trigger1 = movecontact>=7

;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
trigger1 = var(1)<3
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,6
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = 0,-50+cond(numenemy,floor(enemynear(0),const(size.head.pos.y)),0)
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = 12.0,0
guard.velocity = 12.0
air.velocity = 12.0,-1.5
airguard.velocity = 12.0,-0.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+18*(var(1)>=2)+root,var(34))<=1,1,var(32))   ;AR: last hit links
ground.hittime = cond((var(32):=22+18*(var(1)>=2)+root,var(34))<=1,1,var(32))   ;AR: last hit links
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+root,var(34))<=1,1,var(32))
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+root,var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 1000
envshake.time = 6
envshake.freq = 120
envshake.ampl =  -4
envshake.phase = 0

[State 2011, Helper Hit Flag]
type = parentvarset
trigger1 = MoveHit=1
trigger1 = p2stateno != [120,159]
var(35)=2
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = movecontact=1 || movereversed=1
trigger2 = animelemtime(47)=0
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
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.9473
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
trigger1 = movecontact=1||movereversed=1
value = 21002

[State 21101, CS]
type = changestate
trigger1 = animelemtime(47)=0
value = 21005

[State 21101, CS]
type = destroyself
trigger1 = root,movetype=H
trigger2 = root,alive = 0

[State 21000, AngleSet]
type = varadd
trigger1 = var(0)%2=0
fvar(0) = ifelse(fvar(0)>2.4,0,0.14)

[State 21000, AD]
type = angleadd
trigger1 = 1
value = fvar(0)

[State 21000, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
; Phone Pole Projectile

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[Statedef 21002]
type    = A
movetype= I
physics = N
velset = 0,0
sprpriority=5
ctrl = 0
movehitpersist = 1

[State 21002, VA]
type = varadd
trigger1 = time = 0
var(1) = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = 1
value = anim
elem = animelemno(0)-1
ignorehitpause = 1 
;persistent = 

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time >=5
value = 21001;cond(var(1)>=3,21005,21001)

[State 21000, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; Phone Pole Projectile
[Statedef 21005]
type    = A
movetype= I
physics = N
velset = 0,0
sprpriority=5
ctrl = 0
movehitpersist = 1

[State 21000, Shake]
type = envshake
trigger1 = time=0
time = 22
freq = 120
ampl = 7
phase = 0

[State 21000, PSND]
type = playsnd
trigger1 = time = 0
value = 1000,12
[State 21000, PSND]
type = playsnd
trigger1 = time = 2
value = 1000,11

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = time>=0
trans = addalpha
alpha = 256-floor(256.0*time/10.0),floor(256.0*time/10.0)
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time >=10
value = 999

[State 21000, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; 623p: Urban Telekinesis
[Statedef 1100]
type    = S
movetype= A
physics = S
velset = 0,0
anim = 1100+1*(var(10)=2)+2*(var(10)>=3)
poweradd = ceil(45.0*fvar(11))*(prevstateno!=1900)
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1XXX, Special Counter]
type = varadd
trigger1 = time = 0
var(3) = 1
persistent = 0
ignorehitpause = 1

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(1)=0
helpertype = normal
name = "Junk"
ID = 21100
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(1)=2
helpertype = normal
name = "Junk"
ID = 21101
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(1)=4
helpertype = normal
name = "Junk"
ID = 21102
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = var(10)>=2
trigger1 = animelemtime(1)=6
helpertype = normal
name = "Junk"
ID = 21103
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = var(10)>=3
trigger1 = animelemtime(1)=8
helpertype = normal
name = "Junk"
ID = 21104
pos = 0,0
postype = p1
stateno = 21100
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1100, Guard Cancel Invuln]
type = nothitby
trigger1 = prevstateno=1900
trigger1 = animelemtime(16)<0
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1100,10
channel = 7
[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(16)=0
value = 1100,11
channel = 7

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(16)>1
movetype = I
persistent=0
ignorehitpause = 1

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;--------------------------
; 623 Urban Junk
[Statedef 21100]
type    = A
movetype= A
physics = N
juggle  = 0
anim = 21100+floor(4.0*random/1000.0)
sprpriority = 5;-6*ishelper(21100)
; Var(0) - Timer
; Var(10) - Version (1=L, 2=M, 3=H)
; Var(13) - Angle

[State 21100, VS]
type = varset
trigger1 = time = 0
var(15)=(root,prevstateno!=1900)

[State 21100, AS]
type = angleset
trigger1 = time = 0
value = floor(360.0*random/1000.0)

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 1300, Damage Calc]
type = null
triggerall = (root,prevstateno!=1900)
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(11):=5)||1
trigger1 = (var(12):=1)||1
trigger2 = var(10)=2
trigger2 = (var(11):=5)||1
trigger2 = (var(12):=1)||1
trigger3 = var(10)>=3
trigger3 = (var(11):=5)||1
trigger3 = (var(12):=1)||1

[State 1300, Damage Calc]
type = null
triggerall = (root,prevstateno=1900)
triggerall = time = 0
trigger1 = (var(11):=0)||1
trigger1 = (var(12):=0)||1

[State 21100, Initialize Angle]
type = null
triggerall = time = 0
trigger1 = var(10)<=1 && ishelper(21100)
trigger1 = (var(13):=90)||1
trigger2 = var(10)<=1 && ishelper(21101)
trigger2 = (var(13):=210)||1
trigger3 = var(10)<=1 && ishelper(21102)
trigger3 = (var(13):=330)||1

[State 21100, Initialize Angle]
type = null
triggerall = time = 0
trigger1 = var(10)=2 && ishelper(21100)
trigger1 = (var(13):=90)||1
trigger2 = var(10)=2 && ishelper(21101)
trigger2 = (var(13):=180)||1
trigger3 = var(10)=2 && ishelper(21102)
trigger3 = (var(13):=270)||1
trigger4 = var(10)=2 && ishelper(21103)
trigger4 = (var(13):=0)||1

[State 21100, Initialize Angle]
type = null
triggerall = time = 0
trigger1 = var(10)>=3 && ishelper(21100)
trigger1 = (var(13):=90)||1
trigger2 = var(10)>=3 && ishelper(21101)
trigger2 = (var(13):=162)||1
trigger3 = var(10)>=3 && ishelper(21102)
trigger3 = (var(13):=234)||1
trigger4 = var(10)>=3 && ishelper(21103)
trigger4 = (var(13):=306)||1
trigger5 = var(10)>=3 && ishelper(21104)
trigger5 = (var(13):=18)||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21102
IgnoreHitPause = 1

[State 21100, BTR]
type = bindtoroot
trigger1 = 1
pos = floor(-60.0*cos((var(13)+var(0)*10)*pi/180.0)),floor(10.0*sin((var(13)+var(0)*10)*pi/180.0))-floor(60.0*time/6.0)
ignorehitpause = 1

[State 21100, Spr]
type = SprPriority
trigger1 = 1 
value = cond((-60+floor(10.0*sin((var(13)+var(0)*10)*pi/180.0)))>=-60,5,-1)
ignorehitpause = 1

[State 21200, CS]
type = changestate
trigger1 = time>=6
value = 21101

[State 21100, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 21100, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;--------------------------
; 623 Urban Junk Proj
[Statedef 21101]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21101
IgnoreHitPause = 1

[State 21100, BTR]
type = bindtoroot
trigger1 = 1
pos = floor(-60.0*cos((var(13)+var(0)*10)*pi/180.0)),-60+floor(10.0*sin((var(13)+var(0)*10)*pi/180.0))
ignorehitpause = 1

[State 21100, Spr]
type = SprPriority
trigger1 = 1 
value = cond((-60+floor(10.0*sin((var(13)+var(0)*10)*pi/180.0)))>=-60,5,-1)
ignorehitpause = 1


;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,6
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = -2.0,0.0
guard.velocity = -2.0
air.velocity = -2.0,-4.0
airguard.velocity = -2.0,-4.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+root,var(34))<=1,1,var(32))
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+root,var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 1100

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
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.97
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
trigger1 = var(4)=0
trigger1 = root,stateno!=1100 || root,movetype=H
value = 21112

[State 21100, Timer]
type = varadd
trigger1 = root,stateno=1100
trigger1 = root,animelemtime(16)>=0
trigger2 = var(4)
var(4) = 1

[State 21100, CS]
type = changestate
;trigger1 = root,stateno=1100
;trigger1 = root,animelemtime(16)>=0
triggerall = var(4)>=1
;trigger1 = ishelper(21100)
;trigger2 = ishelper(21101) && var(4)>=5
;trigger3 = ishelper(21102) && var(4)>=9
;trigger4 = ishelper(21103) && var(4)>=13
;trigger5 = ishelper(21104) && var(4)>=17
trigger1 = -60.0*cos((var(13)+var(0)*10)*pi/180.0) >= 0
trigger1 = 10.0*sin((var(13)+var(0)*8)*pi/180.0) >= -10
value = 21110

[State 21100, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 21100, Timer]
type = varadd
trigger1 = 1
var(0) = 1


;--------------------------
; 623 Urban Junk

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[Statedef 21110]
type    = A
movetype= A
physics = N
juggle  = 0
anim = anim+10
sprpriority = 5

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(11):=25*var(15))||1
trigger1 = (var(12):=5*var(15))||1
trigger2 = var(10)=2
trigger2 = (var(11):=25*var(15))||1
trigger2 = (var(12):=5*var(15))||1
trigger3 = var(10)>=3
trigger3 = (var(11):=25*var(15))||1
trigger3 = (var(12):=5*var(15))||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21112
IgnoreHitPause = 1

[State 21100, Angle Variation]
type = varset
trigger1 = time = 0
var(5) = -5+floor(11.0*random/1000.0)

[State 21200, CS]
type = changestate
trigger1 = 1
value = 21111

;--------------------------
; 623 Urban Junk Proj
[Statedef 21111]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21112
IgnoreHitPause = 1

[State 21101, VelS]
type = velset
trigger1 = 1
x = 10.0*cos(var(5)*pi/180.0)
y = 10.0*sin(var(5)*pi/180.0)

;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,6
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8010+(random%2)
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
ground.slidetime = cond((var(32):=22+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+root,var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 1100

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
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.95
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
trigger1 = frontedgedist < -10
trigger2 = movecontact||movereversed
value = 21112

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21100, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; Junk Projectile

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[Statedef 21112]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
velset = 0,0
facep2 = 0
movehitpersist = 1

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
alpha = 256-floor(256.0*time/10.0),floor(256.0*time/10.0)
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time>=10
value = 999

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21200, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; 214p: Hydrokinesis - Manhole
[Statedef 1200]
type    = S
movetype= A
physics = S
velset = 0,0
anim = 1200
poweradd = ceil(20.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1XXX, Special Counter]
type = varadd
trigger1 = time = 0
var(3) = 1
persistent = 0
ignorehitpause = 1

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 1200,10

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 1200,11

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "Manhole"
ID = 21200
pos = 40+90*(var(10)=2)+180*(var(10)>=3),0
postype = p1
stateno = 21200
ownpal = 1
facing = 1
[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(6)=0
helpertype = normal
name = "Geyser"
ID = 21210
pos = 40+90*(var(10)=2)+180*(var(10)>=3),0
postype = p1
stateno = 21210
ownpal = 1
facing = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(3)>1
movetype = I
persistent = 0
ignorehitpause = 1

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1


;--------------------------
; 236 Manhole Proj
[Statedef 21200]
type    = A
movetype= I
physics = N
juggle  = 0
anim = 21200
sprpriority = 5

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 21200, CVS]
type = null
triggerall = time = 0
trigger1 = (var(11):=40)||1
trigger1 = (var(12):=8)||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21202
IgnoreHitPause = 1

[State 21200, CS]
type = changestate
trigger1 = 1
value = 21201

;--------------------------
; 236 Manhole Proj
[Statedef 21201]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21202
IgnoreHitPause = 1

[State 21101, VelS]
type = velset
trigger1 = var(0)=0
x = 2.5
y = -13.0

;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
triggerall = root, map(ar_otg) = 1
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,6
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = -1.0,-7.0
guard.velocity = -2.0
air.velocity = -1.0,-7.0
airguard.velocity = -2.0,-7.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 1200

[State 1211, HitDef]
type = HitDef
triggerall = root, map(ar_otg) = 0
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAFD
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,6
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = -1.0,-7.0
guard.velocity = -2.0
air.velocity = -1.0,-7.0
airguard.velocity = -2.0,-7.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 1200
down.velocity = -1.0,-7.0   ;AR: OTG pop-up
down.hittime = 40
down.bounce = 0

[State AR, OTG used]
type = RootMapSet
trigger1 = movehit && var(30) = 1
map = "ar_otg"
value = 1
ignorehitpause = 1

[State AR, were they down]
type = VarSet
triggerall = numenemy
trigger1 = !movecontact
var(30) = (enemynear, statetype = L)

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
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.95
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
trigger1 = vel y > 0
trigger2 = movecontact||movereversed
value = 21202

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21101, Grav]
type = veladd
trigger1 = 1
y = 0.5

[State 21200, AD]
type = angledraw
trigger1 = 1
scale = 0.5,0.5
value = 13-var(0)*4
ignorehitpause = 1

;---------------------------------------------------------------------------
; Manhole Projectile

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[Statedef 21202]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
facep2=0
movehitpersist=1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21101, VelS]
type = velset
trigger1 = var(0)=0
x = 2.5
y = -12.0

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*var(1)/20.0),floor(256.0*var(1)/20.0)
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = var(1) >=20
value = 999

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21101, Destroy Timer]
type = varadd
trigger1 = vel y > 0
var(1) = 1

[State 21101, Grav]
type = veladd
trigger1 = 1
y = 0.5

[State 21200, AD]
type = angledraw
trigger1 = 1
scale = 0.5,0.5
value = 13-var(0)*4
ignorehitpause = 1

;--------------------------
; 236 Geyser Proj
[Statedef 21210]
type    = A
movetype= I
physics = N
juggle  = 0
anim = 21210+1*!ishelper(21210)
sprpriority = 5

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 21210, VS]
type = varset
trigger1 = ishelper(21210)
fvar(3) = 1.0

[State 1010, Effect]
type =helper
trigger1 = ishelper(21210)
trigger1 = time=0
helpertype = normal
name = "Geyser"
ID = 21220
pos = 0,0
postype = p1
stateno = 21220
ownpal = 1
facing = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = ishelper(21210)
flag = invisible
ignorehitpause = 1


[State 21200, CVS]
type = null
triggerall = time = 0
trigger1 = (var(11):=50)||1
trigger1 = (var(12):=10)||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21212
IgnoreHitPause = 1

[State 21200, CS]
type = changestate
trigger1 = 1
value = 21211

;--------------------------
; 236 Geyser Proj
[Statedef 21211]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 0, AssertSpecial]
type = statetypeset
trigger1 = !ishelper(21210)
movetype=I
ignorehitpause = 1

[State 1010, NHB]
type = nothitby
trigger1 = ishelper(21210)
value = ,AA,AT
ignorehitpause = 1
[State 1010, NHB]
type = nothitby
trigger1 = !ishelper(21210)
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = ishelper(21210)
flag = invisible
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
Stateno = 21212
IgnoreHitPause = 1

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

;[State 21101, VelS]
;type = velset
;trigger1 = !ishelper(21210)
;trigger1 = var(0)=0
;x = 3.5
;y = -2.0

;[State 21101, VelS]
;type = veladd
;trigger1 = !ishelper(21210)
;trigger1 = var(0)=[1,7]
;y = -2.0

;[State 21101, VelS]
;type = velset
;trigger1 = !ishelper(21210)
;trigger1 = var(0)=15
;x = 0.5
;[State 21101, VelS]
;type = velmul
;trigger1 = !ishelper(21210)
;trigger1 = var(0)>=15
;y = 0.9

;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
triggerall = root, map(ar_otg) = 1
triggerall = ishelper(21210)
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,10
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-50+cond(numenemy,floor(p2dist y),0)
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = -2.0,-8.0
guard.velocity = -2.0
air.velocity = -2.0,-8.0
airguard.velocity = -2.0,-8.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))+10;hitstun+pausetime value
id = 1200

[State 1211, HitDef]
type = HitDef
triggerall = root, map(ar_otg) = 0
triggerall = ishelper(21210)
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAFD
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,10
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-50+cond(numenemy,floor(p2dist y),0)
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = -2.0,-8.0
guard.velocity = -2.0
air.velocity = -2.0,-8.0
airguard.velocity = -2.0,-8.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+20+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+20+root,var(34))<=1,1,var(32))+10;hitstun+pausetime value
id = 1200
down.velocity = -2.0,-8.0   ;AR: OTG pop-up
down.hittime = 40
down.bounce = 0

[State AR, OTG used]
type = RootMapSet
trigger1 = movehit && var(30) = 1
map = "ar_otg"
value = 1
ignorehitpause = 1

[State AR, were they down]
type = VarSet
triggerall = numenemy
trigger1 = !movecontact
var(30) = (enemynear, statetype = L)

[State 2011, Helper Hit Flag]
type = parentvarset
trigger1 = MoveHit=1
trigger1 = p2stateno != [120,159]
var(35)=2
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
triggerall = ishelper(21200)
trigger1 = movecontact || movereversed
movetype = I
ignorehitpause = 1

[State -2, Spirit Gauge Increase]
type = parentvaradd
triggerall = ishelper(21200)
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
triggerall = ishelper(21200)
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.85
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
triggerall = ishelper(21210)
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
value = 21212

[State 21101, CS]
type = changestate
triggerall = !ishelper(21210)
trigger1 = time>=20
value = 21212

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21200, AS]
type = varset
trigger1 = !ishelper(21210)
fvar(3) = cond(time>=5,1.0,0.2*(time+1))

[State 21200, AD]
type = angledraw
trigger1 = 1
value = -10;7
scale = 1.0,fvar(3)
ignorehitpause = 1

;---------------------------------------------------------------------------
; Geyser Projectile

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[Statedef 21212]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
facep2 = 0
movehitpersist = 1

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

[State 0, AssertSpecial]
type = statetypeset
trigger1 = !ishelper(21210)
movetype=I
ignorehitpause = 1
[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = ishelper(21210)
flag = invisible
ignorehitpause = 1

[State 21202, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time>=16
value = 999

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21200, AD]
type = angledraw
trigger1 = 1
value = -10
scale = 1.0-(1.0*time/16.0),fvar(3)
ignorehitpause = 1

;--------------------------
; 236 Geyser Spawner
[Statedef 21220]
type    = A
movetype= I
physics = N
juggle  = 0
anim = 21212
sprpriority = 5

[State 1010, Effect]
type =helper
trigger1 = time=0;||time=5||time=10
helpertype = normal
name = "Geyser"
ID = 21211
pos = 0+4*(time=5)+8*(time=10),0;270+5*(time=5)+10*(time=10)
postype = p1
stateno = 21210
ownpal = 1
facing = 1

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
alpha = 256-cond(time<=20,0,floor(256*(time-20)/16.0)),256
ignorehitpause = 1

[State 21102, Zeeky]
type = destroyself
trigger1 = time>=36

[State 21200, AD]
type = angledraw
trigger1 = 1
scale = 1.0,1.0
ignorehitpause = 1

;---------------------------------------------------------------------------
; j236p Chain Mail
[Statedef 1300]
type    = A
movetype= A
physics = N
velset = 0,0
anim = 1300+1*(var(10)=2)+2*(var(10)>=3)
poweradd = ceil(20.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=0)||1
trigger1 = (var(12):=0)||1

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "UGotMail"
ID = 21300
pos = 0,0
postype = p1
stateno = 21300
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5
[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(5)=1
helpertype = normal
name = "UGotMail"
ID = 21301
pos = 0,-50
postype = p1
stateno = 21300
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5
[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(5)=2 && var(10)>=2
helpertype = normal
name = "UGotMail"
ID = 21302
pos = 0,0
postype = p1
stateno = 21300
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5
[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(5)=3 && var(10)>=3
helpertype = normal
name = "UGotMail"
ID = 21303
pos = 0,0
postype = p1
stateno = 21300
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1110, VelS]
type = velset
trigger1 = animelemtime(5)=0
x = -3.0
y = -3.0

[State 1110, VelS]
type = veladd
trigger1 = animelemtime(5)>1
y = 0.5

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1300,10

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(5)>1
movetype = I
persistent=0
ignorehitpause = 1

[State 52, 5]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1301

;---------------------------------------------------------------------------
; Chain Mail Land
[Statedef 1301]
type    = S                     
movetype= I           
physics = S                    
ctrl = 0                      
anim = 116
velset = 0,0
poweradd = 0
sprpriority = 1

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

;--------------------------
; j214 Mail Proj
[Statedef 21300]
type    = A
movetype= I
physics = N
juggle  = 0
anim = 21300
sprpriority = 5

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 21200, CVS]
type = null
triggerall = time = 0
trigger1 = var(10)<=1
trigger1 = (var(11):=30)||1
trigger1 = (var(12):=6)||1
trigger2 = var(10)=2
trigger2 = (var(11):=30)||1
trigger2 = (var(12):=6)||1
trigger3 = var(10)>=3
trigger3 = (var(11):=12)||1   ;AR: up to 3 hits each
trigger3 = (var(12):=3)||1

[State 21200, CVS]
type = null
triggerall = time = 0
trigger1 = var(10)<=1 && ishelper(21300)
trigger1 = (var(0):=30)||1
trigger2 = var(10)<=1 && ishelper(21301)
trigger2 = (var(0):=60)||1
;
trigger3 = var(10)=2 && ishelper(21300)
trigger3 = (var(0):=22)||1
trigger4 = var(10)=2 && ishelper(21301)
trigger4 = (var(0):=45)||1
trigger5 = var(10)=2 && ishelper(21302)
trigger5 = (var(0):=67)||1
;
trigger6 = var(10)>=3 && ishelper(21300)
trigger6 = (var(0):=18)||1
trigger7 = var(10)>=3 && ishelper(21301)
trigger7 = (var(0):=36)||1
trigger8 = var(10)>=3 && ishelper(21302)
trigger8 = (var(0):=54)||1
trigger9 = var(10)>=3 && ishelper(21303)
trigger9 = (var(0):=72)||1

[State 21300, AS]
type = angleset
trigger1 = 1
value = -var(0)

[State 21300, BTR]
type = bindtoroot
trigger1 = time = 0
pos = floor(40.0*cos(var(0)*pi/180.0)),-50+floor(40.0*sin(var(0)*pi/180.0))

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

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21302
IgnoreHitPause = 1

[State 21200, CS]
type = changestate
trigger1 = 1
value = 21301

[State 21300, AS]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;--------------------------
; j214 Mail Proj
[Statedef 21301]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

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

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21302
IgnoreHitPause = 1

[State 21101, VelS]
type = velset
trigger1 = var(1)=0; && prevstateno=21300
x = (4.0+(1.0*(var(10)=2))+(2.0*(var(10)>=3)))*cos(var(0)*pi/180.0)
y = (4.0+(1.0*(var(10)=2))+(2.0*(var(10)>=3)))*sin(var(0)*pi/180.0)

[State 21301]
type = velmul
trigger1 = var(1)
trigger1 = vel x > cos(var(0)*pi/180.0)
x = 0.95
[State 21301]
type = velmul
trigger1 = var(1)
trigger1 = vel y > sin(var(0)*pi/180.0)
y = 0.95

[State 21301]
type = velset
trigger1 = vel x < cos(var(0)*pi/180.0)
x = cos(var(0)*pi/180.0)
[State 21301]
type = velset
trigger1 = vel y < sin(var(0)*pi/180.0)
y = sin(var(0)*pi/180.0)

;===============
; HITDEF
;===============
[State AR, count hits]
type = VarAdd
trigger1 = movecontact = 1
var(2) = 1

[State AR, hit again]
type = MoveHitReset
trigger1 = var(10) >= 3 && var(2) < 3 && movecontact >= 7

[State 1211, HitDef]
type = HitDef
trigger1 = movecontact = 0 && movereversed = 0
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 0,6
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = S1,2
guardsound = S2,0
ground.type = High
yaccel = cond(var(10)>=3,0.22,0.5)
p1sprpriority = 5
ground.velocity = cond(var(10)>=3,-0.8,-4.0), cond(var(10)>=3,-3.2,-4.0)
guard.velocity = -4.0
air.velocity = cond(var(10)>=3,-0.8,-4.0), cond(var(10)>=3,-3.2,-4.0)
airguard.velocity = -4.0,-4.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=22+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+16*(var(10)>=3)+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+root,var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 1300

[State 2011, Helper Hit Flag]
type = parentvarset
trigger1 = MoveHit=1
trigger1 = p2stateno != [120,159]
var(35)=2
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
triggerall = var(10) < 3 || var(2) >= 3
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
trigger1 = movereversed || (movecontact && (var(10) < 3 || var(2) >= 3))
trigger2 = var(1)>=15 && var(10)<=1
trigger3 = var(1)>=25 && var(10)=2
trigger4 = var(1) >= 35 + 25 * (var(2) > 0) && var(10)>=3
value = 21302

[State 21100, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 21300, Timer]
type = varadd
trigger1 = 1
var(1) = 1

;---------------------------------------------------------------------------
; Mail Projectile

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[State AR, stay on them while multi-hitting]
type = VelSet
trigger1 = var(10) >= 3 && var(2) > 0
x = 0
y = 0

[Statedef 21302]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
velset = 0,0
facep2 = 0
movehitpersist = 1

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
alpha = 256-floor(256.0*time/10.0),floor(256.0*time/10.0)
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time>=10
value = 999

[State 21200, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; 623ppp/421ppp Teleport
[Statedef 1400]
type    = S
movetype= I
physics = S
velset = 0,0
anim = 1400;+1*(var(10)=2)+2*(var(10)>=3)
poweradd = 0;ceil(20.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1200, STS]
type = statetypeset
trigger1 = statetype != A
statetype = S
physics = S

[State 1200, NHB]
type = nothitby
trigger1 = animelemtime(9)<0
value = SCA,AA,AP,AT

[State 1400, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1400,10
channel = 7

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 21401
ID = 21400
pos = 0,-50
postype = p1  ;p2,front,back,left,right
facing = 1
;vfacing = 1
;bindtime = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(4)=0||animelemtime(6)=0
anim = 21400
ID = 21400
pos = 0,-50
postype = p1  ;p2,front,back,left,right
facing = 1
;vfacing = 1
;bindtime = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 1400, PP]
type = PlayerPush
trigger1 = animelemno(0)=[4,5]
value = 0
ignorehitpause = 1

[State 1400, PA]
type = posadd
trigger1 = animelemtime(5)=0
x = 140*cond(var(10)<=1,-1,1)

[State 0, Turn]
type = Turn
trigger1 = animelemtime(5)=0
trigger1 = p2dist x < 0
ignorehitpause = 1

[State 1900, CS]
type = changestate
trigger1 = animelemtime(10)=0
trigger1 = command="holdback"||command="holdfwd"
value = 1401
ctrl = 0

[State 1900, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 623ppp/421ppp 2nd Teleport
[Statedef 1401]
type    = S
movetype= I
physics = S
velset = 0,0
anim = 1401
poweradd = 0;ceil(20.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1401, VS]
type = varset
trigger1 = time = 0
var(10) = cond(command="holdback",1,2)

[State 1200, STS]
type = statetypeset
trigger1 = statetype != A
statetype = S
physics = S

[State 1200, NHB]
type = nothitby
trigger1 = animelemtime(5)<0
value = SCA,AA,AP,AT

[State 1400, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1400,10
channel = 7

[State 0, Explod]
type = Explod
trigger1 = animelemtime(2)=0||animelemtime(4)=0
anim = 21400
ID = 21400
pos = 0,-50
postype = p1  ;p2,front,back,left,right
facing = 1
;vfacing = 1
;bindtime = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 1400, PP]
type = PlayerPush
trigger1 = animelemno(0)=[2,3]
value = 0
ignorehitpause = 1

[State 1400, PA]
type = posadd
trigger1 = animelemtime(3)=0
x = 140*cond(var(10)<=1,-1,1)

[State 0, Turn]
type = Turn
trigger1 = animelemtime(3)=0
trigger1 = p2dist x < 0
ignorehitpause = 1

[State 1900, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 236p: Telekinesis - Steel Beam
[Statedef 1500]
type    = S
movetype= A
physics = S
velset = 0,0
anim = 1500+1*(var(10)=2)+2*(var(10)>=3)
poweradd = ceil(20.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1XXX, Special Counter]
type = varadd
trigger1 = time = 0
var(3) = 1
persistent = 0
ignorehitpause = 1

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 1500,10

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 1500,11

[State 215, VS]
type = posadd
trigger1 = animelemtime(5)=0
x = 20
[State 215, VS]
type = posadd
trigger1 = animelemtime(14)=0||animelemtime(15)=0
x = -10

[State 1010, Effect]
type =helper
trigger1 = !ishelper
trigger1 = animelemtime(1)=0
helpertype = normal
name = "Beam";Not meltable by jet fuel, Okuu's urban legend confirmed
ID = 21500
pos = -10,-30
postype = p1
stateno = 21500
ownpal = 1
facing = 1
size.xscale = 0.5
size.yscale = 0.5

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)>1
movetype = I
persistent = 0
ignorehitpause = 1

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 236p: Telekinesis - Steel Beam - Flip
[Statedef 1510]
type    = S
movetype= I
physics = S
velset = 0,0
anim = 1510
poweradd = 0;ceil(20.0*fvar(11))
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 1500,11

[State 1000, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 236 Steel Beam

[State AR, free early to chase the pop-up]
type = ChangeState
triggerall = numenemy
trigger1 = time >= 22
trigger1 = enemynear, movetype = H && enemynear, statetype = A
value = 0
ctrl = 1

[Statedef 21500]
type    = A
movetype= I
physics = N
juggle  = 0
anim = 21500
sprpriority = 5
; Var(0) - Timer
; Var(10) - Version (1=L, 2=M, 3=H)

[State 21200, CVS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=60)||1
trigger1 = (var(12):=12)||1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21502
IgnoreHitPause = 1

[State 21500, BTR]
type = bindtoroot
trigger1 = root,stateno=1500
trigger1 = root,animelemtime(4)<0
pos = -10,-20-7*time

[State 21500, BTR]
type = bindtoroot
trigger1 = root,stateno=1500
trigger1 = root,animelemtime(5)=0
pos = -10,cond(var(10)<=1,-70,cond(var(10)=2,-110,-150))

[State 21200, CS]
type = changeanim
trigger1 = anim!=21501
trigger1 = root,stateno=1500
trigger1 = root,animelemtime(5)>=0
value = 21501

[State 21200, CS]
type = changestate
trigger1 = root,stateno=1500
trigger1 = root,animelemtime(5)>=0
value = 21501

[State 21500, Destroyself]
type = destroyself
trigger1 = root,stateno!=1500

[State 21100, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;[State 21100, Timer]
;type = varadd
;trigger1 = 1
;var(0) = 1

;--------------------------
; 236 Steel Beam Proj
[Statedef 21501]
type    = A
movetype= A
physics = N
juggle  = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1010, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1010, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP;,AT
slot = 0
time = -1
Stateno = 21502
IgnoreHitPause = 1

[State 21501, VS]
type = velset
triggerall = var(10) < 3
trigger1 = var(15)=0
x = 12.0
y = 3.0

[State AR, C beam follows their height]
type = VarSet
triggerall = var(10) >= 3 && var(15) = 0 && numenemy
trigger1 = p2dist x > 0
fvar(2) = cond((enemynear, pos y) - 45 < pos y - 6, cond(fvar(2) > -3.0, fvar(2) - 0.25, -3.0), cond((enemynear, pos y) - 45 > pos y + 6, cond(fvar(2) < 4.0, fvar(2) + 0.5, 4.0), fvar(2) * 0.7))

[State AR, C beam flies on, never turns back]
type = VelSet
trigger1 = var(10) >= 3 && var(15) = 0
x = 7.0
y = fvar(2)

[State AR, C beam stays off the floor]
type = PosSet
trigger1 = var(10) >= 3 && var(15) = 0 && pos y > -20
y = -20

[State 21501, VS]
type = velset
trigger1 = var(15)=1
x = 1.0
y = -10.0

[State 21501, VS]
type = veladd
trigger1 = var(15)>1
y = 0.5

;===============
; HITDEF
;===============
[State 1211, HitDef]
type = HitDef
trigger1 = movecontact = 0 && movereversed = 0
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(var(11)*root,fvar(11)),ceil(var(12)*root,fvar(11))
pausetime = 10,10
getpower = ceil(var(11)*1.6*root,fvar(11)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*root,fvar(11)),ceil(var(11)*0.2) ;80% & 20% of base damage
sparkno=s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,0
hitsound = S1,16
guardsound = S2,0
ground.type = High
yaccel = 0.5
p1sprpriority = 5
ground.velocity = cond(var(15),-1.5,-6.0), cond(var(15),-9.0,0.0)
guard.velocity = -6.0
air.velocity = cond(var(15),-1.5,-6.0), cond(var(15),-9.0,-4.0)
airguard.velocity = -6.0,-4.0
p2facing = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=27+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=27+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=22+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=22+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=29+root,var(34))<=1,1,var(32))
fall = cond(var(15),1,0)
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=29+root,var(34))<=1,1,var(32))+10;hitstun+pausetime value
id = 1500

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
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.85
ignorehitpause = 1
persistent = 0

[State 21101, CS]
type = changestate
trigger1 = movecontact||movereversed
trigger2 = frontedgedist < -30
trigger3 = var(10) < 3 && vel y > 0 && pos y >= -(vel y)
trigger4 = var(10) >= 3 && pos y < -300
value = 21502

[State 21500, Flip]
type = angleadd
trigger1 = var(15)
value = -20

[State 21100, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

[State 21100, Flip]
type = varadd
trigger1 = var(15)
var(15) = 1

[State 21100, Flip]
type = varset
trigger1 = root,stateno=1510
trigger1 = var(15)=0
var(15) = 1

;---------------------------------------------------------------------------
; Junk Projectile

[State AR, Doppelganger refill on special hit]
type = ParentVarAdd
trigger1 = movehit = 1
fvar(15) = 80.0
persistent = 0

[Statedef 21502]
type    = A
movetype= I
physics = N
sprpriority=5
ctrl = 0
velset = 0,0
;anim = 21502
facep2 = 0
movehitpersist = 1

[State AR, flip after a hit]
type = VarSet
trigger1 = root, stateno = 1510
trigger1 = movecontact && var(15) = 0 && var(16) = 0
var(16) = 1

[State AR, under them]
type = BindToTarget
triggerall = var(16) = 1
trigger1 = numtarget
pos = 0, -10
postype = foot

[State AR, flipping]
type = VarSet
trigger1 = var(16) = 1
var(15) = 1

[State AR, lighter second hit]
type = VarSet
trigger1 = var(16) = 1
var(11) = 35

[State AR, can hit again]
type = MoveHitReset
trigger1 = var(16) = 1

[State AR, anim]
type = ChangeAnim
trigger1 = var(16) = 1
value = 21501

[State AR, once]
type = VarSet
trigger1 = var(16) = 1
var(16) = 2

[State AR, back out]
type = ChangeState
trigger1 = var(16) = 2 && var(15) = 1 && time >= 0 && root, stateno = 1510 && anim = 21501
value = 21501

[State 21502, CA]
type = changeanim
trigger1 = anim!=21502
trigger1 = movecontact||movereversed
value = 21502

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
alpha = 256-floor(256.0*time/16.0),floor(256.0*time/16.0)
ignorehitpause = 1

[State 21102, Zeeky]
type = changestate
trigger1 = time >= cond(var(15)=0 && root,stateno=1500, 24, 16)
value = 999

[State 21101, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 21200, VS]
type = velset
trigger1 = movecontact||movereversed
x = 4.0
y = -5.0

[State 21200, VS]
type = veladd
trigger1 = time
trigger1 = movecontact||movereversed
y = 0.5

[State 21200, AA]
type = angleadd
trigger1 = movecontact||movereversed
value = -20

[State 21200, AD]
type = angledraw
trigger1 = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; USkill 5A - Doppelganger
[Statedef 1800]
type    = S
movetype = I
physics = S
ctrl = 0
velset = 0,0
anim = 1800;+0*floor(var(7):=0)
poweradd = 0
sprpriority = 0
facep2 = 1
juggle = 0

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 1800,10

[State 215, DoppelGanger]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal ;player
name = "Spark"
ID = 21820
stateno = 21820
pos = 0,-55
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 215, DoppelGanger]
type = Helper
triggerall = animelemtime(3)=0
trigger1 = prevstateno!=1900
trigger1 = (fvar(15):=fvar(15)-500.0)||1 ;AR: one of two charges
trigger1 = (fvar(16):=(5.0/3.0))||1 ;AR: 5 seconds per charge
helpertype = normal ;player
name = "DoppelSumi"
ID = 21800;1410
stateno = 21800
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 1200, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;--------------------------
; Doppelganger Sumi Helper
[Statedef 21800]
type = S
movetype = A
physics = N
anim = 21800
sprpriority = 1

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=70)||1 
trigger1 = (var(12):=0)||1

[State 21800, NHB]
type = nothitby
trigger1 = 1
value = ,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = 1
attr = SCA,AA,AP,AT
slot = 0
stateno = 21810
time = -1
forceair = 0
ignorehitpause = 1

[State 21800, VS]
type = velset
trigger1 = time=0
x = 8.0

[State 21800, Fric]
type = velmul
trigger1 = time
x = 0.95

[State 21800, PP]
type = playerpush
trigger1 = 1
value = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 21800, CS]
type = changestate
trigger1 = time>=25
value = 21801

;--------------------------
; Doppelganger Sumi Helper
[Statedef 21801]
type = S
movetype = A
physics = N
anim = 216;21801
ctrl = 0
sprpriority = 1

[State 21800, NHB]
type = nothitby
trigger1 = 1
value = ,AT
ignorehitpause = 1

[State 21800, Fric]
type = velset
trigger1 = abs(vel x)<1
x = 0

[State 21800, VS]
type = velmul
trigger1 = 1
x = 0.85

[State 21800, PP]
type = playerpush
trigger1 = 1
value = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 215, VS]
type = posadd
trigger1 = animelemtime(5)=0
x = 20
[State 215, VS]
type = posadd
trigger1 = animelemtime(8)=0||animelemtime(9)=0
x = -10

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 215,10
channel = 3

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 215,11
channel = 3

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,2

[State 1010, Effect]
type = helper
trigger1 = animelemtime(1)=0
trigger1 = numhelper(21815)=0
helpertype = normal
name = "Sign"
ID = 21815
pos = -40,-40
postype = p1
stateno = 20215
ownpal = 1
facing = 1



[State 230, 2]
type = HitDef
trigger1 = !movecontact && !movereversed
trigger1 = animelemno(0)=6
attr = S, SA
animtype  = Hard
damage    = ceil(var(11)*root,fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*root,fvar(11))
hitflag = MAF
guardflag = MA
priority = 4,hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-60
hitsound   = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = cond((var(32):=22+root,var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+root,var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+root,var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+root,var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+root,var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+root,var(34))<=1,1,var(32))+10;hitstun+pausetime value
ground.velocity = -10.0,-8.0
air.velocity = -10.0,-8.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
getpower = ceil(var(11)*1.6*root,fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*root,fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 1800
p2stateno = cond(root,sysvar(4)=0,260,-1)
p2getp1state = cond(root,sysvar(4)=0,1,0)

[State 2011, Helper Hit Flag]
type = parentvarset
trigger1 = MoveHit=1
trigger1 = p2stateno != [120,159]
var(35)=2
ignorehitpause = 1
persistent = 0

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
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.85
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(7) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 21800, CS]
type = changestate
trigger1 = animtime=0
value = 21802

;--------------------------
; Doppelganger Sumi Helper
[Statedef 21802]
type = S
movetype = I
physics = N
anim = 0
ctrl = 0
sprpriority = 0

[State 21800, NHB]
type = nothitby
trigger1 = 1
value = SCA,AP,AP,AT
ignorehitpause = 1

[State 21800, PP]
type = playerpush
trigger1 = 1
value = 0

[State 21802, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/10.0),floor(256.0*time/10.0)
ignorehitpause = 1

[State 21502, Variable On Switch]
type = null   ;AR: the gauge keeps filling while the double is out
trigger1 = time = 10
fvar(15) = 0

[State 21802, Destroyself]
type = Destroyself
trigger1 = time>=10

;--------------------------
; Doppelganger Sumi Helper - Hit
[Statedef 21810]
type = S
movetype = H
physics = S
anim = 5002
sprpriority = 1

[State 21800, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21800, PP]
type = playerpush
trigger1 = 1
value = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

;HITSTATE CONTROLLERS
[State 5000, 1] ;Anim for HIT_LIGHT to HIT_HARD
type = ChangeAnim
trigger1 = Time = 0
;trigger1 = GetHitVar(animtype) != [3,5]
value = ifelse((GetHitVar(groundtype) = 1),5002,5012)

[State 5000, 4] ;Freeze anim
type = ChangeAnim
trigger1 = Time > 0
value = anim

[State 5000, 6]
type = ChangeState
trigger1 = HitShakeOver
value = 21811


;---------------------------------------------------------------------------
; Doppel Sumi Stand get-hit (knocked back)
[Statedef 21811]
type    = S
movetype= H
physics = S

[State 21800, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21800, PP]
type = playerpush
trigger1 = 1
value = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 5001, 1]
type = HitVelSet
trigger1 = Time = 0
x = 1

[State 5001, 2]
type = ChangeAnim
trigger1 = AnimTime = 0
value = 5007 + (GetHitVar(groundtype)=2)*10

[State 5001, 3] ;Stop sliding back
type = VelMul
trigger1 = Time >= GetHitVar(slidetime)
x = .6

[State 5001, 4]
type = VelSet
trigger1 = HitOver
x = 0

[State 5001, 5]
type = DefenceMulSet
trigger1 = HitOver
value = 1

[State 5001, 6]
type = ChangeState
trigger1 = HitOver
value = 21802
ctrl = 0


;---------------------------------------------------------------------------
; Spark FX
[Statedef 21820]
type    = A
movetype= I
physics = N
velset = 0,0
ctrl = 0
anim = 21820
sprpriority = 5
;================
; Variable Usage
;================
; Var(0) - Timer (replacement for time trigger)
; Var(1) - Rotation angle
; Var(2) - Hit cooldown (<0 in cooldown, >=0 able to hit)
; Var(11) - Hit damage
; Var(12) - Chip damage
; Var(19) - Copy of Root's var(19), used for determining if activated during Spell Overdrive
; fvar(0) - Scaling multiplier

[State 22000, AngleSet]
type = varset
trigger1 = var(0)%5=0
var(1) = floor(360.0*random/1000.0)

[State 22000, ScaleSet]
type = varset
trigger1 = var(0)%5=0
fvar(0) = 0.6+0.3*floor(11.0*random/1000.0)/10.0

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/10.0),256
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, SPR]
type = sprPriority
trigger1 = 1
value = 5
ignorehitpause = 1

[State 22000, CS]
type = destroyself
trigger1 = time>=10

[State 24000, Scale]
type = angledraw
trigger1 = 1
value = var(1)
scale = fvar(0)*(0.95+0.5*(var(0)%2=1))*(1.0+(0.1*time)),fvar(0)*(0.95+0.5*(var(0)%2=1))*(1.0+(0.1*time))
ignorehitpause = 1

[State 22000, Timer]
type = varadd
trigger1 = 1
var(0) = 1

[State 22000, Increment Cooldown]
type = varadd
trigger1 = 1;var(2)<0
var(2) = 1

;--------------------------
; Doppelganger Gauge Helper
[Statedef 31800]
type = S
movetype = I
physics = N
anim = 1998

[State 21000, VS]
type = varset
trigger1 = var(53)!=(root,var(53))
var(53)=root,var(53)

;Kanako Gauge Handling
;See Kanako Helper in State 215 for example on how to use
[State -2, VS]
type = parentvarset
trigger1 = root,fvar(15)>1000.0
fvar(15)=1000.0
ignorehitpause = 1

[State -2, VA]
type = parentvaradd
trigger1 = root,fvar(15)<1000.0 && root,fvar(15)>=0
fvar(15) = root,fvar(16)
ignorehitpause = 1

;[State -2, VA]
;type = parentvaradd
;trigger1 = root,fvar(21)<0.0
;fvar(21) = 1.0
;ignorehitpause = 1

[State Kanako]
type = VarSet
trigger1 = Time = 0
fvar(15) = root,fvar(15)

[State 21000, Explod]
type = explod
triggerall = 0   ;AR: shown on the lifebar
trigger1 = numexplod(31800)=0
anim = 31800
id = 31800
scale = 0.5,0.5
pos = 16*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),204-160
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 4
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

;==============
;Doppel Sumi Port Portion
;==============
[State 21000, Explod]
type = explod
triggerall = 0   ;AR: shown on the lifebar
trigger1 = numexplod(31801)=0
;trigger1 = root,fvar(15)>=1000.0
anim = 31801
id = 31801
scale = 0.5,0.5
pos = 18*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),204-160
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 0
removeongethit = 0

[State 21000, Explod]
type = explod
triggerall = 0   ;AR: shown on the lifebar
trigger1 = numexplod(31811)=0
;trigger1 = root,fvar(15)>=1000.0
anim = 30001
id = 31811
scale = 0.5,0.5;0.5*0.72151,0.5
pos = 16*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),204-160
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 21000, Remove X]
type = removeexplod
trigger1 = numexplod(31812)
trigger1 = root,fvar(15)>=1000.0
id = 31812

[State 21000, Explod]
type = explod
triggerall = 0   ;AR: shown on the lifebar
trigger1 = numexplod(31812)=0
trigger1 = root,fvar(15)<1000.0
anim = 31802
id = 31812
scale = 0.5,0.5
pos = 36*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),204-160
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 6
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1;numexplod(30012)=1
ID = 31811;2
scale = 0.5*ifelse(root,fvar(15)<0,0.0,(root,fvar(15)/1000.0)),0.5
anim = ifelse((root,fvar(15)<1000.0),30002+4*(teamside!=1),30001+4*(teamside!=1))
pos = 16*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),204-160
postype = left
ignorehitpause =1

[State 31800, PFX]
type = palfx
trigger1 = root,fvar(15)<1000
time = 1
color = 0

;--------------------
[State Sumireko]
type = VarSet
trigger1 = 1
fvar(15) = root,fvar(15)

;---------------------------------------------------------------------------
; Guard Cancel
[Statedef 1900]
type    = U;S
movetype= A
physics = N;S
velset = 0,0
;anim = 1900
poweradd = 0;-1000
ctrl = 0
sprpriority = 1
;facep2 = 1

[State -2, Counterhit Explod]
type = Explod
trigger1 = time = 0
anim = 7920+1*(teamside!=1)
ID = 7900+1*(numexplod(7900)>0)
pos = ifelse(teamside=1,0,320),(20*numexplod(7900))+80;120
postype = left
facing = 1
vfacing = 1
bindtime = -1
removetime = -2
pausemovetime = 65535
supermovetime = 65535
sprpriority = 999
scale = 0.6,0.6
ontop = 1
ownpal = 1
ignorehitpause = 1
persistent = 0

[State 210, Fufufu]
type = null;playsnd
trigger1 = time = 0
value = 1000,0
channel = 0

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 30
;ignorehitpause = 
;persistent = 

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 21900+2*(var(52)=2);1999
stateno = 21900;1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

;[State 1900, Decrease Spirit]
;type = varadd
;trigger1 = time = 0
;var(54) = -floor(lifemax*0.9*0.25)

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

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 20;0
anim = -1
sound = S4,3
p2defmul = 1
poweradd = 0;-1000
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
anim = 2999+2000*ishelper(21902)
velset = 0,0
sprpriority = 3;-1

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

;[State 700, AD]
;type = angledraw
;trigger1 = 1
;value = 3.0*time*ifelse(ishelper(999),2.0,1.0)
;scale = ifelse(ishelper(999),0.35,0.7)+(time*ifelse(ishelper(999),0.2,0.1)),ifelse(ishelper(999),0.35,0.7)+(time*ifelse(ishelper(999),0.2,0.1))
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
scale = (0.5+0.15*var(0))*0.75,(0.5+0.15*var(0))*0.75

;[State 21900, Bomb Type A]
;type = palfx
;trigger1 = ishelper(21900)
;add = 256,0,0
;mul = 256,0,0
;time = -1
;ignorehitpause = 1

;[State 21900, Bomb Type B]
;type = palfx
;trigger1 = ishelper(21901)
;add = 0,256,0
;mul = 0,256,0
;time = -1
;ignorehitpause = 1

;[State 21900, Bomb Type C]
;type = palfx
;trigger1 = ishelper(21902)
;add = 256,256,0
;mul = 256,256,0
;time = -1
;ignorehitpause = 1

[State 700, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-ifelse(time<30,0,floor(256.0*(time-30)/40.0)),256

[State 700, Zeeky]
type = destroyself
trigger1 = time >= 70

;---------------------------------------------------------------------------
; Dash Cancel
[Statedef 1910]
type    = U;S
movetype= A
physics = N;S
velset = 0,0
;anim = 1900
poweradd = 0
ctrl = 0
sprpriority = 1
;facep2 = 1

[State -2, Counterhit Explod]
type = Explod
trigger1 = time = 0
anim = 7930+1*(teamside!=1)
ID = 7900+1*(numexplod(7900)>0)
pos = ifelse(teamside=1,0,320),(20*numexplod(7900))+80;120
postype = left
facing = 1
vfacing = 1
bindtime = -1
removetime = -2
pausemovetime = 65535
supermovetime = 65535
sprpriority = 999
scale = 0.6,0.6
ontop = 1
ownpal = 1
ignorehitpause = 1
persistent = 0

[State 210, Fufufu]
type = NULL;playsnd
trigger1 = time = 0
value = 1000,0
channel = 0

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 21902;1999
stateno = 21910;1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 0
supermovetime = 0

[State 1900, Decrease Spirit]
type = varadd
trigger1 = time = 0
var(54) = -floor(lifemax*0.9*0.5);cond(var(57)>0,floor(lifemax*0.9*0.333),floor(lifemax*0.9*0.5))

[State 1910, PSND]
type = playsnd
trigger1 = time=0
value = 4,3

[State 1900, CS]
type = changestate
trigger1 = 1
value = 100+10*(statetype=A)

;-----------------------
; Dash Cancel Use Effect
[Statedef 21910]
anim = 21910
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
type = varset
trigger1 = time = 0
var(0) = 8

[State 1999, Varadd]
type = varadd
trigger1 = animelemno(0)=1
var(0) = -1

[State 1999, Varadd]
type = varset
trigger1 = animelemtime(2)=0
var(0) = 0

[State 1999, Varadd]
type = varadd
trigger1 = animelemno(0)=2
var(0) = 1

[State 1999, Angledraw]
type = angledraw
trigger1 = 1
scale = (0.3*var(0))*0.75,(0.3*var(0))*0.75

[State 700, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-ifelse(animelemno(0)=1,0,floor(256.0*animelemtime(2)/20.0)),256
ignorehitpause = 1

[State 700, Zeeky]
type = destroyself
trigger1 = time >= 28

;---------------------------------------------------------------------------
; Bomb (Type-A)
[Statedef 1920]
type    = S
movetype= A
physics = S
velset = 0,0
anim = 1920
poweradd = 0
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1920, Strike Invuln]
type = nothitby
trigger1 = time=0
time = 48
value = ,AA,AP
ignorehitpause = 1

[State 1900, Decrease Spirit]
type = varset
trigger1 = time = 0
var(54) = 0;-floor(lifemax*0.9*0.333)

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "Bomb_FX"
id = 21920
stateno = 21920
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "Bomb_FX"
id = 21921
stateno = 21920
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "Bomb_FX"
id = 21922
stateno = 21920
pos = 0,-50
postype = p1
ownpal = 1
facing = 1

[State 1910, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1920,10

[State 210, 1st Hitdef]
type = HitDef
triggerall = movecontact=0&&movereversed=0
trigger1 = animelemno(0)=[4,5]
attr = S,SA
animtype  = Hard
priority = 4,hit
damage    = 0,0
Hitflag = MAF
guardflag = MA
pausetime = 6,6
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -30,-50
hitsound   = s1,2
guardsound = s2,0
ground.type = High
air.type = low
ground.velocity = -8.5,-6.5
guard.velocity = -8.5
air.velocity = -8.5,-6.5
airguard.velocity = -4.5,-6.5
getpower = 1000,40
givepower = ceil(80.0*fvar(11)*ifelse(var(42),1.25,1.0)),20
yaccel = 0.5
ground.slidetime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
forcestand = 1
id = 1900

[State 1900, Increase Spirit]
type = varset
trigger1 = movehit
var(54) = floor(lifemax*0.9*0.25)
persistent=0
ignorehitpause = 1

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(6) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit;=1
fvar(10) = fvar(10)*0.75
ignorehitpause = 1
persistent = 0

[State 1900, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;-----------------------
; Bomb Effect
[Statedef 21920]
anim = 21920
velset = 0,0
sprpriority = 5

[State 1999, Angleset]
type = angleadd
trigger1 = 1
value = -10

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 1999, Varadd]
type = varadd
trigger1 = time <= 20
var(0) = 1

[State 21920, AD]
type = angledraw
trigger1 = 1
value = cond(ishelper(21920),0,cond(ishelper(21921),45,-45))
scale = 0.75*(time*0.3) , 0.35*(time*0.3)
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

;---------------------------------------------------------------------------
; Crush Attack (Type-A)
[Statedef 1940]
type    = S
movetype= A
physics = S
velset = 0,0
anim = 1940
poweradd = -500
ctrl = 0
sprpriority = 1
facep2 = 1
juggle = 0

[State 1910, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 1940,10

[State 0, Explod]
type = Explod
trigger1 = animelemtime(1)=0
anim = 21940
ID = 21940
pos = -40,-112
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 0
ownpal = 1
;pausemovetime = var(36)
removeongethit = 1
ignorehitpause = 1

[State 1010, Effect]
type = helper
triggerall = !ishelper
trigger1 = animelemtime(1)=0
trigger1 = numhelper(21940)=0
helpertype = normal
name = "Sign"
ID = 21940
pos = -40,-40
postype = p1
stateno = 20215
ownpal = 1
facing = 1

[State 215, VS]
type = posadd
trigger1 = animelemtime(5)=0
x = 20
[State 215, VS]
type = posadd
trigger1 = animelemtime(8)=0||animelemtime(9)=0
x = -10

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 215,10
channel = 3

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 215,11
channel = 3

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,2

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=80)||1 ;80
trigger1 = (var(12):=0+16*(var(52)=1))||1

[State 210, 1st Hitdef]
type = HitDef
triggerall = movecontact=0&&movereversed=0
trigger1 = animelemno(0)=6
attr = S,SA
animtype  = Hard
priority = 4,hit
damage = ceil(var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
Hitflag = MAF
guardflag = MA
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8020+(random%2);S8030
sparkxy = -20,-60
hitsound   = s1,11;3
guardsound = s3,1
ground.type = High
air.type = low
ground.velocity = -6.5,-6.5
guard.velocity = -6.5
air.velocity = -6.5,-6.5
airguard.velocity = -6.5,-6.5
getpower = 0,0
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
yaccel = 0.5
ground.slidetime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=32+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
forcestand = 1
id = 1940

[State -2, Counterhit Explod]
type = Explod
triggerall = numenemy
triggerall = numtarget(1940)
triggerall = target(1940),stateno = [120,155]
triggerall = target(1940),stateno != [7940,7943]
trigger1 = moveguarded
anim = 7910+1*(teamside!=1)
ID = 7900+1*(numexplod(7900)>0)
pos = ifelse(teamside=1,0,320),(20*numexplod(7900))+80;120
postype = left
facing = 1
vfacing = 1
bindtime = -1
removetime = -2
pausemovetime = 65535
supermovetime = 65535
sprpriority = 999
scale = 0.6,0.6
ontop = 1
ownpal = 1
ignorehitpause = 1
persistent = 0

[State 1940, PSND]
type = playsnd
trigger1 = moveguarded
value = 2,1
ignorehitpause = 1
persistent = 0

[State 1940, Guard Crush]
type = targetstate
trigger1 = moveguarded=1
trigger1 = numtarget(1940)
trigger1 = target(1940),stateno = [120,155]
trigger1 = target(1940),stateno != [7940,7943]
id = 1940
value = 7940
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(7) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 200, Damage Dampen]
type = varset
trigger1 = movecontact;=1
fvar(10) = fvar(10)*0.75
ignorehitpause = 1
persistent = 0

[State 1900, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;-------------------------
; Guard Crush
[Statedef 7940]
type    = U
movetype = H
physics = N
sprpriority = 0
velset = 0,0

[State 7940, CS]
type = changestate
trigger1 = statetype = A
value = 7942

[State 7940, STS]
type = statetypeset
trigger1 = time = 0
statetype = S
physics = S

[State 7940, CA]
type = changeanim
trigger1 = 1;time = 0
value = 5300

[State 7940, CS]
type = changestate
trigger1 = hitshakeover=1
trigger2 = time > 60
value = 7941

;-------------------------
; Guard Crush
[Statedef 7941]
type    = S
movetype = H
physics = S

[State 7941, HVS]
type = hitvelset
trigger1 = time = 0
x = 1

[State 7941, CS]
type = selfstate
trigger1 = time>50
value = 0
ctrl = 1

;-------------------------
; Guard Crush - Air
[Statedef 7942]
type    = A
movetype = H
physics = N
sprpriority = 0
velset = 0,0

[State 7940, CA]
type = changeanim
trigger1 = 1;time = 0
value = 5030

[State 7940, CS]
type = changestate
trigger1 = hitshakeover=1
trigger2 = time > 60
value = 7943

;-------------------------
; Guard Crush - Air
[Statedef 7943]
type    = A
movetype = H
physics = N
sprpriority = 0
velset = -2.0,-6.0

[State 7940, CA]
type = changeanim
trigger1 = time = 0
value = 5050

[State 7940, Grav]
type = veladd
trigger1 = time
y = 0.2

[State 7940, CS]
type = selfstate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 5100