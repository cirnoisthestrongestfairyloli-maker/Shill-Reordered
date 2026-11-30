;-| Button Remapping |-----------------------------------------------------

[Remap]
x = a
y = b
z = c
a = z
b = y
c = x
s = s

;-| default values |-------------------------------------------------------

[defaults]
command.time = 15
command.buffer.time = 4

;---------------------------------------------------------------------------

[command]
name = "dp"
command = ~F, D, DF
time = 12

[command]
name = "dp"
command = ~F, D, F
time = 12

[command]
name = "rdp"
command = ~B, D, DB
time = 12

[command]
name = "rdp"
command = ~B, D, B
time = 12

[command]
name = "qcf"
command = ~D, DF, F
time = 20

[command]
name = "qcb"
command = ~D, DB, B
time = 20

[command]
name = "dd"
command = ~D, >D
time = 12

;-| Double Tap |-----------------------------------------------------------

[Command]
name = "FF"     ;Required (do not remove)
command = ~F, >F
time = 5
buffer.time = 3

[Command]
name = "BB"     ;Required (do not remove)
command = ~B, >B
time = 5
buffer.time = 3

;-| 2/3 Button Combination |-----------------------------------------------

[Command]
name = "recovery";Required (do not remove)
command = /x
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /y
time = 1

[Command]
name = "recovery";Required (do not remove)
command = /z
time = 1

[Command]
name = "recovery";Required (do not remove)
command = x
time = 1

[Command]
name = "recovery";Required (do not remove)
command = y
time = 1

[Command]
name = "recovery";Required (do not remove)
command = z
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;-| Single Button |---------------------------------------------------------

[Command]
name = "a"
command = a
time = 1
buffer.time = 1

[Command]
name = "b"
command = b
time = 1
buffer.time = 1

[Command]
name = "c"
command = c
time = 1
buffer.time = 1

[Command]
name = "x"
command = x
time = 1
buffer.time = 1

[Command]
name = "y"
command = y
time = 1
buffer.time = 1

[Command]
name = "z"
command = z
time = 1
buffer.time = 1

[Command]
name = "start"
command = s
time = 1
buffer.time = 1

;-| Hold Dir |--------------------------------------------------------------


[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

;-| Release Dir |-----------------------------------------------------------

[Command]
name = "release_fwd"
command = ~F
time = 1

[Command]
name = "release_down"
command = ~D
time = 1

[Command]
name = "release_back"
command = ~B
time = 1

[Command]
name = "release_up"
command = ~U
time = 1

;-| Tap Direction |---------------------------------------------------------

[Command]
name = "fwd"
command = $F
time = 1

[Command]
name = "back"
command = $B
time = 1

[Command]
name = "up"
command = $U
time = 1

[Command]
name = "down"
command = $D
time = 1

;-| Release Button |---------------------------------------------------------

[Command]
name = "holda"
command = /a
time = 1

[Command]
name = "holdb"
command = /b
time = 1

[Command]
name = "holdc"
command = /c
time = 1

[Command]
name = "holdx"
command = /x
time = 1

[Command]
name = "holdy"
command = /y
time = 1

[Command]
name = "holdz"
command = /z
time = 1

[Command]
name = "release_a"
command = ~a
time = 1

[Command]
name = "release_b"
command = ~b
time = 1

[Command]
name = "release_c"
command = ~c
time = 1

[Command]
name = "release_x"
command = ~x
time = 1

[Command]
name = "release_y"
command = ~y
time = 1

[Command]
name = "release_z"
command = ~z
time = 1

;-| Jump |---------------------------------------------------------

[Command]
name = "DU"
command = $D, $U 
time = 10

[command]
name = "up"
command = $U
time = 1

;===========================================================================
;Abstract Reordered: physical A/B/C = light/medium/heavy, X = Supersoldier, Y = grab, Z = parry (F/B+Z = dodge), A+B+C = burst
;(command names below are hers: the [Remap] block maps them)
[Command]
name = "ar_parry"
command = a
time = 1

[Command]
name = "ar_burst"
command = x+y+z
time = 1

[Statedef -1]
;Abstract Reordered: burst gauge (var(35)) HUD
;Abstract Reordered: burst HUD - Touma's BURST gauge, recoloured, just under the lifebar.
;var(35) = cooldown ticks (4500 = just used, 0 = ready). Anims 9660-9668, explod IDs = anims.
[State -1, AR lifebar ar_bhas]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_bhas"
value = 1
ignorehitpause = 1

[State -1, AR lifebar ar_bcd]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_bcd"
value = var(35)
ignorehitpause = 1

[State -1, AR tag super _ar_lv1]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_lv1"
value = 3000
ignorehitpause = 1

[State -1, AR tag super _ar_c1]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_c1"
value = 1000
ignorehitpause = 1

[State -1, AR tag super _ar_lv3]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_lv3"
value = 3300
ignorehitpause = 1

[State -1, AR tag super _ar_c3]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_c3"
value = 3000
ignorehitpause = 1

[State -1, AR shared burst]
type = VarSet
triggerall = !IsHelper && map(_ar_bshare) > 0
trigger1 = 1
var(35) = map(_ar_bshare) - 1
ignorehitpause = 1

[State -1, AR burst gauge 9668 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9668) = 0
trigger1 = var(35) = 0
anim = 9668
ID = 9668
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 9
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9661 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9661) = 0
trigger1 = var(35) = 0
anim = 9661
ID = 9661
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9660 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9660) = 0
trigger1 = var(35) > 3750
anim = 9660
ID = 9660
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9662 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9662) = 0
trigger1 = var(35) <= 3750 && var(35) > 3000
anim = 9662
ID = 9662
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9663 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9663) = 0
trigger1 = var(35) <= 3000 && var(35) > 2250
anim = 9663
ID = 9663
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9664 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9664) = 0
trigger1 = var(35) <= 2250 && var(35) > 1500
anim = 9664
ID = 9664
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9665 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9665) = 0
trigger1 = var(35) <= 1500 && var(35) > 750
anim = 9665
ID = 9665
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9666 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9666) = 0
trigger1 = var(35) <= 750 && var(35) > 0
anim = 9666
ID = 9666
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9667 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9667) = 0
trigger1 = var(35) > 3750
anim = 9667
ID = 9667
pos = (GameWidth - 320) / 2 + 52, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 11
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9668 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9668) = 0
trigger1 = var(35) = 0
anim = 9668
ID = 9668
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 9
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9661 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9661) = 0
trigger1 = var(35) = 0
anim = 9661
ID = 9661
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9660 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9660) = 0
trigger1 = var(35) > 3750
anim = 9660
ID = 9660
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9662 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9662) = 0
trigger1 = var(35) <= 3750 && var(35) > 3000
anim = 9662
ID = 9662
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9663 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9663) = 0
trigger1 = var(35) <= 3000 && var(35) > 2250
anim = 9663
ID = 9663
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9664 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9664) = 0
trigger1 = var(35) <= 2250 && var(35) > 1500
anim = 9664
ID = 9664
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9665 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9665) = 0
trigger1 = var(35) <= 1500 && var(35) > 750
anim = 9665
ID = 9665
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9666 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9666) = 0
trigger1 = var(35) <= 750 && var(35) > 0
anim = 9666
ID = 9666
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 10
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9667 P2]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 2
trigger1 = NumExplod(9667) = 0
trigger1 = var(35) > 3750
anim = 9667
ID = 9667
pos = (GameWidth - 320) / 2 + 210, 43
postype = left
facing = 1
scale = .5, .5
bindtime = -1
removetime = -1
supermovetime = 99999
pausemovetime = 99999
sprpriority = 11
ontop = 1
ownpal = 1
removeongethit = 0
ignorehitpause = 1

[State -1, AR burst gauge 9668 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9668)
trigger1 = !(var(35) = 0)
ID = 9668
ignorehitpause = 1

[State -1, AR burst gauge 9661 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9661)
trigger1 = !(var(35) = 0)
ID = 9661
ignorehitpause = 1

[State -1, AR burst gauge 9660 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9660)
trigger1 = !(var(35) > 3750)
ID = 9660
ignorehitpause = 1

[State -1, AR burst gauge 9662 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9662)
trigger1 = !(var(35) <= 3750 && var(35) > 3000)
ID = 9662
ignorehitpause = 1

[State -1, AR burst gauge 9663 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9663)
trigger1 = !(var(35) <= 3000 && var(35) > 2250)
ID = 9663
ignorehitpause = 1

[State -1, AR burst gauge 9664 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9664)
trigger1 = !(var(35) <= 2250 && var(35) > 1500)
ID = 9664
ignorehitpause = 1

[State -1, AR burst gauge 9665 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9665)
trigger1 = !(var(35) <= 1500 && var(35) > 750)
ID = 9665
ignorehitpause = 1

[State -1, AR burst gauge 9666 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9666)
trigger1 = !(var(35) <= 750 && var(35) > 0)
ID = 9666
ignorehitpause = 1

[State -1, AR burst gauge 9667 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9667)
trigger1 = !(var(35) > 3750)
ID = 9667
ignorehitpause = 1


;---------------------------------------------------------------------------
;=== AR BURST LOGIC ===
;Abstract Reordered: burst (Kamijo's) - A+B+C while being hit, recharges in 75 s (var(35) counts down from 4500)
[State -1, AR burst round reset]
type = VarSet
triggerall = !ishelper
trigger1 = RoundState < 2
var(35) = 0

[State -1, AR burst recharge]
type = VarAdd
triggerall = !ishelper
trigger1 = RoundState = 2
trigger1 = var(35) > 0
var(35) = -1
ignorehitpause = 1

[State -1, AR burst comeback]
type = VarAdd
triggerall = !ishelper
triggerall = var(35) > 0
trigger1 = movetype = H
trigger1 = Life < fvar(33)
trigger1 = fvar(31) - Life > LifeMax * 0.15
var(35) = -30
ignorehitpause = 1

[State -1, AR burst comeback clamp]
type = VarSet
triggerall = !ishelper
trigger1 = var(35) < 0
var(35) = 0
ignorehitpause = 1

[State -1, AR burst combo start]
type = VarSet
triggerall = !ishelper
trigger1 = movetype != H
fvar(31) = Life
ignorehitpause = 1

[State -1, AR burst last life]
type = VarSet
triggerall = !ishelper
trigger1 = 1
fvar(33) = Life
ignorehitpause = 1

[State -1, AR burst]
type = ChangeState
value = ifelse(StateType = A, 7751, 7750)
triggerall = !ishelper
triggerall = command = "ar_burst"
triggerall = var(35) = 0
triggerall = RoundState = 2
triggerall = Alive
trigger1 = (stateno = 5000 || stateno = 5010 || stateno = 5020 || stateno = 5070) && Time > 0
trigger2 = stateno = [5001, 5099]
trigger2 = stateno != 5000 && stateno != 5010 && stateno != 5020 && stateno != 5070

;=== END AR BURST ===

;Abstract Reordered: parry on Z
[State -1, AR Parry]
type = ChangeState
value = 7740
triggerall = !ishelper
triggerall = command = "ar_parry"
triggerall = command != "holdfwd" && command != "holdback"
triggerall = RoundState = 2
trigger1 = ctrl


;---------------------------------------------------------------------------

[State -1, Tick Fix]
type = CtrlSet
triggerAll = !ctrl
trigger1 = (StateNo = 52 || StateNo = 101 || StateNo = 5120) && !AnimTime
trigger2 = (StateNo = [200,430]) && !AnimTime
trigger3 = StateNo = 800 && !AnimTime
trigger4 = (StateNo = 5001 || StateNo = 5011 || StateNo = 151 || StateNo = 153) && HitOver
value = 1

;---------------------------------------------------------------------------

[state -1, Stinger Rush]
type = ChangeState
value = 3300
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = Power >= 3000
triggerall = stateno != [3000,4999]
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(0) = [1,3]) && (helper(10371),var(1) = [1,3]) && (helper(10371),var(2) = [1,3]) || (helper(10371),var(4) = [1,3])
;triggerall = command = "QCF_x+y+z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [1000,1999]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Feather Tempest]
type = ChangeState
value = 3200
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype = A
triggerall = Power >= 1000
triggerall = stateno != [3000,4999]
triggerall = numhelper(10371)
triggerall = helper(10371),var(23)
triggerall = (helper(10371),var(14) = [1,3]) || (helper(10371),var(15) = [1,3]) || (helper(10371),var(16) = [1,3])
;triggerall = command = "QCB_x+y" || command = "QCB_y+z" || command = "QCB_x+z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [1000,1999]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Stinger Raid]
type = ChangeState
value = 3000
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = Power >= 1000
triggerall = stateno != [3000,4999]
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(14) = [1,3]) || (helper(10371),var(15) = [1,3]) || (helper(10371),var(16) = [1,3])
;triggerall = command = "QCF_x+y" || command = "QCF_y+z" || command = "QCF_x+z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [1000,1999]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Stinger Spike]
type = ChangeState
value = 3100
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = Power >= 1000
triggerall = stateno != [3000,4999]
triggerall = !numhelper(3300)
triggerall = numhelper(10371)
triggerall = helper(10371),var(24)
triggerall = (helper(10371),var(14) = [1,3]) || (helper(10371),var(15) = [1,3]) || (helper(10371),var(16) = [1,3])
;triggerall = command = "DD_x+y" || command = "DD_y+z" || command = "DD_x+z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [1000,1999]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Quelling Step 1]
type = ChangeState
value = 1400
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(20)
triggerall = (helper(10371),var(0) = [1,3])
;triggerall = command = "RDP_x"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Quelling Step 2]
type = ChangeState
value = 1410
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(20)
triggerall = (helper(10371),var(1) = [1,3])
;triggerall = command = "RDP_y"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Quelling Step 3]
type = ChangeState
value = 1420
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(20)
triggerall = (helper(10371),var(2) = [1,3])
;triggerall = command = "RDP_z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Reverse Sobat 1]
type = ChangeState
value = 1200
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(21)
triggerall = (helper(10371),var(0) = [1,3])
;triggerall = command = "DP_x" 
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Reverse Sobat 2]
type = ChangeState
value = 1210
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(21)
triggerall = (helper(10371),var(1) = [1,3])
;triggerall = command = "DP_y" 
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Bolt Glide 3]
type = ChangeState
value = 1220
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(21)
triggerall = (helper(10371),var(2) = [1,3])
;triggerall = command = "DP_z" 
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Bead Smash]
type = ChangeState
value = 1100
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(0) = [1,3]) || (helper(10371),var(1) = [1,3]) || (helper(10371),var(2) = [1,3])
;triggerall = command = "QCF_x" || command = "QCF_y" || command = "QCF_z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Feather Roll 1]
type = ChangeState
value = 1300
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(23)
triggerall = (helper(10371),var(0) = [1,3])
;triggerall = command = "QCB_x"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Feather Roll 2]
type = ChangeState
value = 1310
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(23)
triggerall = (helper(10371),var(1) = [1,3])
;triggerall = command = "QCB_y"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Feather Roll 3]
type = ChangeState
value = 1320
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(23)
triggerall = (helper(10371),var(2) = [1,3])
;triggerall = command = "QCB_y"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Air Spike 1]
type = ChangeState
value = 1000
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(24)
triggerall = (helper(10371),var(0) = [1,3])
;triggerall = command = "DD_x"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Air Spike 2]
type = ChangeState
value = 1010
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(24)
triggerall = (helper(10371),var(1) = [1,3])
;triggerall = command = "DD_y"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

[State -1, Air Spike 3]
type = ChangeState
value = 1020
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(24)
triggerall = (helper(10371),var(2) = [1,3])
;triggerall = command = "DD_z"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Supersoldier]
type = ChangeState
value = 1800
triggerall = !ishelper
triggerall = !AIlevel
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = fvar(15) >= 100
triggerall = numhelper(10371)
triggerall = (helper(10371),var(5) = [1,3])
;triggerall = command = "c"
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)

;--------------------------------------------------------------------------

[State -1, Blast]
type = ChangeState
triggerall = 0   ;AR: replaced
value = 2500
triggerall = !AIlevel
triggerall = !ishelper
triggerall = !var(49) && var(48) <= 0
triggerall = numhelper(10371)
triggerall = (helper(10371),var(0) = [1,3]) && (helper(10371),var(3) = [1,3])
;triggerall = (command = "a" && command = "x")
trigger1 = ctrl
trigger2 = stateno = [200,430]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [1000,1999]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Burst]
type = ChangeState
triggerall = 0   ;AR: replaced
value = 5960
triggerall = !AIlevel
triggerall = !ishelper
triggerall = var(48) <= 0
triggerall = numhelper(8000)
triggerall = helper(8000),var(3) <= 0
triggerall = numhelper(10371)
triggerall = (helper(10371),var(1) = [1,3]) && (helper(10371),var(4) = [1,3])
;triggerall = command = "Burst"
triggerall = alive && roundstate = 2
triggerall = stateno != [120,155]
triggerall = stateno != [800,899]
triggerall = stateno != [3000,4999]
triggerall = statetype != L
trigger1 = ctrl
trigger2 = movetype = H

;---------------------------------------------------------------------------

[State -1, Guard Cancel Counter]
type = ChangeState
value = 2000 
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numprojid(131035) = 0
triggerall = statetype != A
triggerall = Power >= 1000-(500*(life < p2life))
triggerall = numhelper(10371)
triggerall = (helper(10371),var(3) = [1,3]) && (helper(10371),var(4) = [1,3])
;triggerall = (command = "a" && command = "b")
trigger1 = (StateNo = [150,155])
ignorehitpause = 1

[State -1, Roll]
type = ChangeState
value = 900+1*(helper(10371),sysvar(1)&4 && !(StateNo = [150,155]))
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(3) = [1,3]
triggerall = helper(10371),var(0) = 0
;triggerall = (command = "a") || (command = "holdfwd" && command = "a")
trigger1 = ctrl
trigger2 = Power >= 1000-(500*(life < p2life)) && (StateNo = [150,155])
ignorehitpause = 1

[State -1, Air Dodge]
type = ChangeState
value = 902
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype = A
triggerall = numhelper(10371)
triggerall = helper(10371),var(3) = [1,3]
;triggerall = command = "a"
trigger1 = ctrl
trigger2 = Power >= 1000-(500*(life < p2life)) && (StateNo = [150,155])
ignorehitpause = 1

;--------------------------------------------------------------------------

[State -1, Fast Fall]
type = ChangeState
value = 55
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(24)
;triggerall = command = "DD"
triggerall = cond((vel Y < 0),(pos y <= -45),(pos y <= 0))
triggerall = stateno != 55
trigger1 = (statetype = A) && ctrl

;--------------------------------------------------------------------------

[State -1, Air Dash Forward]
type = ChangeState
value = 110
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype = A
triggerall = command = "FF"
triggerall = var(2) < 2
triggerall = cond(vel y < 0,pos y <= -40,1)
trigger1 = ctrl
trigger2 = stateno = [400,430] 
trigger2 = (movecontact || movereversed)

[State -1, Air Dash Backward]
type = ChangeState
value = 115
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype = A
triggerall = command = "BB"
triggerall = var(2) < 2
triggerall = cond(vel y < 0,pos y <= -40,1)
trigger1 = ctrl
trigger2 = stateno = [400,430] 
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = !((helper(10371),sysvar(1))&8)
triggerall = helper(10371), sysvar(0) = 1
;triggerall = command = "FF"
triggerall = stateno!=[100,101]
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Run Back]
type = ChangeState
value = 105
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = !((helper(10371),sysvar(1))&8)
triggerall = helper(10371), sysvar(0) = -1
;triggerall = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------

[State -1, Super Jump]
type = ChangeState
value = 54
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A
trigger1 = command = "DU"
trigger1 = ctrl 

;---------------------------------------------------------------------------

; Air Throw
[State -1, Air Throw]
type = ChangeState
value = 830
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(4) = [1,3]
;triggerall = command = "b"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [400,430]
trigger2 = (movecontact || movereversed)

; Throw
[State -1, Throw]
type = ChangeState
value = 800
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(4) = [1,3]
;triggerall = command = "b"
triggerall = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------

[State -1, Dash Attack]
type = ChangeState
value = 500
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = (stateno = 100 || stateno = 10 && prevstateno = 100)
trigger1 = helper(10371),var(2) = [1,3]
;trigger1 = command = "z"
trigger2 = helper(10371),var(2) = [1,3]
trigger2 = (helper(10371),sysvar(1)&2)
;trigger2 = command = "z" && command = "holddown"

;---------------------------------------------------------------------------

[State -1, Crouch Light]
type = ChangeState
value = 300
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
triggerall = (helper(10371),var(0) = [1,3]) && (helper(10371),sysvar(1)&8)
;triggerall = (command = "x" && command = "holddown")
trigger1 = ctrl
trigger2 = stateno = 300
trigger2 = time >= 9
trigger3 = stateno = 200
trigger3 = (movecontact || movereversed)
trigger4 = stateno = 300
trigger4 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Crouch Medium 2]
type = ChangeState
value = 320
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
trigger1 = (helper(10371),var(1) = [1,3]) && (helper(10371),sysvar(1)&8) && (helper(10371),sysvar(1)&2)
;trigger1 = (command = "y" && command = "holddown" && command = "holdfwd")
trigger1 = (ctrl || (stateno = [200,210]) && (movecontact || movereversed) || stateno = 300 && (movecontact || movereversed))
trigger2 = (helper(10371),var(1) = [1,3]) && (helper(10371),sysvar(1)&8)
;trigge2 = (command = "y" && command = "holddown")
trigger2 = stateno = 310
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Crouch Medium]
type = ChangeState
value = 310
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
triggerall = (helper(10371),var(1) = [1,3]) && (helper(10371),sysvar(1)&8)
;triggerall = (command = "y" && command = "holddown")
trigger1 = ctrl
trigger2 = stateno = [200,210]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = 300
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Crouch Heavy]
type = ChangeState
value = 330
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
triggerall = (helper(10371),var(2) = [1,3]) && ((helper(10371),sysvar(1)&8))
;triggerall = (command = "z" && command = "holddown")
trigger1 = ctrl
trigger2 = stateno = [200,220]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [300,320]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Light Attack]
type = ChangeState
value = 200
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
triggerall = helper(10371),var(0) = [1,3]
;triggerall = command = "x"
trigger1 = ctrl
trigger2 = stateno = 200
trigger2 = time >= 9
trigger3 = stateno = 200
trigger3 = (movecontact || movereversed)
trigger4 = stateno = 300
trigger4 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Medium Attack]
type = ChangeState
value = 210
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
;triggerall = command = "y"
trigger1 = ctrl
trigger2 = stateno = 200
trigger2 = (movecontact || movereversed)
trigger3 = stateno = 300
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Heavy Attack]
type = ChangeState
value = 220
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype != A 
triggerall = numhelper(10371)
triggerall = helper(10371),var(2) = [1,3]
;triggerall = command = "z"
trigger1 = ctrl
trigger2 = stateno = [200,210]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = [300,320]
trigger3 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Heavy Air 2]
type = ChangeState
value = 430
triggerall = !AIlevel
triggerall = !ishelper
triggerall = statetype = A 
triggerall = numhelper(10371)
triggerall = (helper(10371),var(2) = [1,3]) && ((helper(10371),sysvar(1)&2))
;triggerall = (command = "z" && command = "holdfwd")
trigger1 = ctrl
trigger2 = stateno = [400,420]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Light Air]
type = ChangeState
value = 400
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(0) = [1,3]
;triggerall = command = "x"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 400
trigger2 = (movecontact || movereversed)
trigger3 = stateno = 400
trigger3 = time >= 10

;---------------------------------------------------------------------------

[State -1, Medium Air 2]
type = ChangeState
value = 415
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
;triggerall = command = "y"
triggerall = statetype = A
trigger1 = stateno = 410 && (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Medium Air]
type = ChangeState
value = 410
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
;triggerall = command = "y"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 400
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Heavy Air]
type = ChangeState
value = 420
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(2) = [1,3]
;triggerall = command = "z"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [400,415]
trigger2 = (movecontact || movereversed)

;---------------------------------------------------------------------------

[State -1, Taunt]
type = ChangeState
value = 195
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(6) = [1,3]
;triggerall = command = "start"
triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------

[state -1, Jump]
type = changestate
value = 40
triggerall = !AIlevel
triggerall = !ishelper
triggerall = stateno != 40
triggerall = command = "holdup"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [200,210]
trigger2 = (movecontact || movereversed)
trigger3 = stateno = 220
trigger3 = movehit || movereversed
trigger4 = stateno = 300
trigger4 = (movecontact || movereversed)
trigger5 = stateno = [310,330]
trigger5 = movehit || movereversed
trigger6 = stateno = 1140
trigger6 = movehit || movereversed

[state -1, Mid-Air Jump]
type = changestate
value = 45
triggerall = !AIlevel
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),fvar(39) = 0
triggerall = command = "holdup"
triggerall = var(6) < 1
triggerall = statetype = A
triggerall = stateno != 105
triggerall = stateno != [110,116]
triggerall = prevstateno != 54
trigger1 = ctrl
trigger2 = stateno = [400,430]
trigger2 = (movecontact || movereversed)
ignorehitpause = 1

;===========================================================================
; Abstract Reordered: reverse beat. A normal that hit or was blocked cancels into any other normal,
; heavy into light included, each one once per string.
[State -1, AR rb used 200]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 200
map = "ar_rb200"
value = 1
ignorehitpause = 1

[State -1, AR rb used 210]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 210
map = "ar_rb210"
value = 1
ignorehitpause = 1

[State -1, AR rb used 220]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 220
map = "ar_rb220"
value = 1
ignorehitpause = 1

[State -1, AR rb used 300]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 300
map = "ar_rb300"
value = 1
ignorehitpause = 1

[State -1, AR rb used 310]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 310
map = "ar_rb310"
value = 1
ignorehitpause = 1

[State -1, AR rb used 320]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 320
map = "ar_rb320"
value = 1
ignorehitpause = 1

[State -1, AR rb used 330]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 330
map = "ar_rb330"
value = 1
ignorehitpause = 1

[State -1, AR rb used 400]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 400
map = "ar_rb400"
value = 1
ignorehitpause = 1

[State -1, AR rb used 410]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 410
map = "ar_rb410"
value = 1
ignorehitpause = 1

[State -1, AR rb used 415]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 415
map = "ar_rb415"
value = 1
ignorehitpause = 1

[State -1, AR rb used 420]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 420
map = "ar_rb420"
value = 1
ignorehitpause = 1

[State -1, AR rb used 430]
type = MapSet
triggerall = !ishelper
trigger1 = stateno = 430
map = "ar_rb430"
value = 1
ignorehitpause = 1

[State -1, AR rb clear 200]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb200"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 210]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb210"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 220]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb220"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 300]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb300"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 310]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb310"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 320]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb320"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 330]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb330"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 400]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb400"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 410]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb410"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 415]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb415"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 420]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb420"
value = 0
ignorehitpause = 1

[State -1, AR rb clear 430]
type = MapSet
triggerall = !ishelper
trigger1 = ctrl || movetype != A
map = "ar_rb430"
value = 0
ignorehitpause = 1

[State -1, AR reverse beat 200]
type = ChangeState
value = 200
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype != A
triggerall = movecontact && map(ar_rb200) = 0
triggerall = numhelper(10371) && (helper(10371), var(0) = [1,3]) && !(helper(10371), sysvar(1) & 8)
trigger1 = stateno = 210 || stateno = 220 || stateno = 300 || stateno = 310 || stateno = 320 || stateno = 330

[State -1, AR reverse beat 210]
type = ChangeState
value = 210
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype != A
triggerall = movecontact && map(ar_rb210) = 0
triggerall = numhelper(10371) && (helper(10371), var(1) = [1,3]) && !(helper(10371), sysvar(1) & 8)
trigger1 = stateno = 200 || stateno = 220 || stateno = 300 || stateno = 310 || stateno = 320 || stateno = 330

[State -1, AR reverse beat 220]
type = ChangeState
value = 220
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype != A
triggerall = movecontact && map(ar_rb220) = 0
triggerall = numhelper(10371) && (helper(10371), var(2) = [1,3]) && !(helper(10371), sysvar(1) & 8)
trigger1 = stateno = 200 || stateno = 210 || stateno = 300 || stateno = 310 || stateno = 320 || stateno = 330

[State -1, AR reverse beat 300]
type = ChangeState
value = 300
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype != A
triggerall = movecontact && map(ar_rb300) = 0
triggerall = numhelper(10371) && (helper(10371), var(0) = [1,3]) && (helper(10371), sysvar(1) & 8)
trigger1 = stateno = 200 || stateno = 210 || stateno = 220 || stateno = 310 || stateno = 320 || stateno = 330

[State -1, AR reverse beat 310]
type = ChangeState
value = 310
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype != A
triggerall = movecontact && map(ar_rb310) = 0
triggerall = numhelper(10371) && (helper(10371), var(1) = [1,3]) && (helper(10371), sysvar(1) & 8)
trigger1 = stateno = 200 || stateno = 210 || stateno = 220 || stateno = 300 || stateno = 320 || stateno = 330

[State -1, AR reverse beat 330]
type = ChangeState
value = 330
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype != A
triggerall = movecontact && map(ar_rb330) = 0
triggerall = numhelper(10371) && (helper(10371), var(2) = [1,3]) && (helper(10371), sysvar(1) & 8)
trigger1 = stateno = 200 || stateno = 210 || stateno = 220 || stateno = 300 || stateno = 310 || stateno = 320

[State -1, AR reverse beat 400]
type = ChangeState
value = 400
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype = A
triggerall = movecontact && map(ar_rb400) = 0
triggerall = numhelper(10371) && (helper(10371), var(0) = [1,3])
trigger1 = stateno = 410 || stateno = 415 || stateno = 420 || stateno = 430

[State -1, AR reverse beat 410]
type = ChangeState
value = 410
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype = A
triggerall = movecontact && map(ar_rb410) = 0
triggerall = numhelper(10371) && (helper(10371), var(1) = [1,3])
trigger1 = stateno = 400 || stateno = 415 || stateno = 420 || stateno = 430

[State -1, AR reverse beat 420]
type = ChangeState
value = 420
triggerall = !ishelper && !AILevel && roundstate = 2
triggerall = statetype = A
triggerall = movecontact && map(ar_rb420) = 0
triggerall = numhelper(10371) && (helper(10371), var(2) = [1,3])
trigger1 = stateno = 400 || stateno = 410 || stateno = 415 || stateno = 430

