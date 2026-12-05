;---------------------------------------------------------------------------
; Abstract Reordered additions for Mokou: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)
;---------------------------------------------------------------------------

[Statedef 7740]
type     = U
movetype = I
physics  = N
ctrl     = 0
anim     = ifelse(StateType = C, 131, ifelse(StateType = A, 132, 130))
sprpriority = 2

[State 7740, Air physics]
type = StateTypeSet
trigger1 = StateType = A
physics = A
ignorehitpause = 1
persistent = 1

[State 7740, Catch]
type = ReversalDef
trigger1 = Time = 0
reversal.attr = SCA, NA, SA, HA, NP, SP, HP, AA, AP
pausetime = 0, 13
numhits = 0
sparkno = -1
sparkxy = 0, 0
hitsound = -1, -1
p1stateno = 7741

[State 7740, Catch window]
type = HitOverride
trigger1 = Time = [3, 12]
time = 1
attr = SCA, NA, SA, HA, NP, SP, HP, AA, AP
stateno = 7741
ignorehitpause = 1

[State 7740, Flash]
type = PalFX
trigger1 = Time = 3
time = 9
add = 255, 130, 40
sinadd = 40, 60, 40, 31

[State 7740, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7740, Stay put]
type = VelSet
trigger1 = StateType != A
x = 0
y = 0

[State 7740, Ground whiff]
;window passed without catching anything
type = ChangeState
trigger1 = StateType != A
trigger1 = Time >= 13
value = 7748

[State 7740, Air whiff]
type = ChangeState
trigger1 = StateType = A
trigger1 = Time >= 20
value = 7749

;---------------------------------------------------------------------------
; Parry success

[Statedef 7741]
type     = U
movetype = I
physics  = N
ctrl     = 0
velset   = 0, 0
anim     = ifelse(StateType = C, 131, ifelse(StateType = A, 132, 130))

[State 7741, Air physics]
type = StateTypeSet
trigger1 = StateType = A
physics = A
ignorehitpause = 1
persistent = 1

[State 7741, Sound]
type = PlaySnd
trigger1 = Time = 0
value = F6, 0

[State 7741, Meter]
type = PowerAdd
trigger1 = Time = 0
value = 40
ignorehitpause = 1
persistent = 1

[State 7741, Life]
type = LifeAdd
trigger1 = Time = 0
value = 4
ignorehitpause = 1
persistent = 1

[State 7741, Safe]
type = NotHitBy
trigger1 = Time = 0
value = SCA
time = 18

[State 7741, Freeze]
type = Pause
trigger1 = Time = 0
time = 15
movetime = 15
ignorehitpause = 1
persistent = 1

[State 7741, Flash]
type = EnvColor
trigger1 = Time = 0
value = 255, 230, 200
time = 1

[State 7741, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7741, Stop in air]
type = VelSet
trigger1 = StateType = A
trigger1 = Time = 0
x = 0
y = 0

[State 7741, Free to act]
type = CtrlSet
trigger1 = Time = 3
value = 1

[State 7741, Ground end]
type = ChangeState
trigger1 = StateType != A
trigger1 = Time >= 15
value = ifelse(StateType = C, 11, 0)
ctrl = 1

[State 7741, Air end]
type = ChangeState
trigger1 = StateType = A
trigger1 = Time >= 20
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Parry whiffed on the ground: -80 meter, stuck for 18 frames (minus)

[Statedef 7748]
type     = U
movetype = I
physics  = U
ctrl     = 0
velset   = 0, 0

[State 7748, Cost]
type = PowerAdd
trigger1 = Time = 0
value = -80

[State 7748, Failed]
type = PalFX
trigger1 = Time = 0
time = 18
add = -40, -40, -40
mul = 200, 200, 200

[State 7748, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7748, Recover]
type = ChangeState
trigger1 = Time >= 18
value = ifelse(StateType = C, 11, 0)
ctrl = 1

;---------------------------------------------------------------------------
; Parry whiffed in the air: -80 meter, no control until he lands (landing goes to 52)

[Statedef 7749]
type     = A
movetype = I
physics  = A
ctrl     = 0

[State 7749, Cost]
type = PowerAdd
trigger1 = Time = 0
value = -80

[State 7749, Failed]
type = PalFX
trigger1 = Time = 0
time = 18
add = -40, -40, -40
mul = 200, 200, 200

[State 7749, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

;---------------------------------------------------------------------------
; Burst (from Kamijo): A+B+C while being hit. Invincible, blows the opponent away, no damage.
; Recharges in 75 seconds (var(35), counted down in State -1), fresh every round.

[Statedef 7750]
type     = S
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = ifelse(StateType = A, 9605, 9604)
sprpriority = 3

[State 7750, Invincible]
type = NotHitBy
trigger1 = 1
value = SCA

[State 7750, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7750, Cooldown]
type = VarSet
trigger1 = Time = 0
var(35) = 4500

[State 7750, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7750, Voice]
type = PlaySnd
trigger1 = Time = 0
value = 0, 0
channel = 0

[State 7750, Flash]
type = PalFX
trigger1 = Time = 0
time = 12
add = 120, 120, 120

[State 7750, Shake]
type = EnvShake
trigger1 = Time = 0
time = 12
ampl = 4

[State 7750, Attacking]
type = StateTypeSet
trigger1 = Time = 4
movetype = A

[State 7750, Done attacking]
type = StateTypeSet
trigger1 = Time = 10
movetype = I

[State 7750, Burst cloud ground]
type = Explod
trigger1 = Time = 4
trigger1 = StateType != A
anim = 9670
ID = 9670
pos = 0, 50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7750, Burst cloud air]
type = Explod
trigger1 = Time = 4
trigger1 = StateType = A
anim = 9671
ID = 9671
pos = 0, -50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7750, Blow away]
type = HitDef
trigger1 = Time = [4, 9]
trigger1 = !MoveContact
attr = S, NA
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 7, Hit
pausetime = 0, 0
sparkno = -1
hitsound = -1
ground.type = High
ground.slidetime = 5
ground.hittime = 12
ground.velocity = -18.4, -5
air.type = High
air.velocity = -18.4, -4
air.hittime = 12
airguard.velocity = -18.9, -0.8
fall = 1
fall.recover = 0
;hard knockdown: no tech, no quick rise
down.recover = 0
down.recovertime = 50
getpower = 0
givepower = 0
ground.cornerpush.veloff = 0

[State 7750, End]
type = ChangeState
trigger1 = Time >= 32
value = 0
ctrl = 1

;---------------------------------------------------------------------------
[Statedef 7751]
type     = A
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = ifelse(StateType = A, 9605, 9604)
sprpriority = 3

[State 7751, Invincible]
type = NotHitBy
trigger1 = Time < 30
value = SCA

[State 7751, Hold pose]
type = ChangeAnim
trigger1 = AnimTime = 0
value = Anim
elem = AnimElemNo(0)

[State 7751, Cooldown]
type = VarSet
trigger1 = Time = 0
var(35) = 4500

[State 7751, Sound]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7751, Voice]
type = PlaySnd
trigger1 = Time = 0
value = 0, 0
channel = 0

[State 7751, Flash]
type = PalFX
trigger1 = Time = 0
time = 12
add = 120, 120, 120

[State 7751, Shake]
type = EnvShake
trigger1 = Time = 0
time = 12
ampl = 4

[State 7751, Attacking]
type = StateTypeSet
trigger1 = Time = 4
movetype = A

[State 7751, Done attacking]
type = StateTypeSet
trigger1 = Time = 10
movetype = I

[State 7751, Burst cloud ground]
type = Explod
trigger1 = Time = 4
trigger1 = StateType != A
anim = 9670
ID = 9670
pos = 0, 50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7751, Burst cloud air]
type = Explod
trigger1 = Time = 4
trigger1 = StateType = A
anim = 9671
ID = 9671
pos = 0, -50
postype = p1
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
scale = 1, 1
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 7751, Blow away]
type = HitDef
trigger1 = Time = [4, 9]
trigger1 = !MoveContact
attr = A, NA
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 7, Hit
pausetime = 0, 0
sparkno = -1
hitsound = -1
ground.type = High
ground.slidetime = 5
ground.hittime = 12
ground.velocity = -18.4, -5
air.type = High
air.velocity = -18.4, -4
air.hittime = 12
airguard.velocity = -18.9, -0.8
fall = 1
fall.recover = 0
;hard knockdown: no tech, no quick rise
down.recover = 0
down.recovertime = 50
getpower = 0
givepower = 0

[State 7751, Fall]
type = VelAdd
trigger1 = Time >= 24
y = 0.47

[State 7751, Land]
type = ChangeState
trigger1 = Time >= 24
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0
value = 52
ctrl = 1

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
; Abstract Reordered: air Blazing Bamboo Tube (214 + X/Y/Z in the air, 7780-7782)
; She throws the packet down and forward; it drops to the floor and erupts there (hits downed opponents),
; so it works as an OTG. Cancel into the air divekick (2C in the air) on hit.

[Statedef 7780]
type = A
movetype = A
physics = A
velset = 0,-1
anim = 1100
poweradd = 20
ctrl = 0
sprpriority = 1
juggle = 0
facep2 = 1

[State 7780, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 1100,0
channel = 0

[State 7780, PSND2]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 0,1

[State 7780, Hang]
type = VelSet
trigger1 = animelemtime(3)=0
x = -1.5
y = -2.0

[State 7780, Selfdamage]
type = VarSet
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(13) = ceil(18*fvar(13))

[State 7780, LifeDrainVar]
type = VarAdd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
var(56) = var(12):=ifelse(life-var(13)<=0,life-1,var(13))
ignorehitpause = 1
persistent = 0

[State 7780, LifeDrain]
type = LifeAdd
triggerall = var(16)=2
trigger1 = animelemtime(3)=0
value = -var(12)
kill = 0
ignorehitpause = 1
persistent = 0

[State 7780, Helper]
type = Helper
trigger1 = animelemtime(3)=0
helpertype = normal
name = "AirPacket"
ID = 7781
pos = 30,-40
postype = p1
stateno = 7781
keyctrl = 0
ownpal = 1

[State 7780, Helper2]
type = Helper
triggerall = var(10) >= 3
trigger1 = animelemtime(3)=0
helpertype = normal
name = "AirPacket2"
ID = 7784
pos = 30,-40
postype = p1
stateno = 7785
keyctrl = 0
ownpal = 1

[State 7780, Flag Recovery]
type = StateTypeSet
trigger1 = animelemtime(3)>1
movetype = I
ignorehitpause = 1
persistent = 0

[State 7780, Land]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1101
ctrl = 0

[State 7780, Air end]
type = ChangeState
trigger1 = Time >= 40
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; air packet: flies down and forward, bursts into a pillar on the floor
[Statedef 7781]
type = A
movetype = A
physics = N
velset = 0,0
anim = 21101
sprpriority = 5
ctrl = 0

[State 7781, NHB]
type = NotHitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 7781, ASS]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 7781, Var]
type = VarSet
trigger1 = time = 0
var(10) = ifelse(root,var(10)=3,ifelse(prevstateno=7785,2,1),root,var(10))

[State 7781, Vel]
type = VelSet
trigger1 = time = 0
x = 2.5+1.0*(var(10)>=2)+1.5*(var(10)>=3)
y = 3.0+1.0*(var(10)>=2)+1.5*(var(10)>=3)

[State 7781, Gravity]
type = VelAdd
trigger1 = time > 0
y = 0.35

[State 7781, Hold anim]
type = ChangeAnim
trigger1 = animelemno(0) >= 2
value = 21101
elem = 1

[State 7781, Spin]
type = AngleDraw
trigger1 = 1
value = -15*time
scale = 0.75,0.75
ignorehitpause = 1

[State 7781, Burst]
type = ChangeState
trigger1 = pos y >= -(vel y)
trigger2 = time >= 10
trigger2 = numenemy
trigger2 = abs(p2dist x) < 40
trigger2 = abs(p2dist y + enemynear(0),const(size.mid.pos.y)) < 40
value = 7783

[Statedef 7783]
type = A
movetype = I
physics = N
velset = 0,0
anim = 21101
sprpriority = 5
ctrl = 0

[State 7783, Floor]
type = PosSet
trigger1 = time = 0
trigger1 = pos y > -20
y = 0

[State 7783, Go]
type = ChangeState
trigger1 = 1
value = 7782

;---------------------------------------------------------------------------
; air pillar: copy of Tube (21100) that also hits downed opponents
[Statedef 7782]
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
hitflag = MAFD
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

[Statedef 7785]
type = A
movetype = A
physics = N
anim = 21101
sprpriority = 5

[State 7785, Go]
type = ChangeState
trigger1 = 1
value = 7781
