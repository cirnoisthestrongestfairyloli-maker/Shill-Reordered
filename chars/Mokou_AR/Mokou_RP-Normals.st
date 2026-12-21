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

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(13) = ceil(4*fvar(13))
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

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 200,0
channel = 0

[State 240, 1]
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
damage = ceil((20+5*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),5*(var(16)=2)                   ;Damage that move inflicts, guard damage
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-46
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 16+1*(var(42))             ;Time that the opponent slides back
ground.hittime = 16+1*(var(42))             ;Time opponent is in hit state
air.hittime = 16+1*(var(42))             ;Time opponent is in hit state
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.5,-2.0           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.928*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.928*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(4)>=0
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

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 210,0
channel = 0

[State 210, PA]
type = posadd
trigger1 = animelemtime(6)=0
x = 5

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 0,1

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(7)=0
var(13) = ceil(14*fvar(13))
[State 210, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(7)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13));15
ignorehitpause = 1
persistent = 0
[State 210, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(7)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(1*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(7)>=0 && animelemtime(8)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((50+12*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),12*(var(16)=2)                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-46
hitsound = s1,1                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 21+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 21+3*(var(42))             ;Time opponent is in hit state
air.hittime = 21+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 13
guard.hittime = 13
ground.velocity = -5.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -5.0,-2.0           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(8)>=0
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
trigger1 = animelemtime(7)=0
value = 220,0
channel = 0

[State 215, PA]
type = posadd
trigger1 = animelemtime(2)=0
x = 5
[State 215, PA]
type = posadd
trigger1 = animelemtime(7)=0
x = 25

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(7)=0
value = 0,1

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(7)=0
var(13) = ceil(24*fvar(13))
[State 200, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(7)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13));20
ignorehitpause = 1
persistent = 0
[State 200, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(7)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 200, Hitdef1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(2*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(7)>=0 && animelemtime(8)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((80+20*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),20*(var(16)=2)                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = H                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-46
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 20+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 20+3*(var(42))             ;Time opponent is in hit state
air.hittime = 20+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -6.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -6.0,10.0           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(8)>=0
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
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,1

[State 220, VS]
type = velset
trigger1 = animelemtime(4)=0
x = 5

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
var(13) = ceil(18*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(5)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13));20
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

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(3*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(5)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((70+17*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),17*(var(16)=2)                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Heavy                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-57
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 25+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 25+3*(var(42))             ;Time opponent is in hit state
air.hittime = 25+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -6.0             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -6.0,-6.0           ;(X,Y)-velocity at which opponent is pushed
getpower = 120,120
givepower = 60,60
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
fvar(10) = fvar(10)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)>=0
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
anim = 225+0*floor(var(24):=0)+0*floor(var(39):=0)+0*floor(var(57):=0)
sprpriority = 1
juggle = 0
facep2 = 1

;Abstract Reordered: hold C during the wind-up to charge Flame Punch (var(59) = charge ticks, full at 24).
;A fully charged punch sends the opponent into a wall bounce (state 260), like the counter-hit version.
[State 225, AR charge reset]
type = VarSet
trigger1 = time = 0
var(59) = 0

[State 225, AR charge count]
type = VarAdd
trigger1 = animelemno(0) = 2 && command = "holdz" && var(59) < 24 && time > 0
var(59) = 1
ignorehitpause = 1

[State 225, AR charge hold]
type = ChangeAnim
trigger1 = animelemno(0) = 2 && command = "holdz" && var(59) < 24 && time > 0
value = Anim
elem = 2

[State 225, AR charge glow]
type = PalFX
trigger1 = var(59) >= 24 && Time % 6 = 0
time = 3
add = 120, 60, 0


[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(33) = var(33) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 225, VS]
type = velset
trigger1 = animelemtime(3)>=0 && animelemtime(6)<0
x = 5.5

[State 225, Flame]
type = Explod
trigger1 = animelemtime(3)=0
anim = 20225
id = 20225
pos = 20,-37
posType = P1
scale = 0.6,0.75
bindtime = 19
ownpal = 1
sprpriority = 5
ignorehitpause = 0
removeongethit = 1

[State 225, New TexMEX Restaurant just opened in my neighborhood]
type = ModifyEXplod
trigger1 = animelemtime(4)=0
id = 20225
pos = 0,-37
postype = p1
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 220,0
channel = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 225,10

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(4)=0||animelemtime(6)=0
var(13) = ceil(14*fvar(13))
[State 220, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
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
trigger1 = animelemtime(4)=0
value = -var(12)
kill = 0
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

[State 225, MHR]
type = movehitreset
trigger1 = animelemtime(6)=0

[State 225, Damage Calc]
type = null
trigger1 = time = 0 && var(16)!=2
trigger1 = (var(17):=35)||1
trigger1 = (var(19):=0)||1
trigger2 = time = 0 && var(16)=2
trigger2 = (var(17):=43)||1
trigger2 = (var(19):=8)||1
trigger3 = animelemtime(6)=0 && var(16)!=2
trigger3 = (var(17):=45)||1
trigger3 = (var(19):=0)||1
trigger4 = animelemtime(6)=0 && var(16)=2
trigger4 = (var(17):=56)||1
trigger4 = (var(19):=11)||1

[State 200, 1]
type = HitDef
triggerall = ifelse((var(33)&floor(exp(4*ln(2)) + 0.5)),0,1) || var(39)
triggerall = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089])) || (var(39))
triggerall = !movecontact && !movereversed
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger2 = animelemtime(6)>=0 && animelemtime(7)<0
attr = S,NA                     ;Attribute: Standing, Normal Attack
damage = ceil(var(17)*(fvar(11)/cond(var(57)=1,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),var(19)                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Heavy                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = M                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 6,6                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -15,-45
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 25+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 25+3*(var(42))             ;Time opponent is in hit state
air.hittime = 25+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -7.0,0.0-4.5*(var(42)!=0||var(24)!=0||var(59)>=24)            ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -7.0,-4.5           ;(X,Y)-velocity at which opponent is pushed
getpower = 60,60
givepower = 30,30
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1*(var(42)!=0||var(24)!=0||var(59)>=24)
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1
ID = cond((var(42)!=0||var(24)!=0||var(59)>=24),225,555)

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(225)
trigger1 = target(225),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 1;Change index
ignorehitpause = 1
persistent = 0
[State 220, First Combo Hit]
type = varset
triggerall = numtarget(555)
trigger1 = target(555),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 1;Change index
ignorehitpause = 1
persistent = 0

[State 225, VS]
type = varset
trigger1 = movehit
trigger1 = var(42)!=0
ignorehitpause = 1
persistent = 0
var(24)=1
[State 210, Multihit]
type = varset
trigger1 = movecontact
var(39) = 1
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(4)>=0 && animelemtime(5)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.817*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(6)>=0 && animelemtime(7)<1
trigger1 = movehit
fvar(10) = fvar(10)*0.817*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(4)>=0 && animelemtime(5)<1
trigger1 = movecontact
fvar(12) = fvar(12)*0.817*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = animelemtime(6)>=0 && animelemtime(7)<1
trigger1 = movecontact
fvar(12) = fvar(12)*0.817*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 220, Wallslam]
type = targetstate
trigger1 = movehit
trigger1 = var(42) || var(59)>=24
persistent = 0
;ignorehitpause = 1
value = 260
id = 225
[State 220, Wallslam]
type = targetstate
trigger1 = movehit
trigger1 = animelemtime(6)>=0 && animelemtime(7)<1
trigger1 = var(24) || var(59)>=24
persistent = 0
ignorehitpause = 1
value = 260
id = 225

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)>=0
trigger2 = animelemtime(6)>=0
trigger2 = movecontact||movereversed
movetype = I
persistent = 0
ignorehitpause = 1

[State 226, CS]
type = changestate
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
var(33) = var(33) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(13) = ceil(4*fvar(13))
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
damage = ceil((25+6*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),6*(var(16)=2)                   ;Damage that move inflicts, guard damage
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = L                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,0
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = Low               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 17+1*(var(42))             ;Time that the opponent slides back
ground.hittime = 17+1*(var(42))             ;Time opponent is in hit state
air.hittime = 17+1*(var(42))             ;Time opponent is in hit state
guard.slidetime = 11
guard.hittime = 11
ground.velocity = -4.0             ;Velocity at which opponent is pushed
air.type = Low                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -4.0,-5.0           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.826*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)>=0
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

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(13) = ceil(14*fvar(13))
[State 210, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 210, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(6*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = C,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((50+12*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),12*(var(16)=2)                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = L                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-10
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = Low               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 20+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 20+3*(var(42))             ;Time opponent is in hit state
air.hittime = 20+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -5.0             ;Velocity at which opponent is pushed
air.type = Low                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -5.0,-2.5           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.745*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.745*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)>=0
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

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 0,1

[State 420, VS]
type = velset
trigger1 = animelemtime(4)>=0&&animelemtime(7)<0
x = 6.0

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(7*ln(2)) + 0.5)),0,1)
trigger1 = ((p2stateno != [5020,5040]) && (p2stateno != [5085,5089]))
trigger1 = animelemtime(4)>=0 && animelemtime(8)<0
trigger1 = !movecontact && !movereversed
attr = C,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((80+20*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),20*(var(16)=2)                   ;Damage that move inflicts, guard damage
kill = 1
guard.kill = 0
animtype = Heavy                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = L                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-15
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = Low               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 28+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 28+3*(var(42))             ;Time opponent is in hit state
air.hittime = 28+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 15
guard.hittime = 15
ground.velocity = -4.0,-5.0             ;Velocity at which opponent is pushed
guard.velocity = -11.0
air.type = Low                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -4.0,-5.0           ;(X,Y)-velocity at which opponent is pushed
getpower = 120,120
givepower = 60,60
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.75
fall = 1
fall.recover = 0
;Abstract Reordered: 2C is a hard knockdown (no tech, slow wake-up)
down.recover = 0
down.recovertime = 50
p2facing = 1
ID = 420

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.592*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.592*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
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

[State 240, 4]
type = ChangeState
trigger1 = animtime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
;Spontaneous Combustion
[Statedef 500]
type = S
movetype = I
physics = S
ctrl = 0
anim = 500
sprpriority = 1

[State 500, LifeDrain]
type = varset
trigger1 = animelemtime(6)=0
trigger1 = var(53) <= 0
var(16) = cond(var(16)=0,2,0)
ignorehitpause = 1

[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,7
dest = cond(var(16)=2,500,0),7
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,8
dest = cond(var(16)=2,500,0),8
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,9
dest = cond(var(16)=2,500,0),9
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,11
dest = cond(var(16)=2,500,0),11
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,14
dest = cond(var(16)=2,500,0),14
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,15
dest = cond(var(16)=2,500,0),15
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,16
dest = cond(var(16)=2,500,0),16
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,17
dest = cond(var(16)=2,500,0),17
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,20
dest = cond(var(16)=2,500,0),20
[State 0, RemapPal]
type = RemapPal
trigger1 = animelemno(0)=6
source = 0,21
dest = cond(var(16)=2,500,0),21

[State 500, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
persistent = 0
channel = 0
value = 1300,0

[State 500, Explod]
type = Explod
trigger1 = animelemtime(7)=0
anim = 21000
ID = 21000
pos = 0,floor(-pos y)
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = 1
removetime = -2
scale = 0.8,0.7
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 500, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 900,10
[State 500, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 4,3

[State 501, CS]
type = changestate
trigger1 = animtime = 0
value = 0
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

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(4)=0
var(13) = ceil(9*fvar(13))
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
trigger1 = ifelse((var(33)&floor(exp(8*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(4)>=0 && animelemtime(5)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((35+8*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),8*(var(16)=2)                   ;Damage that move inflicts, guard damage
animtype = Light                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 8,8                 ;Time attacker pauses, time opponent shakes
sparkno = S8000+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-25
hitsound = s1,0                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 20+1*(var(42))             ;Time that the opponent slides back
ground.hittime = 20+1*(var(42))             ;Time opponent is in hit state
air.hittime = 21+1*(var(42))             ;Time opponent is in hit state
guard.slidetime = 10
guard.hittime = 10
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.5,-5.0           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.876*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.876*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(5)>=0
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

[State -4, Selfdamage]
type = varset
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(13) = ceil(14*fvar(13))
[State 210, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0
[State 210, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(33)&floor(exp(9*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((55+13*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),13*(var(16)=2)                   ;Damage that move inflicts, guard damage
animtype = Medium                 ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8010+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,-66
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 26+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 26+3*(var(42))             ;Time opponent is in hit state
air.hittime = 27+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 14
guard.hittime = 14
ground.velocity = -2.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -2.5,-4.0           ;(X,Y)-velocity at which opponent is pushed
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
fvar(10) = fvar(10)*0.745*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.745*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(4)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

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

[State 620, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
physics = N

[State 620, VS]
type = velset
trigger1 = animelemtime(5)=0
x = 6.0
y = -2.0

[State 620, VM]
type = velmul
trigger1 = animelemtime(5)>0 && animelemtime(7)<0
x = 0.9

[State 620, STS]
type = statetypeset
trigger1 = animelemtime(7)=0
physics=A

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 0,1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(0*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(5)>=0 && animelemtime(7)<0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((80+20*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),20*(var(16)=2)                   ;Damage that move inflicts, guard damage
animtype = Heavy                ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAF                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -20,-20
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 20+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 20+3*(var(42))             ;Time opponent is in hit state
air.hittime = 21+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -4.0*cond(p2dist x<0,-1,1),-4.5*(var(42)!=0)             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -4.0*cond(p2dist x<0,-1,1),-4.5           ;(X,Y)-velocity at which opponent is pushed
getpower = 120,120
givepower = 60,60
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 0+1*(var(42)!=0)
air.fall = 1
fall.recover = 1
fall.recovertime = 120
p2facing = 1*cond(p2dist x<0,-1,1)
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 220, TS]
type = targetstate
trigger1 = movehit
trigger1 = var(42)
persistent = 0
ignorehitpause = 1
value = 260

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(7)>=0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

;---------------------------------------------------------------------------
; Aerial Down Heavy Attack
[Statedef 625]
type = A
movetype = A
physics = N
ctrl = 0
anim = 625
sprpriority = 1
velset = 0.3*(vel x),0.3*(vel y)
juggle = 0

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(1*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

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

[State 625, VS]
type = velset
trigger1 = animelemtime(4)=0
x = 4.5
y = 4.5

[State 240, 1]
type = PlaySnd
trigger1 = animelemtime(4)=0
value = 2000,11

[State 1000, Helper]
type = Helper
trigger1 = animelemtime(4)=0
helpertype = normal
name = "FX1"
ID = 20625
pos = 2,0
postype = p1
stateno = 20625
keyctrl = 0
ownpal = 1

[State 200, 1]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(1*ln(2)) + 0.5)),0,1)
trigger1 = p2stateno != 5040
trigger1 = animelemtime(4)>=0
trigger1 = !movecontact && !movereversed
attr = A,NA                     ;Attribute: Standing, Normal Attack
damage = ceil((80+20*(var(16)=2))*fvar(11)*ifelse(var(42),1.25,1.0)),20*(var(16)=2)                   ;Damage that move inflicts, guard damage
animtype = Heavy                ;Animation type: Light, Medium, Heavy, Back (def: Light)
guardflag = HA                   ;Flags on how move is to be guarded against
hitflag = MAFD                    ;Flags of conditions that move can hit
priority = 4,Hit
pausetime = 10,10                 ;Time attacker pauses, time opponent shakes
sparkno = S8020+(random%2)                      ;Spark anim no (Def: set above)
guard.sparkno = S8030
sparkxy = -10,0
hitsound = s1,2                  ;Sound to play on hit
guardsound = s2,0                ;Sound to play on guard
ground.type = High               ;Type: High, Low, Trip (def: Normal)
ground.slidetime = 27+3*(var(42))             ;Time that the opponent slides back
ground.hittime = 27+3*(var(42))             ;Time opponent is in hit state
air.hittime = 27+3*(var(42))             ;Time opponent is in hit state
guard.slidetime = 18
guard.hittime = 18
ground.velocity = -5.5             ;Velocity at which opponent is pushed
air.type = High                  ;Type: High, Low, Trip (def: same as ground.type)
air.velocity = -5.5,9.0           ;(X,Y)-velocity at which opponent is pushed
down.velocity = 0.0,0.0
getpower = 120,120
givepower = 60,60
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.9
air.fall = 1
fall = 1
fall.recover = 0   ;Abstract Reordered: dragged down and pinned, no air tech
down.recover = 0
down.recovertime = 100
down.hittime = 60
fall.recovertime = 120
p2facing = 1
ID = 555

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Dampen]
type = varset
trigger1 = movecontact
fvar(12) = fvar(12)*0.667*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

;Abstract Reordered: like the Mt. Fuji Volcano super, the target is bound to her and dragged down with her until she lands
[State 625, Drag down]
type = TargetBind
trigger1 = numtarget(555)
trigger1 = target(555), MoveType = H
trigger1 = target(555), StateType = A
pos = 28, -4
ignorehitpause = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State -2, CS]
type = angledraw
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 0
ignorehitpause = 1

[State 625, Hard knockdown]
type = TargetState
triggerall = map(mk_gb) = 1
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = numtarget(555)
trigger1 = target(555), MoveType = H
trigger1 = target(555), StateType = A
id = 555
value = 6020
ignorehitpause = 1

[State 625, AR ground bounce, once per combo]
type = TargetState
triggerall = map(mk_gb) = 0
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = numtarget(555)
trigger1 = target(555), MoveType = H
trigger1 = target(555), StateType = A
id = 555
value = 6025
ignorehitpause = 1

[State 625, AR ground bounce used]
type = MapSet
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = numtarget(555)
map = "mk_gb"
value = 1
ignorehitpause = 1

[State 625, Knockdown fall]
type = TargetVelSet
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = numtarget(555)
id = 555
x = 0
y = 3
ignorehitpause = 1

[State 625, Pin to floor]
type = TargetBind
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = numtarget(555)
pos = 28, 0
ignorehitpause = 1

[State -2, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 626

[State 2001, AS]
type = angledraw
trigger1 = animelemtime(3)>=0
value = 45
ignorehitpause = 1

;---------------------------------------------------------------------------
; Aerial Down Heavy Attack
[Statedef 626]
type = S
movetype = I
physics = S
ctrl = 0
anim = 626
sprpriority = 1
velset = 0,0
movehitpersist=1

[State -3, Landing Sound]
type = PlaySnd
trigger1 = Time = 0
value = 40,0

[State 626, PS]
type = posset
trigger1 = time=0
y = 0

[State 626, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Aerial Down Heavy FX
[Statedef 20625]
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
trigger1 = root,stateno != 625
value = 22002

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

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 210,0
channel = 0

[State 800, PlaySnd]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 800, IDDQD]
type = HitDef
trigger1 = animelemtime(3)>=0 && animelemtime(4)<0
trigger1 = var(30)=0; Throw Limited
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

[State 800, FLAG RECOVERY FRAMES]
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
;Grab - Part 2
[Statedef 810]
type = S
movetype = A
physics = S
ctrl = 0
anim = 810
velset = 0,0
sprpriority = 1

[State 810, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = 1,0

[State 810, T]
type = turn
trigger1 = animelemtime(3)=0
trigger1 = var(10)=1

[State 0, Width]
type = Width
trigger1 = 1
edge = 38,38
ignorehitpause = 1
;persistent = 

[State 801, TS]
type = targetstate
trigger1 = time = 0
id = 800
value = 850

[State 801, TB]
type = targetbind
trigger1 = time = 0
trigger2 = animelemtime(3)=0
id = 800
pos = 38,0

[State 801, TF]
type = targetfacing
trigger1 = time = 0
trigger2 = animelemtime(3)=0
value = -1
id = 800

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

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 1000,10

[State 220, Explod]
type = Explod
trigger1 = animelemtime(8)=0||animelemtime(11)=0||animelemtime(11)=12
anim = 21000
ID = 21000
pos = 0,floor(-pos y)
postype = p2 ;p2,front,back,left,right
facing = 1
bindtime = 1
removetime = -2
scale = 1.0,2.0
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 1
ignorehitpause = 0

[State 810, TS]
type = poweradd
trigger1 = animelemtime(8)=0||animelemtime(10)=0||animelemtime(11)=3||animelemtime(11)=9||animelemtime(11)=15
value = 10

[State 810, TS]
type = targetpoweradd
trigger1 = animelemtime(8)=0||animelemtime(10)=0||animelemtime(11)=3||animelemtime(11)=9||animelemtime(11)=15
id = 800
value = 5

[State 810, TS]
type = hitadd
trigger1 = animelemtime(8)=0||animelemtime(10)=0||animelemtime(11)=3||animelemtime(11)=9||animelemtime(11)=15||animelemtime(18)=0
value = 1

[State 810, TS]
type = targetlifeadd
trigger1 = animelemtime(8)=0||animelemtime(10)=0||animelemtime(11)=3||animelemtime(11)=9||animelemtime(11)=15
id = 800
value = -10-2*(var(16)=2)
kill=0

[State 210, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(8)=0||animelemtime(10)=0||animelemtime(11)=3||animelemtime(11)=9||animelemtime(11)=15
var(56) = var(12):=ifelse(life-3<=0,life-1,3)
[State 210, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(8)=0||animelemtime(10)=0||animelemtime(11)=3||animelemtime(11)=9||animelemtime(11)=15
value = -var(12)
kill = 0

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(18)=0
value = 0,1

[State 810, PSND]
type = playsnd
trigger1 = animelemtime(18)=0
value = 1,2

[State 810, TS]
type = targetlifeadd
trigger1 = animelemtime(18)=0
id = 800
value = -50-15*(var(16)=2)
kill=1

[State 810, TS]
type = poweradd
trigger1 = animelemtime(18)=0
value = 30

[State 810, TS]
type = targetpoweradd
trigger1 = animelemtime(18)=0
id = 800
value = 15

[State 210, LifeDrain]
type = varadd
triggerall = var(16)=2
trigger1 = animelemtime(18)=0
var(56) = ifelse(life-15<=0,life-1,15)
[State 210, LifeDrain]
type = lifeadd
triggerall = var(16)=2
trigger1 = animelemtime(18)=0
value = -15
kill = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(18)=0
value = 220,0
channel = 0

[State 0, Explod]
type = Explod
trigger1 = animelemtime(18)=0
anim = 8010+(random%2)
ID = 8000
pos = 36,-60
postype = p1  ;p2,front,back,left,right
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0
ignorehitpause = 1
;trans = 
;persistent =
;supermove = 0
;pausemove = 0

[State 801, TS]
type = targetstate
trigger1 = animelemtime(18)=0
id = 800
value = 851

[State 801, IKEMEN Safeguard] ;I Really didn't want to implement this but the alternative would be much messier
type = ChangeState
trigger1 = !NumTarget(800)
trigger1 = animelemtime(18)<=0
value = 891

[State 810, Prorate]
type = varset
trigger1 = animelemtime(18)=0
trigger1 = (var(4):=1)||1
fvar(10) = fvar(10)*0.826

[State 1205, CS]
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
type = U
physics = N
movetype = A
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
trigger1 = AnimElemtime(2)=0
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