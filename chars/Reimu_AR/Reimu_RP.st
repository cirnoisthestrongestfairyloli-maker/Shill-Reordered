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
; Lose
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
[Statedef 180]
type = S

[State 180, Generic Win Quote]
type = victoryquote
trigger1 = Time = 0
value = 1+(random%6)

[State 180, Mima Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Mima_RP" || enemy,name = "Sakunyu"
value = 7+(random%2)

[State 180, Yukari Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Yukari_Yakumo" || enemy,name = "Yukari Yakumo" || enemy,name = "Yukari_RP"
trigger2 = enemy,name = "Yakumo Yukari" || enemy,name = "Yukari_hsts"
value = 9+(random%2)

[State 180, Hong Meiling Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Meiling_RP" || enemy,name = "Hong Meirin" || enemy,name = "Hong Meiling"
trigger2 = enemy,name = "Meiling_K"
value = 11+(random%2)

[State 180, Lie Meiling Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Lie_RP" || enemy,name = "LieMeiling_RP"
value = 13+(random%2)

[State 180, Alice Margatroid Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Alice_RP" || enemy,name = "Alice Margatroid"
value = 15+(random%2)

[State 180, Patchouli Knowledge Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Patchouli_RP" || enemy,name = "Patchouli Knowledge" || enemy,name = "Patchouli"
value = 17+(random%2)

[State 180, Cirno Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Cirno_RP" || enemy,name = "Cirno" || enemy,name = "Chiruno"
value = 19+(random%2)

[State 180, Meimu Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Meimu_DF" || enemy,name = "Meimu" || enemy,name = "Meimu_RP"
value = 21+(random%2)

[State 180, Remilia Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Remilia_RP" || enemy,name = "Remilia Scarlet" || enemy,name = "Remilia_Scarlet"
trigger2 = enemy,name = "Remilia_K" || enemy,name = "Remilia" || enemy,name = "Scarlet Devil" || enemy,name = "Scarlet_Devil"
value = 23+(random%2)

[State 180, Byakuren Win Quote]
type = victoryquote
triggerall = numenemy
triggerall = Time = 0
trigger1 = enemy,name = "Byakuren_RP" || enemy,name = "Byakuren Hijiri" || enemy,name = "Byakuren Hijiri"
trigger2 = enemy,name = "Namusan" || enemy,name = "Hijiri_Byakuren" || enemy,name = "Hijiri Byakuren"
trigger3 = enemy,name = "Hiziri Byakuren" || enemy,name = "Hiziri_Byakuren" || enemy,name = "Byakuren Hiziri" || enemy,name = "Byakuren_Hiziri"
value = 25+(random%2)

[State 180, CS]
type = ChangeState
trigger1 = Time = 0
value = 181

;---------------------------------------------------------------------------
; Win pose 1
[Statedef 181]
type = S
ctrl = 0
anim = 181
velset = 0,0

[State 181, PSND]
type = PlaySnd
trigger1 = animelemtime(3)=0
value = 40,0

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 181,0+(random%3)
channel = 0

[State 181, ASS]
type = assertspecial
trigger1 = time <= 150
flag = roundnotover

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

;---------------------------------------------------------------------------
; Win pose 2
[Statedef 182]
type = S
ctrl = 0
anim = 182
velset = 0,0

[State 181, PSND]
type = null;playsnd
trigger1 = animelemtime(2)=0
value = 181,2
channel = 0

[state 182, ASS]
type = assertspecial
trigger1 = time < 90
flag = roundnotover

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

;---------------------------------------------------------------------------
; Introduction
[Statedef 191]
type = S
ctrl = 0
anim = 191
velset = 0,0

[State 191, Alternate Intro]
type = changestate
trigger1 = time = 0
trigger1 = random%3=0
value = 193

[State 191, PSND]
type = PlaySnd
trigger1 = animelemtime(6)=0
value = 0,1

[State 191, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 190,0+(random%2)
channel = 0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, 3] ;Change to stand state when done
type = ChangeState
trigger1 = animtime = 0;time > 180
value = 192

;---------------------------------------------------------------------------
; Introduction
[Statedef 192]
type = S
ctrl = 0
anim = 0
velset = 0,0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, 3] ;Change to stand state when done
type = ChangeState
trigger1 = 1
value = 0

;---------------------------------------------------------------------------
; Introduction 2
[Statedef 193]
type = S
ctrl = 0
anim = 190
velset = 0,0
sprpriority = 0

[State 191, PSND]
type = PlaySnd
trigger1 = animelemtime(7)=0
value = 0,3

[State 191, PSND]
type = playsnd
trigger1 = animelemtime(7)=0
value = 190,2
channel = 0

[State 191, 2] ;Assert this until you want "round 1, fight" to begin
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = nobardisplay

[State 191, 3]
type = ChangeState
trigger1 = animtime = 0
value = 192

;---------------------------------------------------------------------------
; Taunt
[Statedef 195]
type = S
movetype = I
physics = S
ctrl = 0
anim = 195+1*(var(51)=18)
velset = 0,0
sprpriority = 2

[State 195, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0 && var(51)!=18
trigger2 = animelemtime(7)=0 && var(51)=18
value = 0,3

[State 181, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 195,(random%3)
channel = 0

[State 195, 2]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1