;---------------------------------------------------------------------------
; 5x
[Statedef 200]
type    = S                      ;State-type: S-stand, C-crouch, A-air, L-liedown
movetype= A                      ;Move-type: A-attack, I-idle, H-gethit
physics = S                      ;Physics: S-stand, C-crouch, A-air
;velset = 0,0                     ;Set velocity (x,y) (Def: no change)
ctrl = 0                         ;Set ctrl (Def: no change)
anim = 200
sprpriority = 1                  ;Set p1's sprite layering priority to 2 (in front)
facep2 = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=15)||1 
trigger1 = (var(12):=0+3*(var(52)=1))||1

[State 200, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0||animelemtime(5)=0
value = 200, 0
channel = 0

[State 200, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0||animelemtime(5)=0
value = 200, 10


[State 200, MHR]
type = movehitreset
trigger1 = animelemtime(6)=0

[State 200, 1]
type = HitDef
trigger1 = animelemno(0)=3||animelemno(0)=6
trigger1 = movecontact = 0 && movereversed = 0
attr = S, NA                     ;Attribute: Standing, Normal Attack
damage = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4, Hit
pausetime = 6,6                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.velocity = -3.5             ;Velocity at which opponent is pushed
air.type = Low                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -3.5,-4.5           ;X-velocity at which opponent is pushed,
;Y-velocity at which opponent is pushed
yaccel = 0.5
ground.slidetime = cond((var(32):=14+2*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=14+2*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=12+2*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=12+2*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=16+2*(var(42)!=0)+var(34))<=1,1,var(32))
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4) ;160% & 40% of base damage
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2) ;80% & 20% of base damage
p2facing = 1
ground.cornerpush.veloff = 0
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=16+2*(var(42)!=0)+var(34))<=1,1,var(32))+6;hitstun+pausetime value
id = 555

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = animelemtime(3)>=0 && animelemtime(4)<1
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15)) ;60% & 15% of base damage
persistent=0
ignorehitpause = 1
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = animelemtime(6)>=1 && animelemtime(7)<1
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15)) ;60% & 15% of base damage
persistent=0
ignorehitpause = 1

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(7) = 0
trigger2 = animelemtime(6)>=1 && animelemtime(7)<1
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
trigger1 = animelemtime(3)>=0 && animelemtime(4)<1
fvar(10) = fvar(10)*0.974
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movehit
trigger1 = animelemtime(6)>=1 && animelemtime(7)<1
fvar(10) = fvar(10)*0.974
ignorehitpause = 1
persistent = 0

[State 210, JUMP CANCEL]
type = changestate
trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 200, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 5y
[Statedef 210]
type    = S
movetype= A
physics = S
ctrl = 0
sprpriority = 1
anim = 210
facep2 = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=45)||1 
trigger1 = (var(12):=0+9*(var(52)=1))||1

[State 210, VS]
type = velset
trigger1 = animelemno(0)=[4,7]
x = 5.0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,1

[State 210, 2]
type = HitDef
triggerall = !movecontact && !movereversed
trigger1 = animelemno(0)=[4,5]
attr = S, NA
animtype  = Medium
priority = 4,Hit
damage = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
hitflag = MAF
guardflag = M
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -15,-50
hitsound   = s1,1
guardsound = s2,0
ground.type = High
ground.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=15+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=15+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=20+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.velocity = -5.0
guard.velocity = -5.0
air.velocity = -5.0,-5.0
airguard.velocity = -5.0,-5.0
air.type = High
yaccel = 0.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
fall = 0
fall.recover = 1
fall.recovertime = cond((var(32):=20+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4) ;160%/40%
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2) ;80%/20%
p2facing = 1
id = 555

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15)) ;60%/15%
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.90
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(6) = 0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 210, JUMP CANCEL]
type = changestate
trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 210, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 6y
[Statedef 215]
type    = S
movetype= A
physics = S
ctrl = 0
anim = 215+1*(prevstateno=200||prevstateno=210||prevstateno=220||prevstateno=400||prevstateno=410||prevstateno=420)
sprpriority = 1
facep2 = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=70)||1 
trigger1 = (var(12):=0+14*(var(52)=1))||1

[State 1010, Effect]
type = helper
triggerall = !ishelper
trigger1 = animelemtime(1)=0
trigger1 = numhelper(20215)=0
helpertype = normal
name = "Sign"
ID = 20215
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

[State 230, 2]
type = HitDef
trigger1 = !movecontact && !movereversed
trigger1 = !(prevstateno=200||prevstateno=210||prevstateno=220||prevstateno=400||prevstateno=410||prevstateno=420)
trigger1 = animelemno(0)=6
attr = S, NA
animtype  = Hard
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
hitflag = MAF
guardflag = H
priority = 4,hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-60
hitsound   = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
ground.velocity = -10.0,-6.0
air.velocity = -10.0,-6.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 555
[State 230, 2]
type = HitDef
trigger1 = !movecontact && !movereversed
trigger1 = (prevstateno=200||prevstateno=210||prevstateno=220||prevstateno=400||prevstateno=410||prevstateno=420)
trigger1 = animelemno(0)=6
attr = S, NA
animtype  = Hard
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
hitflag = MAF
guardflag = M
priority = 4,hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-60
hitsound   = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
ground.velocity = -10.0,-6.0
air.velocity = -10.0,-6.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 555

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(7) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 210, JUMP CANCEL]
type = changestate
trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 230, 3]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 6y Sign
[Statedef 20215]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 20215
ctrl = 0
sprpriority = 5

[State 621, CA]
type = changeanim
trigger1 = parent,hitpausetime
value = anim
elem = animelemno((var(0)-animelemtime(1)));animelemno(-1)

;VARIABLE USAGE
;Var(0) - Timer
;FVar(0) - X Bind
;FVar(1) - Y Bind

[State 20220, BindPos]
type = null
trigger1 = time=0
trigger1 = (fvar(0):=-40.0)||1
trigger1 = (fvar(1):=-40.0)||1
trigger2 = var(0)=1
trigger2 = (fvar(1):=-48.0)||1 ;+8
trigger3 = var(0)=2
trigger3 = (fvar(1):=-56.0)||1
trigger4 = var(0)=3
trigger4 = (fvar(1):=-64.0)||1
trigger5 = var(0)=4
trigger5 = (fvar(1):=-72.0)||1
trigger6 = var(0)=5
trigger6 = (fvar(1):=-80.0)||1
trigger7 = var(0)=6
trigger7 = (fvar(1):=-88.0)||1
trigger8 = var(0)=7
trigger8 = (fvar(1):=-96.0)||1
trigger9 = var(0)=8
trigger9 = (fvar(1):=-104.0)||1
trigger10 = ((parent,stateno=215)||(parent,stateno=1940)||(parent,stateno=21801)) && (parent,animelemno(0)=3)
trigger10 = (fvar(0):=-40.0)||1
trigger10 = (fvar(1):=-112.0)||1
trigger11 = ((parent,stateno=215)||(parent,stateno=1940)||(parent,stateno=21801)) && (parent,animelemno(0)=[4,6])
trigger11 = (fvar(0):=-40.0+22*(parent,animelemtime(4)))||1 ;+22
trigger11 = (fvar(1):=-112.0+9*(parent,animelemtime(4)))||1 ;+9

[State 21100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21100, BTR]
type = bindtoparent;root
trigger1 = ((parent,stateno=215)||(parent,stateno=1940)||(parent,stateno=21801)) && (parent,animelemno(0)<7)
pos = floor(fvar(0)),floor(fvar(1))
ignorehitpause = 1

[State 20215, CS]
type = changestate
trigger1 = ((parent,stateno=215)||(parent,stateno=1940)||(parent,stateno=21801)) && (parent,animelemno(0)>=7)
value = 20216

[State 21100, Zeeky]
type = destroyself
trigger1 = ishelper(20215)
trigger1 = (root,stateno != 215) || (var(0)>=60)
trigger2 = ishelper(21940)
trigger2 = (root,stateno != 1940) || (var(0)>=60)
trigger3 = ishelper(21815)
trigger3 = (parent,stateno != 21801) || (var(0)>=60)

[State 20220, AD]
type = angledraw
trigger1 = 1
;value = fvar(1)*cond(ishelper(20221),-1,1)
scale = 0.4,0.4
ignorehitpause = 1

[State 20220, Timer]
type = varadd
trigger1 = !(parent,hitpausetime)
var(0) = 1

;---------------------------------------------------------------------------
; 6y Sign
[Statedef 20216]
type    = A
movetype= I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5

[State 621, CA]
type = changeanim
trigger1 = parent,hitpausetime
value = anim
elem = animelemno((var(0)-animelemtime(1)));animelemno(-1)

;VARIABLE USAGE
;Var(0) - Timer
;FVar(0) - X Bind
;FVar(1) - Y Bind

[State 21100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 20216, VS]
type = velset
trigger1 = time = 0
x = 7.3
y = 3.0

[State 20216, VS]
type = velmul
trigger1 = time
x = 0.8
y = 0.8

[State 0, Trans]
type = Trans
trigger1 = time>=8
trans = addalpha
alpha = 256-floor(256.0*(time-8)/8.0),floor(256.0*(time-8)/8.0)
ignorehitpause = 1

[State 21100, Zeeky]
type = destroyself
trigger1 = ishelper(20215)
trigger1 = (root,stateno != 215)
trigger2 = ishelper(21940)
trigger2 = (root,stateno != 1940)
trigger3 = ishelper(21815)
trigger3 = (parent,stateno != 21801)
trigger4 = time>=16

[State 20220, AD]
type = angledraw
trigger1 = 1
;value = fvar(1)*cond(ishelper(20221),-1,1)
scale = 0.4,0.4
ignorehitpause = 1

[State 20220, Timer]
type = varadd
trigger1 = !(parent,hitpausetime)
var(0) = 1

;---------------------------------------------------------------------------
; 5z
[Statedef 220]
type    = S
movetype= A
physics = S
ctrl = 0
anim = 220
sprpriority = 1
facep2 = 1
juggle = 0

[State 1010, Effect]
type = helper
triggerall = !ishelper
trigger1 = animelemtime(2)=0
trigger1 = numhelper(20220)=0
helpertype = normal
name = "Concrete"
ID = 20220
pos = 0,0
postype = p1
stateno = 20220
ownpal = 1
facing = 1
[State 1010, Effect]
type = helper
triggerall = !ishelper
trigger1 = animelemtime(2)=0
trigger1 = numhelper(20221)=0
helpertype = normal
name = "Concrete"
ID = 20221
pos = 0,0
postype = p1
stateno = 20220
ownpal = 1
facing = 1

[State 1010, Effect]
type = helper
triggerall = !ishelper
trigger1 = animelemtime(7)=0
helpertype = normal
name = "Collide"
ID = 20222
pos = 0,-130
postype = p1
stateno = 20221
ownpal = 1
facing = 1
;pausemovetime = 9999999999
;supermovetime = 9999999999

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=30)||1 ;80
trigger1 = (var(12):=0+6*(var(52)=1))||1

[State 1300, Damage Calc]
type = null
triggerall = animelemtime(7)=0
trigger1 = (var(11):=60)||1 ;80
trigger1 = (var(12):=0+11*(var(52)=1))||1


[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 220,10
[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(7)=0
value = 220,11

[State 220, Shake]
type = EnvShake
trigger1 = animelemtime(7)=0
time = 20
freq = 120
ampl = 2
phase = 0
ignorehitpause = 1

[State 200, MHR]
type = movehitreset
trigger1 = animelemtime(7)=0

[State 230, 2]
type = HitDef
trigger1 = !movecontact && !movereversed
trigger1 = animelemno(0)=5||animelemno(0)=7
attr = S, NA
animtype  = Hard
damage = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
hitflag = MAF
guardflag = M
priority = 4,hit
pausetime = 8,8
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-20-80*(animelemno(0)>=7)
hitsound   = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = cond((var(32):=22+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+20+3*(var(42)!=0)+var(34))<=1,1,var(32))+8;hitstun+pausetime value
ground.velocity = -0.0-2.0*(animelemno(0)>=7),-8.0+1.0*(animelemno(0)>=7)
air.velocity = -0.0-2.0*(animelemno(0)>=7),-8.0+1.0*(animelemno(0)>=7)
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 555
numhits = 1+1*(animelemno(0)>=7)

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = animelemtime(5)>=0 && animelemtime(6)<1
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = animelemtime(7)>=1 && animelemtime(8)<1
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
trigger1 = animelemtime(5)>=0 && animelemtime(6)<1
fvar(10) = fvar(10)*0.91
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movehit
trigger1 = animelemtime(7)>=1 && animelemtime(8)<1
fvar(10) = fvar(10)*0.91
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(8)>=0
trigger2 = animelemtime(7)>=1 && animelemtime(8)<1
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 210, JUMP CANCEL]
type = changestate
;trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 230, 3]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 5z Concrete
[Statedef 20220]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 20220+1*ishelper(20221)+0*floor(var(0):=1)
ctrl = 0
sprpriority = 4

;VARIABLE USAGE
;Var(0) - Timer
;FVar(1) - Angle
;FVar(2) - X Bind
;FVar(3) - Y Bind

[State 20220, BindPos]
type = null
trigger1 = time=0
trigger1 = (fvar(2):=-25.0)||1
trigger1 = (fvar(3):=-20.0)||1
trigger2 = var(0)=2
trigger2 = (fvar(2):=-30.0)||1
trigger3 = var(0)=3
trigger3 = (fvar(2):=-34.0)||1
trigger4 = var(0)=4
trigger4 = (fvar(2):=-37.0)||1
trigger5 = var(0)=5
trigger5 = (fvar(2):=-39.0)||1
trigger6 = var(0)=6
trigger6 = (fvar(2):=-40.0)||1
trigger7 = var(0)=7
trigger7 = (fvar(2):=-41.0)||1
trigger8 = var(0)=8
trigger8 = (fvar(2):=-42.0)||1
trigger9 = var(0)=9
trigger9 = (fvar(2):=-43.0)||1
trigger10 = var(0)=10
trigger10 = (fvar(2):=-44.0)||1
trigger11 = var(0)=11
trigger11 = (fvar(2):=-45.0)||1
trigger12 = var(0)=12
trigger12 = (fvar(2):=-46.0)||1
trigger13 = var(0)=13
trigger13 = (fvar(2):=-47.0)||1
trigger14 = var(0)=15
trigger14 = (fvar(2):=-45.0)||1 ;Base 10, Radius: 37, duration: 5f, cos(18)->0.950157, x = 20
trigger14 = (fvar(3):=-44.0)||1 ;Base 20, Distance: 100, Radius: 80, sin(18)*r = 24.7 + 20
trigger15 = var(0)=16
trigger15 = (fvar(2):=-39.0)||1 ;Base 10, Radius: 37, duration: 5f, cos(36)*r
trigger15 = (fvar(3):=-67.0)||1 ;Base 20, Distance: 100, Radius: 80, sin(36)*r
trigger16 = var(0)=17
trigger16 = (fvar(2):=-31.0)||1 ;Base 10, Radius: 37, duration: 5f, cos(54)*r
trigger16 = (fvar(3):=-84.0)||1 ;Base 20, Distance: 100, Radius: 80, sin(54)*r
trigger17 = var(0)=18
trigger17 = (fvar(2):=-21.0)||1 ;Base 10, Radius: 37, duration: 5f, cos(72)*r
trigger17 = (fvar(3):=-96.0)||1 ;Base 20, Distance: 100, Radius: 80, sin(72)*r
trigger18 = var(0)=19
trigger18 = (fvar(2):=-10.0)||1 ;Base 10, Radius: 37, duration: 5f, cos(72)*r
trigger18 = (fvar(3):=-100.0)||1 ;Base 20, Distance: 100, Radius: 80, sin(72)*r

[State 20220, INIT Angle]
type = varset
trigger1 = time = 0
fvar(1) = -80

[State 20220, INIT Angle]
type = varadd
trigger1 = var(0)=[2,9]
fvar(1) = 10

[State 20220, INIT Angle]
type = varset
trigger1 = var(0)=10
fvar(1) = 0

[State 20220, INIT Angle]
type = varadd
trigger1 = var(0)=[16,19]
fvar(1) = -22.5

[State 20220, INIT Angle]
type = varset
trigger1 = var(0)=20
fvar(1) = -90

[State 21100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21100, BTR]
type = bindtoroot
trigger1 = 1
pos = floor(fvar(2))*cond(ishelper(20221),-1,1),floor(fvar(3))
ignorehitpause = 1

[State 21100, Zeeky]
type = destroyself
trigger1 = root,stateno != 220
trigger2 = root,stateno = 220
trigger2 = root,animelemtime(12)>=0
trigger3 = var(0)>=37

[State 0, Trans]
type = Trans
trigger1 = var(0)>=28
trans = addalpha
alpha = 256-floor(256.0*(var(0)-28)/10.0),floor(256.0*(var(0)-28)/10.0)
ignorehitpause = 1

[State 20220, AD]
type = angledraw
trigger1 = 1
value = fvar(1)*cond(ishelper(20221),-1,1)
scale = 0.5,0.5
ignorehitpause = 1

[State 20220, Timer]
type = varadd
trigger1 = !(root,hitpausetime)
var(0) = 1

;-----------------------
; Keystone Collide
[Statedef 20221]
type = A
movetype = I
physics = N
anim = 20222
sprpriority = 5
velset = 0,0

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
time = -1
ignorehitpause = 1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21010, Scale]
type = angledraw
trigger1 = 1
scale = 0.13+(0.75*0.13/0.35*time/8.0),0.35+(0.75*time/8.0)
ignorehitpause = 1

[State 1110, ALPHA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/25.0),256
ignorehitpause=1

[State 21010, Zeeky]
type = destroyself
trigger1 = time>=25

;---------------------------------------------------------------------------
; 6z
[Statedef 225]
type    = S
movetype= A
physics = S
ctrl = 0
anim = 225
sprpriority = 1
facep2 = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=70)||1 ;80
trigger1 = (var(12):=0+14*(var(52)=1))||1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(4)=0
anim = 20000
ID = 20000
pos = 40,0
postype = p1  ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, Panda]
type = Explod
trigger1 = animelemtime(2)=0
anim = 20225
ID = 20225
pos = 0,0
postype = p1  ;p2,front,back,left,right
facing = 1
vel = 0,0
bindtime = -1
removetime = -2
scale = 1,1
sprpriority = 0
ontop = 0
shadow = 0,0,0
ownpal = 0
removeongethit = 1
ignorehitpause = 0

[State 0, Panda]
type = Explod
trigger1 = animelemtime(12)=0
anim = 20226
ID = 20225
pos = 0,0
postype = p1  ;p2,front,back,left,right
facing = 1
vel = vel x,0
removetime = -2
scale = 1,1
sprpriority = 0
ontop = 0
shadow = 0,0,0
ownpal = 0
removeongethit = 0
ignorehitpause = 1

[State 225, STS]
type = statetypeset
trigger1 = animelemtime(4)=0
physics = N
[State 225, STS]
type = statetypeset
trigger1 = animelemtime(11)=0
physics = S

[State 0, Width]
type = Width
trigger1 = animelemno(0)=[4,11]
value = 30,0
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = animelemno(0)=3
x = 3.0
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = animelemno(0)=[4,10]
x = 6.0
y = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 225,10
[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 225,11

[State 230, 2]
type = HitDef
trigger1 = !movecontact && !movereversed
trigger1 = animelemno(0)=[5,10]
attr = S, NA
animtype  = Hard
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
hitflag = MAF
guardflag = M
priority = 4,hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-60
hitsound   = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = cond((var(32):=22+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=22+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=24+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=24+20+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
ground.velocity = -1.0,-9.0;-10.0,-6.0
air.velocity = -1.0,-9.0;-10.0,-6.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 555

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(11)>=0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent=0

[State 210, JUMP CANCEL]
type = changestate
trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 230, 3]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 623 Projectile Hitbox
[Statedef 20226]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 1998
ctrl = 0
sprpriority = 1

[State 21100, Zeeky]
type = destroyself
trigger1 = root,stateno = 225
trigger1 = root,animelemtime(11)>=0
trigger2 = root,stateno != 225

[State 21100, Zeeky]
type = changestate
trigger1 = 1
value = 20225
ignorehitpause = 1

;---------------------------------------------------------------------------
; 2x
[Statedef 400]
type    = C
movetype= A
physics = C
ctrl = 0
anim = 400
sprpriority = 1
facep2 = 1
juggle = 0;ifelse((var(33)&floor(exp(5*ln(2)) + 0.5)),2*!(var(57)>0 && var(52)=2),0) ;use Juggle

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=23)||1 
trigger1 = (var(12):=0+4*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 200,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 20610
ID = 20400
pos = 35,-65
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 1.0,1.0
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 400, 2]
type = HitDef
trigger1 = animelemno(0)=3
trigger1 = movecontact = 0 && movereversed = 0
attr = C, NA
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
priority  = 4,hit
animtype  = Light
hitflag = MAF
guardflag = M
pausetime = 8,8
sparkno = S8000+(random%2)
guard.sparkno = S8030
sparkxy = -10,-60
hitsound   = s1,0
guardsound = s2,0
ground.type = High
air.type = Low
ground.velocity = -3.5
air.velocity = -3.5,-5.0
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
ground.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=14+2*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=14+2*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=12+2*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=12+2*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=16+2*(var(42)!=0)+var(34))<=1,1,var(32))
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=16+2*(var(42)!=0)+var(34))<=1,1,var(32))+8;hitstun+pausetime value
id = 555
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.92
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(4) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 210, JUMP CANCEL]
type = changestate
;trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 400, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; 2y
[Statedef 410]
type    = C
movetype= A
physics = C
ctrl = 0
anim = 410
sprpriority = 1
facep2 = 1
juggle = 0;ifelse((var(33)&floor(exp(6*ln(2)) + 0.5)),2*!(var(57)>0 && var(52)=2),0) ;use Juggle

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=50)||1 
trigger1 = (var(12):=0+10*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 410,10
channel = 1

[State 0, Explod]
type = Explod
trigger1 = animelemno(0)=[3,6]
anim = 20410
ID = 20410
pos = 30+30*(animelemtime(3)),-15
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.5,0.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 210, 2]
type = HitDef
triggerall = !movecontact && !movereversed
trigger1 = animelemno(0)=[3,6]
attr = C, NA
animtype  = Medium
priority = 4,hit
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
hitflag = MAF
guardflag = L
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -15,-15
hitsound   = s1,2
guardsound = s2,0
ground.type = Low
ground.velocity = -4.0
guard.velocity = -4.0
airguard.velocity = -4.0,-6.5
air.type = Low
air.velocity = -4.0,-6.5
yaccel = 0.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=15+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=15+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=20+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=20+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4) ;160%/40%
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2) ;80%/20%
p2facing = 1
id = 555
palfx.time = 18
palfx.add = 240,50,0
palfx.mul = 250,224,120
palfx.sinadd = 110,55,85,10
palfx.invertall = 0
palfx.color = 0


[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(7)>=0
trigger2 = (movecontact||movereversed)
movetype = I
ignorehitpause = 1
persistent = 0

[State 210, JUMP CANCEL]
type = changestate
trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 410, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1


;---------------------------------------------------------------------------
; 2z
[Statedef 420]
type    = C
movetype= A
physics = C
ctrl = 0
anim = 420
sprpriority = 1
facep2 = 1
juggle = 0;ifelse((var(33)&floor(exp(7*ln(2)) + 0.5)),2*!(var(57)>0 && var(52)=2),0) ;use Juggle

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=70)||1 
trigger1 = (var(12):=0+14*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 420,10
channel = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(5)=0
anim = 20420
ID = 20420
pos = 45,-10
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.5,0.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 430, 2]
type = HitDef
trigger1 = animelemno(0)=5
trigger1 = !movecontact && !movereversed
attr = C, NA
damage = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
animtype = Heavy
hitflag = MAF
guardflag = L
priority = 4,hit
pausetime = 10,10
sparkno = s8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-0
hitsound   = s1,2
guardsound = s2,0
ground.type = Low;trip
ground.velocity = -3.5,-4.5
guard.velocity = -7.5
air.type = Low
air.velocity = -3.5,-4.5
airguard.velocity = -7.5,-4.5
yaccel = 0.7
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=27+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=27+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=29+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
fall.recover = 0
fall.yvelocity = 0
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
p2stateno = cond(sysvar(4)=0,470,-1)
p2getp1state = cond(sysvar(4)=0,1,0)
id = 420
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.75
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = AnimElemTime(6) >= 0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 210, JUMP CANCEL]
type = changestate
trigger1 = (var(57)>0 && var(52)=2) ;Spell Overdrive only
trigger1 = movecontact=[1,5]
trigger1 = command = "holdup" || command = "up"
value = 40
ctrl = 0

[State 430, 3]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; j5x
[Statedef 600]
type    = A
movetype= A
physics = A
ctrl = 0
anim = 600
sprpriority = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=40)||1 
trigger1 = (var(12):=0+8*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 200,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,0

[State 400, 2]
type = HitDef
trigger1 = animelemno(0)=[4,6]
trigger1 = !movecontact && !movereversed
attr = A, NA
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
priority  = 4,hit
animtype  = Light
hitflag = MAF
guardflag = HA
pausetime = 8,8
sparkno = S8000+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound   = s1,0
guardsound = s2,0
ground.type = High
ground.velocity = -4.0
air.velocity = -4.0,-2.0
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
ground.slidetime = cond((var(32):=18+2*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=18+2*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=14+2*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=14+2*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=20+2*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=20+2*(var(42)!=0)+var(34))<=1,1,var(32))+8;hitstun+pausetime value
id = 555

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.90
ignorehitpause = 1
persistent = 0

[State 600, FLAG RECOVERY]
type = StateTypeSet
trigger1 = animelemtime(7) >= 0
trigger2 = movecontact||movereversed
movetype = I        ;I,A,H
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; j5y
[Statedef 610]
type    = A
movetype= A
physics = A;N
ctrl = 0
anim = 610+5*(var(10)=2)
sprpriority = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=50)||1 
trigger1 = (var(12):=0+10*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 420,10

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 20420
ID = 20610
pos = 95-50*(var(10)<=1),-80
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.5,0.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 210, 2]
type = HitDef
triggerall = !movecontact && !movereversed
trigger1 = animelemno(0)=4
attr = A, NA
animtype  = Medium
priority = 4,hit
damage    = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
hitflag = MAF
guardflag = HA
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -15,-75
hitsound   = s1,2
guardsound = s2,0
ground.type = High
ground.velocity = -4.5
guard.velocity = -4.5
airguard.velocity = -4.5,-4.5
air.type = High
air.velocity = -4.5,-4.5
yaccel = 0.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
ground.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=14+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=14+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=20+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=20+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 555
;palfx.time = 18
;palfx.add = 160,160,224
;palfx.mul = 224,224,240
;palfx.sinadd = 48,48,64,4
;palfx.color = 8

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.15))
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85
ignorehitpause = 1
persistent = 0

[State 610, STS]
type = statetypeset
trigger1 = animelemtime(5)>=0
trigger2 = (movecontact||movereversed)
movetype = I
ignorehitpause = 1

;---------------------------------------------------------------------------
; j5z
[Statedef 620]
type    = A
movetype= A
physics = N
ctrl = 0
;velset = 0,0
anim = 620
sprpriority = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=5)||1 
trigger1 = (var(12):=0+1*(var(52)=1))||1

[State 1300, Damage Calc]
type = null
triggerall = animelemtime(10)=0
trigger1 = (var(11):=60)||1 
trigger1 = (var(12):=0+12*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0
anim = 21401
ID = 20620
pos = 0,-50
postype = p1  ;p2,front,back,left,right
facing = 1
;vfacing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 0.75,0.75
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(4) = 0
helpertype = normal
name = "Spark"
id = 20620
stateno = 20620
pos = 0,-55
postype = p1
ownpal = 1
facing = 1
size.xscale = 0.75
size.yscale = 0.75

[State 620, Grav]
type = veladd
trigger1 = time
y = cond(vel y > 0 && (animelemtime(12)<0),0.1,0.5)

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0||animelemtime(6)=0||animelemtime(8)=0||animelemtime(10)=0
value = 1,14+1*(animelemno(0)=10)
channel = 7

[State 620, MHR]
type = movehitreset
trigger1 = animelemtime(6)=0||animelemtime(8)=0||animelemtime(10)=0

[State 620, 1]
type = HitDef
triggerall = movecontact = 0 && movereversed = 0
trigger1 = animelemno(0)=4||animelemno(0)=6||animelemno(0)=8||animelemno(0)=10
attr = A, NA
damage = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
animtype = Heavy
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 4+6*(animelemno(0)=10),4+6*(animelemno(0)=10)
sparkno = S8000+(random%2)+20*(animelemno(0)=10)
guard.sparkno = S8030
sparkxy = -20,-55
hitsound = s1,10
guardsound = s2,0
ground.type = High
ground.velocity = -0.5-8.0*(animelemno(0)=10),0.0
air.velocity = cond(p2movetype = H || p2statetype = A, cond(p2bodydist x > 30, 1.5, cond(p2bodydist x > 10, 0.5, 0)), -0.5-8.0*(animelemno(0)=10)),-1.5-3.0*(animelemno(0)=10)
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
id = 555
ground.slidetime = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=18+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=14+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=14+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=20+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=20+20+3*(var(42)!=0)+var(34))<=1,1,var(32))+4+6*(animelemno(0)=10)
palfx.time = 18
palfx.add = 160,160,224
palfx.mul = 224,224,240
palfx.sinadd = 48,48,64,4
palfx.color = 8

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = animelemtime(4)>=0 && animelemtime(5)<1
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),var(11)*0.15)
persistent=0
ignorehitpause = 1
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = animelemtime(6)>=1 && animelemtime(7)<1
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),var(11)*0.15)
persistent=0
ignorehitpause = 1
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = animelemtime(8)>=1 && animelemtime(9)<1
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),var(11)*0.15)
persistent=0
ignorehitpause = 1
[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = animelemtime(10)>=1 && animelemtime(11)<1
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),var(11)*0.15)
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(4)>=0 && animelemtime(5)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.98
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(6)>=1 && animelemtime(7)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.98
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(8)>=1 && animelemtime(9)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.98
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(10)>=1 && animelemtime(11)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.80
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(11)>=0
trigger2 = animelemtime(10)>=1 && animelemtime(11)<1
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 620, Land]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 52

;---------------------------------------------------------------------------
; Spark FX
[Statedef 20620]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 20620
ctrl = 0
sprpriority = -1
;movehitpersist=1
;================
; Variable Usage
;================
; Var(0) - Timer (replacement for time trigger)
; Var(1) - Rotation angle
; Var(2) - Hit cooldown (<0 in cooldown, >=0 able to hit)
; Var(11) - Hit damage
; Var(12) - Chip damage
; Var(19) - Copy of Root's var(19), used for determining if activated during Spell Overdrive
; Var(20) - Power Meter lock
; fvar(0) - Scaling multiplier

[State 0, Turn]
type = Turn
trigger1 = facing!=root,facing
ignorehitpause = 1

[State 22000, AngleSet]
type = varset
trigger1 = var(0)%5=0
var(1) = floor(360.0*random/1000.0)

[State 22000, ScaleSet]
type = varset
trigger1 = var(0)%5=0
trigger1 = var(2)>=0
fvar(0) = 0.6+0.3*floor(11.0*random/1000.0)/10.0

[State 22000, ScaleSet]
type = varset
trigger1 = var(2)<0
fvar(0) = 1.0-0.1*(var(0)%7)

[State 24000, BTR]
type = bindtoparent
trigger1 = 1
pos = 0,-55
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24000, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, SPR]
type = sprPriority
trigger1 = 1
value = -1
ignorehitpause = 1

[State 22000, CS]
type = destroyself
trigger1 = root,stateno!=620

[State 22000, CS]
type = changestate
trigger1 = root,stateno=620
trigger1 = root,animelemtime(10)>=0
value = 20621

[State 24000, Scale]
type = angledraw
trigger1 = 1
value = var(1)
scale = fvar(0)*(0.95+0.5*(var(0)%2=1)),fvar(0)*(0.95+0.5*(var(0)%2=1))
ignorehitpause = 1

[State 22000, Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
; Spark FX
[Statedef 20621]
type    = A
movetype= I
physics = N
velset = 0,0
ctrl = 0
sprpriority = -1
movehitpersist=1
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

[State 0, Turn]
type = Turn
trigger1 = facing!=root,facing
ignorehitpause = 1

[State 22000, AngleSet]
type = varset
trigger1 = var(0)%5=0
var(1) = floor(360.0*random/1000.0)

[State 22000, ScaleSet]
type = varset
trigger1 = var(0)%5=0
fvar(0) = 0.6+0.3*floor(11.0*random/1000.0)/10.0

[State 24000, BTR]
type = bindtoparent
trigger1 = root,alive
trigger1 = root,stateno=620
pos = 0,-55
ignorehitpause = 1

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
value = -1
ignorehitpause = 1

[State 22000, CS]
type = changestate
trigger1 = time>=10
value = 999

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


;---------------------------------------------------------------------------
; j2z
[Statedef 625]
type    = A
movetype= A
physics = A
ctrl = 0
anim = 625
sprpriority = 1
juggle = 0

[State 1300, Damage Calc]
type = null
triggerall = time = 0
trigger1 = (var(11):=70)||1 
trigger1 = (var(12):=0+14*(var(52)=1))||1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 625,10

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 625,11

[State 1010, Effect]
type = helper
triggerall = !ishelper
trigger1 = animelemtime(1)=0
trigger1 = numhelper(20625)=0
helpertype = normal
name = "Roadsign"
ID = 20625
pos = 40,-40
postype = p1
stateno = 20625
ownpal = 1
facing = 1

[State 620, 1]
type = HitDef
triggerall = movecontact = 0 && movereversed = 0
trigger1 = animelemno(0)=7
attr = A, NA
damage = ceil(0.9*var(11)*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(12)*fvar(11))
kill = 1
guard.kill = 0
animtype = Heavy
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -20,-40
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.velocity = -2.0,0.0
airguard.velocity = -2.0,-2.0
air.velocity = -2.0,8.0
yaccel = 0.5
getpower = ceil(var(11)*1.6*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.4)
givepower = ceil(var(11)*0.8*fvar(11)*ifelse(var(42),1.25,1.0)),ceil(var(11)*0.2)
p2facing = 1
;id = 555
ground.slidetime = cond((var(32):=27+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
ground.hittime  = cond((var(32):=27+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.slidetime = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
guard.hittime = cond((var(32):=22+3*(var(42)!=0)+var(34))<=1,1,var(32))
air.hittime = cond((var(32):=27+20+3*(var(42)!=0)+var(34))<=1,1,var(32))
fall = 1
air.fall = 1
fall.recover = 1
fall.recovertime = cond((var(32):=27+20+3*(var(42)!=0)+var(34))<=1,1,var(32))+10;hitstun+pausetime value
p2getp1state = cond(var(14)=0&&sysvar(4)=0,1,0)
p2stateno = cond(var(14)=0&&sysvar(4)=0,450,-1)
id = 625

[State -2, Groundbounce]
type = varset
trigger1 = movehit
trigger1 = var(14)=0
var(14)=1
persistent=0
ignorehitpause = 1

[State -2, Spirit Gauge Increase]
type = varadd
trigger1 = var(52)=2 ;Type-ß Only
trigger1 = movecontact
trigger1 = var(54)<ceil(lifemax*0.9)
var(54) = cond(movehit,ceil(var(11)*0.6*fvar(11)*ifelse(var(42),1.25,1.0)),var(11)*0.15)
persistent=0
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.8
ignorehitpause = 1
persistent = 0

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(8)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; j2z Sign
[Statedef 20625]
type    = A
movetype= I
physics = N
velset = 0,0
anim = 20625
ctrl = 0
sprpriority = 5

;VARIABLE USAGE
;Var(0) - Timer
;Var(1) - Angle
;FVar(0) - X Bind
;FVar(1) - Y Bind

[State 621, CA]
type = changeanim
trigger1 = root,stateno=625
trigger1 = root,animelemtime(8)<0
trigger1 = root,hitpausetime
value = anim
elem = animelemno((var(0)-animelemtime(1)));animelemno(-1)

[State 20220, BindPos]
type = null
trigger1 = time=0
trigger1 = (fvar(0):=-40.0)||1
trigger1 = (fvar(1):=-40.0)||1
trigger1 = (var(1):=108)||1
trigger2 = var(0)=1
trigger2 = (fvar(0):=-26.0)||1 ;+14
trigger2 = (fvar(1):=-74.0)||1 ;-22
trigger2 = (var(1):=108*2)||1
trigger3 = var(0)=2
trigger3 = (fvar(0):=-12.0)||1
trigger3 = (fvar(1):=-96.0)||1
trigger3 = (var(1):=108*3)||1
trigger4 = var(0)=3
trigger4 = (fvar(0):=2.0)||1
trigger4 = (fvar(1):=-118.0)||1
trigger4 = (var(1):=108*4)||1
trigger5 = var(0)=4
trigger5 = (fvar(0):=16.0)||1
trigger5 = (fvar(1):=-140.0)||1
trigger5 = (var(1):=108*5)||1
trigger6 = var(0)=5
trigger6 = (fvar(0):=30.0)||1
trigger6 = (fvar(1):=-162.0)||1
;19.0 frict: 0.7
trigger7 = var(0)=13
trigger7 = (fvar(1):=-162.0)||1
trigger8 = var(0)=14
trigger8 = (fvar(1):=-143.0)||1;+19*0.7**0
trigger9 = var(0)=15
trigger9 = (fvar(1):=-124.0)||1;+19*0.7**0
trigger10 = var(0)=16
trigger10 = (fvar(1):=-105.0)||1;+19*0.7**0
trigger11 = var(0)=17
trigger11 = (fvar(1):=-86.0)||1;+19*0.7**0
trigger12 = var(0)=18
trigger12 = (fvar(1):=-67.0)||1;+19*0.7**0
trigger13 = var(0)=19
trigger13 = (fvar(1):=-54.0)||1;+19*0.7**1=13.3
trigger14 = var(0)=20
trigger14 = (fvar(1):=-45.0)||1;+19*0.7**2=9.31 (0.3+0.31
trigger15 = var(0)=21
trigger15 = (fvar(1):=-38.0)||1;+19*0.7**3=6.517 (0.3+0.31+0.517)=1.127
trigger16 = var(0)=22
trigger16 = (fvar(1):=-34.0)||1;+19*0.7**4=4.5619 (0.127+0.5619)
trigger17 = var(0)=23
trigger17 = (fvar(1):=-31.0)||1;+19*0.7**5=3.19333 (0.127+0.5619+0.19333)
trigger18 = var(0)=24
trigger18 = (fvar(1):=-28.0)||1;+19*0.7**6=2.235331 (0.127+0.5619+0.19333+0.235331)=1.117561
trigger19 = var(0)=25
trigger19 = (fvar(1):=-27.0)||1;+19*0.7**7=1.5647317 (0.117561+0.5647317)
trigger20 = var(0)=26
trigger20 = (fvar(1):=-26.0)||1;+19*0.7**8=1.09531219 (0.117561+0.5647317+0.09531219)
trigger21 = var(0)=27
trigger21 = (fvar(1):=-25.0)||1;+19*0.7**9=0.766718533 (0.117561+0.5647317+0.09531219+0.766718533)=1.544323423
trigger22 = var(0)=28
trigger22 = (fvar(1):=-24.0)||1;+19*0.7**10=0.5367029731 (0.544323423+0.5367029731)=1.0810263961
trigger23 = var(0)=32
trigger23 = (fvar(1):=-23.0)||1


[State 21100, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21100, BTR]
type = bindtoroot
trigger1 = root,stateno=625
trigger1 = root,animelemtime(9)<0
pos = floor(fvar(0)),floor(fvar(1))
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = animelemno(0)=11
trans = addalpha
alpha = 256-floor(256.0*animelemtime(11)/10.0),floor(256.0*animelemtime(11)/10.0)
ignorehitpause = 1


[State 21100, Zeeky]
type = destroyself
trigger1 = root,stateno != 625
trigger1 = var(0)<34
trigger2 = animtime=0

[State 20220, AD]
type = angledraw
trigger1 = 1
value = var(1)
scale = 0.5,0.5
ignorehitpause = 1

[State 20220, Timer]
type = varadd
trigger1 = !(root,hitpausetime)
trigger2 = var(0)>=34
var(0) = 1

;---------------------------------------------------------------------------
; Grab Attempt
[Statedef 800]
type    = S
movetype= A
physics = S
ctrl = 0
anim = 800
sprpriority = 1
facep2 = 1
juggle = 0

[State 800, CS]
type = changestate
trigger1 = numtarget(800)
trigger1 = movehit
value = 801
ignorehitpause = 1
persistent = 0

[State 800, CS]
type = changestate
trigger1 = animtime=0
value = 220+5*(var(10)=2);Change to s.HP if throw whiffs

[State 800, Throw]
type = varset
trigger1 = AILevel <= 0
trigger1 = time = 0
var(10)=cond((command="holdback"&&command!="holdfwd"),1,cond((command!="holdback"&&command="holdfwd"),2,0))
[State 800, Tech Reset]
type = varset
trigger1 = 1
var(13) = 0
[State 800, Tech Set]
type = varset
trigger1 = numenemy > 0
trigger1 = enemynear(0),statetype != A
trigger1 = (enemynear(0),stateno = [0,999]) || enemynear(0),movetype = H
trigger1 = enemynear(0),stateno != [200,799]
trigger1 = enemynear(0),stateno != [100,119]
var(13) = 15+12*(enemynear(0),movetype = H)
[State 800, HD]
type = HitDef
trigger1 = var(30) = 0 ;ONLY WHEN THROWS ARE ALLOWED
trigger1 = time=0
trigger1 = var(10)!=0
attr = S, NT
hitflag = M;-
priority = 7, Miss
sparkno = -1
guard.sparkno = -1
hitsound = s1,0
guardsound = -1
p1sprpriority = 1
p1facing = 1
p2facing = 1
;p1stateno = 801
guard.dist = 0
;fall = 1
;fall.recover = 0
yaccel = 0.5
getpower = 0,0
givepower = 0,0
guard.dist = 0
ID = 800
numhits = 1

;[State 800, CS]
;type = changestate
;trigger1 = animtime=0
;value = 220+5*(var(10)=2);Change to s.HP if throw whiffs

;---------------------------------------------------------------------------
;Fwd Grab - Part 2
[Statedef 801]
type    = S
movetype= A
physics = S
ctrl = 0
anim = 801+0*floor(var(6):=0);Tech Flag
velset = 0, 0
sprpriority = 1

[State 801, TS]
type = targetstate
trigger1 = time = 0
id = 800
value = 850

[State 801, TF]
type = targetfacing
trigger1 = time = 0
value = -1
id = 800

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = var(13)>0
anim = 890
ID = 20890
pos = 0,-120
postype = p2
facing = 1
bindtime = -1
vel = 0,0
removetime = var(13)
pausemovetime = 0
scale = 0.25,0.25
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = var(13)>16
anim = 890
ID = 20890
pos = 20,-120
postype = p2
facing = 1
bindtime = -1
vel = 0,0
removetime = var(13)
pausemovetime = 0
scale = 0.25,0.25
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1

[State 801, Tech Success]
type = varset;ChangeState
triggerall = NumTarget
triggerall = var(13)>0
trigger1 = (target,command = "holdfwd" || target,command = "holdback") && target,command != "holdup" && target,command != "holddown"
trigger1 = (target,AILevel=0)&&(target,command = "x" || target,command = "y" || target,command = "z")
trigger2 = (target,command = "holdfwd" || target,command = "holdback") && target,command != "holdup" && target,command != "holddown"
trigger2 = (target,AILevel=0)&&(target,command = "a" || target,command = "b" || target,command = "c")
trigger3 = (target,AILevel>0)&&(random<=floor(100*AIlevel*AIlevel/64.0))
;value = 890
var(6)=1

[State 801, Tech Success]
type = changestate
trigger1 = var(6)=1
trigger1 = time=28;
value = 890

[State 810, Throw Escape]
type = VarAdd
trigger1 = var(13) > 0
var(13) = -1

[State 810, TS]
type = targetstate
trigger1 = time = 0
value = 850

[State 801, TF]
type = targetfacing
trigger1 = time = 0
;trigger2 = animelemtime(5)=0
;trigger2 = var(10)=1
value = -1
id = 800

[State 810, T]
type = turn
trigger1 = animelemtime(2)=0
trigger1 = var(10)=1

[State 801, TF]
type = targetfacing
trigger1 = animelemtime(2)=0
trigger1 = var(10)=1
value = -1
id = 800

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = 35,0;36, 0

[State 810, Bind]
type = TargetBind
trigger1 = animelemtime(2)=0
trigger1 = var(10)=1
pos = 35,0;36, 0
;===============
; END SYSTEM FX
;===============

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 800,0
channel = 0

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
trigger2 = animelemtime(11)=0
value = 0,2

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[3,5]
pos = 35,-floor((screenpos y - 0)*animelemtime(3)/10.0)

[State 810, VS]
type = hitadd
trigger1 = animelemtime(6)=0||animelemtime(14)=0
value = 1

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[6,10]
pos = 35,-floor(screenpos y - 0)

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[11,13]
pos = 35+floor(50*animelemtime(11)/10.0),-floor(screenpos y - 0)+floor((screenpos y - pos y)*animelemtime(11)/10.0)

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[14,16]
pos = 35+50,-(pos y)

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
time = 10
freq = 120
ampl = -6
phase = 90
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0||animelemtime(11)=0
anim = 20610
ID = 20800
pos = cond(animelemno(0)=3,26,44),cond(animelemno(0)=3,-82,-8)
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 1.0,1.0;1.5,1.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0


[State 810, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0||animelemtime(14)=0
value = S1,16
channel = 3

[State 810, PSND]
type = PlaySnd
trigger1 = animelemtime(17)=0
value = S1,11
channel = 3

[State 0, Explod]
type = Explod
trigger1 = animelemtime(6)=0;||animelemtime(14)=0||animelemtime(17)=0
anim = 8020+(random%2)
ID = 8000
pos = 35+35*(animelemno(0)=14||animelemno(0)=17),-cond(animelemno(0)=6,floor(screenpos y),0)-20*(animelemno(0)=17)
postype = p1  ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 0
scale = 1.0,1.0
sprpriority = 5
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(17)=0
anim = 20610
ID = 20800
pos = 0,-20
postype = p2  ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 1.5,1.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(14)=0||animelemtime(17)=0
anim = 8020+(random%2)
ID = 8000
pos = 0,0-20*(animelemno(0)=17)
postype = p2
facing = 1
removetime = -2
pausemovetime = 0
scale = 1.0,1.0
sprpriority = 5
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(6)=0||animelemtime(14)=0
id = 800
kill = 0;1
value = -ceil(20.0*fvar(11))

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(17)=0
id = 800
kill = 1
value = -ceil(20.0*fvar(11))

[State 810, Poweradd]
type = poweradd
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
value = ceil(20.0*1.6*fvar(11))

[State 810, Target Poweradd]
type = targetpoweradd
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
value = ceil(20.0*0.8*fvar(11))

[State -2, Spirit Gauge Increase]
type = varadd
triggerall = var(52)=2 ;Type-ß Only
triggerall = var(54)<ceil(lifemax*0.9)
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
var(54) = ceil(20.0*0.6*fvar(11))
;persistent=0
ignorehitpause = 1

[State 810, PSND]
type = varset
trigger1 = animelemtime(17)=0
fvar(10)=fvar(10)*0.85

[State 0, HitAdd]
type = HitAdd
trigger1 = animelemtime(17)=0
trigger1 = (var(4):=1)||1
value = 1
ignorehitpause = 1
;persistent=0

[State 810, TS]
type = targetstate
trigger1 = animelemtime(17)=0
value = 851

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(17) = 0
movetype = I
ignorehitpause = 1
persistent=0

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !NumTarget(800)
trigger1 = animelemtime(17)<0
value = 891

[State 810, State End]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Air Grab Attempt
[Statedef 810]
type    = A
movetype= A
physics = A
ctrl = 0
anim = 810
sprpriority = 1
facep2 = 1
juggle = 0

[State 800, CS]
type = changestate
trigger1 = numtarget(810)
trigger1 = movehit
value = 811
ignorehitpause = 1
persistent = 0

[State 800, CS]
type = changestate
trigger1 = animtime=0
value = 620+5*(command="holddown");Change to s.HP if throw whiffs

[State 800, Throw]
type = varset
trigger1 = AILevel <= 0
trigger1 = time = 0
var(10)=cond((command="holdback"&&command!="holdfwd"),1,cond((command!="holdback"&&command="holdfwd"),2,0))
[State 800, Tech Reset]
type = varset
trigger1 = 1
var(13) = 0
[State 800, Tech Set]
type = varset
trigger1 = numenemy > 0
trigger1 = enemynear(0),statetype = A
trigger1 = (enemynear(0),stateno = [0,999]) || enemynear(0),movetype = H
trigger1 = (enemynear(0),stateno != [200,799]) || enemynear(0),movetype = H  
trigger1 = enemynear(0),stateno != [100,119]
var(13) = 15+12*(enemynear(0),movetype = H)
[State 800, HD]
type = HitDef
trigger1 = var(30) = 0 ;ONLY WHEN THROWS ARE ALLOWED
trigger1 = time=0
trigger1 = var(10)!=0
attr = A, NT
hitflag = AF;-
priority = 7, Miss
sparkno = -1
guard.sparkno = -1
hitsound = s1,0
guardsound = -1
p1sprpriority = 1
p1facing = 1
p2facing = 1
;p1stateno = 811;11;+(var(10)=1)
guard.dist = 0
;fall = 1
;fall.recover = 0
yaccel = 0.5
getpower = 0,0
givepower = 0,0
guard.dist = 0
ID = 810
numhits = 1

;---------------------------------------------------------------------------
;Air Grab - Part 2
[Statedef 811]
type    = A
movetype= A
physics = N
ctrl = 0
anim = 811+0*floor(var(6):=0);Tech Flag
velset = 0, 0
sprpriority = 1

[State 801, TS]
type = targetstate
trigger1 = time = 0
id = 810
value = 870

[State 801, TF]
type = targetfacing
trigger1 = time = 0
value = -1
id = 810

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = var(13)>0
anim = 890
ID = 20890
pos = 0,-120
postype = p2
facing = 1
bindtime = -1
vel = 0,0
removetime = var(13)
pausemovetime = 0
scale = 0.25,0.25
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = var(13)>16
anim = 890
ID = 20890
pos = 20,-120
postype = p2
facing = 1
bindtime = -1
vel = 0,0
removetime = var(13)
pausemovetime = 0
scale = 0.25,0.25
sprpriority = 5
ontop = 0
ownpal = 1
removeongethit = 1

[State 801, Tech Success]
type = varset
triggerall = NumTarget
triggerall = var(13)>0
trigger1 = (target,command = "holdfwd" || target,command = "holdback") && target,command != "holdup" && target,command != "holddown"
trigger1 = (target,AILevel=0)&&(target,command = "x" || target,command = "y" || target,command = "z")
trigger2 = (target,command = "holdfwd" || target,command = "holdback") && target,command != "holdup" && target,command != "holddown"
trigger2 = (target,AILevel=0)&&(target,command = "a" || target,command = "b" || target,command = "c")
trigger3 = (target,AILevel>0)&&(random<=floor(100*AIlevel*AIlevel/64.0))
;trigger4 = 1 ;DEBUG PURPOSES ONLY
var(6)=1

[State 801, Tech Success]
type = changestate
trigger1 = var(6)=1
trigger1 = time=28;
value = 892

[State 810, Throw Escape]
type = VarAdd
trigger1 = var(13) > 0
var(13) = -1

[State 810, TS]
type = targetstate
trigger1 = time = 0
value = 870

[State 801, TF]
type = targetfacing
trigger1 = time = 0
;trigger2 = animelemtime(5)=0
;trigger2 = var(10)=1
value = -1
id = 810

[State 810, T]
type = turn
trigger1 = animelemtime(2)=0
trigger1 = var(10)=1

[State 801, TF]
type = targetfacing
trigger1 = animelemtime(2)=0
trigger1 = var(10)=1
value = -1
id = 810

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = 35,0;36, 0

[State 810, Bind]
type = TargetBind
trigger1 = animelemtime(2)=0
trigger1 = var(10)=1
pos = 35,0;36, 0
;===============
; END SYSTEM FX
;===============

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 800,0
channel = 0

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
trigger2 = animelemtime(11)=0
value = 0,2

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[3,5]
pos = 35,-floor((screenpos y - 0)*animelemtime(3)/10.0)

[State 810, VS]
type = hitadd
trigger1 = animelemtime(6)=0||animelemtime(14)=0
value = 1

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[6,10]
pos = 35,-floor(screenpos y - 0)

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[11,13]
pos = 35+floor(50*animelemtime(11)/10.0),-floor(screenpos y - 0)+floor((screenpos y - pos y)*animelemtime(11)/10.0)

[State 810, Bind]
type = TargetBind
trigger1 = animelemno(0)=[14,16]
pos = 35+50,-(pos y)

[State 0, EnvShake]
type = EnvShake
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
time = 10
freq = 120
ampl = -6
phase = 90
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3)=0||animelemtime(11)=0
anim = 20610
ID = 20800
pos = cond(animelemno(0)=3,26,44),cond(animelemno(0)=3,-82,-8)
postype = p1  ;p2,front,back,left,right
facing = 1
bindtime = -1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 1.0,1.0;1.5,1.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0


[State 810, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0||animelemtime(14)=0
value = S1,16
channel = 3

[State 810, PSND]
type = PlaySnd
trigger1 = animelemtime(17)=0
value = S1,11
channel = 3

[State 0, Explod]
type = Explod
trigger1 = animelemtime(6)=0;||animelemtime(14)=0||animelemtime(17)=0
anim = 8020+(random%2)
ID = 8000
pos = 35+35*(animelemno(0)=14||animelemno(0)=17),-cond(animelemno(0)=6,floor(screenpos y),0)-20*(animelemno(0)=17)
postype = p1  ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 0
scale = 1.0,1.0
sprpriority = 5
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(17)=0
anim = 20610
ID = 20800
pos = 0,-20
postype = p2  ;p2,front,back,left,right
facing = 1
vel = 0,0
removetime = -2
pausemovetime = 0
scale = 1.5,1.5
sprpriority = 5
ontop = 0
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(14)=0||animelemtime(17)=0
anim = 8020+(random%2)
ID = 8000
pos = 0,0-20*(animelemno(0)=17)
postype = p2
facing = 1
removetime = -2
pausemovetime = 0
scale = 1.0,1.0
sprpriority = 5
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(6)=0||animelemtime(14)=0
id = 810
kill = 0;1
value = -ceil(20.0*fvar(11))

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(17)=0
id = 810
kill = 1
value = -ceil(20.0*fvar(11))

[State 810, Poweradd]
type = poweradd
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
value = ceil(20.0*1.6*fvar(11))

[State 810, Target Poweradd]
type = targetpoweradd
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
value = ceil(20.0*0.8*fvar(11))

[State -2, Spirit Gauge Increase]
type = varadd
triggerall = var(52)=2 ;Type-ß Only
triggerall = var(54)<ceil(lifemax*0.9)
trigger1 = animelemtime(6)=0||animelemtime(14)=0||animelemtime(17)=0
var(54) = ceil(20.0*0.6*fvar(11))
;persistent=0
ignorehitpause = 1

[State 810, PSND]
type = varset
trigger1 = animelemtime(17)=0
fvar(10)=fvar(10)*0.85

[State 0, HitAdd]
type = HitAdd
trigger1 = animelemtime(17)=0
trigger1 = (var(4):=1)||1
value = 1
ignorehitpause = 1
;persistent=0

[State 810, TS]
type = targetstate
trigger1 = animelemtime(17)=0
value = 851

[State 1602, Recovery Frames]
type = statetypeset
trigger1 = animelemtime(17)=2
movetype = I
ignorehitpause = 1
persistent=0

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !NumTarget(810)
trigger1 = animelemtime(17)<0
value = 892;1

[State 0, Gravity]
type = VelAdd
trigger1 = animelemtime(24)>=0
x = 0
y = 0.5

[State 800, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y);animtime = 0
value = 812
ctrl = 0

;---------------------------------------------------------------------------
; Air Grab Land
[Statedef 812]
type    = S
movetype= I
physics = N
velset = 0,0
anim = 47
ctrl = 0
sprpriority = 1

[State 4111, PS]
type = posset
trigger1 = time = 0
y = 0

[State -3, Landing Sound]
type = PlaySnd
trigger1 = time=0
value = 40, 0

[State 1002, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------
[Statedef 850]
type    = S
movetype= H
physics = S
velset = 0,0

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 803, CA]
type = ChangeAnim2
Trigger1 = Time = 0
value = 850

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0
ignorehitpause = 1

;---------------
[Statedef 855]
type    = S
movetype= H
physics = S
velset = 0,0

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 803, CA]
type = ChangeAnim2
Trigger1 = Time = 0
value = 855


;---------------
[Statedef 851]
type    = A
movetype= H
physics = N
velset = 0,0

[State 803, CA]
type = ChangeAnim2
Trigger1 = Time = 0
value = 851

[State 810, Bind]
type = velset
trigger1 = animelemtime(2)=0
x = -12.0
y = -4.5

[State 807, Accel]
type = veladd;gravity
trigger1 = animelemtime(2)>0
y = 0.5

[State 851, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 852

;---------------
; Back Throw
[Statedef 856]
type    = A
movetype= H
physics = N
velset = 0,0

[State 803, CA]
type = ChangeAnim2
Trigger1 = Time = 0
value = 851

[State 810, Bind]
type = velset
trigger1 = animelemtime(1)=0
x = 6.0
y = -9.0

[State 807, Accel]
type = veladd;gravity
trigger1 = animelemtime(1)>0
y = 0.5

[State 851, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 852

;---------------
[Statedef 861]
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 0

[State 803, CA]
type = ChangeAnim2
Trigger1 = Time = 0
value = 851

[State 851, VS]
type = velset
trigger1 = time = 0
x = -8.0
y = -4.0

[State 851, VA]
type = veladd
trigger1 = time
y = 0.5

[State 851, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y > -(vel y)
value = 852


;---------------------------------------------------------------------------
; Downed get-hit (hit ground from fall)
[Statedef 852]
type    = L
movetype= H
physics = N

[State 5100, 2004.04.14 behavior]
type = null;VelSet
trigger1 = Time = 0
trigger1 = GetHitVar(fall.yvel) = 0
trigger1 = vel x < -1
x = -1

[State 5100, EnvShake]
type = FallEnvShake
trigger1 = Time = 0

[State 5100, Var] ;Save fall velocity
type = VarSet
trigger1 = Time = 0
sysvar(1) = floor(vel y)

[State 5100, 2] ;Hit ground anim (normal)
type = ChangeAnim
triggerall = time = 0
trigger1 = (anim != [5051,5059]) && (anim != [5061,5069])
trigger2 = !SelfAnimExist(5100 + (anim % 10))
value = 5100

[State 5100, 3] ;Hit ground anim (for hit up)
type = ChangeAnim
trigger1 = time = 0
trigger1 = (anim = [5051,5059]) || (anim = [5061,5069])
trigger1 = SelfAnimExist(5100 + (anim % 10))
value = 5100 + (anim % 10)

[State 5100, 4]
type = PosSet
trigger1 = Time = 0
y = 0

[State 5100, 5]
type = VelSet
trigger1 = Time = 0
y = 0

[State 5100, 6] ;Reduce speed
type = VelMul
trigger1 = Time = 0
x = 0.75

[State 5100, 7]
type = ChangeState
trigger1 = Time = 0
trigger1 = GetHitVar(fall.yvel) = 0
value = 854;5110 ;Downed get-hit (lying down)

[State 5100, 8]
type = Explod
trigger1 = Time = 1
anim = F(60 + (sysvar(1) > Const720p(20)) + (sysvar(1) > Const720p(56)))
pos = 0, 0
sprpriority = ifelse (sysvar(1) <= Const720p(56), -10, 10)

[State 5100, 9]
type = HitFallDamage
trigger1 = Time = 3

[State 5100, 10]
type = PlaySnd
trigger1 = Time = 1
value = F7, (sysvar(1) > Const720p(20)) + (sysvar(1) > Const720p(56))

[State 5100, 11]
type = PosFreeze
trigger1 = 1

[State 5100, 12]
type = ChangeState
trigger1 = AnimTime = 0
value = 853;5101 ;Downed get-hit (bounce off ground)

[State 5100, 13]
type = ForceFeedback
trigger1 = Time = 0
waveform = sinesquare
ampl = 128,-3,-.2,.005
time = 20



;---------------------------------------------------------------------------
; Downed get-hit (bounce off ground)
[Statedef 853]
type    = L
movetype= H
physics = N

[State 5101, 1] ;Coming hit ground anim (normal)
type = ChangeAnim
triggerall = time = 0
trigger1 = anim != [5101,5109]
trigger2 = !SelfAnimExist(5160 + (anim % 10))
value = 5160

[State 5101, 2] ;Coming hit ground anim (for hit up)
type = ChangeAnim
triggerall = time = 0
trigger1 = anim = [5101,5109]
trigger1 = SelfAnimExist(5160 + (anim % 10))
value = 5160 + (anim % 10)

[State 5101, 3]
type = HitFallVel
trigger1 = Time = 0

[State 5101, 4]
type = PosSet
trigger1 = Time = 0
y = Const(movement.down.bounce.offset.y)

[State 5101, 5]
type = PosAdd
trigger1 = Time = 0
x = Const(movement.down.bounce.offset.x)

[State 5101, 6] ;Acceleration
type = VelAdd
trigger1 = 1
y = Const(movement.down.bounce.yaccel)

[State 5101, 7] ;Hit ground
trigger1 = Vel Y > 0
trigger1 = Pos Y >= Const(movement.down.bounce.groundlevel)
type = ChangeState
value = 854;5110


;-------------------------------------------
; Hard Knockdown
[Statedef 854]
type    = L
movetype = H
physics = N
velset = 0,0
sprpriority = 1

[State 5110, EnvShake]
type = FallEnvShake
trigger1 = Time = 0

[State 5110, 1] ;For hit up/up-diag type (from state 5081)
type = ChangeAnim
persistent = 0
trigger1 = SelfAnimExist(5110 + (anim % 10))
trigger1 = anim = [5081,5089]
value = 5110 + (anim % 10)

[State 5110, 2] ;Hit ground anim (normal)
type = ChangeAnim
triggerall = time = 0
triggerall = anim != [5110,5119] ;Not already changed anim
trigger1 = anim != [5161,5169]
trigger2 = !SelfAnimExist(5170 + (anim % 10))
value = 5170

[State 5110, 3] ;Hit ground anim (for hit up)
type = ChangeAnim
triggerall = time = 0
triggerall = anim != [5110,5119] ;Not already changed anim
trigger1 = anim = [5161,5169]
trigger1 = SelfAnimExist(5170 + (anim % 10))
value = 5170 + (anim % 10)

[State 5110, 4]
type = HitFallDamage
trigger1 = Time = 0

[State 5110, 5]
type = PosSet
trigger1 = Time = 0
y = 0

[State 5110, Var] ;Get fall velocity
type = VarSet
trigger1 = Time = 0
trigger1 = GetHitVar(fall.yvel) != 0
sysvar(1) = floor(vel y)

[State 5110, 6]
type = PlaySnd
trigger1 = Time = 0
trigger1 = !SysVar(0)
value = F7, (sysvar(1) > Const720p(20)) + (sysvar(1) > Const720p(56))

[State 5110, 7]
type = Explod
trigger1 = Time = 0
trigger1 = !SysVar(0)
anim = F(60 + (sysvar(1) > Const720p(20)) + (sysvar(1) > Const720p(56)))
pos = 0, 0
sprpriority = ifelse (sysvar(1) <= Const720p(56), -10, 10)

[State 5110, 8]
type = VelSet
trigger1 = Time = 0
y = 0

[State 5110, 9] ;For hit up type
type = ChangeAnim
persistent = 0
triggerall = anim = [5171,5179]
triggerall = SelfAnimExist(5110 + (anim % 10))
trigger1 = AnimTime = 0
trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground anim
value = 5110 + (anim % 10)

[State 5110, 10] ;For normal
type = ChangeAnim
persistent = 0
triggerall = Anim != [5111,5119]
trigger1 = AnimTime = 0
trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground frame
value = 5110

[State 5110, 11] ;If just died
type = Selfstate;ChangeState
triggerall = !alive
trigger1 = AnimTime = 0
trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground frame
trigger3 = Anim = [5110,5119]
value = 5150

[State 5110, 12]
type = VarSet
trigger1 = SysVar(0)
trigger1 = Time = 0
sysvar(0) = 0

[State 5110, 13] ;Friction
type = VelMul
trigger1 = 1
x = 0.85

[State 5110, 14] ;Friction
type = VelSet
trigger1 = abs(Vel x) < Const(movement.down.friction.threshold)
persistent = 0
x = 0

[State 5110, 15]
type = ForceFeedback
trigger1 = alive
trigger1 = Time = 0
time = 8
ampl = 240
waveform = sine

[State 5110, 16]
type = ForceFeedback
trigger1 = !alive
trigger1 = Time = 0
ampl = 200, 7, -.467
time = 30
waveform = sine

[State 852, SS]
type = selfstate
trigger1 = alive
trigger1 = time >= 11
value = 5120

;---------------
[Statedef 870]
type    = A
movetype= H
physics = N
velset = 0,0

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 803, CA]
type = ChangeAnim2
Trigger1 = Time = 0
value = 850

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0
ignorehitpause = 1

