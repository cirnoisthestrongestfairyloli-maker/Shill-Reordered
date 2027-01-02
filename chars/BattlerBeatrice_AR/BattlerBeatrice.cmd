; Battler & Beatrice: A/B/C = light/medium/heavy, X = swap and partner attacks, Y = grab, Z = parry, burst = A+B+C or Y+Z
[Defaults]
command.time = 30
command.buffer.time = 4

[Command]
name = "2x236a"
command = ~D, DF, F, D, DF, F, a
time = 34

[Command]
name = "2x236a"
command = ~D, DF, F, D, F, a
time = 34

[Command]
name = "2x236a"
command = ~D, F, D, DF, F, a
time = 34

[Command]
name = "2x214a"
command = ~D, DB, B, D, DB, B, a
time = 34

[Command]
name = "2x214a"
command = ~D, DB, B, D, B, a
time = 34

[Command]
name = "2x214a"
command = ~D, B, D, DB, B, a
time = 34

[Command]
name = "623a"
command = ~F, D, DF, a
time = 18

[Command]
name = "236a"
command = ~D, DF, F, a
time = 18

[Command]
name = "214a"
command = ~D, DB, B, a
time = 18

[Command]
name = "2x236b"
command = ~D, DF, F, D, DF, F, b
time = 34

[Command]
name = "2x236b"
command = ~D, DF, F, D, F, b
time = 34

[Command]
name = "2x236b"
command = ~D, F, D, DF, F, b
time = 34

[Command]
name = "2x214b"
command = ~D, DB, B, D, DB, B, b
time = 34

[Command]
name = "2x214b"
command = ~D, DB, B, D, B, b
time = 34

[Command]
name = "2x214b"
command = ~D, B, D, DB, B, b
time = 34

[Command]
name = "623b"
command = ~F, D, DF, b
time = 18

[Command]
name = "236b"
command = ~D, DF, F, b
time = 18

[Command]
name = "214b"
command = ~D, DB, B, b
time = 18

[Command]
name = "meta"
command = ~B, DB, D, DF, F, c
time = 32

[Command]
name = "meta"
command = ~B, D, DF, F, c
time = 32

[Command]
name = "meta"
command = ~B, DB, D, F, c
time = 32

[Command]
name = "2x236c"
command = ~D, DF, F, D, DF, F, c
time = 34

[Command]
name = "2x236c"
command = ~D, DF, F, D, F, c
time = 34

[Command]
name = "2x236c"
command = ~D, F, D, DF, F, c
time = 34

[Command]
name = "2x214c"
command = ~D, DB, B, D, DB, B, c
time = 34

[Command]
name = "2x214c"
command = ~D, DB, B, D, B, c
time = 34

[Command]
name = "2x214c"
command = ~D, B, D, DB, B, c
time = 34

[Command]
name = "623c"
command = ~F, D, DF, c
time = 18

[Command]
name = "236c"
command = ~D, DF, F, c
time = 18

[Command]
name = "214c"
command = ~D, DB, B, c
time = 18

[Command]
name = "FF"
command = F, F
time = 10

[Command]
name = "BB"
command = B, B
time = 10

[Command]
name = "fwdtap"
command = F
time = 1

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

[Command]
name = "holdfwd"
command = /$F
time = 1

[Command]
name = "holdback"
command = /$B
time = 1

[Command]
name = "holdup"
command = /$U
time = 1

[Command]
name = "holddown"
command = /$D
time = 1

[Statedef -1]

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
value = 3400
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

[State -1, parry]
type = ChangeState
value = 7740
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = command = "ar_parry"
trigger1 = ctrl

[State -1, team ultimate: both truths full and 5 bars]
type = ChangeState
value = 3500
triggerall = !IsHelper
triggerall = command = "meta" || command = "2x214c"
triggerall = StateType != A
triggerall = power >= 5000
triggerall = map(bb_blue) >= 500 && map(bb_red) >= 500
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact
trigger3 = (StateNo = [1000, 1799]) && MoveContact
trigger4 = ((StateNo = [1000, 1002]) || (StateNo = [1400, 1402])) && AnimElemTime(9) >= 0

[State -1, Meta World]
type = ChangeState
value = 3400
triggerall = !IsHelper
triggerall = command = "meta" || command = "2x214c"
triggerall = StateType != A
triggerall = power >= 3000
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact
trigger3 = (StateNo = [1000, 1799]) && MoveContact
trigger4 = ((StateNo = [1000, 1002]) || (StateNo = [1400, 1402])) && AnimElemTime(9) >= 0

[State -1, 236236C]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 3300, 3100)
triggerall = !IsHelper
triggerall = command = "2x236c"
triggerall = StateType != A
triggerall = power >= 2000
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact
trigger3 = (StateNo = [1000, 1799]) && MoveContact
trigger4 = ((StateNo = [1000, 1002]) || (StateNo = [1400, 1402])) && AnimElemTime(9) >= 0

[State -1, 236236]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 3200, 3000)
triggerall = !IsHelper
triggerall = command = "2x236a" || command = "2x236b" || command = "2x236c"
triggerall = StateType != A
triggerall = power >= 1000
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact
trigger3 = (StateNo = [1000, 1799]) && MoveContact
trigger4 = ((StateNo = [1000, 1002]) || (StateNo = [1400, 1402])) && AnimElemTime(9) >= 0

[State -1, 214214]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 3250, 3050)
triggerall = !IsHelper
triggerall = command = "2x214a" || command = "2x214b" || command = "2x214c"
triggerall = StateType != A
triggerall = power >= 1000
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact
trigger3 = (StateNo = [1000, 1799]) && MoveContact
trigger4 = ((StateNo = [1000, 1002]) || (StateNo = [1400, 1402])) && AnimElemTime(9) >= 0

[State -1, 214214 air]
type = ChangeState
value = 3260
triggerall = !IsHelper
triggerall = command = "2x214a" || command = "2x214b" || command = "2x214c"
triggerall = StateType = A
triggerall = map(bb_bd) > 0
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = (StateNo = [200, 699]) && MoveContact
trigger3 = (StateNo = [1000, 1799]) && MoveContact

[State -1, 623]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 1500, 1100) + ifelse(command = "623c", ifelse(power >= 500, 2, 1), ifelse(command = "623b", 1, 0))
triggerall = !IsHelper
triggerall = command = "623a" || command = "623b" || command = "623c"
triggerall = StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact

[State -1, 236]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 1400, 1000) + ifelse(command = "236c", ifelse(power >= 500, 2, 1), ifelse(command = "236b", 1, 0))
triggerall = !IsHelper
triggerall = command = "236a" || command = "236b" || command = "236c"
triggerall = StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact

[State -1, 214]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 1600, 1200) + ifelse(command = "214c", ifelse(power >= 500, 2, 1), ifelse(command = "214b", 1, 0))
triggerall = !IsHelper
triggerall = command = "214a" || command = "214b" || command = "214c"
triggerall = StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = (StateNo = [200, 699]) && MoveContact

[State -1, 214]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 1610, 1300) + ifelse(command = "214c", ifelse(power >= 500, 2, 1), ifelse(command = "214b", 1, 0))
triggerall = !IsHelper
triggerall = command = "214a" || command = "214b" || command = "214c"
triggerall = StateType = A
trigger1 = ctrl
trigger2 = (StateNo = [200, 699]) && MoveContact

[State -1, 236]
type = ChangeState
value = 1700 + ifelse(command = "236c", ifelse(power >= 500, 2, 1), ifelse(command = "236b", 1, 0))
triggerall = !IsHelper
triggerall = command = "236a" || command = "236b" || command = "236c"
triggerall = StateType = A
triggerall = map(bb_bd) > 0
trigger1 = ctrl
trigger2 = (StateNo = [200, 699]) && MoveContact

[State -1, partner attack forward + X]
type = Helper
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = Alive
triggerall = map(bb_ascd) <= 0 || map(bb_pow) > 0
triggerall = !NumHelper(950)
triggerall = MoveType != H
triggerall = StateNo != [120, 155]
triggerall = StateNo != [800, 999]
triggerall = StateNo != [3000, 3999]
triggerall = StateNo != [7740, 7751]
triggerall = InputTime(x) = [1, 6]
triggerall = command = "holdfwd" && command != "holddown"
trigger1 = 1
name = "Partner"
ID = 950
stateno = ifelse(map(bb_bd) > 0, 951, 952)
pos = -26, 0
postype = p1
ownpal = 1
size.xscale = .445
size.yscale = .445
keyctrl = 0

[State -1, partner attack down + X]
type = Helper
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = Alive
triggerall = map(bb_ascd) <= 0 || map(bb_pow) > 0
triggerall = !NumHelper(950)
triggerall = MoveType != H
triggerall = StateNo != [120, 155]
triggerall = StateNo != [800, 999]
triggerall = StateNo != [3000, 3999]
triggerall = StateNo != [7740, 7751]
triggerall = InputTime(x) = [1, 6]
triggerall = command = "holddown"
trigger1 = 1
name = "Partner"
ID = 950
stateno = ifelse(map(bb_bd) > 0, 953, 954)
pos = -26, 0
postype = p1
ownpal = 1
size.xscale = .445
size.yscale = .445
keyctrl = 0

[State -1, swap]
type = ChangeState
value = ifelse(StateType = A, 901, 900)
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = InputTime(x) = [1, 6]
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = map(bb_swcd) <= 0 || map(bb_pow) > 0 || (map(bb_blue) >= 500 && map(bb_red) >= 500)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100, 101])
trigger2 = numenemy
trigger2 = (enemynear, movetype = H)
trigger2 = MoveType = A
trigger2 = (StateNo = [200, 699]) || (StateNo = [1000, 1799])
trigger2 = MoveHit || ((StateNo = [1000, 1002]) || (StateNo = [1400, 1402])) && AnimElemTime(9) >= 0
trigger2 = map(bb_sw) < 1 + (map(bb_pow) > 0 || (map(bb_blue) >= 500 && map(bb_red) >= 500))

[State -1, float]
type = ChangeState
value = 1800
triggerall = !IsHelper
triggerall = command = "FF"
triggerall = StateType = A
triggerall = map(bb_bd) > 0
triggerall = map(bb_fl) = 0
triggerall = Pos Y < -25
triggerall = PrevStateNo != [5000, 5999]
trigger1 = ctrl
trigger1 = StateNo = [50, 51]
trigger1 = Time >= 3

[State -1, guard counter]
type = ChangeState
value = 700
triggerall = !IsHelper
triggerall = StateType != A
triggerall = power >= 1000
triggerall = InputTime(a) = [1, 4]
triggerall = InputTime(b) = [1, 4]
triggerall = command = "holdfwd" || command = "holdback"
trigger1 = StateNo = 150 || StateNo = 152

[State -1, grab]
type = ChangeState
value = 800
triggerall = !IsHelper
triggerall = command = "ar_grab"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, run]
type = ChangeState
value = 100
triggerall = !IsHelper
triggerall = command = "FF"
triggerall = StateType = S
trigger1 = ctrl

[State -1, hop back]
type = ChangeState
value = 105
triggerall = !IsHelper
triggerall = command = "BB"
triggerall = StateType = S
trigger1 = ctrl

[State -1, launcher]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 265, 215)
triggerall = !IsHelper
triggerall = command = "c"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, stand a]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 250, 200)
triggerall = !IsHelper
triggerall = command = "a"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, crouch a]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 450, 400)
triggerall = !IsHelper
triggerall = command = "a"
triggerall = command = "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, air a]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 650, 600)
triggerall = !IsHelper
triggerall = command = "a"
triggerall = StateType = A
trigger1 = ctrl

[State -1, stand b]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 260, 210)
triggerall = !IsHelper
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, crouch b]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 460, 410)
triggerall = !IsHelper
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, air b]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 660, 610)
triggerall = !IsHelper
triggerall = command = "b"
triggerall = StateType = A
trigger1 = ctrl

[State -1, stand c]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 270, 220)
triggerall = !IsHelper
triggerall = command = "c"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, crouch c]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 470, 420)
triggerall = !IsHelper
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = StateType != A
trigger1 = ctrl || (StateNo = [100, 101])

[State -1, air c]
type = ChangeState
value = ifelse(map(bb_bd) > 0, 670, 620)
triggerall = !IsHelper
triggerall = command = "c"
triggerall = StateType = A
trigger1 = ctrl

[State -1, taunt]
type = ChangeState
value = 195
triggerall = !IsHelper
triggerall = command = "s"
triggerall = StateType = S
trigger1 = ctrl
