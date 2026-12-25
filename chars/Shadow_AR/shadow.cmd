2; The CMD file.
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
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1
;-| AI |--------------------------------------------------------------------
[Command]
name = "cpu1"
command = U,D,U,F
time = 1

[Command]
name = "cpu2"
command = D,U,D,F
time = 1

[Command]
name = "cpu3"
command = U,D,D,F
time = 1

[Command]
name = "cpu4"
command = U,D,U,F
time = 1

[Command]
name = "cpu0a"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,a,a,a,a,a
time = 1

[Command]
name = "cpu05"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,b,b,b,a,a
time = 1

[Command]
name = "cpu06"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,c,c,c,a,a
time = 1

[Command]
name = "cpu07"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,x,x,x,a,a
time = 1

[Command]
name = "cpu08"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,x+y+z+a+b+c+s,x+y+z+a+b+c+s,x+y+z+a+b+c+s,a,a
time = 1

[Command]
name = "cpu01"
command = U,D,U,F,x+s
time = 1

[Command]
name = "cpu02"
command = D,U,D,F,x+s
time = 1

[Command]
name = "cpu03"
command = U,D,D,F,x+s
time = 1

[Command]
name = "cpu04"
command = U,D,U,F,x+s
time = 1

[Command]
name = "cpu5"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,b,b,b,a,a,x+s
time = 1

[Command]
name = "cpu6"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,c,c,c,a,a,x+s
time = 1

[Command]
name = "cpu7"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,x,x,x,a,a,x+s
time = 1

[Command]
name = "cpu8"
command = ~U+x+x+y+z+a+b+c+s+x+y+z+a+b+c+s+a+b+c+s,DF, F, D,DF, F,x+y+z+a+b+c+s,x+y+z+a+b+c+s,x+y+z+a+b+c+s,a,a,x+s
time = 1


;-| Super Motions |--------------------------------------------------------

; Chaos Control
[Command]
name = "psuedotimestop"
command = ~D,D,D, a+b+c
time = 30

[Command]
name = "psuedotimestop"
command = ~D,D,D, a+b+c
time = 30

; Chaos Lance Lv. 3
[Command]
name = "lanceHSDM"
command = ~D, DB, B, D, DB, B, a+b+c
time = 30

[Command]
name = "lanceHSDM"
command = ~D, B, D, B, a+b+c
time = 30

; Chaos Punishment Lv. 3
[Command]
name = "punishmentHSDM"
command = ~D, DB, B, D, DF, F, a+b+c
time = 30

[Command]
name = "punishmentHSDM"
command = ~D, B, D, F, a+b+c
time = 30

; Chaos Blast Lv. 3
[Command]
name = "blastHSDM"
command = ~D, DF, F, D, DF, F, a+b+c
time = 30

[Command]
name = "blastHSDM"
command = ~D, F, D, F, a+b+c
time = 30

; Chaos Lance Lv. 2
[Command]
name = "lanceSDM"
command = ~D, DB, B, D, DB, B, a+b
time = 30

[Command]
name = "lanceSDM"
command = ~D, DB, B, D, DB, B, b+c
time = 30

[Command]
name = "lanceSDM"
command = ~D, DB, B, D, DB, B, a+c
time = 30

[Command]
name = "lanceSDM"
command = ~D, B, D, B, a+b
time = 30

[Command]
name = "lanceSDM"
command = ~D, B, D, B, b+c
time = 30

[Command]
name = "lanceSDM"
command = ~D, B, D, B, a+c
time = 30

; Chaos Punishment Lv. 2
[Command]
name = "punishmentSDM"
command = ~D, DB, B, D, DF, F, a+b
time = 30

[Command]
name = "punishmentSDM"
command = ~D, DB, B, D, DF, F, b+c
time = 30

[Command]
name = "punishmentSDM"
command = ~D, DB, B, D, DF, F, a+c
time = 30

[Command]
name = "punishmentSDM"
command = ~D, B, D, F, a+b
time = 30

[Command]
name = "punishmentSDM"
command = ~D, B, D, F, b+c
time = 30

[Command]
name = "punishmentSDM"
command = ~D, B, D, F, a+c
time = 30

; Chaos Blast Lv. 2
[Command]
name = "blastSDM"
command = ~D, DF, F, D, DF, F, a+b
time = 30

[Command]
name = "blastSDM"
command = ~D, DF, F, D, DF, F, b+c
time = 30

[Command]
name = "blastSDM"
command = ~D, DF, F, D, DF, F, a+c
time = 30

[Command]
name = "blastSDM"
command = ~D, F, D, F, a+b
time = 30

[Command]
name = "blastSDM"
command = ~D, F, D, F, b+c
time = 30

[Command]
name = "blastSDM"
command = ~D, F, D, F, a+c
time = 30

; Chaos Lance Lv. 1
[Command]
name = "lanceDM"
command = ~D, DB, B, D, DB, B, a
time = 30

[Command]
name = "lanceDM"
command = ~D, DB, B, D, DB, B, b
time = 30

[Command]
name = "lanceDM"
command = ~D, DB, B, D, DB, B, c
time = 30

[Command]
name = "lanceDM"
command = ~D, B, D, B, a
time = 30

[Command]
name = "lanceDM"
command = ~D, B, D, B, b
time = 30

[Command]
name = "lanceDM"
command = ~D, B, D, B, c
time = 30

; Chaos Punishment Lv. 1
[Command]
name = "punishmentDM"
command = ~D, DB, B, D, DF, F, a
time = 30

[Command]
name = "punishmentDM"
command = ~D, DB, B, D, DF, F, b
time = 30

[Command]
name = "punishmentDM"
command = ~D, DB, B, D, DF, F, c
time = 30

[Command]
name = "punishmentDM"
command = ~D, B, D, F, a
time = 30

[Command]
name = "punishmentDM"
command = ~D, B, D, F, b
time = 30

[Command]
name = "punishmentDM"
command = ~D, B, D, F, c
time = 30

; Chaos Blast Lv. 1
[Command]
name = "blastDM"
command = ~D, DF, F, D, DF, F, a
time = 30

[Command]
name = "blastDM"
command = ~D, DF, F, D, DF, F, b
time = 30

[Command]
name = "blastDM"
command = ~D, DF, F, D, DF, F, c
time = 30

[Command]
name = "blastDM"
command = ~D, F, D, F, a
time = 30

[Command]
name = "blastDM"
command = ~D, F, D, F, b
time = 30

[Command]
name = "blastDM"
command = ~D, F, D, F, c
time = 30

;-| EX Motions |-----------------------------------------------------------

; EX Roaming Chaos
[Command]
name = "mineex"
command = ~B,D,DB,a+b

[Command]
name = "mineex"
command = ~B,D,DB,b+c

[Command]
name = "mineex"
command = ~B,D,DB,a+c


; Chaos Spear
[Command]
name = "spear"
command = ~D,DB,B,a+b

[Command]
name = "spear"
command = ~D,DB,B,b+c

[Command]
name = "spear"
command = ~D,DB,B,a+c

[Command]
name = "spear"
command = ~D,B,a+b

[Command]
name = "spear"
command = ~D,B,b+c

[Command]
name = "spear"
command = ~D,B,a+c

; EX Chaos Nightmare
[Command]
name = "nightmareex"
command = ~F,D,DF,a+b

[Command]
name = "nightmareex"
command = ~F,D,DF,b+c

[Command]
name = "nightmareex"
command = ~F,D,DF,a+c

; EX Chaos Magic
[Command]
name = "magicex"
command = ~D,DF,F,a+b

[Command]
name = "magicex"
command = ~D,DF,F,b+c

[Command]
name = "magicex"
command = ~D,DF,F,a+c

[Command]
name = "magicex"
command = ~D,F,a+b

[Command]
name = "magicex"
command = ~D,F,b+c

[Command]
name = "magicex"
command = ~D,F,a+c

;-| Special Motions |------------------------------------------------------

; Roaming Chaos
[Command]
name = "minex"
command = ~B,D,DB,a

[Command]
name = "miney"
command = ~B,D,DB,b

[Command]
name = "minez"
command = ~B,D,DB,c

; Chaos Arrow
[Command]
name = "arrowx"
command = ~D,DB,B,a

[Command]
name = "arrowy"
command = ~D,DB,B,b

[Command]
name = "arrowz"
command = ~D,DB,B,c

[Command]
name = "arrowx"
command = ~D,B,a

[Command]
name = "arrowy"
command = ~D,B,b

[Command]
name = "arrowz"
command = ~D,B,c

; Chaos Nightmare
[Command]
name = "nightmarex"
command = ~F,D,DF,a

[Command]
name = "nightmarey"
command = ~F,D,DF,b

[Command]
name = "nightmarez"
command = ~F,D,DF,c

; Chaos Magic
[Command]
name = "magicx"
command = ~D,DF,F,a

[Command]
name = "magicy"
command = ~D,DF,F,b

[Command]
name = "magicz"
command = ~D,DF,F,c

[Command]
name = "magicx"
command = ~D,F,a

[Command]
name = "magicy"
command = ~D,F,b

[Command]
name = "magicz"
command = ~D,F,c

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
command = x+x+y+z+a+b+c+s
time = 1

[Command]
name = "recovery"
command = x+y+z+a+b+c+s+x+y+z+a+b+c+s
time = 1

[Command]
name = "recovery"
command = x+x+y+z+a+b+c+s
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
command = /$B,x
time = 1

[Command]
name = "back_b"
command = /$B,x+y+z+a+b+c+s
time = 1

[Command]
name = "back_c"
command = /$B,x+y+z+a+b+c+s
time = 1

[Command]
name = "down_a"
command = /$D,x
time = 1

[Command]
name = "down_b"
command = /$D,x+y+z+a+b+c+s
time = 1

[Command]
name = "down_c"
command = /$D,x+y+z+a+b+c+s
time = 1

[Command]
name = "fwd_a"
command = /$F,x
time = 1

[Command]
name = "fwd_b"
command = /$F,x+y+z+a+b+c+s
time = 1

[Command]
name = "fwd_c"
command = /$F,x+y+z+a+b+c+s
time = 1

[Command]
name = "up_a"
command = /$U,x
time = 1

[Command]
name = "up_b"
command = /$U,x+y+z+a+b+c+s
time = 1

[Command]
name = "up_c"
command = /$U,x+y+z+a+b+c+s
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = x
time = 1

[Command]
name = "b"
command = x+y+z+a+b+c+s
time = 1

[Command]
name = "c"
command = x+y+z+a+b+c+s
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

;-| Hold Button |--------------------------------------------------------------
[Command]
name = "holdx"
command = /a
time = 1

[Command]
name = "holdy"
command = /b
time = 1

[Command]
name = "holdz"
command = /c
time = 1

[Command]
name = "holda"
command = /x
time = 1

[Command]
name = "holdb"
command = /x+y+z+a+b+c+s
time = 1

[Command]
name = "holdc"
command = /x+y+z+a+b+c+s
time = 1

[Command]
name = "holds"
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
command = y+z
time = 4
buffer.time = 4

[Command]
name = "ar_burst"
command = a+b+c
time = 4
buffer.time = 4

[Command]
name = "sup_fa"
command = ~D, DF, F, D, DF, F, a
time = 40

[Command]
name = "sup_fb"
command = ~D, DF, F, D, DF, F, b
time = 40

[Command]
name = "sup_fc"
command = ~D, DF, F, D, DF, F, c
time = 40

[Command]
name = "sup_ba"
command = ~D, DB, B, D, DB, B, a
time = 40

[Command]
name = "sup_bb"
command = ~D, DB, B, D, DB, B, b
time = 40

[Command]
name = "sup_bc"
command = ~D, DB, B, D, DB, B, c
time = 40

[Command]
name = "sup_bx"
command = ~D, DB, B, D, DB, B, x
time = 40

[Command]
name = "dda"
command = ~D, D, a
time = 18

[Command]
name = "ddb"
command = ~D, D, b
time = 18

[Command]
name = "ddc"
command = ~D, D, c
time = 18

[Command]
name = "ddx"
command = ~D, D, x
time = 18

[Command]
name = "dodge"
command = x+a
time = 1


[Statedef -1]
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
value = 3300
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
triggerall = !ishelper
triggerall = command = "ar_parry"
triggerall = RoundState = 2
trigger1 = ctrl


;===========================================================================
[State -1, AI TRIGGER]
type = varset
triggerall = RoundState != 9
trigger1 = command = "cpu1"
trigger2 = command = "cpu2"
trigger3 = command = "cpu3"
trigger4 = command = "cpu4"
trigger5 = command = "cpu05"
trigger6 = command = "cpu06"
trigger7 = command = "cpu07"
trigger8 = command = "cpu08"
trigger9 = command = "cpu01"
trigger10 = command = "cpu02"
trigger11 = command = "cpu03"
trigger12 = command = "cpu04"
trigger13 = command = "cpu5"
trigger14 = command = "cpu6"
trigger15 = command = "cpu7"
trigger16 = command = "cpu8"
trigger17 = command = "cpu0a"
v = 5
value = 1

[State -1, no brake TRIGGER]
type = varset
triggerall = RoundState != 9
trigger1 = stateno = 921
v = 6
value = 1
;-----------------------------------------------------------------------------
; Chaos Control (Ultimate)
;================ Abstract Reordered: all of his player inputs, rewritten (the old blocks ended here)
[State -1, AR Chaos Control]
type = ChangeState
value = 3300
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_bc"
triggerall = StateType != A
triggerall = Power >= 3000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Chaos Blast Lv2]
type = ChangeState
value = 3010
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_ba"
triggerall = StateType != A
triggerall = Power >= 2000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Chaos Punishment Lv2]
type = ChangeState
value = 3110
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_bb"
triggerall = StateType != A
triggerall = Power >= 2000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Chaos Lance Lv2]
type = ChangeState
value = 3210
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_bx"
triggerall = StateType != A
triggerall = Power >= 2000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Chaos Blast]
type = ChangeState
value = 3000
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_fa"
triggerall = StateType != A
triggerall = Power >= 1000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Chaos Punishment]
type = ChangeState
value = 3100
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_fb"
triggerall = StateType != A
triggerall = Power >= 1000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Chaos Lance]
type = ChangeState
value = 3200
triggerall = !AILevel && RoundState = 2
triggerall = command = "sup_fc"
triggerall = StateType != A
triggerall = Power >= 1000
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 2999]) && MoveType = A && (MoveContact || (ProjContactTime(0) = [1, 40]))

[State -1, AR Roaming Chaos EX]
type = ChangeState
value = 1350
triggerall = !AILevel && RoundState = 2
triggerall = command = "mineex"
triggerall = StateType != A
triggerall = Power >= 500
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Nightmare EX]
type = ChangeState
value = 1150
triggerall = !AILevel && RoundState = 2
triggerall = command = "nightmareex"
triggerall = StateType != A
triggerall = Power >= 500
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Spear]
type = ChangeState
value = 1250
triggerall = !AILevel && RoundState = 2
triggerall = command = "spear"
triggerall = StateType != A
triggerall = Power >= 500
triggerall = NumProjID(1200) = 0
triggerall = NumProjID(1210) = 0
triggerall = NumProjID(1220) = 0
triggerall = NumProjID(1250) = 0
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Magic EX]
type = ChangeState
value = 1050
triggerall = !AILevel && RoundState = 2
triggerall = command = "magicex"
triggerall = StateType != A
triggerall = Power >= 500
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Roaming Chaos L]
type = ChangeState
value = 1300
triggerall = !AILevel && RoundState = 2
triggerall = command = "minex"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Roaming Chaos M]
type = ChangeState
value = 1310
triggerall = !AILevel && RoundState = 2
triggerall = command = "miney"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Roaming Chaos H]
type = ChangeState
value = 1320
triggerall = !AILevel && RoundState = 2
triggerall = command = "minez"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Nightmare L]
type = ChangeState
value = 1100
triggerall = !AILevel && RoundState = 2
triggerall = command = "nightmarex"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Nightmare M]
type = ChangeState
value = 1110
triggerall = !AILevel && RoundState = 2
triggerall = command = "nightmarey"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Nightmare H]
type = ChangeState
value = 1120
triggerall = !AILevel && RoundState = 2
triggerall = command = "nightmarez"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Arrow L]
type = ChangeState
value = 1200
triggerall = !AILevel && RoundState = 2
triggerall = command = "arrowx"
triggerall = StateType != A
triggerall = NumProjID(1200) = 0
triggerall = NumProjID(1210) = 0
triggerall = NumProjID(1220) = 0
triggerall = NumProjID(1250) = 0
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Arrow M]
type = ChangeState
value = 1210
triggerall = !AILevel && RoundState = 2
triggerall = command = "arrowy"
triggerall = StateType != A
triggerall = NumProjID(1200) = 0
triggerall = NumProjID(1210) = 0
triggerall = NumProjID(1220) = 0
triggerall = NumProjID(1250) = 0
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Arrow H]
type = ChangeState
value = 1220
triggerall = !AILevel && RoundState = 2
triggerall = command = "arrowz"
triggerall = StateType != A
triggerall = NumProjID(1200) = 0
triggerall = NumProjID(1210) = 0
triggerall = NumProjID(1220) = 0
triggerall = NumProjID(1250) = 0
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Magic L]
type = ChangeState
value = 1000
triggerall = !AILevel && RoundState = 2
triggerall = command = "magicx"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Magic M]
type = ChangeState
value = 1010
triggerall = !AILevel && RoundState = 2
triggerall = command = "magicy"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Magic H]
type = ChangeState
value = 1020
triggerall = !AILevel && RoundState = 2
triggerall = command = "magicz"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Spin Dash]
type = ChangeState
value = 950
triggerall = !AILevel && RoundState = 2
triggerall = command = "dda" || command = "ddb" || command = "ddc"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact

[State -1, AR Chaos Burst]
type = ChangeState
value = 900
triggerall = !AILevel && RoundState = 2
triggerall = command = "ddx"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])

[State -1, AR Roll back]
type = ChangeState
value = 257
triggerall = !AILevel && RoundState = 2
triggerall = command = "dodge"
triggerall = StateType != A
triggerall = command = "holdback"
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])

[State -1, AR Roll forward]
type = ChangeState
value = 256
triggerall = !AILevel && RoundState = 2
triggerall = command = "dodge"
triggerall = StateType != A
triggerall = command = "holdfwd"
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])

[State -1, AR Dodge]
type = ChangeState
value = 255
triggerall = !AILevel && RoundState = 2
triggerall = command = "dodge"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])

[State -1, AR Chaos Control warp]
type = ChangeState
value = 8820
triggerall = !AILevel && RoundState = 2
triggerall = command = "a"
triggerall = map(sh_chaos) >= 500
triggerall = NumEnemy
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = [200, 699]) && MoveType = A && MoveContact
trigger4 = (StateNo = [950, 951]) && MoveHit
trigger5 = (StateNo = [1000, 1399]) && (MoveHit || (ProjHitTime(0) = [1, 40]))

[State -1, AR Throw]
type = ChangeState
value = 800
triggerall = !AILevel && RoundState = 2
triggerall = command = "ar_grab"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])

[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = !AILevel
trigger1 = command = "FF" && StateType = S && ctrl && StateNo != 100

[State -1, Run Back]
type = ChangeState
value = 105
triggerall = !AILevel
trigger1 = command = "BB" && StateType = S && ctrl

[State -1, AR jump cancel]
type = ChangeState
value = 40
triggerall = !AILevel && RoundState = 2
triggerall = command = "holdup"
triggerall = StateType != A
trigger1 = StateNo = 225 && MoveHit && map(sh_jc) < 2
trigger2 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 6C]
type = ChangeState
value = 225
triggerall = !AILevel && RoundState = 2
triggerall = command = "z"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = 200 || StateNo = 400) && MoveType = A && MoveContact
trigger4 = (StateNo = 210 || StateNo = 410) && MoveType = A && MoveContact
trigger5 = StateNo = 220 && MoveType = A && MoveContact
trigger6 = StateNo = 420 && MoveType = A && MoveContact
trigger7 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 2C]
type = ChangeState
value = 420
triggerall = !AILevel && RoundState = 2
triggerall = command = "z"
triggerall = command = "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = 200 || StateNo = 400) && MoveType = A && MoveContact
trigger4 = (StateNo = 210 || StateNo = 410) && MoveType = A && MoveContact
trigger5 = StateNo = 220 && MoveType = A && MoveContact
trigger6 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 5C]
type = ChangeState
value = 220
triggerall = !AILevel && RoundState = 2
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = 200 || StateNo = 400) && MoveType = A && MoveContact
trigger4 = (StateNo = 210 || StateNo = 410) && MoveType = A && MoveContact
trigger5 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 2B]
type = ChangeState
value = 410
triggerall = !AILevel && RoundState = 2
triggerall = command = "y"
triggerall = command = "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = 200 || StateNo = 400) && MoveType = A && MoveContact
trigger4 = StateNo = 210 && MoveType = A && MoveContact
trigger5 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 5B]
type = ChangeState
value = 210
triggerall = !AILevel && RoundState = 2
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = 200 || StateNo = 400) && MoveType = A && MoveContact
trigger4 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 2A]
type = ChangeState
value = 400
triggerall = !AILevel && RoundState = 2
triggerall = command = "x"
triggerall = command = "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = (StateNo = 200 || (StateNo = 400 && Time > 9)) && MoveType = A && MoveContact
trigger4 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR 5A]
type = ChangeState
value = 200
triggerall = !AILevel && RoundState = 2
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = StateType != A
trigger1 = ctrl
trigger2 = (StateNo = [100, 101])
trigger3 = StateNo = 951 && MoveHit && map(sh_spin) = 0

[State -1, AR air jump cancel]
type = ChangeState
value = 45
triggerall = !AILevel && RoundState = 2
triggerall = command = "up"
triggerall = StateType = A
triggerall = map(sh_air) = 0
trigger1 = (StateNo = 600 || StateNo = 610) && MoveHit

[State -1, AR j.2C]
type = ChangeState
value = 621
triggerall = !AILevel && RoundState = 2
triggerall = command = "z"
triggerall = command = "holddown"
triggerall = StateType = A
trigger1 = ctrl
trigger2 = (StateNo = 600 || StateNo = 610) && MoveType = A && MoveContact

[State -1, AR j.C]
type = ChangeState
value = 620
triggerall = !AILevel && RoundState = 2
triggerall = command = "z"
triggerall = StateType = A
trigger1 = ctrl
trigger2 = (StateNo = 600 || StateNo = 610) && MoveType = A && MoveContact

[State -1, AR j.B]
type = ChangeState
value = 610
triggerall = !AILevel && RoundState = 2
triggerall = command = "y"
triggerall = StateType = A
trigger1 = ctrl
trigger2 = StateNo = 600 && MoveType = A && MoveContact

[State -1, AR j.A]
type = ChangeState
value = 600
triggerall = !AILevel && RoundState = 2
triggerall = command = "x"
triggerall = StateType = A
trigger1 = ctrl

[State -1, Taunt]
type = ChangeState
value = 195
triggerall = !AILevel
trigger1 = command = "s" && StateType != A && ctrl

[State -1, AI Standing dodge]
type = ChangeState
value = 255
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = p2movetype != H
trigger1 = Random < (12 * (var(58) ** 2 / 64.0))
trigger1 = inguarddist
trigger1 = var(58) >= 3
;---------------------------------------------------------------------------
[State -1, AI Fwd dodge]
type = ChangeState
value = 255
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = p2movetype != H
trigger1 = Random < (12 * (var(58) ** 2 / 64.0))
trigger1 = inguarddist
trigger1 = var(58) >= 3
trigger2 = p2bodydist X >= 100 && Random < (3 * (var(58) ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Backwards dodge]
type = ChangeState
value = 256
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = p2movetype != H
trigger1 = Random < (12 * (var(58) ** 2 / 64.0))
trigger1 = inguarddist
trigger1 = var(58) >= 3
;---------------------------------------------------------------------------
[State -1, AI Run Back]
type = ChangeState
value = 106
triggerall = var(58)
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2bodydist x <= 100
triggerall = enemynear,movetype != H
triggerall = ctrl
triggerall = backedgebodydist >= 50
trigger1 = Random < (6 * (var(58) ** 2 / 64.0))
trigger2 = enemynear,statetype = A || enemynear,movetype = A
trigger2 = Random < (30 * (var(58) ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Run Fwd]
type = ChangeState
value = 100
Triggerall=!Inguarddist
triggerall = roundstate = 2
triggerall = var(58)
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = stateno != 100
triggerall = p2movetype != A
trigger1 = p2bodydist x >= 50
trigger1 = Random < (500 * (var(58) ** 2 / 64.0))
trigger1 = !var(0)
trigger2 = numtarget(320)
trigger3 = enemynear,statetype = A || enemynear,movetype = A
trigger3 = Random < (30 * (var(58) ** 2 / 64.0))
trigger3 = backedgebodydist <= 49
trigger4 = Random < (32 * (var(58) ** 2 / 64.0))
trigger4 = var(0)
;---------------------------------------------------------------------------
[State -1, Chaos Blast AI]
type = Changestate
value = 3000
triggerall = roundstate = 2
triggerall = AILevel
triggerall = statetype != A
triggerall = ctrl
triggerall = enemynear,stateno != [1210,1212]
triggerall = enemynear,stateno != [1220,1222]
triggerall = p2stateno != 1232
triggerall = power >= 1000
triggerall = !var(12)
triggerall = enemynear,movetype != H
triggerall = enemynear,statetype != A
triggerall = enemynear,stateno != 40
triggerall = p2bodydist x >= 30
triggerall = enemynear,statetype != L
trigger1 = Random < (10 * (AILevel ** 2 / 64.0))
trigger2 = enemynear,movetype = A
trigger2 = Random < (100 * (AILevel ** 2 / 64.0))
trigger2 = AILevel >= 6
;---------------------------------------------------------------------------
[State -1, Super Spear AI]
type = ChangeState
value = 3200
triggerall = roundstate = 2
triggerall = AILevel
triggerall = statetype != A
triggerall = enemynear,stateno != [1210,1212]
triggerall = enemynear,stateno != [1220,1222]
triggerall = p2stateno != 1232
triggerall = p2bodydist x <= 45
triggerall = p2bodydist y >= -60
triggerall = power >= 1000
trigger1 = ctrl
trigger1 = Random < (10 * (AILevel ** 2 / 64.0))
trigger2 = enemynear,movetype = A
trigger2 = Random < (100 * (AILevel ** 2 / 64.0))
trigger2 = ctrl
trigger2 = AILevel >= 6
trigger3 = stateno = 210 || stateno = 220 || stateno = 410 || stateno = 420
trigger3 = var(0) || AILevel = [1,4]
trigger3 = Random < (200 * (AILevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Throw]
type = ChangeState
value = 800
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = p2statetype != L
triggerall = p2movetype != A
triggerall = p2movetype != H
trigger1 = p2bodydist x <= 22 && p2statetype != A
trigger1 = Random < (64 * (var(58) ** 2 / 64.0))
trigger2 = enemynear, anim >= 120 && enemynear, anim <= 152 && p2bodydist x <= 28
trigger2 = p2statetype != A
trigger2 = var(58) >= 6
;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 200
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = p2statetype != L
triggerall = p2statetype != A
trigger1 = p2bodydist X <= 25
trigger1 = Random < (500 * (var(58) ** 2 / 64.0)) || enemynear, stateno = 1320

;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 210
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = p2statetype != L
triggerall = p2statetype != A
trigger1 = ctrl || stateno = [100,101]
trigger1 = p2bodydist X <= 37
trigger1 = Random < (81 * (var(58) ** 2 / 64.0))
trigger1 = p2movetype != A
trigger1 = p2bodydist X >= 31
trigger2 = stateno = 200 || stateno = 400
trigger2 = movecontact
trigger2 = p2bodydist X > 30

;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 220
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = p2statetype != L
triggerall = p2statetype != A
trigger1 = ctrl || stateno = [100,101]
trigger1 = p2bodydist X <= 40
trigger1 = Random < (61 * (var(58) ** 2 / 64.0))
trigger1 = p2movetype != A
trigger1 = p2bodydist X >= 25
trigger2 = stateno = 210 || stateno = 410
trigger2 = movecontact
trigger2 = Random < (500 * (var(58) ** 2 / 64.0))

;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 400
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = ctrl || stateno = [100,101]
triggerall = p2statetype != L
triggerall = p2statetype != A
trigger1 = p2bodydist X <= 26
trigger1 = Random < (500 * (var(58) ** 2 / 64.0))

;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 410
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = p2statetype != L
triggerall = p2statetype != A
trigger1 = ctrl || stateno = [100,101]
trigger1 = p2bodydist X <= 30
trigger1 = Random < (64 * (var(58) ** 2 / 64.0))
trigger1 = p2movetype != A
trigger2 = stateno = 200 || stateno = 400
trigger2 = movecontact
trigger2 = p2bodydist X <= 30

;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 420
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
triggerall = p2statetype != L
triggerall = p2statetype != A
triggerall = enemynear, stateno != 1320
trigger1 = ctrl || stateno = [100,101]
trigger1 = p2bodydist X <= 34
trigger1 = Random < (126 * (var(58) ** 2 / 64.0))
trigger1 = p2movetype != A
trigger1 = p2statetype = S

;--------------------------------------------------------------------------
[State -1, AI Nightmare]
type = ChangeState
value = 1100
triggerall = AILevel
triggerall = !inguarddist
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
triggerall = p2bodydist x >= -12
triggerall = !var(11)
trigger1 = Random < (200 * (AILevel ** 2 / 64.0))
trigger1 = !numhelper(1110)
trigger1 = enemynear,movetype != A
trigger2 = Random < (180 * (AILevel ** 2 / 64.0))
trigger2 = numhelper(1110)
trigger2 = p2bodydist x <= 180
trigger2 = p2statetype != L
trigger3 = stateno = 221
trigger3 = movehit
trigger3 = frontedgedist <= 50
trigger3 = Random < (750 * (AILevel ** 2 / 64.0))
trigger3 = AILevel >= 6
;----------------------------------------------------------------------------
[State -1]
Type=Changestate
triggerall = roundstate = 2
Triggerall=Inguarddist ; Guard when in guard distance
triggerall = var(58) = 3 && random <= 64 || var(58) = 4 && random <= 72 || var(58) = 5 && random <= 108 || var(58) = 6 && random <= 250 || var(58) = 7 && random <=500 || var(58) = 8 && random <= 999 ; and the AI is on
trigger1 = stateno!=[120,160]
Trigger1=ctrl || stateno = [100,101] ; and we have control
value=120
;---------------------------------------------------------------------------
[State -1, AI Jump]
type = ChangeState
value = 40
triggerall = var(58)
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
triggerall = stateno != 40
trigger1 = enemynear, movetype = A && p2bodydist x < 160 && enemynear, hitdefattr = SC, AT
trigger1 = var(58) >= 4
trigger1 = Random < (500 * (var(58) ** 2 / 64.0)) || var(58) >= 8
;attempt to fly
trigger2 = p2bodydist x >= 100
trigger2 = var(58) >= 5
trigger2 = Random < (12 * (var(58) ** 2 / 64.0))
;-----------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 1200
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
trigger1 = stateno = 220 || stateno = 420
trigger1 = movehit
trigger1 = Random < (500 * (var(58) ** 2 / 64.0))
;----------------------------------------------------------------------------
[State -1]
type = ChangeState
value  = 1250
triggerall = power >= 500
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
;triggerall = p2bodydist Y <= -134
triggerall = p2bodydist X <= 98
triggerall = p2statetype != L
trigger1 = stateno = 220 || stateno = 420 || stateno = 221
trigger1 = movehit
trigger1 = Random < (200 * (var(58) ** 2 / 64.0))
trigger2 = stateno = 210 || stateno = 410
trigger2 = movehit
trigger2 = Random < (14 * (var(58) ** 2 / 64.0))
trigger3 = ctrl
trigger3 = numtarget(1024)
trigger3 = target(1024), stateno = 1027
trigger3 = Random < (24 * (var(58) ** 2 / 64.0))
;----------------------------------------------------------------------------
;AI Stun
[State -1, AI Stun]
type = ChangeState
value = 900
triggerall = var(20)
triggerall = var(58)
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = ctrl
triggerall = p2bodydist X <= 80
triggerall = p2statetype != A
triggerall = !numtarget(910)
triggerall = p2movetype != H
trigger1 = Random < (32 * (var(58) ** 2 / 64.0))
trigger2 = p2statetype = L
trigger2 = Random < (122 * (var(58) ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Spindash]
type = ChangeState
value = 950
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
trigger1 = ctrl || stateno = [100,101]
trigger1 = p2bodydist x >= 100
trigger1 = p2statetype != A
trigger1 = p2movetype != A
trigger1 = Random < (10 * (var(58) ** 2 / 64.0))
trigger2 = ctrl || stateno = [100,101]
trigger2 = enemynear, statetype = L
trigger2 = Random < (32 * (var(58) ** 2 / 64.0))
trigger2 = p2bodydist x <= 77
trigger3 = stateno = 220 || stateno = 1200 
trigger3 = movecontact
trigger3 = Random < (100 * (var(58) ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1]
type = ChangeState
value = 950
triggerall = roundstate = 2
triggerall = var(58)
triggerall = statetype != A
trigger1 = stateno = 220 || stateno = 1200
trigger1 = movehit
trigger1 = Random < (500 * (var(58) ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Chaos Control]
type = ChangeState
value = 3300
triggerall = AILevel >= 6
triggerall = roundstate = 2
triggerall = power >= 3000
triggerall = !var(11)
triggerall = !var(20)
triggerall = !var(21)
triggerall = !var(22)
triggerall = !var(23)
triggerall = !var(24)
triggerall = !var(25)
triggerall = statetype != A
triggerall = ctrl
trigger1 = Random < (900 * (AILevel ** 2 / 64.0))
;----------------------------------------------------------------------------
[State -1, AI airspin]
type = ChangeState
value = 1020
Triggerall=!Inguarddist
triggerall = var(59)
triggerall = AILevel >= 8
triggerall = statetype != A
triggerall = ctrl
triggerall = p2bodydist x = [60,70]
triggerall = p2bodydist Y >= -15
triggerall = p2statetype != L
triggerall = enemynear,numhelper(1350) = 0
trigger1 = random<var(50)*0.6
;----------------------------------------------------------------------------
[State -1, AI Crouching Heavy Attack]
type = ChangeState
value = 420
triggerall = !inguarddist || var(11)
triggerall = AILevel
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2bodydist x <= 30
triggerall = p2bodydist y >= -20
triggerall = p2statetype != L
trigger1 = Random < (72 * (AILevel ** 2 / 64.0))
trigger1 = ctrl
trigger2 = stateno = 210 || stateno = 211 || stateno = 410
trigger2 = movecontact
trigger2 = Random < (750 * (AILevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Crouching Medium Attack]
type = ChangeState
value = 410
triggerall = !inguarddist || var(11)
triggerall = AILevel
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2bodydist x <= 33
triggerall = p2bodydist y >= -40
trigger1 = ctrl
trigger1 = Random < (91 * (AILevel ** 2 / 64.0))
trigger2 = enemynear,statetype = S
trigger2 = ctrl
trigger2 = Random < (311 * (AILevel ** 2 / 64.0))
trigger2 = AIlevel >= 6
trigger3 = stateno = 200 || stateno = 400
trigger3 = movecontact
trigger3 = Random < (750 * (AILevel ** 2 / 64.0))
trigger4 = ctrl
trigger4 = p2statetype = L
trigger4 = Random < (250 * (AILevel ** 2 / 64.0))
trigger4 = AILevel >= 4
;---------------------------------------------------------------------------
[State -1, AI Crouching Light Attack]
type = ChangeState
value = 400
triggerall = !inguarddist || var(11)
triggerall = AILevel
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2bodydist x <= 31
triggerall = p2bodydist y >= -40
triggerall = p2statetype != L
triggerall = ctrl
trigger1 = Random < (200 * (AILevel ** 2 / 64.0))
trigger2 = enemynear,statetype = S
trigger2 = Random < (750 * (AILevel ** 2 / 64.0))
trigger2 = AIlevel >= 6
;---------------------------------------------------------------------------
[State -1, AI Jump Strong Attack]
type = ChangeState
value = 620
triggerall = AILevel
triggerall = roundstate = 2
triggerall = p2bodydist x = [0,20]
triggerall = p2bodydist y >= -40
triggerall = p2statetype != L
triggerall = statetype = A
trigger1 = !inguarddist || var(11)
trigger1 = ctrl
trigger1 = time >= 18 || p2statetype = A
trigger1 = Random < (750 * (AILevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Jump Medium Attack]
type = ChangeState
value = 610
triggerall = AILevel
triggerall = roundstate = 2
triggerall = p2bodydist x = [0,40]
triggerall = p2bodydist y >= -40
triggerall = p2statetype != L
triggerall = statetype = A
trigger1 = !inguarddist || var(11)
trigger1 = ctrl
trigger1 = time >= 18 || p2statetype = A
trigger1 = Random < (500 * (AILevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, AI Jump Light Attack]
type = ChangeState
value = 600
triggerall = AILevel
triggerall = roundstate = 2
triggerall = p2bodydist x = [0,40]
triggerall = p2bodydist y >= -31
triggerall = p2statetype != L
triggerall = statetype = A
trigger1 = ctrl
trigger1 = Random < (250 * (AILevel ** 2 / 64.0))
trigger1 = time >= 18 || p2statetype = A
;---------------------------------------------------------------------------
[State -1, Chaos Punish AI]
type = Changestate
value = 3100
triggerall = roundstate = 2
triggerall = AILevel
triggerall = statetype != A
triggerall = ctrl
triggerall = p2stateno != 1232
triggerall = power >= 1000
triggerall = !var(12)
triggerall = enemynear,movetype != H
triggerall = enemynear,statetype != A
triggerall = enemynear,stateno != 40
triggerall = p2bodydist x >= 30
triggerall = enemynear,statetype != L
trigger1 = Random < (10 * (AILevel ** 2 / 64.0))
trigger2 = enemynear,movetype = A
trigger2 = Random < (100 * (AILevel ** 2 / 64.0))
trigger2 = AILevel >= 6
;---------------------------------------------------------------------------