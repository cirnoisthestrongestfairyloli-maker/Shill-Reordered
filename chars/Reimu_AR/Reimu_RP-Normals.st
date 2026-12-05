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

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 200,0
channel = 0

[State 200, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,0

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(0*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(24*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
getpower = 40,40
givepower = 20,20
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-34
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 16+1*((var(42)=1))            ;Time that the opponent slides back
ground.hittime = 16+1*((var(42)=1))         ;Time opponent is in hit state
air.hittime = 13+1*((var(42)=1))       ;Time before opponent regains control in air
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -4.1             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -4.1,-5           ;(X,Y)-velocity at which opponent is pushed
yaccel = 0.5
p2facing = 1
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.96*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(4)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 200, 7]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Forward Light Attack
[Statedef 205]
type = S
movetype = A
physics = S
ctrl = 0
anim = 205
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

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 200,0
channel = 0

[State 200, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,3

[State 1000, Explod]
Type = Explod
Trigger1 = animelemtime(5)=0
Anim = 20205
ID = 20205
Pos = 60,-50
PosType = P1
scale = 1.0,2.0
SprPriority = 5
OnTop = 0
OwnPal = 1
removeongethit=1
ignorehitpause = 1

[State 205, VS]
type = velset
trigger1 = animelemtime(5)=[0,5]
x = 5.0

[State 205, W]
type = Width
trigger1 = animelemtime(4)>=0 && animelemtime(7)<0
value = 34,0
ignorehitpause = 1

[State 200, Hitdef]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(1*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(55*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium
guardflag = M
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8000+(random%2)
guard.sparkno = S8030
sparkxy = -10,-40
hitsound = s1,0
guardsound = s2,0
ground.slidetime = 18+3*(var(42)=1)            ;Time that the opponent slides back
ground.hittime = 18+3*(var(42)=1)         ;Time opponent is in hit state
air.hittime = 15+3*(var(42)=1)       ;Time before opponent regains control in air
guard.slidetime = 10
guard.hittime = 10
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.velocity = -5.0-5.5*(var(42)=1),-6.5*(var(42)=1)              ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -5.0-5.5*(var(42)=1),-5.0-1.5*(var(42)=1)            ;(X,Y)-velocity at which opponent is pushed
getpower = 60,60
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
p2facing = 1
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 205, Counterhit Wallslam]
type = targetstate
trigger1 = movehit
trigger1 = var(42)
value = 260
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(7)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 200, 7]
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
var(33) = var(33) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 210,0
channel = 0

[State 210, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 210, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(2*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
trigger1 = !movecontact && !movereversed
attr = S,NA
animtype = Medium
air.animtype = Medium
priority = 4,Hit
damage = ceil(45*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
hitflag = MAF
guardflag = M
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,1
guardsound = s2,0
ground.type = High
ground.slidetime = 19+3*((var(42)=1))
ground.hittime = 19+3*((var(42)=1))
air.hittime = 16+3*((var(42)=1))
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -4,0
air.velocity = -4,-4.5
guard.velocity = -7
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 60,60
givepower = 30,30
p2facing = 1
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(4)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 210, 5]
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
var(33) = var(33) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 215, VelS]
type = posadd
trigger1 = animelemtime(3)=0
x = 25

[State 215, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
movetype = I

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 210,0
channel = 0

[State 210, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,1

[State 210, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(3*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = S,NA
animtype = Medium
priority = 4,Hit
damage = ceil(60*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
hitflag = MAF
guardflag = H
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-35
hitsound = s1,1
guardsound = s2,0
ground.type = High
ground.slidetime = 19+3*((var(42)=1))
ground.hittime = 19+3*((var(42)=1))
air.hittime = 16+3*((var(42)=1))
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -6
air.velocity = -6,-4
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
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(5)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 410, 4]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Back Medium Attack
[Statedef 216]
type = S
movetype = A
physics = S
ctrl = 0
anim = 216
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 216, NotHitBy]
type = NotHitBy
trigger1 = animelemtime(8)<0
value = ,AP
time = 1
ignorehitpause = 1

[State 215, STS]
type = statetypeset
trigger1 = animelemtime(6)=0
movetype = I

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 210,0
channel = 0

[State 216, STS]
type = statetypeset
trigger1 = animelemtime(3)=0
statetype = S;A
physics = N

[State 216, VS]
type = velset
trigger1 = animelemno(0)=[3,7];time(3)=0
x = cond(var(10)<=1,-4.0,4.0);-4.0

[State 216, Offset]
type = offset
trigger1 = animelemno(0)=[3,7]
y = -4-4*(animelemtime(3))+floor(0.2*(animelemtime(3)**2))
ignorehitpause = 1

[State 210, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State 210, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(4*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = S,NA
animtype = Medium
priority = 4,Hit
damage = ceil(60*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
hitflag = MAF
guardflag = MA
pausetime = 10,10
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-35-4-4*(animelemtime(3))+floor(0.2*(animelemtime(3)**2))
hitsound = s1,1
guardsound = s2,0
ground.type = High
ground.slidetime = 18+3*((var(42)=1))
ground.hittime = 18+3*((var(42)=1))
air.hittime = 18+3*((var(42)=1))
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -6
air.velocity = -6,-4
yaccel = 0.5
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 80,80
givepower = 40,40
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
id = 555

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 216, VS]
type = statetypeset
trigger1 = animelemtime(8)=0
;trigger2 = pos y > 0
physics = S
statetype = S

[State 216, PSND]
type = playsnd
trigger1 = animelemtime(9)=0
value = 40,0

[State 216, VS]
type = velset
trigger1 = animelemtime(8)=0
y = 0
x = 0

[State 216, VS]
type = posset
trigger1 = animelemtime(8)=0
trigger2 = pos y > 0
y = 0

[State 410, 4]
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
var(33) = var(33) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 420,0
channel = 0

[State 220, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,2

[State 230, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(5*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = S,NA
animtype = Hard
damage = ceil(70*fvar(11)*ifelse(var(42),1.25,1.0)),0
hitflag = MAF
guardflag = M
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = 0,-75
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 21+3*((var(42)=1))
ground.hittime = 21+3*((var(42)=1))
air.hittime = 21+3*((var(42)=1))
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -6.0
air.velocity = -6.0,-3.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 90,90
givepower = 45,45
p2facing = 1
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 230, 3]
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

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 420,0
channel = 0

[State 205, W]
type = Width
trigger1 = animelemtime(5)>=0 && animelemtime(8)<0
value = 34,0
ignorehitpause = 1

[State 225, PA]
type = posadd
trigger1 = animelemtime(5)=0
x = 5

[State 220, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,2

[State 230, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(6*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = S,NA
animtype = Hard
damage = ceil(65*fvar(11)*ifelse(var(42),1.25,1.0)),0
hitflag = MAF
guardflag = M
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = 0,-40
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 24+3*((var(42)=1))
ground.hittime = 24+3*((var(42)=1))
air.hittime = 24+3*((var(42)=1))
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -8
air.velocity = -8,-3.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 90,90
givepower = 45,45
p2facing = 1
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 230, 3]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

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
var(33) = var(33) | floor(exp(7*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 200,0
channel = 0

[State 400, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,0

[State 400, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(7*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = C,NA
damage = ceil(25*fvar(11)*ifelse(var(42),1.25,1.0)),0
priority = 4,Hit
animtype = Light
hitflag = MAF
guardflag = L
pausetime = 8,8
sparkno = S8000+(random%2)
guard.sparkno = S8030
sparkxy = -10,-10
hitsound = s1,0
guardsound = s2,0
ground.type = Low
ground.slidetime = 16+1*((var(42)=1))
ground.hittime = 16+1*((var(42)=1))
air.hittime = 13+1*((var(42)=1))
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -4.2
air.velocity = -4.2,-4.8
getpower = 40,40
givepower = 20,20
p2facing = 1
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
id = 555
air.fall = 1
fall.recover = 1
fall.recovertime = 120

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.92*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(5)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 400, 4]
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
anim = 410+0*floor(var(24):=0)+0*floor(var(57):=0)
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(8*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
value = 420,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(3)=0
trigger2 = animelemtime(7)=0
trigger3 = animelemtime(11)=0
value = 0,0

[State 410, MHR]
type = movehitreset
trigger1 = animelemtime(7)=0
trigger2 = animelemtime(11)=0

[State 430, 2]
type = HitDef
triggerall = ifelse((var(33)&floor(exp(8*ln(2)) + 0.5)),0,1) || var(24)
triggerall = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089])) || var(24)
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(3)>=0 && animelemtime(5)<0
trigger2 = animelemtime(7)>=0 && animelemtime(9)<0
trigger3 = animelemtime(11)>=0 && animelemtime(13)<0
attr = C,NA
damage = ceil(17*(fvar(11)/cond(var(57)=1,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Medium
hitflag = MAF
guardflag = L
priority = 4,Hit
pausetime = 5,5
sparkno = s8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-6
hitsound = s1,1
guardsound = s2,0
ground.type = Low
ground.slidetime = 19+3*((var(42)=1))
ground.hittime = 19+3*((var(42)=1))
air.hittime= 16+3*((var(42)=1))
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -3.0
guard.velocity = -3.0
airguard.velocity = -3.0,-1.5
air.type = Low
air.velocity = -3.0,-6
yaccel = 0.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 20,20
givepower = 10,10
p2facing = 1
id = 555

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(555) && movehit
trigger1 = target(555),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 1;Change index
ignorehitpause = 1
persistent = 0

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(3)>=0 && animelemtime(5)<1
trigger1 = movehit;=1
fvar(10) = fvar(10)*0.94*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(7)>=0 && animelemtime(9)<1
trigger1 = movehit;=1
fvar(10) = fvar(10)*0.94*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(11)>=0 && animelemtime(13)<1
trigger1 = movehit;=1
fvar(10) = fvar(10)*0.94*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(13)>=0
trigger2 = animelemtime(11)>=0 && animelemtime(13)<0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 410, 4]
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
var(33) = var(33) | floor(exp(9*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 420, Width]
type = width
trigger1 = animelemtime(4)>=0 && animelemtime(8)<0
edge = 32,0
ignorehitpause = 1

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 210,0
channel = 0

[State 1000, Explod]
Type = Explod
Trigger1 = animelemtime(4)=0
Anim = 1006
ID = 1006
Pos = 0,0
PosType = P1
SprPriority = 2
OnTop = 0
OwnPal = 1
ignorehitpause = 1

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 0,2

[State 1203, VelMul]
Type = Statetypeset
Trigger1 = animelemtime(4)=0
physics = N

[State 210, PSND]
type = velset
trigger1 = animelemtime(4)=0
x = 5.0

[State 1203, VelMul]
Type = VelMul
Trigger1 = animelemtime(7)>=0 && animelemtime(10)<0
X = 0.9

[State 1203, VelMul]
Type = Statetypeset
Trigger1 = animelemtime(10)=0
physics = C

[State 430, 2]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(9*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(8)<0
trigger1 = !movecontact && !movereversed
attr = C,NA
damage = ceil(70*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Hard
hitflag = MAF
guardflag = L
priority = 4,Hit
pausetime = 10,10
sparkno = s8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-10
hitsound = s1,2
guardsound = s2,0
ground.type = Low
ground.slidetime = 26+3*((var(42)=1))
ground.hittime = 26+3*((var(42)=1))
air.hittime = 26+3*((var(42)=1))
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -1.5,-5.7
guard.velocity = -8.0
airguard.velocity = -2.0,-1.5
air.type = High
air.velocity = -1.5,-6
yaccel = 0.75
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
fall = 1
fall.recover = 0
fall.yvelocity = 0
getpower = 90,90
givepower = 45,45
p2facing = 1
id = 420

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.75*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(8)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 420, Custom Trip]
type = TargetState
triggerall = numtarget(420)
trigger1 = target,stateno!=[120,155]
trigger1 = movehit=1 && !movereversed
trigger1 = !target(420),ishelper
trigger1 = target(420),time=0 && target(420),movetype=H
value = 470
ID = 420
ignorehitpause = 1
persistent = 0

[State 430, 3]
type = ChangeState
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
;Forward Crouching Heavy Attack
[Statedef 425]
type = C
movetype = A
physics = C
ctrl = 0
anim = 425
sprpriority = 1
juggle = 0
facep2 = 1

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(0*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 425, VS]
type = velset
trigger1 = animelemtime(5)=0
x = 10

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 420,0
channel = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 0,2

[State 430, 2]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(0*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = C,NA
damage = ceil(70*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4,Hit
pausetime = 10,10
sparkno = s8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-55
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 26+3*((var(42)=1))
ground.hittime = 26+3*((var(42)=1))
air.hittime = 26+3*((var(42)=1))
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -1.0,-8.0
air.type = High
air.velocity = -1.0,-8.0
yaccel = 0.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
fall = 1
fall.recover = 0
getpower = 90,90
givepower = 45,45
p2facing = 1
id = 425

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 425
ignorehitpause = 1

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 430, 3]
type = ChangeState
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
; Jump Light Attack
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
var(34) = var(34) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 200,0
channel = 0

[State 400, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,0

[State 400, 2]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(1*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(4)>=0 && animelemtime(6)<0
trigger1 = !movecontact && !movereversed
attr = A,NA
damage = ceil(36*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
priority = 4,Hit
animtype = Light
hitflag = MAF
guardflag = HA
pausetime = 8,8
sparkno = S8000+(random%2)
guard.sparkno = S8030
sparkxy = -10,-52
hitsound = s1,0
guardsound = s2,0
ground.type = High
ground.slidetime = 17+1*((var(42)=1))
ground.hittime = 17+1*((var(42)=1))
air.hittime = 14+1*((var(42)=1))
guard.slidetime = 11
guard.hittime = 11
ground.velocity = -4.1
air.velocity = -4.1,-3
getpower = 40,40
givepower = 20,20
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
p2facing = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.9*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; Jump Medium Attack
[Statedef 610]
type = A
movetype = A
physics = A
ctrl = 0
anim = 610+0*floor(var(24):=0)+0*floor(var(57):=0)
sprpriority = 1
juggle = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(2*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 210,0
channel = 0

[State 210, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 610, Helper]
Type = Helper
Trigger1 = animelemtime(3)=0
Name = "Gohei FX"
ID = 610
StateNo = 611
PosType = P1
Pos = 70,-30
ownpal = 1

[State 410, MHR]
type = movehitreset
trigger1 = animelemtime(5)=0
trigger2 = animelemtime(7)=0

[State 210, 2]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1)
triggerall = p2stateno != 5040
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
attr = A,NA
animtype = Medium
damage = ceil(16*(fvar(11)/cond(var(57)=2,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
priority = 4,Hit
hitflag = MAF
guardflag = HA
pausetime = 6,6
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,1
guardsound = s2,0
ground.type = High
ground.slidetime = 14+3*((var(42)=1))
ground.hittime = 14+3*((var(42)=1))
air.hittime = 14+3*((var(42)=1))
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -4
air.velocity = -4,-4.5
yaccel = 0.5
getpower = 20,20
givepower = 10,10
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 555

[State 210, 2]
type = HitDef
triggerall = ifelse((var(34)&floor(exp(2*ln(2)) + 0.5)),0,1) || var(24)
triggerall = p2stateno != 5040
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(5)>=0 && animelemtime(6)<0
trigger2 = animelemtime(7)>=0 && animelemtime(8)<0
attr = A,NA
animtype = Med
damage = ceil(16*(fvar(11)/cond(var(57)=2,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
priority = 4,Hit
hitflag = MAF
guardflag = MA
pausetime = 6,6
sparkno = S8010+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,1
guardsound = s2,0
ground.type = High
ground.slidetime = 14+3*((var(42)=1))
ground.hittime = 14+3*((var(42)=1))
air.hittime = 14+3*((var(42)=1))
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -4
air.velocity = -4,-4.5
yaccel = 0.5
getpower = 20,20
givepower = 10,10
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
p2facing = 1
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 555

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(555) && movehit
trigger1 = target(555),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 2;Change index
ignorehitpause = 1
persistent = 0

[State 210, Multihit]
type = varset
trigger1 = movecontact
var(24) = 1
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(3)>=0 && animelemtime(4)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(5)>=0 && animelemtime(6)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(7)>=0 && animelemtime(8)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(8)>=0
trigger2 = animelemtime(7)>=0 && animelemtime(8)<0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;-----------------------
; Gohei FX
[Statedef 611]
anim = 611
velset = 0,0
sprpriority = 3

[State 611, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 611, ASS]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
ignorehitpause = 1

[State 611, BTR]
Type = BindToRoot
Trigger1 = 1
Pos = 70,-30
ignorehitpause = 1

[State 611, Destroy]
type = changestate
trigger1 = root,stateno = 610
trigger1 = root,animelemtime(7)>=0
value = 612

[State 611, Zeeky]
type = destroyself
trigger1 = root,stateno != 610

;-----------------------
; Gohei FX
[Statedef 612]
velset = 0,0
sprpriority = 3

[State 611, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-32*time,256
ignorehitpause = 1

[State 611, ASS]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
ignorehitpause = 1

[State 611, BTR]
Type = BindToRoot
Trigger1 = 1
Pos = 70,-30
ignorehitpause = 1

[State 611, Zeeky]
type = destroyself
trigger1 = root,stateno != 610
trigger2 = time >= 8
trigger3 = root,stateno = 610
trigger3 = root,animelemtime(3)>=0
trigger3 = root,animelemtime(9)<0

;---------------------------------------------------------------------------
; Jump Heavy Attack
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
var(34) = var(34) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 420,0
channel = 0

[State 620, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,2

[State 620, HD]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(3*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
trigger1 = !movecontact && !movereversed
attr = A,NA
damage = ceil(80*fvar(11)*ifelse(var(42),1.25,1.0)),0                   ;Damage that move inflicts, guard damage
hitflag = MAF
guardflag = HA
priority = 4,Hit
pausetime = 10,10
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-56
hitsound = s1,2
guardsound = s2,0
animtype = Hard
air.animtype = Back
ground.type = High
ground.slidetime = 14+3*((var(42)=1))
ground.hittime = 14+3*((var(42)=1))
air.hittime = 20+3*((var(42)=1))
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -4.1
air.velocity = -4.1,-2.5
yaccel = 0.5
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 90,90
givepower= 45,45
p2facing = 1
id = 555
air.fall = 1
fall.recover = 1
fall.recovertime = 120

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, Fantasy Heaven Hit Counter]
type = varadd
trigger1 = movehit
trigger1 = var(17)>0
var(16) = 1
ignorehitpause = 1
persistent = 0

[State 0, RECOVERY FRAMES]
type = StateTypeSet
trigger1 = animelemtime(4)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
;Throw
[Statedef 800]
type = S
movetype = A
physics = S
ctrl = 0
anim = 800
sprpriority = 1

[State 800, CS]
type = changestate
trigger1 = numtarget(800)
trigger1 = movehit
value = 810+(var(10))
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
trigger1 = animelemtime(2)=0
var(10)=ifelse(command="holdback",1,0)

[State 220, 1]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = 0,3

[State 800, HD]
type = HitDef
trigger1 = animelemtime(2)>=0 && animelemtime(3)<0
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

[State 800, FLAG RECOVERY]
type = statetypeset
trigger1 = animelemtime(3)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 800, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Fwd Grab - Part 2
[Statedef 810]
type = S
movetype = A
physics = N
ctrl = 0
anim = 801
velset = 0,0
sprpriority = 1

[State 810, PSND]
type = playsnd
trigger1 = time = 0
value = 1,0

[State 801, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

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

[State 810, TS]
type = targetstate
trigger1 = time = 0
value = 850

[State 801, TF]
type = targetfacing
trigger1 = time = 0
value = -1
id = 800

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = 36,0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 420,0
channel = 0

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 0,3

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1,2

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(4)=0
id = 800
value = -ceil(90.0*fvar(10))

[State 810, TPA]
type = targetpoweradd
trigger1 = animelemtime(4)=0
id = 800
value = 40

[State 810, PSND]
type = varset
trigger1 = animelemtime(4)=0
trigger1 = (var(4):=1)||1;Set proration flag
fvar(10)=fvar(10)*0.9

[State 810, PA]
type = poweradd
trigger1 = animelemtime(4)=0
value = 80

[State 810, Hitspark]
type = explod
trigger1 = animelemtime(4)=0
id = 8000
removetime = 15
scale = 1.0,1.0
anim = 8010+(random%2)
pos = 48,-38
postype = p1
ownpal = 1
sprpriority = 5

[State 810, TS]
type = targetstate
trigger1 = animelemtime(4)=0
value = 851

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !numtarget(800)
trigger1 = animelemtime(4)<0
value = 891

[State 810, State End]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Back Grab - Part 2
[Statedef 811]
type = S
movetype = A
physics = N
ctrl = 0
anim = 802
velset = 0,0
sprpriority = 2

[State 810, PSND]
type = playsnd
trigger1 = time = 0
value = 1,0

[State 801, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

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

[State 810, TS]
type = targetstate
trigger1 = time = 0
value = 860

[State 801, TF]
type = targetfacing
trigger1 = time = 0
value = -1
id = 800

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = 36,0

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 210,0
channel = 0

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 0,3

[State 802, TB]
type = targetbind
trigger1 = animelemtime(2)=0
id = 800
pos = 25,0

[State 802, TB]
type = targetbind
trigger1 = animelemtime(4)=0
id = 800
pos = 10,0

[State 802, TB]
type = targetbind
trigger1 = animelemtime(5)=0
id = 800
pos = -41,0

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(5)=0
id = 800
value = -ceil(90.0*fvar(10))

[State 810, TPA]
type = targetpoweradd
trigger1 = animelemtime(5)=0
id = 800
value = 40

[State 810, PA]
type = poweradd
trigger1 = animelemtime(5)=0
value = 80

[State 810, PSND]
type = varset
trigger1 = animelemtime(5)=0
trigger1 = (var(4):=1)||1;Set proration flag
fvar(10)=fvar(10)*0.9

[State 801, TF]
type = targetfacing
trigger1 = animelemtime(5)=0
value = 1
id = 800

[State 810, TS]
type = targetstate
trigger1 = animelemtime(5)=0
value = 861

[State 810, Width]
type = null;width
trigger1 = animelemtime(5)=0
edge = 0,50

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !numtarget(800)
trigger1 = animelemtime(5)<0
value = 891

[State 810, State End]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Air Throw
[Statedef 820]
type = A
movetype = A
physics = N
ctrl = 0
anim = 810
sprpriority = 1

[State 800, CS]
type = changestate
trigger1 = numtarget(810)
trigger1 = movehit
value = 830
ignorehitpause = 1
persistent = 0

[State 800, Tech Reset]
type = varset
trigger1 = 1
var(14) = 0

[State 800, Tech Set]
type = varset
trigger1 = numenemy
trigger1 = enemynear(0),statetype = A
trigger1 = enemynear(0),stateno = [0,999]
trigger1 = enemynear(0),stateno != [200,799]
trigger1 = enemynear(0),stateno != [100,119]
var(14) = 15

[State 800, VS]
type = varset
trigger1 = animelemtime(4)=0
var(10)=ifelse(command="holdback",1,0)

[State 220, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,3

[State 800, HD]
type = HitDef
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = var(30)=0 ;Throw Limited
attr = A,NT
hitflag = A-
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
id = 810
numhits = 0

[State 810, FLAG RECOVERY]
type = statetypeset
trigger1 = animelemtime(5)=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State ASS]
type = AttackDist
trigger1 = 1
value = 0

[State 810, VelAdd]
type = VelAdd
trigger1 = 1
y = 0.5

[State 800, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 831
ctrl = 0

;---------------------------------------------------------------------------
;Air Grab - Part 2
[Statedef 830]
type = A
movetype = A
physics = N
ctrl = 0
anim = 811
velset = 0,0
sprpriority = 1

[State 830, PSND]
type = playsnd
trigger1 = time = 0
value = 1,0

[State 810, T]
type = turn
trigger1 = animelemtime(2) = 0
trigger1 = var(10)>0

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
;;trigger4 = 1 ;;DEBUG
value = 890+2*(statetype=A)

[State 810, Throw Escape]
type = VarAdd
trigger1 = var(14)>0
var(14) = -1


[State 801, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 800,0
channel = 0

[State 810, TS]
type = targetstate
trigger1 = time = 0
value = 870
id = 810

[State 801, TF]
type = targetfacing
trigger1 = time = 0
trigger2 = animelemtime(2) = 0
value = -1
id = 810

[State 801, PP]
type = playerpush
trigger1 = 1
value = 0

[State 810, Bind]
type = TargetBind
trigger1 = time = 0
pos = 6,0

[State 810, Bind]
type = TargetBind
trigger1 = animelemtime(2)=0
pos = -18,-61

[State 810, Bind]
type = TargetBind
trigger1 = animelemtime(4)=0
pos = 26,-16

[State 810, TS]
type = targetstate
trigger1 = animelemtime(4)=0
value = 871
id = 810

[State 210, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 420,0
channel = 0

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 0,3

[State 810, TLA]
type = targetlifeadd
trigger1 = animelemtime(4)=0
id = 810
value = -ceil(90.0*fvar(10))

[State 810, PSND]
type = varset
trigger1 = animelemtime(4)=0
trigger1 = (var(4):=1)||1;Set proration flag
fvar(10)=fvar(10)*0.9

[State 810, TPA]
type = targetpoweradd
trigger1 = animelemtime(4)=0
id = 810
value = 40

[State 810, PA]
type = poweradd
trigger1 = animelemtime(4)=0
value = 80

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !numtarget(810)
trigger1 = animelemtime(4)<0
value = 891

[State 0, VelAdd]
type = VelAdd
trigger1 = animelemtime(9)>0
x = 0
y = 0.5
;ignorehitpause = 
;persistent = 

[State 800, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 831
ctrl = 0

;---------------------------------------------------------------------------
; Air Throw Land
[Statedef 831]
type = S
movetype = I
physics = S
velset = 0,0
anim = 47
ctrl = 0

[State 1001, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1001, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1001, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Throw Tech Success
[StateDef 890]
type = S
physics = N
movetype = A;I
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
value = 1,9

[State 890, T]
type = null;turn
trigger1 = time = 0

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
x = -8;-6.14
y = 0

[State 890, VM]
type = veladd;mul
trigger1 = time>=0
trigger1 = vel x < 0
x = 0.5;85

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
type = U;S
physics = N
movetype = A;I
anim = 5945
ctrl = 0
velset = 0,0
sprPriority = 1

[State 891, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
ignorehitpause = 1

[State 890, PSND]
type = PlaySnd
trigger1 = animelemtime(2)=0
value = 890,0
channel = 0

[State 890, PSND]
type = PlaySnd
trigger1 = time = 0
value = 890,10

[State 890, T]
type = null;turn
trigger1 = time = 0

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
value = cond(statetype!=A,0,50)
ctrl = cond(statetype!=A,1,0)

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
x = -8;-6.14
y = 0

[State 890, VM]
type = veladd;mul
trigger1 = time>=0
trigger1 = vel x < 0
x = 0.5;85

[State 895, CS]
type = SelfState
trigger1 = Time >= 27
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Throw Tech Success - Air
[StateDef 892]
type = A
physics = N
movetype = A;I
anim = 5040
ctrl = 0
velset = 0,0
sprPriority = 1

[State 890, PSND]
type = PlaySnd
trigger1= time = 0
value = 890,10

[State 890, PSND]
type = PlaySnd
trigger1 = animelemtime(1)=0
value = 890,0
channel = 0

[State 890, T]
type = null;turn
trigger1 = time = 0

[State 890, TB]
type = TargetBind
trigger1 = time = 0
trigger1 = numtarget
pos = 30,0

[State 890, TS]
type = TargetState
trigger1 = time = 0
trigger1 = numtarget
value = 896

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
ignoreHitPause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
persistent = 4
anim = 8020
ID = 8000
pos = 0,-70
postype = p1  ;p2,front,back,left,right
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
x = -3.0
y = -8.0

[State 890, VM]
type = veladd;mul
trigger1 = time
y = 0.5;85

[State 890, CS]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 52
ctrl = 0

;------------------------
;Target Throw Escape - Air
[StateDef 896]
type = A
physics = N
moveType = H
ctrl = 0
velSet = 0,0
sprPriority = 0

[State 895, CA]
type = ChangeAnim
trigger1 = time = 0
value = 5040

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
x = -3.0
y = -8.0

[State 890, VM]
type = veladd;mul
trigger1 = time
y = 0.5;85

[State 890, CS]
type = SelfState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 52
ctrl = 0