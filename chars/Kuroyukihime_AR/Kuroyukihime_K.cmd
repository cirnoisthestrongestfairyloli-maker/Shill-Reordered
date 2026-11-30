; The CMD file.
;
; Two parts: 1. Command definition and  2. State entry
; (state entry is after the commands def section)
;
; 1. Command definition
; ---------------------
; Note: The commands are CASE-SENSITIVE, and so are the command names.
; The eight directions are:
;   B, DB, D, DF, F, UF, U, UB     (all CAPS)
;   corresponding to back, down-back, down, downforward, etc.
; The six buttons are:
;   a, b, c, x, y, z               (all lower case)
;   In default key config, abc are are the bottom, and xyz are on the
;   top row. For 2 button characters, we recommend you use a and b.
;   For 6 button characters, use abc for kicks and xyz for punches.
;
; Each [Command] section defines a command that you can use for
; state entry, as well as in the CNS file.
; The command section should look like:
;
;   [Command]
;   name = some_name
;   command = the_command
;   time = time (optional -- defaults to 15 if omitted)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas.
;   Directions and buttons can be preceded by special characters:
;   slash (/) - means the key must be held down
;          egs. command = /D       ;hold the down direction
;               command = /DB, a   ;hold down-back while you press a
;   tilde (~) - to detect key releases
;          egs. command = ~a       ;release the a button
;               command = ~D, F, a ;release down, press fwd, then a
;          If you want to detect "charge moves", you can specify
;          the time the key must be held down for (in game-ticks)
;          egs. command = ~30a     ;hold a for at least 30 ticks, then release
;   dollar ($) - Direction-only: detect as 4-way
;          egs. command = $D       ;will detect if D, DB or DF is held
;               command = $B       ;will detect if B, DB or UB is held
;   plus (+) - Buttons only: simultaneous press
;          egs. command = a+b      ;press a and b at the same time
;               command = x+y+z    ;press x, y and z at the same time
;   You can combine them:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;   It's recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This matches the way most
;   popular fighting games implement their command detection.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. Defaults to 15
;   if omitted
;
; If you have two or more commands with the same name, all of them will
; work. You can use it to allow multiple motions for the same move.
;
; Some common commands examples are given below.
;
; [Command] ;Quarter circle forward + x
; name = "QCF_x"
; command = ~D, DF, F, x
;
; [Command] ;Half circle back + a
; name = "HCB_a"
; command = ~F, DF, D, DB, B, a
;
; [Command] ;Two quarter circles forward + y
; name = "2QCF_y"
; command = ~D, DF, F, D, DF, F, y
;
; [Command] ;Tap b rapidly
; name = "5b"
; command = b, b, b, b, b
; time = 30
;
; [Command] ;Charge back, then forward + z
; name = "charge_B_F_z"
; command = ~60$B, F, z
; time = 10
; 
; [Command] ;Charge down, then up + c
; name = "charge_D_U_c"
; command = ~60$D, U, c
; time = 10
; 

;-| Button Remapping |-----------------------------------------------------
; This section lets you remap the player's buttons (to easily change the
; button configuration). The format is:
;   old_button = new_button
; If new_button is left blank, the button cannot be pressed.
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 30

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 4

;-| Super Motions |--------------------------------------------------------
[Command]
name = "Embrace"
command = ~D, DF, F, D, DF, F, a+b
time = 30

[Command]
name = "Embrace"
command = ~D, DF, F, D, DF, F, b+c
time = 30

[Command]
name = "Embrace"
command = ~D, DF, F, D, DF, F, a+c
time = 30

[Command]
name = "Starburst"
command = ~F, B, DB, D, DF, F, c
time = 30

[Command]
name = "Piercing EX"
command = ~D, DF, F, c
time = 18

[Command]
name = "Barraging EX"
command = ~F, D, DF, c
time = 18

[Command]
name = "Flashing EX"
command = ~D, DB, B, c
time = 18

[Command]
name = "Overdrive"
command = U, D, U, D, U, D, U, D
time = 1

;-| Special Motions |------------------------------------------------------
[Command]
name = "Piercing X"
command =~D,DF,F,a
time = 16

[Command]
name = "Piercing X"
command =~D,DF,F,~a
time = 16

[Command]
name = "Piercing Y"
command =~D,DF,F,b
time = 16

[Command]
name = "Piercing Y"
command =~D,DF,F,~b
time = 16

[Command]
name = "Piercing Z"
command =~D,DF,F,c
time = 16

[Command]
name = "Piercing Z"
command =~D,DF,F,~c
time = 16

[Command]
name = "Barraging"
command =~F,D,DF,a
Time = 16

[Command]
name = "Barraging"
command =~F,D,DF,~a
Time = 16

[Command]
name = "Barraging"
command =~F,D,DF,b
Time = 16

[Command]
name = "Barraging"
command =~F,D,DF,~b
Time = 16

[Command]
name = "Barraging"
command =~F,D,DF,c
Time = 16

[Command]
name = "Barraging"
command =~F,D,DF,~c
Time = 16

[Command]
name = "Flashing X"
command =~D,DB,B,a
time = 16

[Command]
name = "Flashing X"
command =~D,DB,B,~a
time = 16

[Command]
name = "Flashing Y"
command =~D,DB,B,b
time = 16

[Command]
name = "Flashing Y"
command =~D,DB,B,~b
time = 16

[Command]
name = "Flashing Z"
command =~D,DB,B,c
time = 16

[Command]
name = "Flashing Z"
command =~D,DB,B,~c
time = 16

[Command]
name = "Counter"
command =~B,D,DB,a
Time = 16

[Command]
name = "Counter"
command =~B,D,DB,~a
Time = 16

[Command]
name = "Counter"
command =~B,D,DB,b
Time = 16

[Command]
name = "Counter"
command =~B,D,DB,~b
Time = 16

[Command]
name = "Counter"
command =~B,D,DB,c
Time = 16

[Command]
name = "Counter"
command =~B,D,DB,~c
Time = 16

[Command]
name = "Haru"
command = x
time = 1

[Command]
name = "Haru2"
command = x
time = 1

[Command]
name = "Guard_Counter"
command = a+b
time = 1

[Command]
name = "Guard_Counter"
command = a+c
time = 1

[Command]
name = "Guard_Counter"
command = b+c
time = 1

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery" ;Required (do not remove)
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
name = "recovery"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "recovery"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "recovery"
command = U, D, U, D, U, D, U, D
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "back_x"
command = /$B,a
time = 1

[Command]
name = "back_y"
command = /$B,b
time = 1

[Command]
name = "back_z"
command = /$B,c
time = 1

[Command]
name = "down_x"
command = /$D,a
time = 1

[Command]
name = "down_y"
command = /$D,b
time = 1

[Command]
name = "down_z"
command = /$D,c
time = 1

[Command]
name = "fwd_x"
command = /$F,a
time = 1

[Command]
name = "fwd_y"
command = /$F,b
time = 1

[Command]
name = "fwd_z"
command = /$F,c
time = 1

[Command]
name = "up_x"
command = /$U,a
time = 1

[Command]
name = "up_y"
command = /$U,b
time = 1

[Command]
name = "up_z"
command = /$U,c
time = 1

[Command]
name = "back_a"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "back_b"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "back_c"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "down_a"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "down_b"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "down_c"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "fwd_a"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "fwd_b"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "fwd_c"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "up_a"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "up_b"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "up_c"
command = U, D, U, D, U, D, U, D
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "b"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "c"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "x"
command = a
time = 1

[Command]
name = "y"
command = b
time = 1

[Command]
name = "z"
command = c
time = 1

[Command]
name = "s"
command = s
time = 1

;-| Single Dir |------------------------------------------------------------
[Command]
name = "fwd" ;Required (do not remove)
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down" ;Required (do not remove)
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back" ;Required (do not remove)
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1

[command]
name="rls_dir"
command=~U
time=1

[command]
name="rls_dir"
command=~U
time=1

[command]
name="rls_dir"
command=~UF
time=1

[command]
name="rls_dir"
command=~F
time=1

[command]
name="rls_dir"
command=~DF
time=1

[command]
name="rls_dir"
command=~D
time=1

[command]
name="rls_dir"
command=~DB
time=1

[command]
name="rls_dir"
command=~B
time=1

[command]
name="rls_dir"
command=~UB
time=1

;-| Hold Button |--------------------------------------------------------------
[Command]
name = "hold_x"
command = /a
time = 1

[Command]
name = "hold_y"
command = /b
time = 1

[Command]
name = "hold_z"
command = /c
time = 1

[Command]
name = "hold_a"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "hold_b"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "hold_c"
command = U, D, U, D, U, D, U, D
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd" ;Required (do not remove)
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown" ;Required (do not remove)
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback" ;Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.  
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.

;Abstract Reordered: A/B/C = light/medium/heavy, X = Haru, Y = grab, Z = parry, A+B+C = burst
[Command]
name = "AR Lv3"
command = ~F, B, DB, D, DF, F, c
time = 30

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

[Statedef -1]
;---------------------------------------------------------------------------
;Abstract Reordered: burst (Kamijo's) - A+B+C while being hit, recharges in 75 s (fvar(30))
[State -1, AR burst round reset]
type = VarSet
triggerall = !ishelper
trigger1 = RoundState < 2
fvar(30) = 0

[State -1, AR burst recharge]
type = VarAdd
triggerall = !ishelper
trigger1 = RoundState = 2
trigger1 = fvar(30) > 0
fvar(30) = -1
ignorehitpause = 1

;Abstract Reordered: comeback - once a combo has done more than 15% of max life, every further hit
;knocks half a second (30 ticks) off the burst cooldown. fvar(31) = life when the combo started, fvar(33) = life last tick
[State -1, AR burst comeback]
type = VarAdd
triggerall = !ishelper
triggerall = fvar(30) > 0
trigger1 = movetype = H
trigger1 = Life < fvar(33)
trigger1 = fvar(31) - Life > LifeMax * 0.15
fvar(30) = -30
ignorehitpause = 1

[State -1, AR burst comeback clamp]
type = VarSet
triggerall = !ishelper
trigger1 = fvar(30) < 0
fvar(30) = 0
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

;Abstract Reordered: burst HUD - Touma's BURST gauge, recoloured, just under the lifebar.
;fvar(30) = cooldown ticks (4500 = just used, 0 = ready). Anims 9660-9668, explod IDs = anims.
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
value = fvar(30)
ignorehitpause = 1

[State -1, AR tag super _ar_lv1]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_lv1"
value = 4000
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
value = 4100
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
fvar(30) = map(_ar_bshare) - 1
ignorehitpause = 1

[State -1, AR burst gauge 9668 P1]
triggerall = 0   ;AR: shown on the lifebar now
type = Explod
triggerall = !ishelper
triggerall = TeamSide = 1
trigger1 = NumExplod(9668) = 0
trigger1 = fvar(30) = 0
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
trigger1 = fvar(30) = 0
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
trigger1 = fvar(30) > 3750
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
trigger1 = fvar(30) <= 3750 && fvar(30) > 3000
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
trigger1 = fvar(30) <= 3000 && fvar(30) > 2250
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
trigger1 = fvar(30) <= 2250 && fvar(30) > 1500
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
trigger1 = fvar(30) <= 1500 && fvar(30) > 750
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
trigger1 = fvar(30) <= 750 && fvar(30) > 0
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
trigger1 = fvar(30) > 3750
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
trigger1 = fvar(30) = 0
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
trigger1 = fvar(30) = 0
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
trigger1 = fvar(30) > 3750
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
trigger1 = fvar(30) <= 3750 && fvar(30) > 3000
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
trigger1 = fvar(30) <= 3000 && fvar(30) > 2250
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
trigger1 = fvar(30) <= 2250 && fvar(30) > 1500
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
trigger1 = fvar(30) <= 1500 && fvar(30) > 750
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
trigger1 = fvar(30) <= 750 && fvar(30) > 0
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
trigger1 = fvar(30) > 3750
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
trigger1 = !(fvar(30) = 0)
ID = 9668
ignorehitpause = 1

[State -1, AR burst gauge 9661 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9661)
trigger1 = !(fvar(30) = 0)
ID = 9661
ignorehitpause = 1

[State -1, AR burst gauge 9660 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9660)
trigger1 = !(fvar(30) > 3750)
ID = 9660
ignorehitpause = 1

[State -1, AR burst gauge 9662 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9662)
trigger1 = !(fvar(30) <= 3750 && fvar(30) > 3000)
ID = 9662
ignorehitpause = 1

[State -1, AR burst gauge 9663 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9663)
trigger1 = !(fvar(30) <= 3000 && fvar(30) > 2250)
ID = 9663
ignorehitpause = 1

[State -1, AR burst gauge 9664 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9664)
trigger1 = !(fvar(30) <= 2250 && fvar(30) > 1500)
ID = 9664
ignorehitpause = 1

[State -1, AR burst gauge 9665 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9665)
trigger1 = !(fvar(30) <= 1500 && fvar(30) > 750)
ID = 9665
ignorehitpause = 1

[State -1, AR burst gauge 9666 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9666)
trigger1 = !(fvar(30) <= 750 && fvar(30) > 0)
ID = 9666
ignorehitpause = 1

[State -1, AR burst gauge 9667 off]
triggerall = 0   ;AR: shown on the lifebar now
type = RemoveExplod
triggerall = !ishelper
trigger1 = NumExplod(9667)
trigger1 = !(fvar(30) > 3750)
ID = 9667
ignorehitpause = 1


[State -1, AR burst]
type = ChangeState
value = ifelse(StateType = A, 7751, 7750)
triggerall = !ishelper
triggerall = command = "ar_burst"
triggerall = fvar(30) = 0
triggerall = RoundState = 2
triggerall = Alive
trigger1 = (stateno = 5000 || stateno = 5010 || stateno = 5020 || stateno = 5070) && Time > 0
trigger2 = stateno = [5001, 5099]
trigger2 = stateno != 5000 && stateno != 5010 && stateno != 5020 && stateno != 5070

;Abstract Reordered: parry on Z
[State -1, AR Parry]
type = ChangeState
value = 7740
triggerall = !IsHelper
triggerall = roundstate = 2
triggerall = command = "ar_parry"
trigger1 = ctrl


[State -1, Embrace]
type = Changestate
value = 4000
triggerall = command = "Embrace"
triggerall = statetype != A
triggerall = power >= 1000   ;Abstract Reordered: Lv1 1 bar
triggerall = Var(46) = 0
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, AP Embrace]
type = Changestate
value = 4000
triggerall = command = "Embrace"
triggerall = statetype != A
triggerall = Var(45) >= 350
triggerall = Var(46) = 1
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, Starburst]
type = Changestate
value = 4100
triggerall = command = "Starburst"
triggerall = statetype != A
triggerall = power >= 3000
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, Overdrive]
type = ChangeState
value = 3000
triggerall = Var(47) >= 3
triggerall = Var(49) <= 0
triggerall = StateType != A
triggerall = command = "Overdrive"
triggerall = MoveType != H
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = [1200,1210] 
trigger4 = Time > 15
trigger5 = StateNo = 1220 
trigger5 = Time > 15
trigger5 = Time <= 32

[State -1, Flashing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2200
triggerall = command = "Flashing EX"
triggerall = statetype != A
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = Var(46) = 0
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, AP Flashing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2200
triggerall = command = "Flashing EX"
triggerall = statetype != A
triggerall = Var(45) >= 150
triggerall = Var(46) = 1
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, Air Flashing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2230
triggerall = command = "Flashing EX"
triggerall = statetype = A
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = Var(46) = 0
trigger1 = ctrl
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = [1230,1240] 
trigger4 = Time > 15
trigger5 = StateNo = 1250 
trigger5 = Time > 15
trigger5 = Time <= 32

[State -1, AP Air Flashing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2230
triggerall = command = "Flashing EX"
triggerall = statetype = A
triggerall = Var(45) >= 150
triggerall = Var(46) = 1
trigger1 = ctrl
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = [1230,1240] 
trigger4 = Time > 15
trigger5 = StateNo = 1250 
trigger5 = Time > 15
trigger5 = Time <= 32

[State -1, Barraging EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2100
triggerall = command = "Barraging EX"
triggerall = statetype != A
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = Var(46) = 0
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32
trigger8 = StateNo = 5120 && time = [4,9]

[State -1, AP Barraging EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2100
triggerall = command = "Barraging EX"
triggerall = statetype != A
triggerall = Var(45) >= 150
triggerall = Var(46) = 1
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32
trigger8 = StateNo = 5120 && time = [4,9]

[State -1, Piercing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2000
triggerall = command = "Piercing EX"
triggerall = statetype != A
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = Var(46) = 0
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, AP Piercing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2000
triggerall = command = "Piercing EX"
triggerall = statetype != A
triggerall = Var(45) >= 150
triggerall = Var(46) = 1
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = 810 && Time < 81
trigger5 = StateNo = 1100 && Time > 18
trigger6 = StateNo = [1200,1210] 
trigger6 = Time > 15
trigger7 = StateNo = 1220 
trigger7 = Time > 15
trigger7 = Time <= 32

[State -1, Air Piercing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2030
triggerall = command = "Piercing EX"
triggerall = statetype = A
triggerall = power >= 500   ;Abstract Reordered: EX = half a bar
triggerall = Var(46) = 0
trigger1 = ctrl
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = [1230,1240] 
trigger4 = Time > 15
trigger5 = StateNo = 1250 
trigger5 = Time > 15
trigger5 = Time <= 32

[State -1, AP Air Piercing EX]
type = Changestate
triggerall = !numhelper(2101) && !numhelper(2201)   ;AR: her stand is still busy
value = 2030
triggerall = command = "Piercing EX"
triggerall = statetype = A
triggerall = Var(45) >= 150
triggerall = Var(46) = 1
trigger1 = ctrl
trigger2 = var(20)
trigger3 = var(21)
trigger4 = StateNo = [1230,1240] 
trigger4 = Time > 15
trigger5 = StateNo = 1250 
trigger5 = Time > 15
trigger5 = Time <= 32

[State -1, Max Mode]
type = ChangeState
value = 6000
triggerall = var(45) >= 100
triggerall = Var(46) != 1
triggerall = StateType != A
triggerall = 0   ;Abstract Reordered: Awakening removed
triggerall = MoveType != H
triggerall = !Numhelper(6003)
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Max Mode Off]
type = ChangeState
value = 6005
triggerall = Var(46) = 1
triggerall = StateType != A
triggerall = 0   ;Abstract Reordered: Awakening removed
triggerall = MoveType != H
trigger1 = ctrl || (StateNo = [100,101])

;===========================================================================
;---------------------------------------------------------------------------
[State -1, Counter]
type = ChangeState
value = 1300
triggerall = Statetype != A
triggerall = command = "Counter"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Flashing Light]
type = ChangeState
value = 1200
triggerall = Statetype != A
triggerall = command = "Flashing X"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Flashing Medium]
type = ChangeState
value = 1210
triggerall = Statetype != A
triggerall = command = "Flashing Y"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Flashing Heavy]
type = ChangeState
value = 1220
triggerall = Statetype != A
triggerall = command = "Flashing Z"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Air Flashing Light]
type = ChangeState
value = 1230
triggerall = Statetype = A
triggerall = command = "Flashing X"
trigger1 = ctrl
trigger2 = var(20)

[State -1, Air Flashing Medium]
type = ChangeState
value = 1240
triggerall = Statetype = A
triggerall = command = "Flashing Y"
trigger1 = ctrl
trigger2 = var(20)

[State -1, Air Flashing Heavy]
type = ChangeState
value = 1250
triggerall = Statetype = A
triggerall = command = "Flashing Z"
trigger1 = ctrl
trigger2 = var(20)

[State -1, Barraging]
type = ChangeState
value = 1100
triggerall = Statetype != A
triggerall = command = "Barraging"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = StateNo = 5120 && time = [4,9]

[State -1, Piercing Light]
type = ChangeState
value = 1000
triggerall = Statetype != A
triggerall = command = "Piercing X"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Piercing Medium]
type = ChangeState
value = 1010
triggerall = Statetype != A
triggerall = command = "Piercing Y"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Piercing Heavy]
type = ChangeState
value = 1020
triggerall = Statetype != A
triggerall = command = "Piercing Z"
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Air Piercing]
type = ChangeState
value = 1030
triggerall = command = "Piercing X" || command = "Piercing Y" || command = "Piercing Z"
triggerall = StateType = A
trigger1 = ctrl
trigger2 = var(20)

[State -1, Haruyuki]
type = ChangeState
value = 1400
triggerall = Statetype != A
triggerall = command = "Haru"
triggerall = command != "holddown"   ;Abstract Reordered: X = Rail Stinger
triggerall = !(Numhelper(1401) || NumHelper(1411) || NumHelper(1412)|| NumHelper(1414))
triggerall = Var(48) >= 420
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Haruyuki 2]
type = ChangeState
value = 1410
triggerall = Statetype != A
triggerall = command = "Haru2"
triggerall = command = "holddown"   ;Abstract Reordered: down+X = Critical Dive
triggerall = !(Numhelper(1401) || NumHelper(1411) || NumHelper(1412)|| NumHelper(1414))
triggerall = Var(48) >= 420
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(20)
trigger3 = Var(49) > 0
trigger3 = StateNo = 1100 && Time > 25

[State -1, Guard Counter]
type = ChangeState
value = 950
triggerall = Var(46) = 0
triggerall = StateType != A
triggerall = power >= 1000
triggerall = Command = "Guard_Counter" && Command != "holddown" && Command = "holdfwd"
trigger1 = Stateno = 150 || Stateno = 152

[State -1, Guard Counter]
type = ChangeState
value = 950
triggerall = Var(46) = 0
triggerall = StateType != A
triggerall = power >= 1000
triggerall = Command = "Guard_Counter" && Command != "holddown" && Command = "holdback"
trigger1 = Stateno = 150 || Stateno = 152

[State -1, AP Guard Counter]
type = ChangeState
value = 950
triggerall = Var(46) = 1
triggerall = StateType != A
triggerall = Var(45) >= 100
triggerall = Command = "Guard_Counter" && Command != "holddown" && Command = "holdfwd"
trigger1 = Stateno = 150 || Stateno = 152

[State -1, AP Guard Counter]
type = ChangeState
value = 950
triggerall = Var(46) = 1
triggerall = StateType != A
triggerall = Var(45) >= 100
triggerall = Command = "Guard_Counter" && Command != "holddown" && Command = "holdback"
trigger1 = Stateno = 150 || Stateno = 152

;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Throw
[State -1, Throw]
type = ChangeState
value = 800
triggerall = command = "ar_grab"   ;Abstract Reordered: grab on Y
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = p2bodydist X < 15
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H
trigger2 = p2bodydist X < 15
trigger2 = (p2statetype = S) || (p2statetype = C)
trigger2 = p2movetype != H

;===========================================================================
;---------------------------------------------------------------------------
; Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = stateno = 200
trigger2 = movecontact

;---------------------------------------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = (stateno = 200) && movecontact
trigger3 = (stateno = 400) && movecontact

;---------------------------------------------------------------------------
; Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 220
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = (stateno = 210) && movecontact
trigger3 = (stateno = 410) && movecontact

;---------------------------------------------------------------------------
; Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = command = "x"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = (stateno = 400) && movecontact

;---------------------------------------------------------------------------
; Crouching Medium Punch
[State -1, Crouching Medium Punch]
type = ChangeState
value = 410
triggerall = command = "y"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = (stateno = 200) && movecontact
trigger3 = (stateno = 400) && movecontact

;---------------------------------------------------------------------------
; Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 420
triggerall = command = "z"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = (stateno = [210,220]) && movecontact
trigger3 = (stateno = 410) && movecontact

;---------------------------------------------------------------------------
; Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "x"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact

;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
value = 610
triggerall = command = "y"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = Stateno = 600 && movecontact

;---------------------------------------------------------------------------
; Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 620
triggerall = command = "z"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = Stateno = 610 && movecontact

;---------------------------------------------------------------------------
[state jump cancel]
type=changestate
value=40
trigger1=command="holdup"
trigger1=statetype = C
trigger1=stateno = [400,420]
trigger1=movecontact
trigger2 = Var(49) > 0
trigger2 = Command = "holdup"
trigger2 = StateNo = 1100 && Time > 25

;===========================================================================
; Abstract Reordered: EX desync. Once an EX special has hit or been blocked she is free to move, attack or use
; a super, while her stand carries on with the attack. (A couple of frames after contact, so the hit effects start.)
[State -1, AR desync clear]
type = MapSet
triggerall = !ishelper
trigger1 = !numhelper(2201)
map = "ar_desync"
value = 0
ignorehitpause = 1

[State -1, AR desync flag Genocide]
type = MapSet
triggerall = !ishelper && numhelper(2201)
trigger1 = (stateno = 2200 || stateno = 2230) && (helper(2201), movecontact) >= 2
map = "ar_desync"
value = 1

[State -1, AR desync Vorpal Strike]
type = ChangeState
value = 0
ctrl = 1
triggerall = !ishelper && roundstate = 2
trigger1 = stateno = 2000 && movecontact >= 2

[State -1, AR desync Vorpal Strike air]
type = ChangeState
value = 50
ctrl = 1
triggerall = !ishelper && roundstate = 2
trigger1 = stateno = 2030 && movecontact >= 2

[State -1, AR desync Eclipse]
type = ChangeState
value = 0
ctrl = 1
triggerall = !ishelper && roundstate = 2 && numhelper(2101)
trigger1 = stateno = 2100 && (helper(2101), movecontact) >= 2

[State -1, AR desync Genocide Ripper]
type = ChangeState
value = 0
ctrl = 1
triggerall = !ishelper && roundstate = 2 && map(ar_desync) = 1
trigger1 = stateno = 2200

[State -1, AR desync Genocide Ripper air]
type = ChangeState
value = 50
ctrl = 1
triggerall = !ishelper && roundstate = 2 && map(ar_desync) = 1
trigger1 = stateno = 2230
