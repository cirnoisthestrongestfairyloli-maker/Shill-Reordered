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
value = 170,0
channel = 0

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
value = 7+(random%2)

[State 180, Marisa Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Marisa_RP" || enemy,name = "Marisa_K" || enemy,name = "Marisa Kirisame"
trigger2 = enemy,name = "Marisa_Kirisame" || enemy,name = "Kirisame_Marisa" || enemy,name = "Kirisame Marisa"
value = 9+(random%2)

[State 180, Lie Meiling Win Quote]
type = victoryquote
triggerall = numenemy
trigger1 = Time = 0
trigger1 = enemy,name = "Lie_RP" || enemy,name = "LieMeiling_RP"
value = 15+(random%2)

[State 180, Hong Meiling Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Meiling_RP" || enemy,name = "Meiling_K" || enemy,name = "Hong_Meiling"
trigger2 = enemy,name = "Hong Meirin" || enemy,name = "Hong Meiling" || enemy,name = "Hong_Meirin"
value = 13+(random%2)

[State 180, Sanae Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Sanae_RP" || enemy,name = "Sanae Kochiya" || enemy,name = "Sanae_Kochiya" || enemy,name = "Sanae"
trigger2 = enemy,name = "Sanae_R9x7" || enemy,name = "Kochiya Sanae" || enemy,name = "Kochiya_Sanae"
value = 11+(random%2)

[State 180, Sakuya Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Sakuya_RP" || enemy,name = "Sakuya Izayoi" || enemy,name = "Izayoi Sakuya"
trigger2 = enemy,name = "Sakuya_K" || enemy,name = "Sakuya_Izayoi" || enemy,name = "Izayoi_Sakuya"
value = 17+(random%2)

[State 180, Yukari Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Yukari_RP" || enemy,name = "Yukari Yakumo" || enemy,name = "Yukari_Yakumo"
trigger2 = enemy,name = "Sukima" || enemy,name = "Yakumo Yukari" || enemy,name = "Yakumo_Yukari"
value = 19+(random%2)

[State 180, Aya Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Aya_RP" || enemy,name = "Aya Shameimaru" || enemy,name = "Shameimaru Aya"
trigger2 = enemy,name = "Aya_K" || enemy,name = "Aya_Shameimaru" || enemy,name = "Shameimaru_Aya"
trigger3 = enemy,name = "Aya Syameimaru" || enemy,name = "Aya_Syameimaru" || enemy,name = "Shameimaru"
trigger4 = enemy,name = "Syameimaru Aya" || enemy,name = "Syameimaru_Aya" || enemy,name = "Syameimaru"
value = 21+(random%2)

[State 180, Koakuma Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Koakuma" || enemy,name = "Random Touhou Succubus" || enemy,name = "Clone Koa"
trigger2 = enemy,name = "Koa_RP" || enemy,name = "Koakuma_RP"
value = 23 + (random % 2)

[State 180, 1]
type = ChangeState
trigger1 = Time = 0
value = 181

;---------------------------------------------------------------------------
; Win pose
[Statedef 181]
type = S
ctrl = 0
anim = 18100+10*floor(2.0*random/1000.0)
velset = 0,0

[State 181, ASS]
type = assertspecial
trigger1 = time<120
flag = roundnotover

[State 181, PSND]
type = playsnd
trigger1 = anim = 18100
trigger1 = animelemtime(2)=0
value = 180,0+random%2

[State 181, PSND]
type = playsnd
trigger1 = anim = 18110
trigger1 = animelemtime(2)=0
value = 1200,1

[State 181, PSND]
type = playsnd
trigger1 = anim = 18110
trigger1 = animelemtime(5)=12
value = 180,2

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

;---------------------------------------------------------------------------
; Introduction
; CNS difficulty: basic
; CNS ƒŒƒxƒ‹: Šî–{
[Statedef 191]
type = S
ctrl = 0
anim = 19000
velset = 0,0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, PSND]
type = playsnd
trigger1 = time = 0
value = 190,0+random%2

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
trigger1 = animelemtime(2)=0
value = 195,0+random%2

[State 195, 2]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1