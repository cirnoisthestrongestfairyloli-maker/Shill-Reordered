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
trigger1 = enemy,name = "Reimu_RP" || enemy,name = "Reimu Hakurei" || enemy,name = "Hakurei Reimu"
trigger2 = enemy,name = "Reimu" || enemy,name = "Reimu_Hakurei" || enemy,name = "Hakurei_Reimu"
trigger3 = enemy,name = "Reimu_THIZ"
value = 7+(random%2)

[State 180, Marisa Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Marisa_RP" || enemy,name = "Marisa Kirisame" || enemy,name = "Kirisame Marisa"
trigger2 = enemy,name = "Marisa_K" || enemy,name = "Marisa_Kirisame" || enemy,name = "Kirisame_Marisa"
trigger3 = enemy,name = "Marisa_THIZ"
value = 9+(random%2)

[State 180, Kanako Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Kanako_RP" || enemy,name = "Kanako Yasaka" || enemy,name = "Yasaka Kanako"
trigger2 = enemy,name = "Kanako_RP" || enemy,name = "Kanako_Yasaka" || enemy,name = "Yasaka_Kanako"
value = 11+(random%2)

[State 180, Mokou Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Mokou_RP" || enemy,name = "Fujiwara_no_Mokou" || enemy,name = "Fujiwara no Mokou"
trigger2 = enemy,name = "Mokou_K"
value = 13+(random%2)

[State 180, Mima Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Mima_RP" || enemy,name = "Mima" || enemy,name = "mima"
trigger2 = enemy,name = "Mima_GR"
value = 15+(random%2)

[State 180, Alice Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Alice_RP" || enemy,name = "Alice Margatroid"
trigger2 = enemy,name = "Alice_GR" || enemy,name = "Alice_THIZ"
value = 17+(random%2)

[State 180, Meimu Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Meimu_RP" || enemy,name = "Meimu_GRBoss"
trigger2 = enemy,name = "Meimu"
value = 19+1*(enemy,name = "Meimu_GRBoss")

[State 180, 1]
type = ChangeState
trigger1 = Time = 0
value = 181

;---------------------------------------------------------------------------
; Win pose
[Statedef 181]
type = S
ctrl = 0
anim = 18000+(random%2)
velset = 0,0

[State 191, PSND]
type = playsnd
trigger1 = anim = 18000
trigger1 = time = 0
value = 18000,(random%3)
channel = 0

[State 191, PSND]
type = playsnd
trigger1 = anim = 18001
trigger1 = time = 0
value = 18001,(random%3)
channel = 0

[State 180, Yukari I'm Fed Up With All Your Bullshit]
type = playsnd
triggerall = time = 0
trigger1 = enemy,name = "Yukari_RP" || enemy,name = "Yukari Yakumo" || enemy,name = "Yakumo Yukari"
trigger2 = enemy,name = "Yukarin" || enemy,name = "Yukari_Yakumo" || enemy,name = "Yakumo_Yukari"
trigger3 = enemy,name = "Lie_RP"
value = 18002,0
channel = 0

[State 181, ASS]
type = assertspecial
trigger1 = time<180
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
anim = 19000+(random%2)
velset = 0,0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, PSND]
type = playsnd
trigger1 = anim = 19000
trigger1 = time = 0
value = 190,1
channel = 0

[State 191, PSND]
type = playsnd
trigger1 = anim = 19001
trigger1 = time = 0
value = 190,0
channel = 0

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

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(1)=0
value = 195,(random%2)
channel = 0

[State 195, 2]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1