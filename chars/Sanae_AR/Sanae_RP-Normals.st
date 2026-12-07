;---------------------------------------------------------------------------
; Standing Light Attack
[Statedef 200]
type = S
movetype = A
physics = S
ctrl = 0
anim = 200
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(0*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 200,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,0

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(0*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(25*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-45
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+1*(var(42))             ;Time that the opponent slides back
ground.hittime = 13+1*(var(42))             ;Time opponent is in hit state
air.hittime = 13+1*(var(42))             ;Time opponent is in hit state
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -4.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -4.0,-2.0           ;(X,Y)-velocity at which opponent is pushed
getpower = 40,40
givepower = 20,20
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Standing Medium Attack
[Statedef 210]
type = S
movetype = A
physics = S
ctrl = 0
anim = 210
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 210, Move FWD]
type = posadd
trigger1 = animelemtime(5)=0
trigger2 = animelemtime(9)=0
x = 3
[State 210, Move FWD]
type = posadd
trigger1 = animelemtime(6)=0
x = 5
[State 210, Move FWD]
type = posadd
trigger1 = animelemtime(10)=0
x = 7

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(1*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(6)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(45*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-45
hitsound = s1,1                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 16+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 16+3*(var(42))             ;Time opponent is in hit state
air.hittime = 16+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -5.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -5.0,-2.0           ;(X,Y)-velocity at which opponent is pushed
getpower = 60,60
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Forward Medium Attack
[Statedef 215]
type = S
movetype = A
physics = S
ctrl = 0
anim = 215
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(2*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(6)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(60*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = H                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-45
hitsound = s1,1                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 19+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 19+3*(var(42))             ;Time opponent is in hit state
air.hittime = 19+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 15
guard.hittime = 15
ground.velocity = -10.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -10.0,-4.5           ;(X,Y)-velocity at which opponent is pushed
getpower = 80,80
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Standing Heavy Attack
[Statedef 220]
type = S
movetype = A
physics = S
ctrl = 0
anim = 220
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 220,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(3*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(60*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Heavy                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-50
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 21+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 21+3*(var(42))             ;Time opponent is in hit state
air.hittime = 21+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -7.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -7.0,-6.0           ;(X,Y)-velocity at which opponent is pushed
getpower = 90,90
givepower = 45,45
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(6)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Forward Heavy Attack
[Statedef 225]
type = S
movetype = A
physics = S
ctrl = 0
anim = 225
sprpriority = 1
facep2 = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State 215, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 225,10
channel = 1

[State 215, Kanako]
type = Helper
trigger1 = animelemtime(2)=0
trigger1 = (fvar(15):=-1.0)||1 ;Variable off switch
trigger1 = (fvar(16):=(250.0/30.0))||1 ;Add 50% Kanako gauge per second during recharge (2 second recharge)
helpertype = normal ;player
name = "Kanako"
ID = 22505
stateno = 22505
pos = -7,-16
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 215, Projectile]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal ;player
name = "Onbashira_Hitbox"
ID = 22500
stateno = 22500
pos = -13,-52
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=2
movetype = I
ignorehitpause = 1
persistent = 0

[State -2, Cancel Flag]
type = varset
trigger1 = animelemtime(5)>=0
var(1) = 1

[State 226, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 6z Kanako Onbashira Projectile Hitbox
[Statedef 22500]
type = S
movetype = A
physics = N
juggle = 0
anim = 22500

[State 215, Projectile]
type = Helper
trigger1 = time=0||time=1
name = "Onbashira"
ID = 22510+time
stateno = 22510 
size.xscale = 0.5
size.yscale = 0.5
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 0
supermovetime = 0
pausemovetime = 0

[State 215, Projectile]
type = Helper
trigger1 = time=0||time=1
name = "Onbashira"
ID = 22512+time
stateno = 22510 
size.xscale = 0.5
size.yscale = 0.5
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 0
supermovetime = 0
pausemovetime = 0

[State 215, Projectile]
type = Helper
trigger1 = time=0||time=1
name = "Onbashira"
ID = 22514+time
stateno = 22510 
size.xscale = 0.5
size.yscale = 0.5
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 0
supermovetime = 0
pausemovetime = 0

[State 21501, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 22501
time = -1
;ignorehitpause = 
;persistent = 

[State 21501, VS]
type = playsnd
trigger1 = animelemtime(2)=0
value = 225,11
channel = 1

[State 21501, VS]
type = velset
trigger1 = animelemtime(2)=0
trigger1 = root,numhelper(310)=0
x = 11

[State 21501, VS]
type = velset
trigger1 = animelemtime(2)=0
trigger1 = root,numhelper(31000)
x = 11+2*(helper(31000),fvar(0))
y = 0+2*(helper(31000),fvar(1))

[State 21501, Friction]
type = velmul
trigger1 = vel x > 0
trigger1 = animelemtime(1)=[27,51]
x = 0.8
y = 0.8

[State 21501, Retract a bit]
type = velset
trigger1 = animelemtime(1)>=52
x = -0.3

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = root,var(33) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State fak u i cun tek all i wund so pisoff]
type = HitDef
triggerall = !(root,var(33) & floor(exp(4*ln(2)) + 0.5))
trigger1 = animelemtime(2)>=0 && animelemtime(3)<0
trigger1 = !movecontact && !movereversed
attr = S,NP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(65*root,fvar(11)),13
kill = 1
guard.kill = 0
pausetime = 10,10
getpower = 80,80
givepower = 40,40
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-20
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -12,-8.5
guard.velocity = -12
air.velocity = -12,-8.5
airguard.velocity = -12,-8.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
id = 123

[State Here they go pew pew boom]
type = TargetState
trigger1 = numtarget(123)
trigger1 = var(31)=1
trigger1 = !(target(123),ishelper) || (PlayerIDExist((target(123),id)))
value = 260 ;661
ID = 123
ignorehitpause = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(3)=0
movetype = I
ignorehitpause = 1
persistent = 0

[State 21501, FILLER CTRL]
type = changestate
trigger1 = animelemtime(1)>=82
trigger2 = movecontact||movereversed
trigger3 = animelemtime(2)<0
trigger3 = root,movetype=H
trigger4 = !root,alive
value = 22501

;--------------------------
; 6z Kanako Onbashira Projectile Hitbox

[State AR, other goddess refills on hit]
type = RootVarAdd
trigger1 = movehit && root, fvar(17) >= 0
fvar(17) = 250.0
persistent = 0
ignorehitpause = 1

[Statedef 22501]
type = S
movetype = I
physics = N
juggle = 0
anim = 1998
movehitpersist = 1

[State 21501, Retract a bit]
type = velset
trigger1 = time = 0
x = -0.3

[State 21502, Changestate]
type = changestate
trigger1 = time >= 16
value = 999

;--------------------------
; 6z Kanako
[Statedef 22505]
type = S
movetype = I
physics = N
juggle = 0
anim = 22505
sprpriority = -1

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, AD]
type = AngleDraw
trigger1 = time <= 5
scale = 0.166*time,2-0.166*time
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = time <= 5
trans = addalpha
alpha = floor(256.0*time/6.0),256-floor(256.0*time/6.0)
ignorehitpause = 1

[State 22505, Changestate]
type = changestate
triggerall = time > 5
trigger1 = time >= 51
trigger2 = root,movetype=H
trigger3 = !root,alive
value = 22506

;--------------------------
; 6z Kanako Disappear
[Statedef 22506]
type = S
movetype = I
physics = N
juggle = 0
sprpriority = -1

[State 21505, Scale]
type = AngleDraw
trigger1 = time <= 18
scale = 1-0.05*time,1+0.1*time
ignorehitpause = 1

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = time <= 18
trans = addalpha
alpha = 256-floor(256.0*time/18.0),floor(256.0*time/18.0)
ignorehitpause = 1

[State 22505, Variable On Switch]
type = parentvarset
trigger1 = time = 17
fvar(15) = 0

[State 21502, Changestate]
type = destroyself
trigger1 = time >= 18

;--------------------------
; 6z Kanako Onbashira
[Statedef 22510]
type = S
movetype = I
physics = N
juggle = 0
anim = 22510

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 21505, VS]
type = varset
trigger1 = time = 0
var(1)=parent,id

[State 21510, CVS];Conditional Varset
type = null
triggerall = time = 0
triggerall = (var(5):=30-floor(61*Random/1000.0))||1
trigger1 = ishelper(22510)
trigger1 = (var(0):=30)||1
trigger2 = ishelper(22511)
trigger2 = (var(0):=90)||1
trigger3 = ishelper(22512)
trigger3 = (var(0):=150)||1
trigger4 = ishelper(22513)
trigger4 = (var(0):=210)||1
trigger5 = ishelper(22514)
trigger5 = (var(0):=270)||1
trigger6 = ishelper(22515)
trigger6 = (var(0):=330)||1

[State 21510, VS]
type = varset
triggerall = var(2) < 58
trigger1 = !playeridexist(var(1))
trigger2 = playeridexist(var(1))
trigger2 = playerid(var(1)),stateno != 22500
var(2) = 63

[State 21510, varadd]
type = varadd
trigger1 = var(2)=[9,31]
var(0) = 7

[State 21510, varadd]
type = varadd
trigger1 = var(2)=[31,57]
var(0) = -1

[State 21510, Varloop]
type = varset
trigger1 = var(0)>=360
var(0) = var(0)%360

[State 21510, AD]
type = AngleDraw
trigger1 = var(2)<=57
value = -90
ignorehitpause = 1

[State 21510, Trans]
type = Trans
trigger1 = var(2)<=8
trans = addalpha
alpha = 16*var(2),256-16*var(2)
ignorehitpause = 1

[State 21510, BTP]
type = BindtoParent
trigger1 = playeridexist(var(1))
trigger1 = var(2) <= 57
pos = 19*cos(var(0)*Pi/180),-57*sin(var(0)*Pi/180)
ignorehitpause = 1

[State 21510, VS]
type = velset
trigger1 = var(2)=58
Y = 0.6

[State 21510, AD]
type = AngleDraw
trigger1 = var(2)=[58,74]
value = -90 + ceil(0.1*var(5)*(var(2)-62))
ignorehitpause = 1

[State 21510]
type = Trans
trigger1 = var(2)=[58,74]
trans = addalpha
alpha = 256-16*(var(2)-57),16*(var(2)-57)
ignorehitpause = 1

[State 21510]
type = SprPriority
trigger1 = var(0)>-90
trigger1 = var(0)<=90
value = -1

[State 21510]
type = SprPriority
trigger1 = var(0)<=-90
trigger2 = var(0)>90
value = 5

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21510, Zeeky]
type = DestroySelf
trigger1 = var(2)>=74

[State 21510, Custom Timer]
type = varadd
trigger1 = 1
var(2) = 1

;---------------------------------------------------------------------------
; Back Heavy Attack
[Statedef 230]
type = U
movetype = A
physics = N
ctrl = 0
anim = 230+400*(statetype=A)+0*floor(var(57):=0)
sprpriority = 1
movehitpersist = 1

[State 230, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S

[State 230, VS]
type = velset
trigger1 = time = 0
trigger1 = statetype = A
x = 0
y = 0

[State 230, Facep2]
type = turn
trigger1 = time = 0
trigger1 = statetype != A
trigger1 = p2dist x < 0

[State mother in law]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = S8,5
channel = 0

[State 215, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 225,10
channel = 1

[State 215, Suwako]
type = Helper
trigger1 = animelemtime(6)=0
trigger1 = (fvar(17):=-1.0)||1 ;Variable off switvh
trigger1 = (fvar(18):=(250.0/30.0))||1 ;Add 50% Suwako gauge per second during recharge (2 second recharge)
helpertype = normal ;player
name = "Suwako"
ID = 20230
stateno = 20230
pos = 22,76-floor(pos y)
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 245, VS]
type = velset
trigger1 = animelemtime(6)=0
x = 2.2
y = -6.4;-5.4

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(8)=6
movetype = I
ignorehitpause = 1
persistent = 0

[State 245, STS]
type = statetypeset
trigger1 = animelemtime(6)=0
statetype = A
physics = N
ignorehitpause = 1

[State 245, STS]
type = veladd
trigger1 = animelemtime(6)>0
y = 0.5

[State 230, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 231

;---------------------------------------------------------------------------
; Back Heavy Attack Land
[Statedef 231]
type = S
movetype = I
physics = S
ctrl = 0
velset = 0,0
anim = 231
sprpriority = 1
movehitpersist = 1

[State 426, PS]
type = posset
trigger1 = time = 0
y = 0

[State 0, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 240, 4]
type = ChangeState
trigger1 = animtime=0
value = 0
ctrl = 1

;--------------------------
; 4z Suwako
[Statedef 20230]
type = A
movetype = A
physics = N
juggle = 0
anim = 20230

;[State -2, Dampener itself]
;type = Attackmulset
;trigger1 = 1
;value = (root,fvar(11))
;ignorehitpause = 1

[State 21501, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 215, Suwako]
type = Helper
trigger1 = time = 0
helpertype = normal ;player
name = "Ring"
ID = 20232
stateno = 20232
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 0, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 20231
time = -1
forceair = 0
;ignorehitpause = 
;persistent = 

[State 21501, VS]
type = playsnd
trigger1 = 1
persistent = 8
value = 230,10
channel = 1

[State 21501, VS]
type = velset
trigger1 = animelemtime(1)=0
x = 4
y = -6.8

[State 24501, Friction]
type = velmul
trigger1 = time >= 22
trigger1 = vel x > 0.5
x = 0.8
y = 0.8

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = root,var(34) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.93*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
;ignorehitpause = 1

[State fak u i cun tek all i wund so pisoff]
type = HitDef
triggerall = !((root,var(34))&floor(exp(1*ln(2)) + 0.5))||var(0)
trigger1 = animelemtime(8)>=0
trigger1 = !movecontact && !movereversed
attr = S,NP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(28.0*(root,fvar(11)/cond(root,var(57)=1,(root,fvar(30)),1))),5
kill = 1
guard.kill = 0
pausetime = 1,3
getpower = 30,30
givepower = 15,15
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,-70
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -1.5,-8.0
guard.velocity = -1.5
air.velocity = -1.5,-8.0
airguard.velocity = -1.5,-8.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 230;123

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(230)
trigger1 = target(230),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 1;Change index
ignorehitpause = 1
persistent = 0

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 785]
type = MoveHitReset
trigger1 = var(0)<2
trigger1 = movecontact=9 || movereversed=9
trigger1 = (var(0):=var(0)+1)||1
ignorehitpause = 1
;persistent = 0

[State 21501, FILLER CTRL]
type = changestate;destroyself
trigger1 = time >= 69
trigger2 = !root,alive
trigger3 = root,movetype=H && (root,stateno != [120,155])
value = 20231

;--------------------------
; 4z Suwako Disappear

[State AR, other goddess refills on hit]
type = RootVarAdd
trigger1 = movehit && root, fvar(15) >= 0
fvar(15) = 250.0
persistent = 0
ignorehitpause = 1

[Statedef 20231]
type = A
movetype = I
physics = N
juggle = 0
movehitpersist = 1

[State 24501, Friction]
type = velmul
trigger1 = vel x > 0.5
x = 0.8
y = 0.8

[State 21501, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24501, AD]
type = AngleDraw
trigger1 = time <= 16
scale = 1-0.05*time,1+0.1*time
ignorehitpause = 1

[State 24501, Trans]
type = Trans
trigger1 = time <= 16
trans = addalpha
alpha = 256-floor(256.0*time/16.0),floor(256.0*time/16.0)
ignorehitpause = 1

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 22505, Variable On Switch]
type = parentvarset
trigger1 = time = 15
fvar(17) = 0

[State 21502, Changestate]
type = changestate
trigger1 = time >= 16
value = 999

;--------------------------
; 4z Suwako Rings
[Statedef 20232]
type = A
movetype = I
physics = N
anim = 20232
juggle = 0
sprpriority = -1

[State 21501, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24510, Copy Parent ID]
type = varset
trigger1 = time = 0
var(0) = parent,id
ignorehitpause = 1

[State 24510, ZEEKY]
type = destroyself
trigger1 = !playeridexist(var(0))
trigger2 = playeridexist(var(0))
trigger2 = playerid(var(0)),stateno != [20230,20231]

[State 24510, PS]
type = bindtoparent
trigger1 = playeridexist(var(0))
pos = 26,-76

[State 24510, AD]
type = AngleDraw
trigger1 = 1
value = -25
ignorehitpause = 1

[State 24510, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24510, CS]
type = changestate
trigger1 = playeridexist(var(0))
trigger1 = parent,stateno = 20231
value = 20233

;--------------------------
; 4z Suwako Rings Disappear
[Statedef 20233]
type = A
movetype = I
physics = N
juggle = 0
sprpriority = -1

[State 21501, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24510, ZEEKY]
type = destroyself
trigger1 = !playeridexist(var(0))
trigger2 = playeridexist(var(0))
trigger2 = playerid(var(0)),stateno != [20230,20231]
trigger3 = time >= 16

[State 24510, PS]
type = bindtoparent
trigger1 = playeridexist(var(0))
pos = 26,-76

[State 24510, AD]
type = AngleDraw
trigger1 = 1
value = -25
ignorehitpause = 1

[State 24501, Trans]
type = Trans
trigger1 = time <= 16
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

;---------------------------------------------------------------------------
; Crouching Light Attack
[Statedef 400]
type = C
movetype = A
physics = C
ctrl = 0
anim = 400
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 200,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,0

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(5*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = C,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(25*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = L                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-35
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = Low               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+1*(var(42))             ;Time that the opponent slides back
ground.hittime = 13+1*(var(42))             ;Time opponent is in hit state
air.hittime = 13+1*(var(42))             ;Time opponent is in hit state
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -4.0             ;Velocity at which opponent is pushed
air.type = Low                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -4.0,-3.0           ;(X,Y)-velocity at which opponent is pushed
getpower = 40,40
givepower = 20,20
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.92*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; Crouching Medium Attack
[Statedef 410]
type = C
movetype = A
physics = C
ctrl = 0
anim = 410
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(6*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State ASS]
type = posadd
trigger1 = animelemtime(4)=0
x = 12

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(6*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
attr = C,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(50*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,1                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 17+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 17+3*(var(42))             ;Time opponent is in hit state
air.hittime = 17+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -3.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -3.0,-10.5           ;(X,Y)-velocity at which opponent is pushed
getpower = 60,60
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(6)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; Crouching Heavy Attack
[Statedef 420]
type = C
movetype = A
physics = C
ctrl = 0
anim = 420
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(7*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 0,1

[State 440, Velset]
type = velset
trigger1 = animelemtime(5)=0
x = 6.5

[State 440, Custom Physics]
type = statetypeset
trigger1 = animelemtime(5)=0
physics = N
[State 440, Custom Friction]
type = velmul
trigger1 = animelemtime(6)>=0
x = 0.9

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(7*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(6)>=0 && animelemtime(9)<0
trigger1 = !movecontact && !movereversed
attr = C,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(80*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Heavy                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = L                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-20
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = Low               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 25+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 25+3*(var(42))             ;Time opponent is in hit state
air.hittime = 25+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -1.0,-9.0   ;AR: launches, jump cancel with up
guard.velocity = -10.0
air.type = Low                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -1.0,-8.0
getpower = 90,90
givepower = 45,45
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 0
p2facing = 1
ID = 420

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.75*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(9)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 420, Custom Trip]
type = Null   ;AR: no trip, it launches
triggerall = numtarget(420)
trigger1 = target,stateno!=[120,155]
trigger1 = movehit=1 && !movereversed
trigger1 = !target(420),ishelper
trigger1 = target(420),time=0 && target(420),movetype=H
value = 470
ID = 420
ignorehitpause = 1
persistent = 0

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; Aerial Light Attack
[Statedef 600]
type = A
movetype = A
physics = A
ctrl = 0
anim = 600
sprpriority = 1
juggle = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(8*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 200,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,0

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(8*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(4)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(35*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-35
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+1*(var(42))+8
ground.hittime = 13+1*(var(42))+8
air.hittime = 13+1*(var(42))+8
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -4.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.0,-3.0
getpower = 40,40
givepower = 20,20
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.42
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(6)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; Aerial Medium Attack
[Statedef 610]
type = A
movetype = A
physics = A
ctrl = 0
anim = 610
sprpriority = 1
juggle = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(9*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 210,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(9*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(5)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(55*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -15,-55
hitsound = s1,1                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+3*(var(42))+8
ground.hittime = 13+3*(var(42))+8
air.hittime = 13+3*(var(42))+8
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -6.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.6,-3.6
getpower = 60,60
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.42
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; Aerial Down Medium Attack
[Statedef 615]
type = A
movetype = A
physics = A
ctrl = 0
anim = 615+0*floor(var(25):=cond((prevstateno=[615,616]),var(25),0))
velset = 0.5*(vel x),vel y
sprpriority = 1
juggle = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(9*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 0, Width]
type = Width
trigger1 = animelemtime(3)>=0
player = -5,-5;11,11
ignorehitpause = 1
;persistent = 

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(9*ln(2)) + 0.5)),0,1) || var(25)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(3)>=0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(40*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 0,20                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -15,0
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 18+3*(var(42));23             ;Time that the opponent slides back
ground.hittime = 18+3*(var(42))             ;Time opponent is in hit state
air.hittime = 18+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.5,-2.5           ;(X,Y)-velocity at which opponent is pushed
getpower = 40,40
givepower = 20,20
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 555

[State 615, Varset]
type = varset
trigger1 = moveguarded
var(19) = 3
ignorehitpause = 1
persistent = 0

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(25) = 1
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State 635, CS];Go to part 2 on hit.
type = changestate
trigger1 = movecontact && !movereversed
value = 616

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;--------------------------
;j.2y - Part II
[Statedef 616]
type = A
movetype = I
physics = N
ctrl = 0
anim = 616+0*floor(var(19):=var(19)+1)
sprpriority = 1
juggle = 0
velset = 0,0
movehitpersist = 1

[State 636, CA]
type = changeanim
trigger1 = anim = 616
trigger1 = animelemtime(3)=0
trigger1 = command = "holdback";Hold direction to alter trajectory
value = 617
elem = 3

[State 636, Velset]
type = velset
trigger1 = animelemtime(3)=0
x = 4.5*ifelse(anim=616,ifelse(command="holdfwd",1,1),-1)
y = -6

[State 636, Gravity]
type = veladd
trigger1 = animelemtime(3)>0
y = 0.5

[State 636, Facep2]
type = Turn
triggerall = p2Dist X < 0
trigger1 = anim = 616
trigger1 = animelemtime(10)=0
trigger2 = anim = 617
trigger2 = animelemtime(9)=0
persistent = 0

[State 636, Regain Control]
type = ctrlset
trigger1 = anim = 616
trigger1 = animelemtime(9)=0
trigger2 = anim = 617
trigger2 = animelemtime(8)=0
value = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nostandguard
flag2 = nocrouchguard
flag3 = noairguard
ignorehitpause = 1

[State Saaaa]
type = VelMul
trigger1 = Animelemtime(7)<0
x = .95

[State 636, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 52

;---------------------------------------------------------------------------
; Aerial Heavy Attack
[Statedef 620]
type = A
movetype = A
physics = A
ctrl = 0
anim = 620
sprpriority = 1
juggle = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(0*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 220,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State AR, down + C in the air]
type = VarSet
trigger1 = time = 0
var(39) = (command = "holddown")

[State 200, 1]
type = HitDef
triggerall = var(39) = 0
trigger1 = ifelse((var(34)&floor(exp(0*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(75*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Heavy                ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-55
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+3*(var(42))+8
ground.hittime = 13+3*(var(42))+8
air.hittime = 13+3*(var(42))+8
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.0,-3.4
getpower = 90,90
givepower = 45,45
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.42
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = 620;555

[State 200, 1]
type = HitDef
triggerall = var(39) = 1 && map(ar_j2c) < 2
trigger1 = !(var(34)&1) || (p2statetype = L)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(75*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Heavy                ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAFD
priority = 4,Hit
pausetime = 10,10                ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-55
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 13+3*(var(42))             ;Time opponent is in hit state
air.hittime = 30
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -1.0, 10.0
getpower = 90,90
givepower = 45,45
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = ifelse(p2statetype = A, 1, 0)
air.fall = 1
fall.recover = 0
fall.recovertime = 120
p2facing = 1
ID = 620;555
fall.yvelocity = ifelse(map(ar_gb) = 0, -8.5, -4.5)   ;AR: ground bounce once per combo
down.velocity = -1.0, -6.5
down.hittime = 45
down.bounce = 0

[State 200, 1]
type = HitDef
triggerall = var(39) = 1 && map(ar_j2c) >= 2
trigger1 = !(var(34)&1) || (p2statetype = L)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(75*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Heavy                ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-55
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 13+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 13+3*(var(42))             ;Time opponent is in hit state
air.hittime = 30
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -1.0, 10.0
getpower = 90,90
givepower = 45,45
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = ifelse(p2statetype = A, 1, 0)
air.fall = 1
fall.recover = 0
fall.recovertime = 120
p2facing = 1
ID = 620;555
fall.yvelocity = ifelse(map(ar_gb) = 0, -8.5, -4.5)   ;AR: ground bounce once per combo

[State AR, count the OTG]
type = MapAdd
trigger1 = var(39) = 1 && movehit && var(26) = 1
map = "ar_j2c"
value = 1
persistent = 0
ignorehitpause = 1

[State AR, bounce used]
type = MapSet
trigger1 = var(39) = 1 && movehit && var(27) = 1
map = "ar_gb"
value = 1
persistent = 0
ignorehitpause = 1

[State AR, were they down]
type = VarSet
triggerall = numenemy
trigger1 = !movecontact
var(26) = (enemynear, statetype = L)

[State AR, were they airborne]
type = VarSet
triggerall = numenemy
trigger1 = !movecontact
var(27) = (enemynear, statetype = A)

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; Aerial Fwd Heavy Attack
[Statedef 625]
type = A
movetype = A
physics = N
ctrl = 0
anim = 625
sprpriority = 1
velset = 0.1*(vel x),0.1*(vel y)

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0
persistent = 0

[State 215, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 225,10
channel = 1
persistent = 0

[State 215, Kanako]
type = Helper
trigger1 = animelemtime(2)=0
trigger1 = (fvar(15):=-1.0)||1 ;Variable off switch
trigger1 = (fvar(16):=(250.0/30.0))||1 ;Add 50% Kanako gauge per second during recharge (2 second recharge)
helpertype = normal ;player
name = "Kanako"
ID = 22505
stateno = 22505
pos = -7,-16
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0
persistent = 0

[State 215, Projectile]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal ;player
name = "Onbashira_Hitbox"
ID = 22500
stateno = 22500
pos = -13,-52
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)=0
movetype = I
persistent = 0
ignorehitpause = 1

[State -2, Cancel Flag]
type = varset
trigger1 = animelemtime(5)>=0
var(1) = 1
persistent = 0

[State 226, CS]
type = veladd
trigger1 = anim = 625
trigger1 = animelemtime(16)>=0
y = 0.5

[State -2, CS]
type = changeanim
trigger1 = anim = 625
trigger1 = animelemtime(16)<0
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 225
elem = animelemno(0)
persistent = 0

[State -2, CS]
type = changestate
trigger1 = anim = 625
trigger1 = animelemtime(16)>=0
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 626
persistent = 0

[State 625, STS]
type = statetypeset
trigger1 = anim = 225
persistent = 0
statetype=S
physics = S

[State 625, VS]
type = velset
trigger1 = anim = 225
x = 0
y = 0

[State 625, PS]
type = posset
trigger1 = anim = 225
y = 0
persistent = 0

[State 625, CS]
type = changestate
trigger1 = anim = 225
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Aerial Fwd Heavy Attack Land
[Statedef 626]
type = S
movetype = I
physics = S
ctrl = 0
anim = 47

[State 1020, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State 1000, VS]
type = varset
trigger1 = 1
var(1)=1

[State 52, 5]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Throw
[Statedef 800]
type = S
movetype = A
physics = S
ctrl = 0
anim = 800
sprpriority = 1
juggle = 0

[State 800, CS]
type = changestate
trigger1 = numtarget(800)
trigger1 = movehit
value = 810
ignorehitpause = 1
persistent = 0

[State 800, Tech Reset]
type = varset
trigger1 = 1
var(14) = 0

[State 800, Tech Set]
type = varset
trigger1 = numenemy
trigger1 = enemynear(0),statetype != A
trigger1 = enemynear(0),stateno = [0,999]
trigger1 = enemynear(0),stateno != [200,799]
trigger1 = enemynear(0),stateno != [100,119]
var(14) = 15

[State 800, VS]
type = varset
trigger1 = AILevel <= 0
trigger1 = animelemtime(1)=0
var(10)=ifelse(command="holdback",1,0)

[State 800, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State IDDQD]
type = HitDef
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
trigger1 = var(30)=0 ;Throw Limited
attr = S,NT
hitflag = M-
guardflag = 
fall.animtype = Diagup
priority = 7,Miss
damage = 0,0
pausetime = 0,0
sparkno = -1
hitsound = -1
yaccel = 0.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p1facing = 1
p2facing = 1
id = 800
numhits = 0

[State 800, STS]
type = statetypeset
trigger1 = animelemtime(4)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State IDCLIP]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Throw - Part 2
[Statedef 810]
type = S
movetype = A
physics = S
ctrl = 0
anim = 810
velset = 0,0
sprpriority = 1

[State 810, PSND]
type = playsnd
trigger1 = time = 0
value = 1,0

[State 801, Tech Success]
type = ChangeState
triggerall = numtarget
triggerall = var(14)>0
trigger1 = (target,command = "holdfwd" || target,command = "holdback") && target,command != "holdup" && target,command != "holddown"
trigger1 = (target,AILevel=0)&&(target,command = "x" || target,command = "y" || target,command = "z")
trigger2 = (target,command = "holdfwd" || target,command = "holdback") && target,command != "holdup" && target,command != "holddown"
trigger2 = (target,AILevel=0)&&(target,command = "a" || target,command = "b" || target,command = "c")
trigger3 = (target,AILevel>0)&&(random<=floor(100*AIlevel*AIlevel/64.0))
trigger4 = (target,name="Training")&&(target,var(16)=1)
value = 890

[State 810, Throw Escape]
type = VarAdd
trigger1 = var(14)>0
var(14) = -1

[State Eat my shiz loser]
type = PlaySnd
trigger1 = animelemtime(6)=0||animelemtime(9)=0||animelemtime(12)=0||animelemtime(15)=0||animelemtime(18)=0||animelemtime(19)=0
value = S0,1

[State SHH]
type = PlaySnd
trigger1 = animelemtime(3)=2 
value = S1100,10

[State 800, T]
type = turn
trigger1 = time = 0
trigger1 = var(10)=1

[State fack]
type = TargetState
trigger1 = time = 0
value = 850
[State 801, TF]
type = targetfacing
trigger1 = time = 0
value = -1
id = 800

;ID = 123
[State Super KaixAsuna action]
type = TargetBind
trigger1 = animelemtime(19)<0
time = 1
;id =123
pos = 45,0

[State GRAB YOUR DICK AND DOUBLE CLICK]
type = NotHitBy
trigger1 = animelemtime(19)<0
value = SCA
[State FOR PORN PORN PORN]
type = PlayerPush
trigger1 = animelemtime(19)<0
value = 0

[State ILL FUKKIN KILL YO]
type = Explod
trigger1 = animelemtime(3)=2
anim = 811
ID = 811
pos = 45,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
pausemovetime = 0
scale = 1,1
ontop = 1
ownpal = 1
removeongethit = 0

[State Hey everybody, I'm looking at Kai pron]
type = ModifyExplod
trigger1 = AnimelemTime(3)>=2 && AnimElemTime(3)<=12
ID =811
scale = 1,(AnimElemTime(3)-2)/10.0
trans = addalpha
alpha = floor(25.6*(AnimElemTime(3)-2)),256

[State Pain to Rice cuz he stole Koa]
type = TargetLifeAdd
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%5=0
value = -8;10
kill = 1
[State Pain to Rice cuz he stole Koa]
type = PowerAdd
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%5=0
value = 9
[State Pain to Rice cuz he stole Koa]
type = TargetPowerAdd
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%10=0
value = 4
[State Pain to Rice cuz he stole Koa]
type = TargetPowerAdd
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%10=5
value = 5

[State Ass]
type = HitAdd
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%5=0
value = 1
[State CLEANING STOP]
type = Explod
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%5=0
anim = 8015+(random%2)
pos = 45,-35
random =30,40
postype = p1
facing = 1
ontop = 1
[State hitsondz]
type = PlaySnd
trigger1 = animelemtime(19)<0
trigger1 = Animelemtime(3)>2
trigger1 = (AnimElemTime(3)-2)%5=0
value = S1,2
channel = 3

[State 810, Additional Proration]
type = varset
trigger1 = animelemtime(19)=0
trigger1 = (var(4):=1)||1;Set proration flag
fvar(10)=fvar(10)*0.9

[State HOW ABOUT I KICK YOUR ASS]
type = TargetState
trigger1 = animelemtime(19)=0
value = 853
;ID = 123

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !numtarget(800)
trigger1 = animelemtime(19)<0
value = 891

[State IDKICK FUKING ASS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Throw Tech Success
[StateDef 890]
type = S
physics = N
movetype = A
anim = 5945
ctrl = 0
velset = 0,0
sprPriority = 1

[State 890, PSND]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = 890,0
channel = 0

[State 890, PSND]
type = PlaySnd
trigger1 = time = 0
value = 890,10

[State 890, PA]
type = PosAdd
trigger1 = time = 0
x = 24

[State 890, PS]
type = PosSet
trigger1 = time = 0
y = 0

[State 890, TB]
type = TargetBind
trigger1 = time = 0
trigger1 = numtarget
pos = 0,0

[State 890, TS]
type = TargetState
trigger1 = time = 0
trigger1 = numtarget
value = 895

[State 890, TF]
type = TargetFacing
trigger1 = time = 0
trigger1 = numtarget
value = -1

[State 890, NHB]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 890, PP]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
persistent = 4
anim = 8020
ID = 8000
pos = 0,-70
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ontop = 1
ownpal = 1
removeongethit = 0
pausemovetime = 999999
supermovetime = 999999

[State 890, VS]
type = VelSet
trigger1 = time = 0
x = -8
y = 0

[State 890, VM]
type = veladd
trigger1 = time>=0
trigger1 = vel x < 0
x = 0.5

[State 890, PA]
type = posadd
triggerall = numtarget
trigger1 = target,frontedgebodydist <= abs(target,vel x + target,const(size.ground.front))
trigger1 = target,vel x > 0.0
trigger2 = target,backedgebodydist <= abs(target,vel x - target,const(size.ground.back))
trigger2 = target,vel x < 0.0
x = cond((target,pos x - pos x) * facing > 0, -abs(target,vel x), abs(target,vel x))

[State 890, CS]
type = ChangeState
trigger1 = time >= 27
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Throw Escape Failsafe
[StateDef 891]
type = S
physics = N
movetype = A
anim = 5945
ctrl = 0
velset = 0,0
sprPriority = 1

[State 890, PSND]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = 890,0
channel = 0

[State 890, PSND]
type = PlaySnd
trigger1 = time = 0
value = 890,10

[State 890, PA]
type = PosAdd
trigger1 = time = 0
x = 24

[State 890, PS]
type = PosSet
trigger1 = time = 0
y = 0

[State 890, NHB]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 890, PP]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
persistent = 4
anim = 8020
ID = 8000
pos = 0,-70
postype = p1 ;p2,front,back,left,right
facing = 1
removetime = -2
pausemovetime = 0
scale = 1,1
sprpriority = 5
ontop = 1
ownpal = 1
removeongethit = 0
pausemovetime = 999999
supermovetime = 999999

[State 890, CS]
type = ChangeState
trigger1 = time >= 27
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Target Throw Escape
[StateDef 895]
type = S
physics = N
moveType = H
ctrl = 0
velSet = 0,0
sprPriority = 0

[State 895, PS]
type = PosSet
trigger1 = time = 0
y = 0

[State 895, CA]
type = ChangeAnim
trigger1 = time = 0
value = ifElse(SelfAnimExist(5940),5940,130)

[State 895, CA]
type = ChangeAnim
trigger1 = time = 0
trigger1 = !selfanimexist(5945)
trigger1 = selfanimexist(5940)
value = 5940

[State 895, CA]
type = ChangeAnim
trigger1 = time = 0
trigger1 = !selfanimexist(5945)
trigger1 = !selfanimexist(5940)
trigger1 = selfanimexist(5910)
value = 5910

[State 895, CA]
type = ChangeAnim
trigger1 = time >= 20
trigger1 = anim = 130
value = 140

[State 895, NHB]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 895, PP]
type = PlayerPush
trigger1 = 1
value = 0

[State 890, VS]
type = VelSet
trigger1 = time = 0
x = -8
y = 0

[State 890, VM]
type = veladd
trigger1 = time>=0
trigger1 = vel x < 0
x = 0.5

[State 895, CS]
type = SelfState
trigger1 = Time >= 27
value = 0
ctrl = 1