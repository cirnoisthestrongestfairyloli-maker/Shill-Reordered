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
;   time = time (optional)
;   buffer.time = time (optional)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas. Each of these
;   buttons or directions is referred to as a "symbol".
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
;   greater-than (>) - means there must be no other keys pressed or released
;                      between the previous and the current symbol.
;          egs. command = a, >~a   ;press a and release it without having hit
;                                  ;or released any other keys in between
;   You can combine the symbols:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;
;   Note: Successive direction symbols are always expanded in a manner similar
;         to this example:
;           command = F, F
;         is expanded when MUGEN reads it, to become equivalent to:
;           command = F, >~F, >F
;
;   It is recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This makes the command easier
;   to do.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. The default
;   value for this is set in the [Defaults] section below. A typical
;   value is 15.
;
; - buffer.time (optional)
;   Time that the command will be buffered for. If the command is done
;   successfully, then it will be valid for this time. The simplest
;   case is to set this to 1. That means that the command is valid
;   only in the same tick it is performed. With a higher value, such
;   as 3 or 4, you can get a "looser" feel to the command. The result
;   is that combos can become easier to do because you can perform
;   the command early. Attacks just as you regain control (eg. from
;   getting up) also become easier to do. The side effect of this is
;   that the command is continuously asserted, so it will seem as if
;   you had performed the move rapidly in succession during the valid
;   time. To understand this, try setting buffer.time to 30 and hit
;   a fast attack, such as KFM's light punch.
;   The default value for this is set in the [Defaults] section below.
;   This parameter does not affect hold-only commands (eg. /F). It
;   will be assumed to be 1 for those commands.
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


;-| Special Motions |------------------------------------------------------

[Command]
name = "Astral Heat: Judge of Destiny"
command = F, DF, D, DB, B, F, c
time = 45

[Command]
name = "Distortion: Justice Phorizer"
command = D, DF, F, D, DF, F, c
time = 30

[Command]
name = "Distortion: Slaver Trans-Am"
command = F, DF, D, DB, B, F, x
time = 45

[Command]
name = "blocking"
command = $F,a
time = 3

[Command]
name = "blocking" ;Same name as above (buttons in opposite order)
command = a,$F
time = 3

[Command]
name = "upper_x"
command = ~F, D, DF, a

[Command]
name = "upper_b"
command = ~F, D, DF, x+y+z+a+b+c+s

[Command]
name = "upper_a"
command = ~F, D, DF, x

[Command]
name = "upper_y"
command = ~F, D, DF, b

[Command]
name = "upper_z"
command = ~F, D, DF, c

[Command]
name = "upper_b2"
command = ~B, D, DB, x+y+z+a+b+c+s
time = 20

[Command]
name = "upper_xy"
command = ~F, D, DF, a+b

[Command]
name = "DD_a"
command = ~D, D, x

[Command]
name = "QCF_x"
command = ~D, DF, F, a

[Command]
name = "QCF_y"
command = ~D, DF, F, b

[Command]
name = "QCF_z"
command = ~D, DF, F, c

[Command]
name = "QCF_xy"
command = ~D, DF, F, a+b

[Command]
name = "QCB_x"
command = ~D, DB, B, a

[Command]
name = "QCB_y"
command = ~D, DB, B, b

[Command]
name = "QCB_z"
command = ~D, DB, B, c

[Command]
name = "QCB_xy"
command = ~D, DB, B, a+b

[Command]
name = "QCF_a"
command = ~D, DF, F, x

[Command]
name = "QCF_c"
command = ~D, DF, F, y

[Command]
name = "QCB_a"
command = ~D, DB, B, x

[Command]
name = "QCF_b"
command = ~D, DF, F, x+y+z+a+b+c+s

[Command]
name = "QCB_b"
command = ~D, DB, B, x+y+z+a+b+c+s

[Command]
name = "QCB_c"
command = ~D, DB, B, y

[Command]
name = "QCF_ab"
command = ~D, DF, F, x+x+y+z+a+b+c+s

[Command]
name = "~D, D, x"
command = ~D, D, a

[Command]
name = "~D, D, y"
command = ~D, D, b

[Command]
name = "~D, D, z"
command = ~D, D, c

[Command]
name = "~D, D, b"
command = ~D, D, x+y+z+a+b+c+s

[Command]
name = "DD_c"
command = ~D, D, y
time = 15

[Command]
name = "FF_ab"
command = F, F, x+x+y+z+a+b+c+s

[Command]
name = "FF_a"
command = F, F, x

[Command]
name = "FF_b"
command = F, F, x+y+z+a+b+c+s

[Command]
name = "F_b"
command = F, x+y+z+a+b+c+s

[Command]
name = "F_c"
command = F, y

[Command]
name = "b+c"
command = x+y+z+a+b+c+s
time = 20

[Command]
name = "x+y"
command = a+b
time = 20

[Command]
name = "x+y+z"
command = x+y+z+a+b+c+s
time = 20

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 14

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 14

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




;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,x
time = 1

[Command]
name = "down_b"
command = /$D,x+y+z+a+b+c+s
time = 1

[Command]
name = "super_jump"    
command = $D, $U
time = 20

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = x
time = 5

[Command]
name = "b"
command = x+y+z+a+b+c+s
time = 3

[Command]
name = "c"
command = y
time = 3

[Command]
name = "x"
command = a
time = 3

[Command]
name = "y"
command = b
time = 3

[Command]
name = "z"
command = c
time = 3

[Command]
name = "up"
command = U
time = 3

[Command]
name = "down"
command = D
time = 3

[Command]
name = "back"
command = B
time = 3

[Command]
name = "fwd"
command = F
time = 3

[Command]
name = "start"
command = s
time = 3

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

[Command]
name = "hold_a"
command = /x

[Command]
name = "hold_b"
command = /x+y+z+a+b+c+s

[Command]
name = "hold_y"
command = /b

[Command]
name = "hold_z"
command = /c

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

[Statedef -1]
;Abstract Reordered: lifebar maps, burst and parry (shared states in ar_common_states.cns)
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
value = 2500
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
value = 5000
ignorehitpause = 1

[State -1, AR shared burst]
type = VarSet
triggerall = !IsHelper && map(_ar_bshare) > 0
trigger1 = 1
fvar(30) = map(_ar_bshare) - 1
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
;===========================================================================
[State -1]
Type=Assertspecial
Triggerall=StateNo!=[120,160]
Trigger1=var(59)>0
flag=noairguard
flag2=nocrouchguard
flag3=nostandguard

;---------------------------------------------------------------------------
; AI switch -> ON
[State -1, Activate AI]
type = Varset
triggerall = var(59) != 1
;trigger1 = 1
trigger1 = roundstate = 2
trigger1 = ailevel
;trigger1 = teamside = 1
v = 59
value = 1
Ignorehitpause=1

[State -1, When To Astral Heat: Judge of Destiny]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A) 
triggerall = power > 4995            
triggerall = p2statetype != L 
triggerall = life < (900 +(200*palno = [111, 112]))
;triggerall = palno != 112  
triggerall = var(57) != 1 
;triggerall = palno != 10
triggerall = p2dist X = [0,200]  
triggerall = p2dist y = [-50,5]  
triggerall = enemy,vel x = [-3,3]   
triggerall = enemy,vel y > -2 
triggerall = var(54) = 1  
triggerall = (enemy,life < ((enemy,lifemax / 100) * (35.1+(5*palno = [111, 112]))))  
triggerall = roundno > 1 || palno = [111, 112]  
;triggerall = !inguarddist || palno = [111, 112]   
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120 
triggerall = enemynear,stateno != [40,52]  
;triggerall = enemy,stateno != [10000,10019]                        
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100
;trigger1 = enemynear,movetype != A 
trigger1 = random < 100 + (900 * (life < 350))
trigger2 = enemy,moveguarded
trigger2 = !enemy,ishelper
trigger2 = gethitvar(slidetime) = 0     
trigger2 = facing 
trigger2 = ctrl || stateno = 5120 && time > 13 
trigger2 = enemynear,movetype != A 
trigger3 = stateno = 710 && animtime = 0 || stateno = 711 && animtime = 0 || stateno = 712 && animtime = 0
trigger3 = enemynear,movetype != A 
trigger4 = stateno = 200 && movecontact && enemy,statetype != A
trigger5 = stateno = 205 && movecontact && enemy,statetype != A
trigger6 = stateno = 210 && movecontact && enemy,statetype != A
trigger7 = stateno = 220 && movecontact && enemy,statetype != A
trigger8 = stateno = 225 && movecontact && enemy,statetype != A
trigger9 = stateno = 230 && movecontact && enemy,statetype != A
trigger10 = stateno = 400 && movecontact 
trigger11 = stateno = 410 && movecontact 
trigger12 = stateno = 420 && movecontact && enemy,statetype != A
trigger13 = stateno = 430 && movecontact 
trigger14 = stateno = 440 && movecontact 
trigger15 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger16 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger17 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger18 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]
value = 4000 

[State -1, When to do a Desperate Overdrive]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = alive 
triggerall = power > 2495
triggerall = life < 300
triggerall = enemy,life = [220,300]
triggerall = var(58) >= 10000
;triggerall = enemy,life = [200,400]
;triggerall = p2dist X = [0,200]
triggerall = enemy,statetype != A
triggerall = enemy,statetype != L
triggerall = fvar(1) = 0 
triggerall = statetype != A
triggerall = p2dist x > 100
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemy,stateno != [120,155]
trigger1 = ctrl || stateno = 5120 && time > 13  || stateno = 101 || stateno = 100
value = 900

[State -1, When To Distortion: Justice Phorizer]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
;triggerall = p2statetype != L       
triggerall = power > 2495                
triggerall = p2dist X = [0,290]
triggerall = p2dist y = [-110,0]
triggerall = enemy,vel y = [-1,9]
triggerall = fvar(1) = 0   
;triggerall = enemy,movetype != A || palno = [10,12]  
triggerall = enemynear,stateno != [5120,5210]                        
;triggerall = !inguarddist || palno = [111, 112]       
triggerall = numexplod(80002) = 0    
triggerall = prevstateno != 3000                                            
triggerall = enemy,stateno != [120,155] 
trigger1 = enemy,movetype = A && (enemy,time < 10 || life < 300)
trigger1 = random < 50 + ((enemy,life < 300) * 550) + ((life < 200) * 950) + ((numexplod(90000) = 1) * 950)
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])
trigger1 = palno != [111, 112]
trigger2 = enemy,movetype = A && (enemy,time < 10 || life < 300)
trigger2 = random < 50 + ((enemy,life < 300) * 550) + ((life < 200) * 950) + ((numexplod(90000) = 1) * 950)
trigger2 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112]) || stateno = 120 || stateno = 140 || stateno = [130,131] 
trigger2 = palno = [111, 112]
value = 3000

[State -1, When To Distortion: Slaver Trans-Am]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
;triggerall = p2statetype != L 
triggerall = var(33) != 1      
triggerall = power > 2495                 
triggerall = fvar(1) = 0                        
triggerall = palno = 111
triggerall = numhelper(3198) = 0
triggerall = numhelper(3199) = 0
triggerall = life > 500
triggerall = enemy,life > 500 
triggerall = p2dist x > 125      
triggerall = enemy,movetype != A
trigger1 = random < 25 + (175 * (power > 4495))
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
value = 3100

[State -1, When to Burst]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = alive 
triggerall = var(58) >= 10000
triggerall = numexplod(10010) = 0
triggerall = life < (500 + (400 * (statetype = A) * (palno = [111, 112]))) 
triggerall = p2dist X = [-75,75]
triggerall = p2dist Y = [-75,75]
trigger1 = !hitshakeover
trigger1 = movetype = H  
trigger1 = random < 500  
trigger2 = p2dist X > 225
trigger2 = !hitshakeover
trigger2 = movetype = H  
trigger2 = random < 500 
trigger2 = life < 250
value = 700

[State -1, When to Counter Assault]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = alive 
triggerall = power > 2495
triggerall = backedgedist < 100
triggerall = p2dist X = [-5,135]
triggerall = p2dist Y = [-100,0]
triggerall = p2statetype != A
trigger1 = hitshakeover || !hitshakeover
trigger1 = stateno = [150,153]    
trigger1 = random < 20
trigger1 = life < 400
trigger2 = hitshakeover || !hitshakeover
trigger2 = stateno = [150,153]    
trigger2 = random < 15  
trigger2 = power > 4995
value = 300

[State -1, When To Gain Arts Activate]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)                           
triggerall = fvar(1) = 0  
triggerall = fvar(1) != [1,999] 
triggerall = var(55) = 0
triggerall = var(49) >= 4
triggerall = enemy,movetype != A
triggerall = enemy,statetype = A || enemy,statetype = L
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100   
trigger1 = p2dist x > 235 || enemy,statetype = L && p2dist x > 100
trigger1 = random <= 200 + (100 * var(49))   
trigger2 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100  
trigger2 = prevstateno = 1300 || prevstateno = 1120
trigger2 = enemy,movetype = H                  
value = 500

[State -1, When To Gain Arts Deactivate]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)                           
triggerall = fvar(1) = 0  
triggerall = fvar(1) != [1,999] 
triggerall = var(55) = 100
triggerall = var(49) <= 1
triggerall = enemy,movetype != A
triggerall = enemy,statetype = A || enemy,statetype = L
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120   
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100   
trigger1 = p2dist x > 200 && enemy,movetype = H || enemy,statetype = L && p2dist x > 100 
trigger1 = random <= 800                     
value = 501

[State -1, When To Gain Arts Activate while Crouching]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)                           
triggerall = fvar(1) = 0  
triggerall = fvar(1) != [1,999] 
triggerall = var(55) = 0
triggerall = var(49) >= 4
triggerall = enemy,movetype != A
;triggerall = enemy,statetype != A && enemy,statetype != L
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120  
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 
trigger1 = p2dist x > 235 || enemy,statetype = L && p2dist x > 100   
trigger1 = random <= 200 + (100 * var(49)) 
trigger2 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100  
trigger2 = prevstateno = 1300 || prevstateno = 1120
trigger2 = enemy,movetype = H                  
value = 510

[State -1, When To Gain Arts Deactivate while Crouching]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)                           
triggerall = fvar(1) = 0  
triggerall = fvar(1) != [1,999] 
triggerall = var(55) = 1
triggerall = var(49) <= 1
triggerall = enemy,movetype != A
;triggerall = enemy,statetype != A && enemy,statetype != L
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120  
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100   
trigger1 = p2dist x > 200 && enemy,movetype = H || enemy,statetype = L && p2dist x > 100 
trigger1 = random <= 800                      
value = 511

[State -1, When To Gain Arts Activate in the Air]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)                           
triggerall = fvar(1) = 0  
triggerall = fvar(1) != [1,999] 
triggerall = var(55) = 0
triggerall = var(49) >= 4
triggerall = enemy,movetype != A
triggerall = enemy,statetype != A  
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100  
trigger1 = p2dist x > 235   
trigger1 = random <= 200 + (100 * var(49))                   
value = 520

[State -1, When To Gain Arts Deactivate in the Air]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)                           
triggerall = fvar(1) = 0  
triggerall = fvar(1) != [1,999] 
triggerall = var(55) = 1
triggerall = var(49) <= 1
triggerall = enemy,movetype != A
triggerall = enemy,statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100   
trigger1 = p2dist x > 235  
trigger1 = random <= 800                     
value = 521

[State -1, When To Mirage Thruster GA GtG]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = enemy,statetype !=  A
triggerall = enemy,pos y = [-10,10]
triggerall = fvar(1) = 0
triggerall = var(55) = 1
triggerall = var(49) >= 1
trigger1 = stateno = 120 || stateno = 140 || stateno = [130,131] 
trigger1 = backedgedist < 65
trigger1 = p2dist x > 185
trigger1 = enemy,time < 6
trigger2 = p2dist x > 225
trigger2 = p2movetype = A
trigger2 = ctrl || stateno = 5120 && time > 13
trigger2 = enemy,time < 4
value = 1650

;[State -1, When To Mirage Thruster GA GtA]
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = statetype != A
;triggerall = fvar(1) = 0
;triggerall = var(55) = 1
;triggerall = var(49) >= 1
;trigger1 = p2dist y < -500
;trigger1 = Ctrl || stateno = 5120 && time > 13 
;value = 1660

[State -1, When To Mirage Thruster GA AtG]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype = A
triggerall = enemy,statetype !=  A
triggerall = enemy,pos y = [-10,10]
triggerall = fvar(1) = 0
triggerall = var(55) = 1
triggerall = var(49) >= 1
trigger1 = p2dist x > 225
trigger1 = p2movetype = A
trigger1 = ctrl || stateno = 5120 && time > 13
trigger1 = enemy,time < 4
trigger2 = numhelper(1013) = 1
trigger2 = p2dist x > 175
trigger2 = stateno = 1010 
trigger2 = time = 20 || enemy,movetype = H
value = 1670

;[State -1, When To Mirage Thruster GA AtA]
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = statetype = A
;triggerall = fvar(1) = 0
;triggerall = var(55) = 1
;triggerall = var(49) >= 1
;trigger1 = p2dist y < -500
;trigger1 = Ctrl || stateno = 5120 && time > 13 
;value = 1680

[State -1, When to Super Jump Against Zoning]
Type = ChangeState
Value = 41
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = frontedgedist > 75
triggerall = fvar(1) = 0
trigger1 = stateno = 120 || stateno = 140 || stateno = [130,131] 
trigger1 = backedgedist < 65
trigger1 = p2dist x > 185
;trigger1 = !inguarddist

[State -1, When to Hop Backwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = backedgedist > 60
triggerall = (enemy,movetype != H) * (enemy,stateno != [10000,10053])
triggerall = fvar(1) = 0
triggerall = var(55) = 0
triggerall = !enemynear,ishelper
trigger1 = Random < 40
trigger1 = p2dist x = [0,72]
trigger1 = Ctrl
trigger1 = enemy,movetype != A
trigger2 = p2dist x = [-30,30]
trigger2 = p2dist y = [-300,-175]
trigger2 = (enemynear,movetype = A)  
trigger2 = random <= 500
trigger2 = backedgedist > 60
trigger2 = ctrl
trigger2 = palno = [111, 112]
trigger3 = (enemynear,hitdefattr=SCA,AT) || (enemynear,hitdefattr=SCA,ST) || (enemynear,hitdefattr=SCA,HT) || (enemynear,hitdefattr=SCA,NT)
trigger3 = inguarddist
trigger3 = random <= 600
trigger3 = Ctrl || stateno = [130,131]
trigger4 = enemynear,stateno = 5120 || enemynear,stateno = [5200,5210] 
trigger4 = p2dist x < 75
trigger4 = ctrl
trigger4 = random < 250
trigger5 = p2dist x = [-30,30]
trigger5 = p2dist y = [50,200]
trigger5 = (enemynear,movetype = A)  
trigger5 = random <= 500
trigger5 = backedgedist > 60
trigger5 = ctrl
trigger6 = stateno = 200 && animtime = 0 || stateno = 400 && animtime = 0 || stateno = 210 && animtime = 0 || stateno = 410 && animtime = 0
trigger6 = p2dist x = [0,65]
trigger6 = !Movehit
trigger6 = enemy,movetype != H
trigger6 = random <= 250
value = 105

[State -1, When to Blast Backwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = backedgedist > 70
triggerall = (enemy,movetype != H) * (enemy,stateno != [10000,10053])
triggerall = fvar(1) = 0
triggerall = var(55) = 1
trigger1 = enemy,movetype != A
trigger1 = Random < 10
trigger1 = p2dist x = [-20-(52*(enemy,movetype = H)),72]
trigger1 = Ctrl
trigger2 = p2dist x = [-30,30]
trigger2 = p2dist y = [-300,-175]
trigger2 = (enemynear,movetype = A)  
trigger2 = random <= 500
trigger2 = backedgedist > 60
trigger2 = ctrl
trigger3 = (enemynear,hitdefattr=SCA,AT) || (enemynear,hitdefattr=SCA,ST) || (enemynear,hitdefattr=SCA,HT) || (enemynear,hitdefattr=SCA,NT)
trigger3 = inguarddist
trigger3 = random <= 600
trigger3 = Ctrl || stateno = [130,131]
trigger4 = stateno = 200 && animtime = 0 || stateno = 400 && animtime = 0 || stateno = 210 && animtime = 0 || stateno = 410 && animtime = 0
trigger4 = p2dist x = [-65,65]
trigger4 = !Movehit
trigger4 = enemy,movetype != H
trigger4 = random <= 250
trigger4 = enemy,stateno != [5120,5210]
trigger5 = p2dist x = [-30,30]
trigger5 = p2dist y = [50,200]
trigger5 = (enemynear,movetype = A)  
trigger5 = random <= 500
trigger5 = backedgedist > 60
trigger5 = ctrl
value = 115

[State -1, When To Blast Forwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = enemy,statetype != L
;triggerall = stateno != 100
triggerall = frontedgedist > 100 
triggerall = fvar(1) = 0
triggerall = var(55) = 1
trigger1 = Ctrl 
trigger1 = p2dist X >= (150 - ((palno = [111, 112]) * 50))
trigger1 = random <= 50 + ((palno = [111, 112]) * 100)
trigger1 = enemynear,movetype != A
trigger1 = enemy,statetype != A
trigger2 = Ctrl 
trigger2 = enemy,statetype = A
trigger2 = enemy,movetype = H
trigger2 = enemy,vel x > 3
trigger2 = enemy,pos y < -50
trigger2 = random <= 400
trigger3 = p2dist x = [-30,30]
trigger3 = p2dist y = [-300,-150]
trigger3 = (enemynear,movetype = A)  
;trigger3 = backedgedist < 90
trigger3 = ctrl
trigger4 = numhelper(1013) = 1
trigger4 = ctrl
trigger4 = random < 900
value = 110

[State -1, When To Crusade Seraphim High]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L    
triggerall = p2statetype != C   
;triggerall = (enemynear,movetype != A) * (palno != [111, 112])                       
triggerall = enemynear,vel y = [-10,1]   
triggerall = enemynear,stateno != [5200,5210]   
;triggerall = enemynear,stateno != [40,52] 
;triggerall = p2dist y = [-70,0] 
triggerall = fvar(1) = 0 
trigger1 = p2dist X = [55+ (enemy,vel x * 5),90+ (enemy,vel x * 5)]                   
trigger1 = random <= 10
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger1 = enemynear,movetype != A
trigger2 = p2dist X = [55+ (enemy,vel x * 5),90+ (enemy,vel x * 5)] 
trigger2 = time
trigger2 = stateno = 52  
trigger2 = enemy,movetype = H
trigger2 = enemy,statetype != A  
trigger2 = ctrl 
trigger2 = enemynear,movetype != A
trigger3 = prevstateno = [120,155]
trigger3 = ctrl
trigger3 = enemy,movetype = A && enemy,statetype = A && enemy,time < 7
trigger3 = random <= 200
trigger3 = p2dist X = [70 + (enemy,vel x * 5),100 + (enemy,vel x * 5)]  
trigger3 = p2dist y = [-100,0]      
trigger4 = p2dist x = [100 + (enemy,vel x * 5),215 + (enemy,vel x * 5)]  
trigger4 = p2dist y = [-150,-75]                              
trigger4 = random <= 200 
trigger4 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger5 = p2dist x = [70 + (enemy,vel x * 5),125 + (enemy,vel x * 5)]  
trigger5 = p2dist y = [-100,-50]                              
trigger5 = random <= 200 
trigger5 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])    
trigger6 = stateno = 210 || stateno = 230 || stateno = 220
trigger6 = enemy,statetype = A
trigger6 = movecontact
trigger6 = p2dist X = [70+ (enemy,vel x * 5),115+ (enemy,vel x * 5)]  
trigger7 = stateno = 225
trigger7 = p2dist x = [70+ (enemy,vel x * 5),115+ (enemy,vel x * 5)] 
trigger7 = enemy,statetype = A
trigger7 = movecontact
trigger7 = p2dist y = [-150,-75]
value = 1120

[State -1, When To Aegis Blade]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = S)  
triggerall = p2statetype != L     
triggerall = enemy,stateno != [120,155]     
triggerall = fvar(1) = 0     
triggerall = prevstateno != 1300                   
trigger1 = p2dist x = [-70 + (enemy,vel x * 5),70 + (enemy,vel x * 5)]      
trigger1 = enemynear,movetype != A  
trigger1 = enemy,statetype != A                       
trigger1 = random <= 10
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = p2dist x = [-70 + (enemy,vel x * 10),70 + (enemy,vel x * 10)]  
trigger2 = p2dist y = [-250,0-(50*(enemy,statetype = A))]      
trigger2 = enemy,statetype = A                        
trigger2 = random <= 500
trigger2 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger3 = stateno = 225
trigger3 = p2dist x = [-70 + (enemy,vel x * 5),70 + (enemy,vel x * 5)] 
trigger3 = enemy,statetype = A
trigger3 = movecontact
trigger4 = stateno = 210 || stateno = 230 || stateno = 220
trigger4 = enemy,statetype = A
trigger4 = movecontact
trigger4 = p2dist x = [-70 + (enemy,vel x * 5),70 + (enemy,vel x * 5)]   
trigger5 = p2dist x = [-70 + (enemy,vel x * 5),70 + (enemy,vel x * 5)]                           
trigger5 = random <= 50
trigger5 = enemy,movetype = A && enemy,time < 10
trigger5 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger5 = p2dist y = [-250,0-(50*(enemy,statetype = A))]  
trigger5 = palno = [111, 112]
trigger6 = enemy,moveguarded > 0
trigger6 = gethitvar(slidetime) = 0 
trigger6 = !enemynear,ishelper   
trigger6 = random <= 300 + (600 * (enemy,life < 150))
trigger6 = stateno != 3000 || stateno != 4000 || stateno != 3100
trigger6 = palno = [111, 112]
trigger6 = p2dist x = [-70,70]   
value = 1300

[State -1, When To Valkyrie Astraea]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)       
;triggerall = (enemynear,movetype != A) * (palno != [111, 112])                       
triggerall = fvar(1) = 0 
triggerall = var(55) = 1
triggerall = var(49) >= 1
triggerall = palno = [111, 112]
triggerall = p2dist y = [-75,5]
triggerall = p2dist x = [0,200]
trigger1 = enemy,movetype = A && enemy,time < 10
trigger1 = random < 100 + (400 * (var(49) >= 4))
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])
value = 1200 + (10 * (numexplod(90000) = 1))

[State -1, AI Guarding, Hard AI]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = enemynear,movetype = A || inguarddist
;triggerall = palno != 112
;trigger1 = inguarddist
trigger1 = ctrl
trigger1 = random <= 999
trigger1 = stateno != [102,103]
trigger1 = prevstateno != [1650,1699]
trigger2 = stateno = [130,155]
trigger2 = ctrl
trigger2 = inguarddist
trigger3 = stateno = [50,53]
trigger3 = inguarddist
trigger4 = stateno = 710 && time >= 14
;trigger4 = inguarddist
trigger5 = stateno = 711 && time >= 18
;trigger5 = inguarddist
trigger6 = stateno = 712 && animtime = 0
trigger6 = inguarddist
trigger7 = stateno = 106 && ctrl
trigger7 = inguarddist 
trigger8 = stateno = [102,103]
trigger8 = time > 4
trigger8 = inguarddist 
trigger9 = ctrl
trigger9 = time > 15
trigger10 = stateno = 5120 && time > 13
trigger10 = inguarddist 
trigger11 = stateno = 5210 && time > 14
trigger11 = inguarddist 
trigger12 = stateno = 101 && var(51) = 1
trigger12 = inguarddist 
trigger13 = stateno = 100 && inguarddist
trigger13 = palno = 111
trigger14 = stateno = [1600,1699]
trigger14 = palno = 111
trigger14 = inguarddist
trigger14 = animtime = 0
trigger15 = palno = 111
trigger15 = stateno = 1000 || stateno = 1010
trigger15 = animelemtime(10) >= 0 && animelemtime(15) <= 0
trigger15 = inguarddist
value = 120

[State -2, Recover]
type = changestate
triggerall = ailevel > 0 || var(59) = 1
triggerall = roundstate = 2
triggerall = alive && hitfall && gethitvar(fall.recover) && canrecover
trigger1 = stateno = 5030 || stateno=5035 || stateno=5050 || stateno=5071
trigger2 = var(30) = 1
value = 5205
ignorehitpause = 1

[State -2, Ground Recover]
type = changestate
triggerall = ailevel > 0 || var(59) = 1
triggerall = roundstate = 2
triggerall = alive && hitfall && gethitvar(fall.recover); && canrecover
trigger1 = stateno = [5080,5150]
value = 712
ignorehitpause = 1

[State -1, When To Ground Recover Roll Forwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = stateno = 5110 || stateno = 5150  
triggerall = alive          
triggerall = stateno != [710,712]       
trigger1 = backedgedist <= 40   
trigger1 = p2dist X = [-10,70] 
;trigger2 = p2dist X > 200                      
value = 710 

[State -1, When To Ground Recover Roll Backwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = stateno = 5110 || stateno = 5150  
triggerall = alive 
triggerall = stateno != [710,712]      
trigger1 = backedgedist != [-999,50]                
trigger1 = p2dist x = [0,68]
trigger1 = random <= 125                     
value = 711 

[State -1, When To Do Your Regular Old Recovery Faster]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = stateno = 5110 || stateno = 5150          
;triggerall = backedgedist >= 30 
triggerall = alive    
triggerall = stateno != [710,712]                
trigger1 = p2dist x = [71,999]
trigger1 = random <= 150             
trigger2 = p2dist x < -30 
trigger2 = random <= 150      
value = 5120

[State -1, When To Walk Forward]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
;triggerall = stateno != 20
triggerall = frontedgedist > 45
triggerall = fvar(1) = 0
triggerall = prevstateno != 52 
trigger1 = Ctrl 
trigger1 = p2dist X > (45 + (105 * enemy,movetype = A))
trigger1 = random <= 300
trigger1 = enemy,statetype != L
trigger2 = enemy,statetype = L
trigger2 = Ctrl 
trigger2 = p2dist X > 125
trigger2 = random <= 300
value = 21

[State -1, When To Run Forward]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = enemynear,movetype != A
triggerall = stateno != 100
triggerall = frontedgedist > 100
triggerall = stateno != 21 || stateno != 22
triggerall = fvar(1) = 0
triggerall = var(55) = 0
triggerall = !enemynear,ishelper
trigger1 = Ctrl 
trigger1 = p2dist X >= 115
trigger1 = random <= 10 + (290 * enemy,statetype = L)
trigger2 = Ctrl 
trigger2 = enemy,statetype = A
trigger2 = enemy,movetype = H
trigger2 = enemy,vel x > 3
trigger2 = enemy,pos y < -50
trigger2 = random <= 400
trigger3 = enemy,stateno = [120,155]
trigger3 = ctrl
trigger3 = random < (200 + (numhelper(1003) = 1) * 400) 
trigger4 = (numhelper(1003) = 1)
trigger4 = ctrl
trigger4 = random < 500
trigger4 = enemy,numproj = 0 
value = 100

[State -1, When to Specifically Jump]
Type = ChangeState
Value = 40000
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = frontedgedist > 50
triggerall = enemy,movetype != A
triggerall = fvar(1) = 0
trigger1 = enemy,StateType = A
trigger1 = enemy,movetype = H
trigger1 = p2dist X = [0,100]
trigger1 = p2dist y = [-150,-75]
trigger1 = enemy,vel y < 2
trigger1 = random < 50
trigger1 = Ctrl
trigger2 = enemy,StateType = A
trigger2 = enemy,movetype != H
trigger2 = p2dist X = [40,150]
trigger2 = random < 25
trigger2 = Ctrl
trigger2 = p2dist y = [-150,-75]
trigger3 = stateno = 200 || stateno = 440 || stateno = 220 || stateno = 230
trigger3 = moveguarded
trigger3 = enemy,stateno = 131 || enemy,stateno = [152,153]
trigger3 = Random <= 1000*ifelse((random <= 700),1,0) 
trigger4 = enemy,stateno = 131 || enemy,stateno = [152,153]
trigger4 = Ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 
trigger4 = random < 300
trigger5 = enemy,stateno = 131 || enemy,stateno = [152,153] 
trigger5 = random < 300
trigger5 = stateno = 1650 || stateno = 1670
trigger5 = animtime = 0

[State -1, When to AirDash Forwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2 
triggerall = statetype = A
triggerall = numexplod(100001) < 1 
triggerall = frontedgedist > 75
triggerall = enemy,stateno != [10000,10051] 
triggerall = fvar(1) = 0
triggerall = prevstateno != 45
triggerall = var(55) = 0
trigger1 = p2dist x = [150,400]
trigger1 = Random < 250
trigger1 = ctrl
trigger1 = time > 4
trigger1 = pos y < -60
trigger2 = enemy,movetype = H
trigger2 = p2dist x = [50,200]
trigger2 = random < 975
trigger2 = ctrl
trigger2 = time < 5
trigger2 = p2dist y = [-150,0]
trigger3 = backedgedist < 50
trigger3 = p2dist x = [0,75]
trigger3 = p2dist y = [100,200]
trigger3 = random < 100
trigger3 = ctrl
trigger4 = enemy,statetype = L
trigger4 = p2dist x = [225,300]
trigger4 = random < 200
trigger4 = ctrl
trigger4 = time < 5
trigger4 = pos y >= -60
trigger5 = p2dist x = [0,200]
trigger5 = enemy,statetype = A 
trigger5 = enemy,movetype != H
trigger5 = enemynear,vel x < -2
trigger5 = random < 75
trigger5 = ctrl
trigger5 = time > 4
trigger5 = pos y < -60
trigger6 = stateno = 120 || stateno = 132 || stateno = 140
trigger6 = p2dist x > 150
trigger6 = backedgedist < 80
trigger6 = pos y < -135
trigger6 = random < 800
trigger6 = !inguarddist
trigger7 = ctrl
trigger7 = enemy,statetype = L
trigger7 = enemy,stateno = [15000,15999] 
trigger7 = time > 4
trigger7 = pos y < -60
value = 102

[State -1, When to AirDash Backwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2 
triggerall = statetype = A
triggerall = numexplod(100001) < 1 
triggerall = backedgedist > 75 
triggerall = enemy,stateno != [10000,10053]
triggerall = ctrl
triggerall = enemy,movetype != H
triggerall = fvar(1) = 0
triggerall = prevstateno != 45
triggerall = var(55) = 0
trigger1 = p2dist x <= 0
trigger1 = facing != enemy,facing
trigger1 = enemy,statetype != A
trigger1 = random < 20
value = 103

[State -1, When to Blast Forwards in the Air]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2 
triggerall = statetype = A
triggerall = numexplod(100001) < 1 
triggerall = frontedgedist > 75
triggerall = enemy,stateno != [10000,10051] 
triggerall = fvar(1) = 0
triggerall = prevstateno != 45
triggerall = var(55) = 1
trigger1 = p2dist x = [150,400]
trigger1 = Random < 250
trigger1 = ctrl
trigger1 = time > 4
trigger1 = pos y < -60
trigger2 = enemy,movetype = H
trigger2 = p2dist x = [50,200]
trigger2 = random < 975
trigger2 = ctrl
trigger2 = time < 5
trigger2 = p2dist y = [-150,0]
trigger3 = backedgedist < 50
trigger3 = p2dist x = [0,75]
trigger3 = p2dist y = [100,200]
trigger3 = random < 100
trigger3 = ctrl
trigger4 = enemy,statetype = L
trigger4 = p2dist x = [225,300]
trigger4 = random < 200
trigger4 = ctrl
trigger4 = time < 5
trigger4 = pos y >= -60
trigger5 = p2dist x = [0,200]
trigger5 = enemy,statetype = A 
trigger5 = enemy,movetype != H
trigger5 = enemynear,vel x < -2
trigger5 = random < 75
trigger5 = ctrl
trigger5 = time > 4
trigger5 = pos y < -60
trigger6 = stateno = 120 || stateno = 132 || stateno = 140
trigger6 = p2dist x > 150
trigger6 = backedgedist < 80
trigger6 = pos y < -135
trigger6 = random < 800
trigger6 = !inguarddist
trigger7 = ctrl
trigger7 = enemy,statetype = L
trigger7 = enemy,stateno = [15000,15999] 
trigger7 = time > 4
trigger7 = pos y < -60
value = 111

[State -1, When to Blast Backwards in the Air]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2 
triggerall = statetype = A
triggerall = numexplod(100001) < 1 
triggerall = backedgedist > 75 
triggerall = enemy,stateno != [10000,10053]
triggerall = ctrl
triggerall = enemy,movetype != H
triggerall = fvar(1) = 0
triggerall = prevstateno != 45
triggerall = var(55) = 1
trigger1 = p2dist x <= 0
trigger1 = facing != enemy,facing
trigger1 = enemy,statetype != A
trigger1 = random < 20
value = 116

[State -1, When To Throw]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L 
triggerall = p2statetype != A                     
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120 
triggerall = enemynear,prevstateno != 5120  
triggerall = facing != enemy,facing
triggerall = prevstateno != [1650,1699]
triggerall = enemynear,stateno != [40,52]
triggerall = enemynear,stateno != [100,109]   
trigger1 = p2movetype != H
trigger1 = p2movetype != A                           
trigger1 = random <= 50  
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger1 = p2dist X = [0,80]  
trigger2 = enemy,moveguarded
trigger2 = gethitvar(slidetime) = 0 
trigger2 = !enemynear,ishelper   
trigger2 = enemy,vel x = [0,9] 
trigger2 = random <= 25 + ((palno = [111, 112]) * 775)
trigger2 = stateno != 3000 || stateno != 3010 || stateno != 3100
trigger2 = p2dist X = [0,80]
trigger3 = palno = [111, 112]
trigger3 = numexplod(80000) = 0
trigger3 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])
trigger3 = random < 850
trigger3 = fvar(1) = 0
trigger3 = p2dist X = [0,85]
trigger4 = stateno = 52
trigger4 = ctrl
trigger4 = enemy,stateno = [120,155]
trigger4 = random < 300
trigger4 = p2dist X = [0,80]
trigger5 = stateno = 52
trigger5 = random < 800
trigger5 = p2dist X = [0,80]
trigger5 = palno = [111, 112]
value = 800

[State -1, When To Air Throw]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
triggerall = p2statetype != L 
triggerall = p2statetype = A  
triggerall = p2movetype != H
triggerall = p2movetype != A   
triggerall = numexplod(80000) = 0  
triggerall = facing != enemy,facing                
trigger1 = p2dist X = [0,70+(enemy,vel x * 2)] 
trigger1 = p2dist Y = [-75,25-(enemy,vel y * 3)]                          
trigger1 = random <= 100 + ((palno = [111, 112]) * 600)
trigger1 = Ctrl || stateno = 102 || stateno = 103  
value = 850

[State -1, When To Walk Backwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = enemy,movetype != A
;triggerall = stateno != 20
triggerall = backedgedist > 75
triggerall = fvar(1) = 0
trigger1 = Ctrl 
trigger1 = p2dist X = [0,75]
;trigger1 = random <= 500
trigger1 = enemy,stateno = [5120,5210]
trigger1 = enemy,stateno != 5150
trigger2 = frontedgedist < 125
trigger2 = enemy,backedgedist < 50
trigger2 = stateno = 400 && animtime = 0 || stateno = 410 && animtime = 0
;trigger2 = enemy,movetype != H
trigger3 = Ctrl 
trigger3 = p2dist X = [0,75]
;trigger1 = random <= 500
trigger3 = enemy,stateno = [105100,105110]
trigger3 = enemy,stateno != 5150
trigger3 = frontedgedist < 125
trigger3 = enemy,backedgedist < 50
value = 22

;[State -1, When To Mirage Thruster In Place] Combo Move
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = statetype != A
;triggerall = fvar(1) = 0
;trigger1 = Ctrl 
;value = 1600

[State -1, When To Mirage Thruster Forwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = fvar(1) = 0
triggerall = backedgedist < 75
trigger1 = stateno = 1120 || stateno = 1300
trigger1 = moveguarded || movehit && enemy,movetype != H || anim = 1302 && enemy,movetype != H && animelemtime(4) >= 0 && animelemtime(11) <= 9 && palno = [111, 112] 
trigger1 = p2dist x < 100
trigger2 = stateno = 1100 || stateno = 1110 
trigger2 = moveguarded || movehit && enemy,movetype != H  
trigger2 = p2dist x < 100
trigger2 = animelemtime(6) >= 0 
value = 1610

[State -1, When To Mirage Thruster Backwards]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = fvar(1) = 0
triggerall = backedgedist > 75
trigger1 = stateno = 1120 || stateno = 1300 
trigger1 = moveguarded || movehit && enemy,movetype != H || anim = 1302 && enemy,movetype != H && animelemtime(4) >= 0 && animelemtime(11) <= 9 && palno = [111, 112] 
trigger1 = p2dist x < 125
trigger2 = stateno = 1100 || stateno = 1110 
trigger2 = moveguarded || movehit && enemy,movetype != H
trigger2 = p2dist x < 125
trigger2 = animelemtime(6) >= 0 
value = 1620

[State -1, When To Crush Trigger]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L     
triggerall = enemynear,movetype != A    
triggerall = p2dist y = [-100,0]
triggerall = p2dist X = [-5,90 + (35 * (palno = [111, 112]))]     
triggerall = power > 1245   
trigger1 = fvar(1) = 0                                   
trigger1 = random <= 50
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])
trigger1 = enemynear,stateno = [130,132]  
trigger1 = enemynear,vel x = 0 
trigger2 = stateno = 210 || stateno = 410 || stateno = 420 || stateno = 225
trigger2 = moveguarded
trigger2 = random < 100
trigger2 = p2dist X = [-5,72]  
value = 310

[State -1, When To 2X]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A) 
triggerall = enemy,statetype != A                        
triggerall = p2dist X = [0,90]  
triggerall = !inguarddist   
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120   
triggerall = enemynear,stateno != [40,52]  
triggerall = enemy,stateno != [50000,50103]  
triggerall = fvar(1) = 0                 
triggerall = var(41) < 1
trigger1 = p2statetype != A               
trigger1 = random <= 50 + ((enemy,statetype = L) * 850 * (frontedgedist > 80)) + (350 * (enemy,stateno = 130 || enemy,stateno = [150,151] )) 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = p2stateno = 5080 || p2stateno = 5081 || p2stateno = 5150 || p2stateno = [5100,5103] 
trigger2 = Ctrl || stateno = 5120 && time > 13        
trigger2 = random <= 900  
trigger2 = p2statetype != A 
trigger3 = enemy,stateno = 130 || enemy,stateno = [150,151]  
trigger3 = moveguarded
trigger3 = stateno = 200 
trigger3 = Random <= 1000*ifelse((random <= 500),1,0) 
trigger4 = stateno = 52
trigger4 = ctrl
trigger4 = enemy,movetype = H 
trigger4 = random < 500
trigger5 = stateno = 1650 || stateno = 1670
trigger5 = animtime = 0 
trigger5 = random < 500
trigger6 = stateno = 140 || stateno = [132,133] 
trigger6 = enemy,vel x = [-1,9] 
trigger6 = random <= 700 
value = 400 

[State -1, When To 2Y]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)   
triggerall = enemy,statetype != A  
triggerall = (enemynear,movetype != A) || palno = [111, 112]   
triggerall = enemy,statetype != L                 
triggerall = p2dist X = [-15,120]  
triggerall = !inguarddist || palno = [111, 112]
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120    
triggerall = enemynear,stateno != [40,52]  
triggerall = fvar(1) = 0                              
trigger1 = random <= 25 + (375 * (enemy,stateno = 130 || enemy,stateno = [150,151] )) 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])   
trigger2 = p2stateno = 5080 || p2stateno = 5081 || p2stateno = 5150 || p2stateno = [5100,5103] 
trigger2 = Ctrl || stateno = 5120 && time > 13         
trigger2 = enemy,stateno != 5120
trigger2 = random <= 200 
trigger2 = p2dist X = [75,125]
;trigger2 = enemynear,vel x = [-2,2]
;trigger2 = enemynear,vel y = [-1,2]
trigger3 = stateno = 400
trigger3 = movecontact
trigger4 = stateno = 52
trigger4 = ctrl
trigger4 = enemy,movetype = H 
;trigger4 = random < 900
trigger5 = stateno = 52
trigger5 = prevstateno = 50
trigger5 = enemy,movetype = H 
trigger5 = random < 900
trigger5 = enemy,statetype != A
trigger5 = ctrl
trigger6 = enemy,stateno = [50000,50103]
trigger6 = enemy,movetype = H 
trigger6 = ctrl || stateno = 5120 && time > 13 
trigger7 = enemy,stateno = 130 || enemy,stateno = [150,151]  
trigger7 = moveguarded
trigger7 = stateno = 200 || stateno = 400 || stateno = 210 && var(42) = 0
trigger7 = Random <= 1000*ifelse((random <= 500),1,0)
trigger7 = p2dist X = [-15,90]  
value = 410 

[State -1, When To 5X]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L    
triggerall = p2statetype != C  
triggerall = p2statetype != A
triggerall = enemynear,stateno != [5200,5210]       
triggerall = p2dist X = [-5,75-(5*enemy,movetype = H)] 
triggerall = p2dist y = [-85,0-(30*(enemy,statetype = A))]
triggerall = fvar(1) = 0
triggerall = !inguarddist                    
trigger1 = random <= 25; + ((enemy,statetype = A) * 450) 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])     
trigger2 = stateno = 140 || stateno = [130,131]   
trigger2 = enemy,vel x = [-1,9] 
trigger2 = random <= 700  
trigger3 = stateno = 1650 || stateno = 1670
trigger3 = animtime = 0 
value = 200  

[State -1, When To 5Y]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L     
triggerall = enemynear,stateno != [5200,5210]       
triggerall = p2dist X = [50,145-(5*enemy,movetype = H)] 
triggerall = p2dist y = [-75,15-(40*(enemy,statetype = A))]
triggerall = enemy,vel y = [-2,4]
triggerall = enemynear,stateno != [40,52]  
triggerall = fvar(1) = 0
triggerall = !inguarddist                    
trigger1 = random <= 25 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger1 = p2statetype != A   
trigger2 = stateno = 400 && movecontact && time > 11
trigger2 = var(21) = 1
trigger3 = stateno = 200 && movecontact && time > 14
;trigger3 = enemy,statetype != A
trigger4 = random <= 25 
trigger4 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger4 = p2statetype = A 
trigger4 = p2movetype = H
value = 210 

[State -1, When To Crusade Seraphim Low]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != A     
triggerall = p2statetype != L 
triggerall = (enemynear,movetype != A); * (palno != [111, 112])                       
;triggerall = enemynear,vel y = [-3,3]   
triggerall = enemynear,stateno != [5200,5210]   
triggerall = enemynear,stateno != [40,52]  
triggerall = fvar(1) = 0 
trigger1 = p2dist X = [125,210]                   
trigger1 = random <= 5
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = p2dist X = [-25,210] 
trigger2 = time
trigger2 = stateno = 52  
trigger2 = enemy,movetype = H
trigger2 = enemy,statetype != A  
trigger2 = ctrl 
trigger2 = enemy,stateno = 130 || enemy,stateno = [150,151] 
trigger3 = enemy,stateno = 130 || enemy,stateno = [150,151]  
trigger3 = moveguarded
trigger3 = stateno = 205 || stateno = 225 || stateno = 220 || stateno = 420
trigger3 = Random <= 900  
trigger4 = stateno = 52
trigger4 = ctrl
trigger4 = enemy,movetype = H || enemy,stateno = 130 || enemy,stateno = [150,151]  
trigger4 = random < 600
trigger4 = p2dist X = [0,210]
trigger5 = stateno = 210
trigger5 = movecontact > 1
trigger6 = stateno = 230 
trigger6 = movecontact > 1
trigger7 = numhelper(1003) = 1 || numhelper(1013) = 1 
trigger7 = enemy,stateno = 130 || enemy,stateno = [150,151]
trigger7 = p2dist X = [0,210]  
value = 1100

[State -1, When To Crusade Seraphim Mid]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L      
triggerall = (enemynear,movetype != A); * (palno != [111, 112])                       
triggerall = enemynear,vel y = [-3,9]   
triggerall = enemynear,stateno != [5200,5210]   
triggerall = enemynear,stateno != [40,52] 
triggerall = p2dist y = [-70,0] 
triggerall = fvar(1) = 0 
trigger1 = p2dist X = [65,225]                   
trigger1 = random <= 10
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = p2dist X = [-25,225] 
trigger2 = time
trigger2 = stateno = 52  
trigger2 = enemy,movetype = H
trigger2 = enemy,statetype != A  
trigger2 = ctrl 
trigger3 = numhelper(1003) = 1 || numhelper(1013) = 1 
trigger3 = enemy,movetype = H
trigger3 = p2dist X = [0,200]  
;trigger4 = prevstateno = [120,155]
;trigger4 = ctrl
;trigger4 = enemy,movetype = A
;trigger4 = random <= 200
;trigger4 = p2dist X = [150,225] 
trigger4 = enemy,stateno = 131 || enemy,stateno = [152,153]  
trigger4 = moveguarded
trigger4 = stateno = 205 || stateno = 225 || stateno = 220 || stateno = 420
trigger4 = Random <= 900 
trigger5 = p2dist x = [75,225]  
trigger5 = p2dist y = [-145,-75]                              
trigger5 = random <= 200 
trigger5 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger5 = enemy,vel y > 0
trigger6 = stateno = 205  
trigger6 = movecontact > 1
trigger7 = stateno = 400 || stateno = 410 || stateno = 420
trigger7 = enemy,statetype = A 
trigger7 = movecontact > 1
value = 1110

;[State -1, When To 6Y] You probably shouldn't.
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = (statetype != A)  
;triggerall = p2statetype != L            
;triggerall = fvar(1) = 0                  
;value = 215 

[State -1, When To 5Z]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L      
triggerall = (enemynear,movetype != A) * (palno != 112)     
triggerall = enemy,stateno != [130,131]                   
triggerall = enemynear,vel y = [-1,5]   
triggerall = fvar(1) = 0 
triggerall = p2dist X = [35,125] 
triggerall = var(55) = 0
triggerall = p2dist y = [-85,10-(55*enemy,statetype = A)]                     
trigger1 = random <= 20
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger1 = p2statetype != A 
trigger2 = stateno = 210 || stateno = 410 || stateno = 420
trigger2 = moveguarded   
trigger2 = p2dist X = [0,100]   
trigger3 = random <= 50 
trigger3 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger3 = p2statetype = A 
trigger3 = p2movetype = H 
value = 220

[State -1, When To 5Z GA]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L      
triggerall = (enemynear,movetype != A) * (palno != 112)     
triggerall = enemy,stateno != [130,131]                   
triggerall = enemynear,vel y = [-1,5]   
triggerall = fvar(1) = 0 
triggerall = p2dist X = [0,90] 
triggerall = var(55) = 1
triggerall = enemy,vel x = [-3,0]
trigger1 = p2dist y = [-85,10-(45*enemy,statetype = A)]                     
trigger1 = random <= 75
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = stateno = 210 || stateno = 410 || stateno = 420
trigger2 = moveguarded   
trigger2 = p2dist X = [0,70]  
trigger3 = stateno = 1650 || stateno = 1670
trigger3 = animtime = 0 
trigger4 = stateno = 140 || stateno = [130,131] 
trigger4 = enemy,vel x = [-1,9] 
trigger4 = random <= 700  
value = 230

[State -1, When To Sonic Sabre]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)          
triggerall = enemynear,movetype != A        
triggerall = enemy,vel y = [-3,3]   
triggerall = numhelper(1003) = 0   
triggerall = numhelper(1013) = 0   
triggerall = numhelper(1053) = 0  
triggerall = p2dist y = [-100,10]  
triggerall = enemy,numproj = 0 
triggerall = fvar(1) = 0     
triggerall = life > 350    
triggerall = var(55) = 0 
triggerall = prevstateno != [1000,1010] 
trigger1 = p2stateno = 5110 || p2stateno = 5150                               
trigger1 = random <= 100 
trigger1 = p2dist x >= 200
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = p2statetype != L                              
trigger2 = random <= 10 
trigger2 = p2dist x >= 200
trigger2 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])                             
trigger2 = palno != [111, 112]
value = 1000

[State -1, When To Sonic Sabre GA]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)          
triggerall = enemynear,movetype != A        
triggerall = enemy,vel y = [-3,3]   
triggerall = numhelper(1003) = 0   
triggerall = numhelper(1013) = 0   
triggerall = numhelper(1053) = 0  
triggerall = p2dist y = [-100,10]  
triggerall = enemy,numproj = 0 
triggerall = fvar(1) = 0     
triggerall = life > 350 
triggerall = var(55) = 1
triggerall = var(49) >= 6          
trigger1 = p2stateno = 5110 || p2stateno = 5150                                 
trigger1 = random <= 100 
trigger1 = p2dist x >= 200
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger2 = p2statetype != L                              
trigger2 = random <= 10 
trigger2 = p2dist x >= 200
trigger2 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])                               
trigger2 = palno != [111, 112]
value = 1010

[State -1, When To Aerial Sonic Sabre]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)      
triggerall = p2stateno != [5080,5150] 
triggerall = numhelper(1003) = 0   
triggerall = numhelper(1013) = 0   
triggerall = numhelper(1053) = 0                    
;triggerall = p2statetype != L     
triggerall = enemy,stateno != [120,155]  
triggerall = enemynear,movetype != A  
triggerall = pos y < -100  
triggerall = enemy,vel y = [-1,4]  
triggerall = var(55) = 0   
triggerall = fvar(1) = 0   
trigger1 = p2dist x = [125,225]  
trigger1 = p2dist y = [125,225]                              
trigger1 = random <= 30 
trigger1 = Ctrl
trigger1 = var(1) = 0
trigger1 = enemynear,vel x = [-1,3]      
value = 1050 

[State -1, When To 2Z]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L
triggerall = p2statetype != A       
triggerall = (enemynear,movetype != A) * (palno != 112)    
triggerall = enemy,stateno != [120,155]                   
triggerall = enemynear,vel x = [-3,3]   
triggerall = fvar(1) = 0 
triggerall = enemynear,stateno != [5200,5210] 
triggerall = enemynear,stateno != 5120    
triggerall = enemynear,stateno != [40,52]  
triggerall = var(55) = 0
trigger1 = p2dist X = [35,120] 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])                      
trigger1 = random <= 20 
value = 420

[State -1, When To 6Z]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L 
triggerall = p2statetype != A
triggerall = enemy,stateno != [130,131]                      
;triggerall = !inguarddist     
triggerall = (enemynear,movetype != A) * (palno != 112)   
triggerall = fvar(1) = 0   
triggerall = var(55) = 0                              
trigger1 = random <= 5
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])       
trigger1 = p2dist X = [100,190]
value = 225

[State -1, When To 6X]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)  
triggerall = p2statetype != L      
triggerall = p2statetype != A       
triggerall = p2dist X = [-5,95]     
triggerall = enemynear,stateno != [5200,5210]         
triggerall = (enemynear,movetype != A)    
triggerall = fvar(1) = 0    
trigger1 = random <= 10; + ((enemy,statetype = A) * 450) 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])                
value = 205

;[State -1, When To 6Z];Nope
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = (statetype != A)  
;triggerall = p2statetype != L 
;triggerall = enemy,stateno != [130,131]                      
;triggerall = !inguarddist     
;triggerall = (enemynear,movetype != A) * (palno != 112)   
;triggerall = fvar(1) = 0   
;triggerall = var(55) = 1                              
;trigger1 = random <= 5
;trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])       
;trigger1 = p2dist X = [100,155]
;trigger1 = p2dist y = [-145,0]
;value = 235

;[State -1, When To 3Z]
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = (statetype != A)                        
;triggerall = p2dist X = [-5,105]  
;triggerall = enemy,stateno != 131  
;triggerall = p2statetype != L 
;triggerall = p2statetype != A
;triggerall = (enemynear,movetype != A) * (palno != 112 )  
;triggerall = enemynear,stateno != [40,52]  
;triggerall = enemynear,stateno != [5200,5210]
;triggerall = fvar(1) = 0    
;triggerall = var(55) = 0             
;rigger1 = random <= 10 
;trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
;trigger1 = palno != 111 
;value = 430 

;[State -1, When To 2Z] Combo Move
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = (statetype != A)       
;triggerall = (enemynear,movetype != A) * (palno != 112)    
;triggerall = enemy,stateno != [120,155]                     
;triggerall = fvar(1) = 0 
;triggerall = enemy,stateno != [40,52]
;triggerall = var(55) = 1
;trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])                      
;trigger1 = random <= 20 
;value = 440

[State -1, When To 3Z]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype != A)                         
triggerall = enemy,stateno != 131 && enemy,stateno != [152,153] 
triggerall = p2statetype != L 
triggerall = p2statetype != A 
;triggerall = p2statetype != C
triggerall = (enemynear,movetype != A) 
triggerall = enemynear,stateno != [40,52]  
triggerall = enemynear,stateno != [5200,5210]
triggerall = fvar(1) = 0    
triggerall = var(55) = 1 
triggerall = enemy,numproj = 0            
trigger1 = random <= 10
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = 101 || stateno = 100 ||  stateno = 1600 && time > (28 - (5 * (palno = [111, 112]))) || stateno = 1610 && time > (32 - (9 * (palno = [111, 112]))) || stateno = 1620 && time > (34 - (7 * (palno = [111, 112]))) || stateno = 1650 && time > 24 && (palno = [111, 112]) || stateno = 1670 && time > 24 && (palno = [111, 112])  
trigger1 = p2dist x = [25,75]
value = 450 

[State -1, When To Jump in the Air]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
triggerall = fvar(1) = 0 
trigger1 = stateno = 610
trigger1 = var(19) < 2
trigger1 = movehit
trigger1 = var(55) = 0 || prevstateno = 600 || p2dist y < -25
trigger1 = p2dist y < 40
trigger2 = stateno = 630
trigger2 = var(19) < 2
trigger2 = movehit
trigger2 = var(55) = 1
trigger2 = p2dist y < 15
trigger3 = stateno = 600
trigger3 = var(19) < 2
trigger3 = movehit
trigger3 = p2dist y < 0
trigger3 = pos y < -60
value = 45

[State -1, When To j.X]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
triggerall = p2statetype != L 
triggerall = enemynear,stateno != [5200,5210]   
;triggerall = p2statetype != A                        
triggerall = fvar(1) = 0 
;triggerall = !inguarddist  
;triggerall = enemy,vel x = [-2,2]
triggerall = pos y <= -60 || prevstateno = 111 || prevstateno = 110 || prevstateno = 41
trigger1 = p2dist X = [-10,80+(vel x * 9)-(enemy,vel x * 9)]
trigger1 = p2dist y = [-55,25+(vel y * 9)-(enemy,vel y * 9)]                             
trigger1 = random <= 600 + ((prevstateno = 111) * 250) - ((prevstateno = 110) * 300)   
trigger1 = ctrl 
trigger1 = vel x > -2
trigger1 = enemy,movetype != H   
trigger2 = prevstateno = 102 
trigger2 = random <= 800
trigger2 = ctrl
trigger2 = time > 13 
trigger2 = p2dist X = [0,90] 
trigger2 = p2dist y = [-35,45]                 
value = 600 

[State -1, When To j.Y]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
triggerall = p2statetype != L 
triggerall = enemynear,stateno != [5200,5210]   
;triggerall = p2statetype != A                       
triggerall = p2dist X = [-15,80+(vel x * 9)-(enemy,vel x * 9)] 
triggerall = !inguarddist  
;triggerall = enemy,vel x = [-2,2] 
triggerall = (enemynear,movetype != A) 
triggerall = fvar(1) = 0 
triggerall = pos y <= -60   
trigger1 = p2dist y = [-55,25 +(vel y * 5)-(enemy,vel y * 5)]                             
trigger1 = random <= 700    
trigger1 = ctrl 
trigger1 = vel x > -2
trigger1 = enemy,movetype != H
trigger2 = stateno = 102 
trigger2 = random <= 700  
trigger2 = pos y < -60 
trigger2 = p2dist y = [-55,25 +(vel y * 5)-(enemy,vel y * 5)] 
trigger2 = time > 2 
trigger3 = prevstateno = 45
trigger3 = stateno = 50
trigger3 = enemy,movetype = H
trigger4 = stateno = 600 && movehit                       
value = 610 

[State -1, When To j.Z]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
;triggerall = p2statetype != L                       
triggerall = p2dist X = [-5,88+(vel x * 9)-(enemy,vel x * 9)]
triggerall = p2dist y = [-125+(vel y * 7)-(enemy,vel y * 7),105+(vel y * 6)-(enemy,vel y * 6)]  
;triggerall = !inguarddist     
triggerall = vel x > -1      
triggerall = vel y > -1        
triggerall = fvar(1) = 0 
triggerall = var(55) = 0
triggerall = pos y <= -100
;trigger1 = (enemynear,movetype != A) * (palno != 112)                           
trigger1 = random <= 50 + ((prevstateno = 102) * 100)  
trigger1 = ctrl     
trigger1 = prevstateno != 41
trigger2 = stateno = 610 && movecontact && prevstateno = 50 
trigger2 = !inguarddist
trigger2 = p2dist y = [-125,-75]
trigger3 = stateno = 102 
trigger3 = random <= 800
trigger3 = !inguarddist
trigger3 = ctrl
;trigger3 = time > 3
trigger4 = stateno = 50
trigger4 = frontedgedist < 100
trigger4 = enemy,statetype = A
trigger4 = ctrl
trigger4 = random < 300
trigger4 = (enemynear,movetype != A) * ((palno != 112)  )
trigger5 = stateno = 50
trigger5 = fvar(15) = [34,40]
trigger5 = random <= 900
value = 620 

[State -1, When To j.Z GA]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
;triggerall = p2statetype != L                       
triggerall = p2dist X = [-75,75+(vel x * 5)-(enemy,vel x * 5) + ((prevstateno = 110) * 100)]
;triggerall = !inguarddist     
;triggerall = vel x > -1          
triggerall = var(55) = 1
triggerall = fvar(1) = 0 
;trigger1 = (enemynear,movetype != A) * (palno != 112)                           
trigger1 = random <= 250 + ((prevstateno = 111) * 750 * (time < 9))
trigger1 = ctrl     
trigger1 = pos y < -120
trigger1 = prevstateno != 110 && prevstateno != 41 && prevstateno != [120,155]
trigger1 = p2dist y = [-45+(vel y * 9)-(enemy,vel y * 9),65+(vel y * 7)-(enemy,vel y * 7)]  
trigger2 = stateno = 610 && movecontact
;trigger2 = pos y < (-135 + (40 * (vel y < -2)))
trigger2 = !inguarddist
trigger2 = p2dist y = [-25+(vel y * 9)-(enemy,vel y * 9),45+(vel y * 7)-(enemy,vel y * 7)] 
trigger3 = prevstateno = 110
trigger3 = time = [0,2]
trigger3 = random <= 750
trigger4 = stateno = 50
trigger4 = fvar(15) = [35,40]
trigger4 = random <= 900
value = 630 

[State -1, When To Noir Edge]
type = ChangeState
triggerall = var(59) = 1
triggerall = roundstate = 2
triggerall = (statetype = A)  
triggerall = p2statetype != L                       
triggerall = p2dist X = [-5,125+(vel x * 6)-(enemy,vel x * 6)] 
;triggerall = !inguarddist             
triggerall = fvar(1) = 0 
trigger1 = (enemynear,movetype != A) * (palno != 112)                           
trigger1 = random <= 50 + ((enemy,vel y > 0) * 200)
trigger1 = ctrl     
trigger1 = enemy,stateno = 131 || enemy,stateno = [152,153]
trigger1 = p2dist y = [-75,25] 
trigger2 = stateno = 610 && movecontact
trigger2 = !inguarddist
trigger2 = var(55) = 0 || var(55) = 1 && p2dist y = [-25,50] 
trigger3 = stateno = 620 && movecontact
trigger3 = !inguarddist
trigger3 = p2dist y = [-125,-25]  
trigger4 = stateno = 630 && movecontact
trigger4 = !inguarddist
trigger4 = p2dist y = [-30,50] 
trigger4 = pos y < -60 
trigger5 = enemy,stateno = 131 || enemy,stateno = [152,153]
trigger5 = Random <= 1000*ifelse((random <= 900),1,0) 
trigger5 = pos y > -60
trigger5 = ctrl
value = 1500 

;[State -1, When To Aerial Sonic Sabre GA];Don't
;type = ChangeState
;triggerall = var(59) = 1
;triggerall = roundstate = 2
;triggerall = (statetype = A)      
;triggerall = p2stateno != [5080,5150]                    
;triggerall = p2statetype != L     
;triggerall = enemy,stateno != [120,155]  
;triggerall = enemynear,movetype != A  
;triggerall = pos y < -100  
;triggerall = enemy,vel y = [-1,4]      
;trigger1 = p2dist x = [125,225]  
;trigger1 = p2dist y = [125,225]                              
;trigger1 = random <= 25 
;trigger1 = Ctrl
;trigger1 = var(1) = 0
;trigger1 = enemynear,vel x = [-1,3]                               
;value = 1060

;===========================================================================
;---------------------------------------------------------------------------
[State -1, Extra Air Jump]
type = ChangeState
value = 45
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = prevstateno != [102,103]
triggerall = var(19) = 1
triggerall = stateno != 45
triggerall = stateno != 2420
triggerall = command = "holdup"
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = stateno = 50
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 610 && movecontact
;trigger4 = stateno = 620 && movecontact
trigger4 = stateno = 630 && movecontact

;---------------------------------------------------------------------------
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno != 100
triggerall = command = "FF"
triggerall = var(55) != 1
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Blast Fwd
[State -1, Blast Fwd]
type = ChangeState
value = 110
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno != 110
triggerall = command = "FF"
triggerall = var(55) = 1
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Blast Fwd in the Air
[State -1, Blast Fwd]
type = ChangeState
value = 111
triggerall = var(59) != 1
triggerall = numexplod(100001) < 2 
triggerall = !AIlevel
triggerall = var(19) != 2
triggerall = var(55) = 1
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl 
trigger2 = var(18) < 5
trigger2 = command = "fwd"; || numhelper(99999) = 1 && helper(99999), fvar(39)
trigger2 = command != "holdfwd"
trigger2 = ctrl 
trigger2 = statetype = A

;---------------------------------------------------------------------------
;Blast Back
[State -1, Blast Back]
type = ChangeState
value = 115
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno != 115
triggerall = command = "BB"
triggerall = var(55) = 1
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Blast Back in the Air
[State -1, Blast Back]
type = ChangeState
value = 116
triggerall = var(59) != 1
triggerall = numexplod(100001) < 2 
triggerall = !AIlevel
triggerall = var(19) != 2
triggerall = var(55) = 1
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl 
trigger2 = var(18) < 5
trigger2 = command = "back"; || numhelper(99999) = 1 && helper(99999), fvar(39)
trigger2 = command != "holdback"
trigger2 = ctrl 
trigger2 = statetype = A

;===========================================================================
;---------------------------------------------------------------------------
;Hop Forwards
[State -1, Run Fwd]
type = ChangeState
value = 102
triggerall = var(59) != 1
triggerall = numexplod(100001) < 1 
triggerall = !AIlevel
triggerall = var(19) != 2
triggerall = stateno != 2420
triggerall = var(55) != 1
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl 
trigger2 = var(18) < 5
trigger2 = command = "fwd"; || numhelper(99999) = 1 && helper(99999), fvar(39)
trigger2 = command != "holdfwd"
trigger2 = ctrl 
trigger2 = statetype = A

;---------------------------------------------------------------------------
;Hop Backwards In The Air
[State -1, Run Back]
type = ChangeState
value = 103
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = command != "QCB_c"
triggerall = var(19) != 2
triggerall = var(55) != 1
trigger1 = numexplod(100001) < 1 
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl 
trigger2 = var(18) < 5
trigger2 = command = "back"; || numhelper(99999) = 1 && helper(99999), fvar(38)
trigger2 = command != "holdback"
trigger2 = ctrl 
trigger2 = statetype = A
trigger2 = numexplod(100001) < 1 

;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = command != "QCB_c"
triggerall = command = "BB"
triggerall = var(55) != 1
trigger1 = statetype = S
trigger1 = ctrl

;===========================================================================
;---------------------------------------------------------------------------
;5X
[State -1, 5X]
type = ChangeState
value = 200
triggerall = numhelper(99999) = 1 && helper(99999), fvar(20) || command = "x"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y" 
triggerall = command != "x+y+z" 
triggerall = command != "QCB_x"
triggerall = command != "QCF_x"
triggerall = var(59) != 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact || stateno = 200 && time > 8
trigger2 = var(40) < 2
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger5 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger6 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger7 = stateno = 1650 || stateno = 1670
trigger7 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;6X
[State -1, 6X]
type = ChangeState
value = 205
triggerall = numhelper(99999) = 1 && helper(99999), fvar(20) || command = "x"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y" 
triggerall = command != "x+y+z" 
triggerall = command != "QCB_x"
triggerall = command != "QCF_x"
triggerall = var(59) != 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger7 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger8 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger9 = stateno = 1650 || stateno = 1670
trigger9 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;5Y
[State -1, 5Y]
type = ChangeState
value = 210
triggerall = numhelper(99999) = 1 && helper(99999), fvar(21) || command = "y"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y" 
triggerall = command != "x+y+z" 
triggerall = command != "QCF_y"
triggerall = command != "QCB_y"
triggerall = command != "upper_y"
triggerall = command != "QCB_y"
triggerall = var(59) != 1
triggerall = !AIlevel
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact 
trigger4 = stateno = 410 && movecontact && var(42) = 0
trigger5 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger6 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger7 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger8 = stateno = 1650 || stateno = 1670
trigger8 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;6Y
[State -1, 6Y]
type = ChangeState
value = 215
triggerall = numhelper(99999) = 1 && helper(99999), fvar(21) || command = "y"
triggerall = command != "holddown"
triggerall = command != "x+y" 
triggerall = command != "x+y+z" 
triggerall = command != "QCF_y"
triggerall = command != "upper_y"
triggerall = command != "QCB_y"
triggerall = var(59) != 1
triggerall = command = "holdfwd"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 420 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger6 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger7 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger8 = stateno = 1650 || stateno = 1670
trigger8 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;5Z
[State -1, 5Z]
type = ChangeState
value = 220
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
triggerall = var(59) != 1
triggerall = var(55) != 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 420 && movecontact && var(43) = 0
trigger7 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger8 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger9 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger10 = stateno = 1650 || stateno = 1670
trigger10 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;6Z
[State -1, 6Z]
type = ChangeState
value = 225
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
triggerall = var(59) != 1
triggerall = var(55) != 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 420 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 220 && movecontact
trigger6 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger7 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger8 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger9 = stateno = 1650 || stateno = 1670
trigger9 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;5Z GA
[State -1, 5Z]
type = ChangeState
value = 230
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
triggerall = var(59) != 1
triggerall = var(55) = 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger7 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger8 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger9 = stateno = 1650 || stateno = 1670
trigger9 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;6Z GA
[State -1, 6Z GA]
type = ChangeState
value = 235
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = command != "Astral Heat: Judge of Destiny"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 420 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 220 && movecontact
trigger6 = stateno = 410 && movecontact
trigger7 = stateno = 400 && movecontact
trigger8 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger9 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger10 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger11 = stateno = 1650 || stateno = 1670
trigger11 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Counter Assault
[State -1, Counter Assault]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
;triggerall = stateno != [810,812]  
;triggerall = stateno = 5110 || stateno = 5150 
triggerall = power > (499 - (250 *( palno = [111, 112])))
triggerall = command != "b+c"
triggerall = numhelper(99999) = 1 && helper(99999), fvar(24)  || command = "b" 
triggerall = command = "holdfwd"
trigger1 = hitshakeover || !hitshakeover
trigger1 = stateno = [150,153]             
value = 300

;---------------------------------------------------------------------------
;Crush Trigger
[State -1, Crush Trigger]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
;triggerall = stateno != [810,812]  
;triggerall = stateno = 5110 || stateno = 5150 
triggerall = power > 1245
triggerall = numhelper(99999) = 1 && helper(99999), fvar(24) || command = "b"
triggerall = command != "b+c"
triggerall = command != "holdfwd"
triggerall = command != "holdback"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13  
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 220 && movecontact
trigger7 = stateno = 420 && movecontact
trigger8 = stateno = 430 && movecontact
trigger9 = stateno = 205 && movecontact
trigger10 = stateno = 225 && movecontact
trigger11 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger12 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger13 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger14 = stateno = 1650 || stateno = 1670
trigger14 = time > 24 && palno = [111, 112]
value = 310

;---------------------------------------------------------------------------
;2X
[State -1, 2X]
type = ChangeState
value = 400
triggerall = numhelper(99999) = 1 && helper(99999), fvar(20) || command = "x"
triggerall = command = "holddown"
triggerall = var(59) != 1
triggerall = command != "x+y+z" 
triggerall = command != "QCB_x"
triggerall = command != "QCF_x"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 400 && movecontact || stateno = 400 && time > 10
trigger2 = var(41) < 1
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger5 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger6 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger7 = stateno = 1650 || stateno = 1670
trigger7 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;2Y
[State -1, 2Y]
type = ChangeState
value = 410
triggerall = numhelper(99999) = 1 && helper(99999), fvar(21) || command = "y"
triggerall = command = "holddown"
triggerall = var(59) != 1
triggerall = command != "x+y+z" 
triggerall = command != "QCF_y"
triggerall = command != "upper_y"
triggerall = command != "QCB_y"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact && var(42) = 0
trigger5 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger6 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger7 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger8 = stateno = 1650 || stateno = 1670
trigger8 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;2Z
[State -1, 2Z]
type = ChangeState
value = 420
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command = "holddown"
triggerall = command != "holdfwd"
triggerall = var(59) != 1
triggerall = var(55) != 1
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 220 && movecontact && var(43) = 0
trigger7 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger8 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger9 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger10 = stateno = 1650 || stateno = 1670
trigger10 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;3Z
[State -1, 3Z]
type = ChangeState
value = 430
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command = "holddown"
triggerall = command = "holdfwd"
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
triggerall = var(59) != 1
triggerall = var(55) != 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 220 && movecontact
trigger7 = stateno = 420 && movecontact
trigger8 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger9 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger10 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger11 = stateno = 1650 || stateno = 1670
trigger11 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;2Z GA
[State -1, 2Z]
type = ChangeState
value = 440
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command = "holddown"
triggerall = command != "holdfwd"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 230 && movecontact 
trigger7 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger8 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger9 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger10 = stateno = 1650 || stateno = 1670
trigger10 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;3Z GA
[State -1, 3Z]
type = ChangeState
value = 450
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command = "holddown"
triggerall = command = "holdfwd"
triggerall = command != "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "QCB_z"
triggerall = command != "Astral Heat: Judge of Destiny"
triggerall = var(59) != 1
triggerall = var(55) = 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 440 && movecontact
trigger8 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger9 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger10 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger11 = stateno = 1650 || stateno = 1670
trigger11 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;5A - Gain Arts Activate
[State -1, 5A - Gain Arts Activate]
type = ChangeState
value = 500
triggerall = numhelper(99999) = 1 && helper(99999), fvar(23) || command = "a"
triggerall = command != "QCB_a"
triggerall = command != "QCF_a"
triggerall = command != "holddown"
triggerall = var(59) != 1
triggerall = var(55) = 0
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 220 && movecontact
trigger7 = stateno = 420 && movecontact
trigger8 = stateno = 205 && movecontact 
trigger9 = stateno = 430 && movecontact
trigger10 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger10 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger11 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]

;---------------------------------------------------------------------------
;5A - Gain Arts Deactivate
[State -1, 5A - Gain Arts Deactivate]
type = ChangeState
value = 501
triggerall = numhelper(99999) = 1 && helper(99999), fvar(23) || command = "a"
triggerall = command != "QCB_a"
triggerall = command != "QCF_a"
triggerall = command != "Distortion: Slaver Trans-Am"
triggerall = command != "holddown"
triggerall = var(59) != 1
triggerall = var(55) = 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 230 && movecontact
trigger7 = stateno = 440 && movecontact
trigger8 = stateno = 205 && movecontact 
trigger9 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger10 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger11 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger12 = stateno = 1650 || stateno = 1670
trigger12 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;2A - Gain Arts Activate
[State -1, 2A - Gain Arts Activate]
type = ChangeState
value = 510
triggerall = numhelper(99999) = 1 && helper(99999), fvar(23) || command = "a"
triggerall = command != "QCB_a"
triggerall = command != "QCF_a"
triggerall = command = "holddown"
triggerall = var(59) != 1
triggerall = var(55) = 0
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 220 && movecontact
trigger7 = stateno = 420 && movecontact
trigger8 = stateno = 205 && movecontact 
trigger9 = stateno = 430 && movecontact
trigger10 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger11 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger12 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]

;---------------------------------------------------------------------------
;2A - Gain Arts Deactivate
[State -1, 2A - Gain Arts Deactivate]
type = ChangeState
value = 511
triggerall = numhelper(99999) = 1 && helper(99999), fvar(23) || command = "a"
triggerall = command != "QCB_a"
triggerall = command != "QCF_a"
triggerall = command != "Distortion: Slaver Trans-Am"
triggerall = command = "holddown"
triggerall = var(59) != 1
triggerall = var(55) = 1
trigger1 = statetype != A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 230 && movecontact
trigger7 = stateno = 440 && movecontact
trigger8 = stateno = 205 && movecontact 
trigger9 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger10 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger11 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger12 = stateno = 1650 || stateno = 1670
trigger12 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;j.A - Gain Arts Activate
[State -1, j.A - Gain Arts Activate]
type = ChangeState
value = 520
triggerall = numhelper(99999) = 1 && helper(99999), fvar(23) || command = "a"
triggerall = command != "QCB_a"
triggerall = command != "QCF_a"
triggerall = var(59) != 1
triggerall = var(55) = 0
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 1660 || stateno = 1680
trigger5 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;j.A - Gain Arts Deactivate
[State -1, j.A - Gain Arts Deactivate]
type = ChangeState
value = 521
triggerall = numhelper(99999) = 1 && helper(99999), fvar(23) || command = "a"
triggerall = command != "QCB_a"
triggerall = command != "QCF_a"
triggerall = var(59) != 1
triggerall = var(55) = 1
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 1660 || stateno = 1680
trigger4 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;j.X
[State -1, j.X]
type = ChangeState
value = 600
triggerall = numhelper(99999) = 1 && helper(99999), fvar(20) || command = "x"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_x"
triggerall = var(59) != 1
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact || stateno = 600 && time > 9
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 1660 || stateno = 1680
trigger4 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;j.Y
[State -1, j.Y]
type = ChangeState
value = 610
triggerall = numhelper(99999) = 1 && helper(99999), fvar(21) || command = "y"
triggerall = command != "x+y+z" 
triggerall = var(59) != 1
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 1660 || stateno = 1680
trigger3 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;j.Z
[State -1, j.Z]
type = ChangeState
value = 620
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = var(55) != 1
triggerall = var(59) != 1
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 1660 || stateno = 1680
trigger4 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;j.Z GA
[State -1, j.Z GA]
type = ChangeState
value = 630
triggerall = numhelper(99999) = 1 && helper(99999), fvar(22) || command = "z"
triggerall = command != "x+y+z" 
triggerall = command != "QCF_z"
triggerall = var(55) = 1
triggerall = var(59) != 1
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 1660 || stateno = 1680
trigger4 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Throw
[State -1, 3Z]
type = ChangeState
value = 800
triggerall = numhelper(99999) = 1 && helper(99999), fvar(25) || command = "c"
triggerall = command != "b+c"
triggerall = var(59) != 1
triggerall = !AIlevel
trigger1 = statetype != A || stateno = 2420 && pos y > -1
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 400 && movecontact 
trigger4 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger5 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger6 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger7 = stateno = 1650 || stateno = 1670
trigger7 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Air Throw
[State -1, 3Z]
type = ChangeState
value = 850
triggerall = numhelper(99999) = 1 && helper(99999), fvar(25) || command = "c"
triggerall = command != "b+c"
triggerall = var(59) != 1
triggerall = !AIlevel
trigger1 = statetype = A
trigger1 = ctrl 
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 1660 || stateno = 1680
trigger3 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Distortion: Justice Phorizer
[State -1, Distortion: Justice Phorizer]
type = ChangeState
value = 3000
triggerall = command = "Distortion: Justice Phorizer"
triggerall = var(59) != 1
triggerall = power > 2495
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 805 && time > 27
trigger15 = stateno = 806 && time > 39
trigger16 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger17 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger18 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Distortion: Slaver Trans-Am
[State -1, Distortion: Slaver Trans-Am]
type = ChangeState
value = 3100
triggerall = command = "Distortion: Slaver Trans-Am"
triggerall = var(59) != 1
triggerall = power > 2495
triggerall = var(55) = (1 - (1 * (palno = [111, 112])))
triggerall = var(49) >= (4 - (4 * (palno = [111, 112])))
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 805 && time > 27
trigger15 = stateno = 806 && time > 39
trigger16 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger17 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger18 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
[State -1, Astral Heat: Judge of Destiny]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive       
triggerall = command = "Astral Heat: Judge of Destiny"
triggerall = power > 4995
triggerall = var(57) != 1
triggerall = var(54) = 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 805 && time > 27
trigger15 = stateno = 806 && time > 39
trigger16 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger17 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger18 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]
value = 4000

;---------------------------------------------------------------------------
;Sonic Saber
[State -1, Sonic Saber]
type = ChangeState
value = 1000
triggerall = command = "QCF_x"
triggerall = command != "upper_x"
triggerall = var(59) != 1
triggerall = numhelper(1003) = 0
triggerall = numhelper(1013) = 0
triggerall = numhelper(1053) = 0
;triggerall = numhelper(1063) = 0
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger15 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger16 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger17 = stateno = 805 && time > 27
trigger18 = stateno = 806 && time > 39
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Sonic Saber GA
[State -1, Sonic Saber GA]
type = ChangeState
value = 1010
triggerall = command = "QCF_a"
triggerall = var(59) != 1
triggerall = numhelper(1003) = 0
triggerall = numhelper(1013) = 0
triggerall = numhelper(1053) = 0
;triggerall = numhelper(1063) = 0
triggerall = var(55) = 1
triggerall = var(49) > (1 - (1 * (palno = [111, 112])))
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger15 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger16 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger17 = stateno = 805 && time > 27
trigger18 = stateno = 806 && time > 39
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Aerial Sonic Saber
[State -1,  Aerial Sonic Saber]
type = ChangeState
value = 1050
triggerall = command = "QCF_x"
triggerall = var(59) != 1
triggerall = numhelper(1003) = 0
triggerall = numhelper(1013) = 0
triggerall = numhelper(1053) = 0
;triggerall = numhelper(1063) = 0
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 630 && movecontact
trigger6 = stateno = 1660 || stateno = 1680
trigger6 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Aerial Sonic Saber GA
[State -1,  Aerial Sonic Saber GA]
type = ChangeState
value = 1060
triggerall = command = "QCF_a"
triggerall = var(59) != 1
triggerall = numhelper(1003) = 0
triggerall = numhelper(1013) = 0
triggerall = numhelper(1053) = 0
triggerall = var(55) = 1
triggerall = var(49) > (1 - (1 * (palno = [111, 112])))
;triggerall = numhelper(1063) = 0
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 630 && movecontact
trigger6 = stateno = 1660 || stateno = 1680
trigger6 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Crusade Seraphim - Y (Low)
[State -1, Crusade Seraphim - Y]
type = ChangeState
value = 1100
triggerall = command = "QCF_y"
triggerall = command != "upper_y"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger15 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger16 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger17 = stateno = 805 && time > 27
trigger18 = stateno = 806 && time > 39
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Crusade Seraphim - B (Mid)
[State -1, Crusade Seraphim - B]
type = ChangeState
value = 1110
triggerall = command = "QCF_z"
triggerall = command != "upper_z"
triggerall = command != "Distortion: Justice Phorizer"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger15 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger16 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger17 = stateno = 805 && time > 27
trigger18 = stateno = 806 && time > 39
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Crusade Seraphim - A (Upper)
[State -1, Crusade Seraphim - A]
type = ChangeState
value = 1120
triggerall = command = "upper_y"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger15 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger16 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger17 = stateno = 805 && time > 27
trigger18 = stateno = 806 && time > 39
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Valkyrie Astraea
[State -1, Valkyrie Astraea]
type = ChangeState
value = 1200
triggerall = command = "a"
triggerall = command = "holdfwd"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
triggerall = numexplod(90000) = 0
trigger1 = stateno = 1100 && animelemtime(1) >= 0 && animelemtime(5) <= 9 
trigger2 = stateno = 1110 && animelemtime(1) >= 0 && animelemtime(5) <= 9
trigger3 = stateno = 1400 && anim = 1401 && animelemtime(4) >= 0

;---------------------------------------------------------------------------
;Valkyrie Astraea OD
[State -1, Valkyrie Astraea OD]
type = ChangeState
value = 1210
triggerall = command = "a"
triggerall = command = "holdfwd"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
triggerall = numexplod(90000) = 1
trigger1 = stateno = 1100 && animelemtime(1) >= 0 && animelemtime(5) <= 9 
trigger2 = stateno = 1110 && animelemtime(1) >= 0 && animelemtime(5) <= 9
trigger3 = stateno = 1400 && anim = 1401 && animelemtime(4) >= 0

;---------------------------------------------------------------------------
;Aegis Blade
[State -1, Aegis Blade]
type = ChangeState
value = 1300
triggerall = command = "upper_z"
triggerall = command != "Distortion: Justice Phorizer"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1600 && time > 28 || stateno = 1600 && time > 23 && palno = [111, 112]
trigger15 = stateno = 1610 && time > 32 || stateno = 1610 && time > 23 && palno = [111, 112]
trigger16 = stateno = 1620 && time > 34 || stateno = 1620 && time > 27 && palno = [111, 112]
trigger17 = stateno = 805 && time > 27
trigger18 = stateno = 806 && time > 39
trigger19 = stateno = 1650 || stateno = 1670
trigger19 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Strike Fall
[State -1, Strike Fall]
type = ChangeState
value = 1400
triggerall = command = "a"
triggerall = command != "QCB_a"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
trigger1 = stateno = 1120 && movehit && animelemtime(1) >= 0 && animelemtime(5) <= 9
trigger2 = stateno = 1300 && movehit && animelemtime(1) >= 0 && animelemtime(7) <= 9 
trigger3 = stateno = 1500 && movehit && animelemtime(1) >= 0 && animelemtime(5) <= 9 

;---------------------------------------------------------------------------
;Noir Edge
[State -1,  Noir Edge]
type = ChangeState
value = 1500
triggerall = command = "QCF_z"
triggerall = var(59) != 1
trigger1 = statetype = A
trigger1 = ctrl || stateno = 5120 && time > 13 || stateno = [100,101]
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 630 && movecontact
trigger6 = stateno = 1660 || stateno = 1680
trigger6 = time > 24 && palno = [111, 112]

;---------------------------------------------------------------------------
;Mirage Thruster - In Place
[State -1, Mirage Thruster - In Place]
type = ChangeState
value = 1600
triggerall = command = "QCB_x"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1100 && movecontact 
trigger15 = stateno = 1110 && movecontact 
trigger16 = stateno = 1120 && movecontact
trigger17 = stateno = 1300 && movecontact || anim = 1302 && animelemtime(4) >= 0 && animelemtime(11) <= 9 && palno = [111, 112] 
trigger18 = stateno = 805 && time > 27
trigger19 = stateno = 806 && time > 39
trigger20 = stateno = 1200 && movecontact && time < 24
trigger21 = stateno = 1210 && movecontact && time < 42

;---------------------------------------------------------------------------
;Mirage Thruster - Forward
[State -1, Mirage Thruster - Forward]
type = ChangeState
value = 1610
triggerall = command = "QCB_y"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1100 && movecontact 
trigger15 = stateno = 1110 && movecontact 
trigger16 = stateno = 1120 && movecontact
trigger17 = stateno = 1300 && movecontact || anim = 1302 && animelemtime(4) >= 0 && animelemtime(11) <= 9 && palno = [111, 112] 
trigger18 = stateno = 805 && time > 27
trigger19 = stateno = 806 && time > 39
trigger20 = stateno = 1200 && movecontact && time < 24
trigger21 = stateno = 1210 && movecontact && time < 42

;---------------------------------------------------------------------------
;Mirage Thruster - Backward
[State -1, Mirage Thruster - Backward]
type = ChangeState
value = 1620
triggerall = command = "QCB_z"
triggerall = var(59) != 1
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1100 && movecontact 
trigger15 = stateno = 1110 && movecontact 
trigger16 = stateno = 1120 && movecontact
trigger17 = stateno = 1300 && movecontact || anim = 1302 && animelemtime(4) >= 0 && animelemtime(11) <= 9 && palno = [111, 112] 
trigger18 = stateno = 805 && time > 27
trigger19 = stateno = 806 && time > 39
trigger20 = stateno = 1200 && movecontact && time < 24
trigger21 = stateno = 1210 && movecontact && time < 42

;---------------------------------------------------------------------------
;Mirage Thruster GA - Ground to Ground
[State -1, Mirage Thruster - Ground to Ground]
type = ChangeState
value = 1650
triggerall = command = "QCB_a"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger1 = enemy,pos y > -120 
trigger2 = stateno = 200 && movecontact 
trigger3 = stateno = 205 && movecontact 
trigger4 = stateno = 210 && movecontact 
trigger5 = stateno = 220 && movecontact 
trigger6 = stateno = 225 && movecontact 
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 400 && movecontact 
trigger9 = stateno = 410 && movecontact 
trigger10 = stateno = 420 && movecontact 
trigger11 = stateno = 430 && movecontact 
trigger12 = stateno = 440 && movecontact 
trigger13 = stateno = 450 && movehit || stateno = 450 && movecontact && palno = [111, 112]
trigger14 = stateno = 1100 && movehit 
trigger15 = stateno = 1110 && movehit 
trigger16 = stateno = 1100 && numexplod(90000) = 1 && anim = 1110 && animelemtime(2) >= 0 && animelemtime(6) <= 6
trigger17 = stateno = 1110 && numexplod(90000) = 1 && anim = 1120 && animelemtime(2) >= 0 && animelemtime(6) <= 6
trigger18 = stateno = 3000 && animelemtime(27) >= 0 && animelemtime(35) <= 6
trigger19 = stateno = 1120 && numexplod(90000) = 1 && anim = 1130 && animelemtime(3) >= 0 && animelemtime(7) <= 6
trigger20 = stateno = 1300 && numexplod(90000) = 1 && anim = 1302 && animelemtime(2) >= 0 && animelemtime(11) <= 6
trigger21 = stateno = 1000 && time = [19,30]
trigger22 = stateno = 1010 && time = [16,33]
trigger23 = stateno = 805 && time > 27
trigger24 = stateno = 806 && time > 39
trigger25 = stateno = 1200 && movehit && time < 24
trigger26 = stateno = 1210 && movecontact && time < 42

;---------------------------------------------------------------------------
;Mirage Thruster GA - Ground to Air
[State -1, Mirage Thruster - Ground to Air]
type = ChangeState
value = 1660
triggerall = command = "QCB_a"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
trigger1 = statetype != A 
trigger1 = ctrl || stateno = 5120 && time > 13 
;trigger1 = enemy,statetype = A
trigger1 = enemy,pos y < -120
trigger2 = stateno = 1120 && movehit 
trigger3 = stateno = 1300 && movehit 
trigger4 = stateno = 1120 && numexplod(90000) = 1 && anim = 1130 && animelemtime(3) >= 0 && animelemtime(7) <= 6
trigger5 = stateno = 1300 && numexplod(90000) = 1 && anim = 1302 && animelemtime(2) >= 0 && animelemtime(11) <= 6
trigger6 = stateno = 1000 && time = [19,30]
trigger7 = stateno = 1010 && time = [16,33]
trigger8 = stateno = 1200 && movehit && time < 24
trigger9 = stateno = 1210 && movecontact && time < 42

;---------------------------------------------------------------------------
;Mirage Thruster GA - Air to Ground
[State -1, Mirage Thruster - Air to Ground]
type = ChangeState
value = 1670
triggerall = command = "QCB_a"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
trigger1 = statetype = A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger1 = enemy,pos y > -120 
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact  
trigger4 = stateno = 630 && movecontact 
trigger5 = stateno = 1050 && time > 15
trigger6 = stateno = 1060 && time > 19
;trigger5 = stateno = 1600 && movecontact 

;---------------------------------------------------------------------------
;Mirage Thruster GA - Air to Air
[State -1, Mirage Thruster - Air to Air]
type = ChangeState
value = 1680
triggerall = command = "QCB_a"
triggerall = var(59) != 1
triggerall = var(55) = 1
triggerall = var(49) > 0
trigger1 = statetype = A 
trigger1 = ctrl || stateno = 5120 && time > 13 
trigger1 = enemy,pos y < -120 
trigger2 = stateno = 600 && movecontact 
trigger3 = stateno = 610 && movecontact  
trigger4 = stateno = 630 && movecontact 
trigger5 = stateno = 1500 && movecontact 
trigger6 = stateno = 1050 && time > 15
trigger7 = stateno = 1060 && time > 19

;---------------------------------------------------------------------------
[State -1, Super Jump]
type = ChangeState
value = 41
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = command = "super_jump" 
trigger1 = statetype != A && ctrl
trigger2 = stateno = 100
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 440 && movehit
trigger5 = stateno = 220 && movehit
trigger6 = stateno = 230 && movecontact
;trigger3 = stateno = 215 && movecontact
;trigger4 = stateno = 200 && movecontact && time > 14

;---------------------------------------------------------------------------
[State -1, Extra Jump Controls]
type = ChangeState
value = 40
triggerall = command = "holdup"
triggerall = command != "super_jump" 
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = prevstateno != [102,103]
trigger1 = stateno = 100
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 440 && movehit
trigger4 = stateno = 220 && movehit
trigger5 = stateno = 230 && movecontact
;trigger2 = stateno = 215 && movecontact
;trigger3 = stateno = 200 && movecontact && time > 14
;trigger4 = stateno = 50 && var(19) < 2

;---------------------------------------------------------------------------
[State -1, Barrier]
type = ChangeState
value = 120
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno != [120,155]
;triggerall = numhelper(6901) = 0
triggerall = command = "holdback"
triggerall = command = "hold_b"
trigger1 = ctrl || stateno = 5120 && time > 13
trigger2 = stateno = 101

;---------------------------------------------------------------------------
[State -1, Burst]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
;triggerall = stateno != [810,812]  
;triggerall = stateno = 5110 || stateno = 5150 
triggerall = var(58) >= 10000
triggerall = command = "b+c"   
triggerall = numexplod(10010) = 0
trigger1 = !hitshakeover
trigger1 = movetype = H                
value = 700

;---------------------------------------------------------------------------
[State -1, Rapid Cancel Ground]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
triggerall = power > 2495
triggerall = command = "x+y+z"    
trigger1 = stateno = 300 && movecontact 
trigger2 = stateno = 310 && movecontact
trigger3 = stateno = 200 && movecontact 
trigger4 = stateno = 205 && movecontact
trigger5 = stateno = 210 && movecontact 
trigger6 = stateno = 215 && movecontact
trigger7 = stateno = 220 && movecontact  
trigger8 = stateno = 225 && movecontact 
trigger9 = stateno = 400 && movecontact 
trigger10 = stateno = 410 && movecontact 
trigger11 = stateno = 420 && movecontact
trigger12 = stateno = 430 && movecontact 
trigger13 = stateno = 440 && movecontact 
trigger14 = stateno = 805 && movecontact || stateno = 805 && animelemtime(1) >= 0 && animelemtime(7) <= 9 && anim = 802
trigger15 = stateno = 806 && movecontact || stateno = 806 && animelemtime(1) >= 0 && animelemtime(11) <= 9 && anim = 803
trigger16 = stateno = 855 && movecontact && anim = 853 && pos y >= 0
trigger17 = stateno = 1000 
trigger17 = helper(1003),movecontact
trigger18 = stateno = 1010 
trigger18 = helper(1013),movecontact
trigger19 = stateno = 1020 
trigger19 = helper(1023),movecontact
trigger20 = stateno = 1100 && movecontact
trigger21 = stateno = 1110 && movecontact
trigger22 = stateno = 1120 && movecontact
trigger23 = stateno = 1200 && movecontact
trigger24 = stateno = 1300 && movecontact
trigger25 = stateno = 1400 && movecontact && pos y >= 0
trigger26 = stateno = 3010 && movecontact
trigger27 = stateno = 450 && movecontact
trigger28 = stateno = 3000 && movecontact
trigger29 = stateno = 1210 && movecontact
value = 750

;---------------------------------------------------------------------------
[State -1, Rapid Cancel Aerial]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
triggerall = power > 2495
triggerall = command = "x+y+z"      
trigger1 = stateno = 600 && movecontact
trigger2 = stateno = 610 && movecontact
trigger3 = stateno = 620 && movecontact
trigger4 = stateno = 630 && movecontact 
trigger5 = stateno = 1400 && statetype = S && movecontact 
trigger6 = stateno = 1500 && movecontact
trigger7 = stateno = 855 && movecontact && anim = 853 && pos y < 0
trigger8 = stateno = 1050
trigger8 = helper(1053),movecontact
trigger9 = stateno = 1060
trigger9 = helper(1013),movecontact
value = 760

;---------------------------------------------------------------------------
[State -1, Overdrive]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
triggerall = var(58) >= 10000
triggerall = command = "b+c"   
triggerall = numhelper(12000) = 0
trigger1 = ctrl 
trigger2 = stateno = [120,155]     
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 205 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 220 && movecontact
trigger7 = stateno = 225 && movecontact
trigger8 = stateno = 230 && movecontact
trigger9 = stateno = 400 && movecontact 
trigger10 = stateno = 410 && movecontact 
trigger11 = stateno = 420 && movecontact
trigger12 = stateno = 430 && movecontact 
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact 
trigger15 = stateno = 600 && movecontact
trigger16 = stateno = 610 && movecontact 
trigger17 = stateno = 620 && movecontact
trigger18 = stateno = 630 && movecontact 
trigger19 = stateno = 805 && movecontact
trigger20 = stateno = 806 && movecontact
value = 900

;---------------------------------------------------------------------------
[State -1, Ground Recover Roll Forwards]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive          
triggerall = stateno != 5120 || stateno != [710,712] 
triggerall = stateno = 5110 || stateno = 5150 
trigger1 = command = "c"
trigger1 = command = "holdfwd"   
trigger2 = command = "x" || command = "y" || command = "z"   
trigger2 = command = "holdfwd"                  
value = 710 

;---------------------------------------------------------------------------
[State -1, Ground Recover Roll Backwards]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno = 5110 || stateno = 5150  
triggerall = alive 
triggerall = stateno != 5120 || stateno != [710,712]  
trigger1 = command = "c"
trigger1 = command = "holdback"  
trigger2 = command = "x" || command = "y" || command = "z"
trigger2 = command = "holdback"                         
value = 711

;---------------------------------------------------------------------------
[State -1, Ground Recover Roll On Point - Neutral Tech]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno = 5110 || stateno = 5150  
triggerall = alive 
triggerall = stateno != 5120 || stateno != [710,712] 
trigger1 = command = "c"
trigger1 = command != "holddown"   
trigger1 = command != "holdfwd"  
trigger1 = command != "holdback" 
trigger2 = command = "x" || command = "y" || command = "z"    
trigger2 = command != "holddown"   
trigger2 = command != "holdfwd"   
trigger2 = command != "holdback"             
value = 712

;---------------------------------------------------------------------------
[State -1, Recover Roll Right Before The Ground - Emergency Tech]
type = changestate
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = alive && hitfall && gethitvar(fall.recover) && canrecover
triggerall = command = "x" || command = "y" || command = "z" 
trigger1 = stateno = [5080,5120]     
value = 712
ignorehitpause = 1

;---------------------------------------------------------------------------
[State -1, Ground Recover Roll On Point - Quick Tech]
type = ChangeState
triggerall = var(59) != 1
triggerall = !AIlevel
triggerall = stateno = 5110 || stateno = 5150  
triggerall = alive 
triggerall = stateno != 5120 || stateno != [810,812]   
trigger1 = command = "c"
trigger1 = command = "holddown"   
trigger1 = command != "holdfwd"   
trigger2 = command = "x" || command = "y" || command = "z"    
trigger2 = command = "holddown"   
trigger2 = command != "holdfwd"                   
value = 5120

;---------------------------------------------------------------------------
[State -1, I Shall Taunt You]
type = ChangeState
value = 2
triggerall = command = "start"
triggerall = var(59) != 1
triggerall = !AIlevel
trigger1 = statetype != A
trigger1 = ctrl