; Diana Cavendish, programmed by Ghost Killer/Sir Ghostler, sprited by Shimmering Brony

;====================< Default Values >====================
[Defaults]
command.time = 15
command.buffer.time = 4

;====================< Single Button >====================
[Command]
name = "a"
command = a
time = 1
[Command]
name = "b"
command = b
time = 1
[Command]
name = "c"
command = c
time = 1
[Command]
name = "x"
command = x
time = 1
[Command]
name = "y"
command = y
time = 1
[Command]
name = "z"
command = z
time = 1
[Command]
name = "s"
command = s
time = 1

;====================< Hold Button >====================
[Command]
name = "hold_x"
command = /x
time = 1
[Command]
name = "hold_y"
command = /y
time = 1
[Command]
name = "hold_z"
command = /z
time = 1
[Command]
name = "hold_a"
command = /a
time = 1
[Command]
name = "hold_b"
command = /b
time = 1
[Command]
name = "hold_c"
command = /c
time = 1
[Command]
name = "hold_s"
command = /s
time = 1

;====================< Single Direction >====================
[Command]
name = "fwd"
command = $F
time = 1
[Command]
name = "down"
command = $D
time = 1
[Command]
name = "back"
command = $B
time = 1
[Command]
name = "up"
command = $U
time = 1

;====================< Hold Direction >====================
[Command]
name = "holdfwd"
command = /$F
time = 1
[Command]
name = "holddown"
command = /$D
time = 1
[Command]
name = "holdback"
command = /$B
time = 1
[Command]
name = "holdup"
command = /$U
time = 1

;====================< Double Tap >====================-
[Command]
name = "fwdfwd"
command = F, F
time = 14
[Command]
name = "backback"
command = B, B
time = 14

;====================< Super Commands >====================
; Luna Luna (4000)
[Command]
name = "LunaLuna"
command = ~F, B, DB, D, DF, F, c
time = 28
[Command]
name = "LunaLuna"
command = ~F, B, DB, D, DF, F, c
time = 28

; Shield (3100)
[Command]
name = "Shield_a"
command = ~D, DB, B, D, DB, B, a
time = 28
[Command]
name = "Shield_a"
command = ~D, DB, B, D, DB, B, ~a
time = 28
[Command]
name = "Shield_b"
command = ~D, DB, B, D, DB, B, b
time = 28
[Command]
name = "Shield_b"
command = ~D, DB, B, D, DB, B, ~b
time = 28
[Command]
name = "Shield_c"
command = ~D, DB, B, D, DB, B, c
time = 28
[Command]
name = "Shield_c"
command = ~D, DB, B, D, DB, B, ~c
time = 28

; Weapons (3000)
[Command]
name = "Weapons_a"
command = ~D, DF, F, D, DF, F, a
time = 28
[Command]
name = "Weapons_a"
command = ~D, DF, F, D, DF, F, ~a
time = 28
[Command]
name = "Weapons_b"
command = ~D, DF, F, D, DF, F, b
time = 28
[Command]
name = "Weapons_b"
command = ~D, DF, F, D, DF, F, ~b
time = 28
[Command]
name = "Weapons_c"
command = ~D, DF, F, D, DF, F, c
time = 28
[Command]
name = "Weapons_c"
command = ~D, DF, F, D, DF, F, ~c
time = 28

;====================< Ex Special Commands >====================
; Ex Uppercut (2100)
[Command]
name = "ExUppercut"
command = ~F, D, DF, c
time = 18
[Command]
name = "ExUppercut"
command = ~F, D, DF, ~c
time = 18

; Ex Fireball (2000)
[Command]
name = "ExFireball"
command = ~D, DF, F, c
time = 18
[Command]
name = "ExFireball"
command = ~D, DF, F, ~c
time = 18

;====================< Special Commands >====================
; Firebomb (1200)
[Command]
name = "Firebomb_a"
command = ~D, DB, B, a
time = 18
[Command]
name = "Firebomb_a"
command = ~D, DB, B, ~a
time = 18
[Command]
name = "Firebomb_b"
command = ~D, DB, B, b
time = 18
[Command]
name = "Firebomb_b"
command = ~D, DB, B, ~b
time = 18
[Command]
name = "Firebomb_c"
command = ~D, DB, B, c
time = 18
[Command]
name = "Firebomb_c"
command = ~D, DB, B, ~c
time = 18

; Uppercut (1100)
[Command]
name = "Uppercut_a"
command = ~F, D, DF, a
time = 18
[Command]
name = "Uppercut_a"
command = ~F, D, DF, ~a
time = 18
[Command]
name = "Uppercut_b"
command = ~F, D, DF, b
time = 18
[Command]
name = "Uppercut_b"
command = ~F, D, DF, ~b
time = 18

; Fireball (1000)
[Command]
name = "Fireball_a"
command = ~D, DF, F, a
time = 18
[Command]
name = "Fireball_a"
command = ~D, DF, F, ~a
time = 18
[Command]
name = "Fireball_b"
command = ~D, DF, F, b
time = 18
[Command]
name = "Fireball_b"
command = ~D, DF, F, ~b
time = 18

;====================< Mechanic Commands >====================
[Command]
name = "highjump"
command = $D, $U
time = 12

;====================< Recovery Commands >====================
[Command]
name = "recovery"
command = a+b
time = 1
[Command]
name = "recovery"
command = b+c
time = 1
[Command]
name = "recovery"
command = a+c
time = 1

;=========================================================================
;=========================================================================
; StateDef -1
;=========================================================================
;=========================================================================

[Command]
name = "ar_grab"
command = y
time = 1

[Command]
name = "ar_parry"
command = z
time = 1

[Command]
name = "ar_burst"
command = a+b+c
time = 1

[Command]
name = "ar_burst"
command = y+z
time = 1


[Statedef -1] ; -1 states
;Abstract Reordered: lifebar maps, own burst and parry
[State -1, AR lifebar ar_bhas]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_bhas"
value = 1
ignorehitpause = 1

[State -1, AR lifebar _ar_lv1]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_lv1"
value = 3000
ignorehitpause = 1

[State -1, AR lifebar _ar_c1]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_c1"
value = 1000
ignorehitpause = 1

[State -1, AR lifebar _ar_lv3]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_lv3"
value = 4000
ignorehitpause = 1

[State -1, AR lifebar _ar_c3]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_c3"
value = 3000
ignorehitpause = 1

[State -1, AR burst]
type = SelfState   ;always this character's own burst, even while held in one of the opponent's states
value = ifelse(StateType = A, 7751, 7750)
triggerall = !IsHelper
triggerall = command = "ar_burst" || (InputTime(y) = [1, 4] && InputTime(z) = [1, 4]) || (InputTime(a) = [1, 4] && InputTime(b) = [1, 4] && InputTime(c) = [1, 4])   ;all pressed within 4 frames of each other
triggerall = map(_ar_rcT) = 0 || GameTime - map(_ar_rcT) > 8   ;the same press just did a rapid cancel
triggerall = AILevel = 0 || MoveType = H
triggerall = RoundState = 2
triggerall = Alive
triggerall = map(_ar_burstused) = 0   ;once per round
triggerall = StateNo != 7751 && StateNo != 7750
triggerall = !(HitDefAttr = SCA, HA, HT, HP) && !(StateNo = [3000, 4999])   ;not during supers
triggerall = !(MoveType = H && (GetHitVar(attr) = SCA, HA || GetHitVar(attr) = SCA, HT || GetHitVar(attr) = SCA, HP))   ;not out of supers
trigger1 = 1   ;burst can be used at any time
ignorehitpause = 1   ;works on the hit pause frame too

[State -1, AR Parry]
type = ChangeState
value = 7740
triggerall = !IsHelper
triggerall = roundstate = 2
triggerall = command = "ar_parry"
trigger1 = ctrl



[State -1, Luna Luna]
type = ChangeState
value = 4000
triggerall = roundstate = 2
triggerall = power >= 3000   ;Abstract Reordered: no friend gauge needed
triggerall = command = "LunaLuna"
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101) || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [200, 499]) || (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit) || stateno = 710
trigger2 = movecontact
; Specials
trigger3 = (stateno = 1000 && animelemtime(4) > 0) || (stateno = 1020 && animelemtime(4) > 0) || (stateno = 1100 && movecontact) || (stateno = 1200 && animelemtime(6) > 0) || (stateno = 1220 && animelemtime(6) > 0)

[State -1, Shield]
type = ChangeState
value = 3100
triggerall = cond((!numhelper(3115)), 1, cond((numhelper(3115) > 1), 0, ((helper(3115), stateno >= 3116))))
triggerall = roundstate = 2
triggerall = power >= 1000   ;Abstract Reordered: 1 bar super
triggerall = command = "Shield_a" || command = "Shield_b" || command = "Shield_c"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact
; Specials
trigger3 = (stateno = 1000 && animelemtime(4) > 0) || (stateno = 1200 && animelemtime(6) > 0)
[State -1, Weapons]
type = ChangeState
value = 3000
triggerall = cond((!numhelper(3015)), 1, cond((numhelper(3015) > 1), 0, ((helper(3015), stateno >= 3016))))
triggerall = cond((!numhelper(3016)), 1, cond((numhelper(3016) > 1), 0, ((helper(3016), stateno >= 3016))))
triggerall = cond((!numhelper(3017)), 1, cond((numhelper(3017) > 1), 0, ((helper(3017), stateno >= 3016))))
triggerall = cond((!numhelper(3018)), 1, cond((numhelper(3018) > 1), 0, ((helper(3018), stateno >= 3016))))
triggerall = cond((!numhelper(3019)), 1, cond((numhelper(3019) > 1), 0, ((helper(3019), stateno >= 3016))))
triggerall = cond((!numhelper(3020)), 1, cond((numhelper(3020) > 1), 0, ((helper(3020), stateno >= 3016))))
triggerall = roundstate = 2
triggerall = power >= 1000   ;Abstract Reordered: 1 bar super
triggerall = command = "Weapons_a" || command = "Weapons_b" || command = "Weapons_c"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact
; Specials
trigger3 = (stateno = 1000 && animelemtime(4) > 0) || (stateno = 1200 && animelemtime(6) > 0)

[State -1, Ex Uppercut]
type = ChangeState
value = 2100
triggerall = roundstate = 2
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = command = "ExUppercut"
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact
; Specials
trigger3 = statetype != A && ((stateno = 1000 && animelemtime(4) > 0) || (stateno = 1200 && animelemtime(6) > 0))
;Abstract Reordered: in the air too (air dash, and out of air normals that touch; free air state goes through trigger1)
trigger4 = stateno = 110 && time >= 8
trigger5 = ((stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)) && movecontact

[State -1, Ex A. Fireball]
type = ChangeState
value = 2020
triggerall = cond((!numhelper(2015)), 1, cond((numhelper(2015) > 1), 0, ((helper(2015), stateno >= 2016))))
triggerall = roundstate = 2
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = command = "ExFireball"
triggerall = statetype = A && pos y < -25
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact
; Specials
trigger3 = (stateno = 1020 && animelemtime(4) > 0) || (stateno = 1100 && movecontact) || (stateno = 1220 && animelemtime(6) > 0)
[State -1, Ex Fireball]
type = ChangeState
value = 2000
triggerall = cond((!numhelper(2015)), 1, cond((numhelper(2015) > 1), 0, ((helper(2015), stateno >= 2016))))
triggerall = roundstate = 2
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = command = "ExFireball"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact
; Specials
trigger3 = (stateno = 1000 && animelemtime(4) > 0) || (stateno = 1200 && animelemtime(6) > 0)

[State -1, A. Firebomb]
type = ChangeState
value = 1220
triggerall = cond((!numhelper(1215)), 1, cond((numhelper(1215) > 1), 0, ((helper(1215), stateno >= 1216))))
triggerall = roundstate = 2
triggerall = command = "Firebomb_a" || command = "Firebomb_b" || command = "Firebomb_c"
triggerall = statetype = A && pos y < -25
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact
[State -1, Firebomb]
type = ChangeState
value = 1200
triggerall = cond((!numhelper(1215)), 1, cond((numhelper(1215) > 1), 0, ((helper(1215), stateno >= 1216))))
triggerall = roundstate = 2
triggerall = command = "Firebomb_a" || command = "Firebomb_b" || command = "Firebomb_c"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact
[State -1, Uppercut]
type = ChangeState
value = 1100
triggerall = roundstate = 2
triggerall = command = "Uppercut_a" || command = "Uppercut_b" || command = "ExUppercut"
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact
;Abstract Reordered: in the air too (air dash, and out of air normals that touch; free air state goes through trigger1)
trigger3 = stateno = 110 && time >= 8
trigger4 = ((stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)) && movecontact

[State -1, A. Fireball]
type = ChangeState
value = 1020
triggerall = cond((!numhelper(1015)), 1, cond((numhelper(1015) > 1), 0, ((helper(1015), stateno >= 1016))))
triggerall = roundstate = 2
triggerall = command = "Fireball_a" || command = "Fireball_b" || command = "ExFireball"
triggerall = statetype = A && pos y < -25
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact
[State -1, Fireball]
type = ChangeState
value = 1000
triggerall = cond((!numhelper(1015)), 1, cond((numhelper(1015) > 1), 0, ((helper(1015), stateno >= 1016))))
triggerall = roundstate = 2
triggerall = command = "Fireball_a" || command = "Fireball_b" || command = "ExFireball"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact

;Abstract Reordered: X calls a friend without stopping Diana. X Croix, forward+X Hannah, down+X Barbara.
;Works in any state of hers, ground or air, except while she is hit, in a grab or in Luna Luna.
;The first block picks the friend and marks the gauge with -1, which fires the other two in the same frame.
[State -1, Assist Call: who]
type = VarSet
triggerall = !IsHelper && RoundState = 2 && Alive
triggerall = command = "x"
triggerall = var(31) = 105
triggerall = MoveType != H && StateNo != [800, 899] && StateNo != [4000, 4999]
triggerall = cond((numhelper(6000)), cond((helper(6000), stateno >= 6005), 1, 0), 1)
triggerall = cond((numhelper(6015)), cond((helper(6015), stateno > 6015), 1, 0), 1)
triggerall = cond((numhelper(6100)), cond((helper(6100), stateno >= 6105), 1, 0), 1)
triggerall = cond((numhelper(6115)), cond((helper(6115), stateno > 6115), 1, 0), 1)
triggerall = cond((numhelper(6200)), cond((helper(6200), stateno >= 6205), 1, 0), 1)
trigger1 = 1
ignorehitpause = 1
var(31) = 0 * (var(30) := cond(command = "holddown", 1, cond(command = "holdfwd", 0, 2))) - 1
[State -1, Assist Call: friend]
type = Helper
triggerall = !IsHelper
trigger1 = var(31) = -1
ignorehitpause = 1
name = "Assist"
id = 6000 + (var(30) * 100)
stateno = 6000 + (var(30) * 100)
postype = p1
ownpal = 1
[State -1, Assist Call: gauge]
type = VarSet
triggerall = !IsHelper
trigger1 = var(31) = -1
ignorehitpause = 1
var(31) = 0

[State -1, Power Charge]
type = ChangeState
value = 900
triggerall = roundstate = 2
triggerall = power < powermax
triggerall = command = "y" && 0   ;Abstract Reordered: Y = grab
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
[State -1, A. Throw Attempt]
type = ChangeState
value = 850
triggerall = roundstate = 2
triggerall = command = "ar_grab"
triggerall = statetype = A
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact
[State -1, Throw Attempt]
type = ChangeState
value = 800
triggerall = roundstate = 2
triggerall = command = "ar_grab"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)

[State -1, 66C]
type = ChangeState
value = 710
triggerall = roundstate = 2
triggerall = command = "c" && command = "holdfwd"
triggerall = statetype != A
trigger1 = stateno = 100 && time >= 6
[State -1, j.2C]
type = ChangeState
value = 700
triggerall = roundstate = 2
triggerall = command = "c" && command = "holddown"
triggerall = statetype = A && pos y < -25
trigger1 = ctrl || (stateno = 60 && time >= 8) || stateno = 110
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact && helper(30000), var(10) = 0

[State -1, j.5C]
type = ChangeState
value = 620
triggerall = roundstate = 2
triggerall = command = "c"
triggerall = statetype = A
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact && helper(30000), var(9) = 0
[State -1, j.5B]
type = ChangeState
value = 610
triggerall = roundstate = 2
triggerall = command = "b"
triggerall = statetype = A
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact && helper(30000), var(8) = 0
[State -1, j.5A]
type = ChangeState
value = 600
triggerall = roundstate = 2
triggerall = command = "a"
triggerall = statetype = A
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact && helper(30000), var(7) = 0
trigger3 = stateno = 600 && movecontact

[State -1, 2C]
type = ChangeState
value = 420
triggerall = roundstate = 2
triggerall = command = "c" && command = "holddown"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact && helper(30000), var(6) = 0
[State -1, 2B]
type = ChangeState
value = 410
triggerall = roundstate = 2
triggerall = command = "b" && command = "holddown"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact && helper(30000), var(5) = 0
[State -1, 2A]
type = ChangeState
value = 400
triggerall = roundstate = 2
triggerall = command = "a" && command = "holddown"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact && helper(30000), var(4) = 0
trigger3 = (stateno = 200 || stateno = 400) && movecontact

[State -1, 5C]
type = ChangeState
value = 220
triggerall = roundstate = 2
triggerall = command = "c" && command != "holddown"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact && helper(30000), var(3) = 0
[State -1, 5B]
type = ChangeState
value = 210
triggerall = roundstate = 2
triggerall = command = "b" && command != "holddown"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact && helper(30000), var(2) = 0
[State -1, 5A]
type = ChangeState
value = 200
triggerall = roundstate = 2
triggerall = command = "a" && command != "holddown"
triggerall = statetype != A
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)
; Normals
trigger2 = (stateno = [200, 499]) || stateno = 710
trigger2 = movecontact && helper(30000), var(1) = 0
trigger3 = (stateno = 200 || stateno = 400) && movecontact

[State -1, Taunt]
type = ChangeState
value = 195
triggerall = roundstate = 2
triggerall = command = "s"
triggerall = statetype = S
trigger1 = ctrl || ((stateno = 100 && time >= 8) || stateno = 101)

[State -1, A. Dashing Forwards]
type = ChangeState
value = 110
triggerall = roundstate = 2
triggerall = command = "fwdfwd"
triggerall = statetype = A
triggerall = helper(30000), var(23) = 0
trigger1 = ctrl
; Normals
trigger2 = (stateno = [600, 620]) && movecontact
;Abstract Reordered: out of an air shot or an air bomb once it has been cast
trigger3 = (stateno = 1020 && animelemtime(7) > 0) || (stateno = 2020 && animelemtime(7) > 0) || (stateno = 1220 && animelemtime(9) > 0)

[State -1, Dashing Backwards]
type = ChangeState
value = 105
triggerall = roundstate = 2
triggerall = command = "backback"
triggerall = statetype != A
trigger1 = ctrl
[State -1, Dashing Forwards]
type = ChangeState
value = 100
triggerall = roundstate = 2
triggerall = command = "fwdfwd"
triggerall = statetype != A
trigger1 = ctrl

[State -1, Air Jump]
type = ChangeState
value = 60
triggerall = roundstate = 2
triggerall = command = "holdup"
triggerall = statetype = A
triggerall = helper(30000), var(21) = 0 && helper(30000), var(22) = 0
trigger1 = ctrl || (stateno = 110 && time >= 8)
; Normals
trigger2 = (stateno = [600, 620]) || ((stateno = [700, 701]) && movehit)
trigger2 = movecontact
; Specials
trigger3 = stateno = 1100 && movehit
[State -1, Jump]
type = ChangeState
value = 40
triggerall = roundstate = 2
triggerall = command = "holdup"
triggerall = statetype != A
triggerall = movehit && helper(30000), var(20) = 0
trigger1 = (stateno = [200, 499]) || stateno = 710