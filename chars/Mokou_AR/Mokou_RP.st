;---------------------------------------------------------------------------
; Variable usage:
; var(1)  - Used for combo condition (updated every tick)
; Var(10) - Variation Identifier

; Var(33) - Juggle points 1
;   0 - state 
; Var(34) - Juggle points 2
;   0 - state 

; FVar(10) - Damage Scaler

;---------------------------------------------------------------------------
; Lose by Time Over
; CNS difficulty: basic
[Statedef 170]
type = S
ctrl = 0
anim = 170
velset = 0,0

[State 170, PSND]
type = playsnd
trigger1 = time = 0
value = 171,0

[State 170, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

;---------------------------------------------------------------------------
; Win state decider
; CNS difficulty: basic
[Statedef 180]
type = S

[State 180, VQ]
type = victoryquote
trigger1 = time = 0
value = 1+(random%6)

[State 180, Reimu Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Reimu_RP" || enemy,name = "Reimu" || enemy,name = "Reimu Hakurei"
trigger2 = enemy,name = "Hakurei Reimu" || enemy,name = "Reimu_Hakurei" || enemy,name = "Hakurei_Reimu" 
trigger3 = enemy,name = "Reimu_THIZ"
value = 7+(random%2)

[State 180, Marisa Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Marisa_RP" || enemy,name = "Marisa_K" || enemy,name = "Marisa Kirisame"
trigger2 = enemy,name = "Marisa_Kirisame" || enemy,name = "Kirisame_Marisa" || enemy,name = "Kirisame Marisa"
trigger3 = enemy,name = "Marisa_THIZ"
value = 9+(random%2)

[State 180, Lie Meiling Win Quote]
type = victoryquote
triggerall = numenemy
trigger1 = Time = 0
trigger1 = enemy,name = "Lie_RP" || enemy,name = "LieMeiling_RP"
value = 11+(random%2)

[State 180, Komachi Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Komachi_RP" || enemy,name = "ZSKomachi" || enemy,name = "Komachi Onozuka"
trigger2 = enemy,name = "Komachi Onoduka" || enemy,name = "Onozuka Komachi" || enemy,name = "Onozuka_Komachi"
value = 13+(random%2)

[State 180, Sakuya Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Sakuya_RP" || enemy,name = "Sakuya_K" || enemy,name = "Sakuya Izayoi"
trigger2 = enemy,name = "Izayoi Sakuya" || enemy,name = "Sakuya_Izayoi" || enemy,name = "Izayoi_Sakuya"
trigger3 = enemy,name = "Sakuya_THIZ"
value = 15+(random%2)

[State 180, Koishi Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Koishi_RP" || enemy,name = "Koishi Komeiji" || enemy,name = "Koishi_Komeiji"
trigger2 = enemy,name = "Koishi" || enemy,name = "Komeiji Koishi" || enemy,name = "Komeiji_Koishi"
value = 17+(random%2)

[State 180, Sanae Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Sanae_RP" || enemy,name = "Sanae Kochiya" || enemy,name = "Sanae_Kochiya" || enemy,name = "Sanae"
trigger2 = enemy,name = "Sanae_R9x7" || enemy,name = "Kochiya Sanae" || enemy,name = "Kochiya_Sanae"
trigger3 = enemy,name = "Sanae_THIZ"
value = 19+(random%2)

[State 180, Remilia Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Remilia_RP" || enemy,name = "Remilia Scarlet" || enemy,name = "Remilia_Scarlet"
trigger2 = enemy,name = "Remilia_K" || enemy,name = "Remilia" || enemy,name = "Scarlet Devil"
value = 21+(random%2)

[State 180, Reisen/Tewi Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Reisen_RP" || enemy,name = "Reisen U. Inaba" || enemy,name = "Reisen Udongein Inaba"
trigger2 = enemy,name = "Reisen" || enemy,name = "Udonge" || enemy,name = "Reisen_RA" || enemy,name = "Reisen_THIZ"
trigger3 = enemy,name = "Tewi_RP" || enemy,name = "Tewi Inaba" || enemy,name = "Tewi"
value = 23+(random%2)

[State 180, Chen Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Chen_RP" || enemy,name = "Chen" || enemy,name = "Boxing_Chen"
value = 25+(random%2)

[State 180, 1]
type = ChangeState
trigger1 = Time = 0
value = 181

;---------------------------------------------------------------------------
; Win pose
[Statedef 181]
type = S
ctrl = 0
anim = 18100+10*floor(3.0*random/1000.0)
velset = 0,0

[State 200, PSND]
type = PlaySnd
trigger1 = anim=18100
trigger1 = time=0
value = 181,0
channel = 0
[State 200, PSND]
type = PlaySnd
trigger1 = anim=18100
trigger1 = animelemtime(6)=0
value = 0,1

[State 200, PSND]
type = PlaySnd
trigger1 = anim=18110
trigger1 = time=0
value = 181,1
channel = 0

[State 200, PSND]
type = PlaySnd
trigger1 = anim=18120
trigger1 = time=0
value = 181,2
channel = 0

[State 181, Wings]
type = Explod
trigger1 = anim = 18110
trigger1 = time = 0
anim = 18111
id = 18111
pos = -13,-42
posType = P1
bindtime = -1
removetime = -1
Scale = 0.40,0.40
Ownpal = 1
SprPriority = 5
[State 181, Wings]
type = Explod
trigger1 = anim = 18110
trigger1 = time = 0
anim = 18112
id = 18112
pos = -5,-42
posType = P1
bindtime = -1
removetime = -1
Scale = 0.45,0.40
Ownpal = 1
SprPriority = -1

[State 2000, Spellcard Effect]
type = helper
trigger1 = anim=18120
trigger1 = animelemtime(6)=0
helpertype = normal
name = "Wings"
id = 18120
stateno = 18120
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
trigger1 = anim=18120
trigger1 = animelemtime(6)=0
name = "Wings"
id = 18121
stateno = 18120
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 999999
supermovetime = 999999
size.xscale=0.5*0.75
size.yscale=0.5

[State 181, ASS]
type = assertspecial
trigger1 = time<120
flag = roundnotover

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

;---------------------------------------------------------------------------
; Phoenix Rebirth aka Red Bull gives you Wings!
[Statedef 18120]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24110+1*ishelper(18121)
ctrl = 0
sprpriority=0

[State 0, SprPriority]
type = SprPriority
trigger1 = 1
value = 5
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
pos = 10,-30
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

;---------------------------------------------------------------------------
; Introduction
; CNS difficulty: basic
; CNS ƒŒƒxƒ‹: Šî–{
[Statedef 191]
type = S
ctrl = 0
anim = 19001
velset = 0,0

[State 200, PSND]
type = PlaySnd
trigger1 = time=20
value = 191,0
channel = 0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, 3] ;Change to stand state when done
type = ChangeState
trigger1 = animtime = 0
value = 0

;---------------------------------------------------------------------------
; Taunt
[Statedef 195]
type = S
movetype = I
physics = S
ctrl = 0
anim = 195
velset = 0,0
sprpriority = 1

[State 195, VS]
type = varset
trigger1 = time = 0
var(10) = (random%2)

[State 195, PSND]
type = playsnd
trigger1 = var(10)=0
trigger1 = animelemtime(6)=0
value = 195,0

[State 195, PSND]
type = playsnd
trigger1 = var(10)=1
trigger1 = animelemtime(1)=0
value = 195,1

[State 195, 2]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;===========================================================================
; Abstract Reordered: this character's own burst (Touma's), ground 7750 / air 7751
;===========================================================================
[Statedef 7750]
type     = S
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = 9604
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

[State 7750, Sound s3]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7750, Voice v1]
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
trigger1 = !MoveReversed
attr = S, NA
ID = 2300
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 3, Hit
pausetime = 0, 0
sparkno = -1
sparkxy = -10, -56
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

[Statedef 7751]
type     = A
movetype = I
physics  = N
velset   = 0, 0
ctrl     = 0
facep2   = 1
anim     = 9605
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

[State 7751, Sound s3]
type = PlaySnd
trigger1 = Time = 0
value = 9600, 0
volume = 255
channel = -1

[State 7751, Voice v1]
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
trigger1 = !MoveReversed
attr = A, NA
ID = 2300
damage = 0
animtype = Light
guardflag =
hitflag = MAF
priority = 3, Hit
pausetime = 0, 0
sparkno = -1
sparkxy = -10, -56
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
