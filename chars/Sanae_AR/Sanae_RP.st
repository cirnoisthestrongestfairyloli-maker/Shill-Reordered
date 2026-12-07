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
value = 15+(random%2)

[State 180, Hong Meiling Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Meiling_RP" || enemy,name = "Meiling_K" || enemy,name = "Hong_Meiling"
trigger2 = enemy,name = "Hong Meirin" || enemy,name = "Hong Meiling" || enemy,name = "Hong_Meirin"
trigger3 = enemy,name = "Meiling_THIZ"
value = 13+(random%2)

[State 180, Cirno Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Cirno_RP" || enemy,name = "Cirno" || enemy,name = "Chiruno" || enemy,name = "Chirno"
value = 11+(random%2)

[State 180, Yukari Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Yukari_RP" || enemy,name = "Yakumo Yukari" || enemy,name = "Yakumo_Yukari"
trigger2 = enemy,name = "Yukarin" || enemy,name = "Yukari Yakumo" || enemy,name = "Yukari_Yakumo"
trigger3 = enemy,name = "Yukari_THIZ"
value = 17+(random%2)

[State 180, 1]
type = ChangeState
trigger1 = Time = 0
value = 181

;---------------------------------------------------------------------------
; Win pose
[Statedef 181]
type = S
ctrl = 0
anim = 18000+10*floor(2.0*random/1000.0)
velset = 0,0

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
; Introduction
; CNS difficulty: basic
; CNS ƒŒƒxƒ‹: Šî–{
[Statedef 191]
type = S
ctrl = 0
anim = 19100+10*(random%2)
velset = 0,0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, SND]
type = playsnd
trigger1 = anim = 19110
trigger1 = animelemtime(6)=0
value = 0,1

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
anim = 19500+10*(random%2)
velset = 0,0
sprpriority = 1

[State 195, PSND]
type = playsnd
trigger1 = anim = 19510
trigger1 = animelemtime(3)=0||animelemtime(7)=0||animelemtime(12)=0||animelemtime(20)=0
value = 0,1
channel = 1

[State 191, 3] ;Change to stand state when done
type = ChangeState
trigger1 = anim = 19500
trigger1 = time > 60
trigger2 = anim = 19510
trigger2 = animtime = 0
value = 0
ctrl = 1