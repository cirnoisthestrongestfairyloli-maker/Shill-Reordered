;#region cvs2_buffer_dec.vns
;==============================================================================;
;Command Buffering File for: Alex (Capcom VS. SNK 2)                           ;
;Original system for Capcom VS. SNK: Collision Course                          ;
;by Vans                                                                       ;
;Modifications by Jesuszilla for Capcom VS. SNK 2.                             ;
;==============================================================================;
;Introduction:
;This is the 9-tick / 2-tick based command buffering system. Coded to be Capcom
;compliant following Capcom vs. SNK 2 as a guide.
;
;The helper is capable of providing buffering as well as PERFECT reversedz
;commands in addition to negative edge checking for command var iables.
;
;Any and all editions should be done in the BUFFER DEFINITION section.
;
;Unless you plan to modify the whole system, do not touch the numbers in the
;varsets, ever.
;
;Try to keep a list of the variables used as well as the respective commands,
;just to keep some sort of order.
;
;In addition, try to follow this list as much as possible to avoid problems:
;Basic and system commands   = var(0)  - var(8) (RESERVED.)
;Special move type commands  = var(10) - var(29)
;Multiple button commands    = var(30) - var(39) (RESERVED.)
;Super move type commands    = var(40) - var(49)
;Double-tap                  = var(54) - var(56)
;Free commands               = var(57) - var(59)


[Statedef 10371]
anim = 1998
ctrl = 0

[State 10371, NO TURN BEHAVIOR.]
type = AssertSpecial
trigger1 = 1
flag = invisible ;Just in case.
ignorehitpause = 1

[State 10371, BindToRoot]
type = BindToRoot
trigger1 = 1
time = 1
pos = -Const(size.ground.back),Const(size.mid.pos.y)
ignorehitpause = 1

[State 10371, P]
type = DisplayToClipboard
trigger1 = 1
text = "X %d  -X = %d | Y = %d  -Y = %d | Z = %d  -Z = %d"
params = var(0),var(7),var(1),var(8),var(2),var(9)
ignorehitpause = 1
[State 10371, K]
type = null;DisplayToClipboard
trigger1 = 1
text = "A %d  -A = %d | B = %d  -B = %d | C = %d  -C = %d"
params = var(3),var(10),var(4),var(11),var(5),var(12)
ignorehitpause = 1

[State 10371, AM I WORKING ?]
type = null;DisplayToClipboard
trigger1 = 1
text = "U = %d  D = %d  F = %d   B = %d\n"
params = var(6),var(7),var(8),var(9)
ignorehitpause = 1
[State 10371, AM I WORKING ?]
type = null;AppendToClipboard
trigger1 = 1
text = "\n             -F = %d  -B = %d Var(51) = %d"
params = var(10),var(11),var(51)
ignorehitpause = 1

[State 10371, AM I WORKING ?]
type = null;AppendToClipboard
trigger1 = 1
text = "DD = %d  FF = %d  BB = %d  POW = %d"
params = var(54),var(55),var(56),var(28)
ignorehitpause = 1

[State 10371, DOES THE DAMN THING WORK]
type = null;AppendToClipboard
trigger1 = 1
text = "K: LM: %d  LH: %d  MH: %d"
params = var(33),var(34),var(35)
ignorehitpause = 1

[State 10371, DOES THE DAMN THING WORK]
type = null;DisplayToClipboard
trigger1 = 1
text = "RLS_DIR = %d, CDBDFDBU: %d, BT = %d, CF,B = %d, Special = %d"
params = var(5), var(41), var(26), var(30), var(59)
ignorehitpause = 1

[State 10371, DOES THE DAMN THING WORK]
type = null;DisplayToClipboard
trigger1 = 1
text = "CD = %d, SUPUH = %d\nSpecial = %d"
params = var(25), var(42), var(59) ; var(26), var(30), var(59)
ignorehitpause = 1

[State 10371, Spell Overdrive Charge];Bypasses charge motion's hold requirement during Spell Overdrive
type = VarSet
trigger1 = 1
fvar(30) = cond((root,var(52)=2 && root,var(57)>0),1,0)

;----------------------------[BUFFER DECREASE]---------------------------------;
; The button and cardinal direction buffers are special in that they do not use
; normal integer subtraction for each buffer. That is because it would make the
; code ugly and unreadable. Thus, it uses bitwise shifting through division due
; to M.U.G.E.N's lack of bitwise shift operators.
;
; Think of each button and direction as an enumeration flag. When initializing
; (when a button is first pressed), it initializes the most significant bits.
; The buffer decreases by shifting the entire array down to the next size of
; bits. There are 7 buttons, so 7 bits are used. Therefore, up to 4 ticks of
; button buffering can be stored in one var in this architecture. Directions
; only require 4 bits because there are only 4 directions. Therefore, the
; direction arrays can store up to 8 ticks of buffering.
;
; In either case, however, the Capcom vs. SNK 2 buffering system used here only
; uses 2 ticks of buffering.
;
; Suppose a user presses LP and LK at the same time. The basic bit array in this
; structure would look as follows:
;
; 0010001
;
; Going from least significant bit (the rightmost bit) to the most significant
; bit (the leftmost bit), the bits that are filled for LP and LK are the 1st
; and 5th bits, respectively.
;
; So for the buffering system defined in this file, the variable would actually
; look as follows for the first tick. Recall that M.U.G.E.N int variables are
; 32 bits:
;
; 00000000000000000000100010000000
;
; The next tick, this array of 7 bits would be shifted down to the next 7 bits.
; In M.U.G.E.N, this is accomplished by dividing the number by 128. Thus, the
; bits in the variable would look as follows on the second tick:
;
; 00000000000000000000000000010001
;
;
; This algorithm is the same for every variable used for buffering. However,
; each variable used in this system serves a specific purpose:
;
; Var(0) - Used to signify button presses.
; Var(1) - Used to signify button holds.
; Var(2) - Used to signify button releases.
; Var(3) - Used to signify direction presses.
; Var(4) - Used to signify direction holds.
; Var(5) - Used to signify direction releases.
;
; A command for Var(0) or Var(3) is like a raw button, such as x or F. Similarly,
; Var(1) and Var(4) can be used for hold behavior, like /x or /F. Finally, Var(2)
; and Var(5) are used for release behavior, like ~x or ~F. These are all
; necessary in order to overcome M.U.G.E.N's limitations to provide a more solid
; command system.
;
; If you don't understand this explanation, that is OK. CNS may be your first,
; or only, computer language, and this system is built upon years of expertise
; in computer science. You can read up on bitwise operations here. I hope these
; links survive time!
;
; English:
; http://mugenguild.com/forum/topics/bitwise-variables-demystified-137076.0.html
; https://en.wikipedia.org/wiki/Bitwise_operation
;
; ???:
; https://ja.wikipedia.org/wiki/%E3%83%93%E3%83%83%E3%83%88%E6%BC%94%E7%AE%97
;
;--------------------------------[BUTTONS]-------------------------------------;
;BUTTON:
;var(0) = PRESS
;var(1) = HOLD
;var(2) = RELEASE
;Final tick (pattern repeats going up, can store 4 ticks):
; LP    = 0x01
; MP    = 0x02
; HP    = 0x04
; Start = 0x08
; LK    = 0x10
; MK    = 0x20
; HK    = 0x40

[State -4, Hold Dec]
type = Null
triggerall = ishelper(10371)
trigger1 = root,hitpausetime = 0
trigger1 = var(1)
trigger1 = e||var(1) := var(1)/128
ignorehitpause = 1

[State -4, Press Dec]
type = Null
triggerall = ishelper(10371)
trigger1 = root,hitpausetime = 0
trigger1 = var(0)
trigger1 = e||var(0) := var(0)/128
ignorehitpause = 1

[State -4, Negative Edge Dec]
type = Null
triggerall = ishelper(10371)
trigger1 = root,hitpausetime = 0
trigger1 = var(2)
trigger1 = e||var(2) := var(2)/128
ignorehitpause = 1

;---------------------------------[DIRECTIONS]---------------------------------;
;DIRECTIONAL:
;var(3) = PRESS
;var(4) = HOLD
;var(5) = RELEASE
;Final tick (pattern repeats going up, can store 8 ticks):
; Up      = 0x01
; Down    = 0x02
; Back    = 0x04
; Forward = 0x08

[State -4, Hold Dec]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = var(4)
trigger1 = e||var(4) := var(4)/16
ignorehitpause = 1

[State -4, Press Dec]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = var(3)
trigger1 = e||var(3) := var(3)/16
ignorehitpause = 1

[State -4, Negative Edge Dec]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = var(5)
trigger1 = e||var(5) := var(5)/16
ignorehitpause = 1

;DIRECTIONAL:
;var(54) = DD
;var(55) = FF
;var(56) = BB
;var(57) = UU
;var(58) = DDD

[State -4, DDD Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(58) > 9 + (2**4))) ||  (var(58) <= 9 + (2**4))
trigger1 = (var(58)&15)
trigger1 = e||var(58) := (var(58)^(var(58)&15) | ((var(58)&15) - 1))
ignorehitpause = 1
[State -4, DD Dec]
type = Null
triggerall = ishelper(10371)
triggerall = cond(root,name != "Kanako_RP",((root,hitpausetime = 0 && (var(54) > 9 + (2**4))) || (var(54) <= 9 + (2**4))),1)
trigger1 = (var(54)&15)
trigger1 = e||var(54) := (var(54)^(var(54)&15) | ((var(54)&15) - 1))
ignorehitpause = 1
[State -4, UU Dec]
type = Null
triggerall = ishelper(10371)
triggerall = cond(root,name != "Kanako_RP",((root,hitpausetime = 0 && (var(57) > 9 + (2**4))) || (var(57) <= 9 + (2**4))),1)
trigger1 = (var(57)&15)
trigger1 = e||var(57) := (var(57)^(var(57)&15) | ((var(57)&15) - 1))
ignorehitpause = 1
[State -4, FF Dec]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(55)&15)
trigger1 = e||var(55) := (var(55)^(var(55)&15) | ((var(55)&15) - 1))
ignorehitpause = 1
[State -4, BB Dec]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(56)&15)
trigger1 = e||var(56) := (var(56)^(var(56)&15) | ((var(56)&15) - 1))
ignorehitpause = 1

;------------------------------[MULTIPLE BUTTONS]------------------------------;
;DOUBLE BUTTON:
;var(30) = LP+MP
;var(31) = LP+HP
;var(32) = MP+HP
;var(33) = LK+LP
;var(34) = LK+MP
;var(35) = LK+HP
;var(36) = LP+MP+HP

[State -4, LP+MP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(30)
trigger1 = e||var(30) := var(30) -1
ignorehitpause = 1
[State -4, LP+HP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(31)
trigger1 = e||var(31) := var(31) -1
ignorehitpause = 1
[State -4, MP+HP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(32)
trigger1 = e||var(32) := var(32) -1
ignorehitpause = 1

[State -4, LK+LP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(33)
trigger1 = e||var(33) := var(33) -1
ignorehitpause = 1
[State -4, LK+MP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(34)
trigger1 = e||var(34) := var(34) -1
ignorehitpause = 1
[State -4, LK+HP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(35)
trigger1 = e||var(35) := var(35) -1
ignorehitpause = 1

[State -4, LP+MP+HP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(36)
trigger1 = e||var(36) := var(36) -1
ignorehitpause = 1
[State -4, Hold LP+MP+HP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = var(37)
trigger1 = e||var(37) := var(37) -1
ignorehitpause = 1

;----------------------------------[COMMANDS]----------------------------------;
;[REGULAR ~ 10371]
;var(20)  = QCF
;var(21)  = QCB
;var(22)  = DP
;var(23)  = RDP
;var(24)  = HCB
;var(25)  = HCF
;var(26)  = RQCB
;var(27)  = RQCF
;var(40)  = QCFx2
;var(41)  = QCBx2
;var(42)  = HCFx2
;var(43)  = HCBx2
;Lie you bitch
;var(44)  = SGS
;var(45)  = SGS
;You too Koa
;var(46)  = QCF,QCB
;var(47)  = QCB,QCF
;
;[CHARGE ~ 10372]
;var(20)  = [B]F
;var(21)  = [F]B
;var(22)  = [D]U
;var(40)  = [B]FBF
;var(41)  = [F]BFB
;var(42)  = Delta
;var(43)  = Delta (Alt)
;var(44)  = DeltaR
;var(45)  = DeltaR (Alt)
;
;[360/720 ~ 10373]
;var(20)-var(27)  = 360
;var(40)-var(47)  = 720


;------------------- RESET BUFFER ON COMMAND SUCCESS --------------------------;
[State -4, Buffer Reset] ;Regular
type = Null
triggerall = ishelper(10371)
triggerall = root,time <= 1
trigger1 = (root,stateno = [200,799]) && (((root,stateno = [400,599]) && (root,stateno%10 = 0)) || (root,stateno%10 = 5) || (root,stateno%10 = 7)) ;Crouching and Command Normals
trigger1 = e||var(20) := 0
trigger1 = e||var(21) := 0
trigger1 = e||var(22) := 0
trigger1 = e||var(23) := 0
trigger1 = e||var(24) := 0
trigger1 = e||var(25) := 0
trigger1 = e||var(26) := 0
trigger1 = e||var(27) := 0
trigger1 = e||var(28) := 0
trigger1 = e||var(29) := 0
trigger1 = e||var(30) := 0
trigger1 = e||var(31) := 0
trigger1 = e||var(32) := 0
trigger1 = e||var(33) := 0
trigger1 = e||var(34) := 0
trigger1 = e||var(35) := 0
trigger1 = e||var(36) := 0
trigger1 = e||var(37) := 0
trigger1 = e||var(38) := 0
trigger1 = e||var(39) := 0
trigger1 = e||var(40) := 0
trigger1 = e||var(41) := 0
trigger1 = e||var(42) := 0
trigger1 = e||var(43) := 0
trigger1 = e||var(46) := 0
trigger1 = e||var(47) := 0
trigger1 = e||var(48) := 0
trigger1 = e||var(49) := 0
ignorehitpause = 1

[State -4, Buffer Reset] ;Charge
type = Null
triggerall = ishelper(10372)
triggerall = root,time <= 1
trigger1 = (root,stateno = [200,799]) && (((root,stateno = [400,599]) && (root,stateno%10 = 0)) || (root,stateno%10 = 5) || (root,stateno%10 = 7)) ;Crouching and Command Normals
trigger1 = e||var(20) := 0
trigger1 = e||var(21) := 0
trigger1 = e||var(22) := 0
trigger1 = e||var(40) := 0
trigger1 = e||var(41) := 0
trigger1 = e||var(42) := 0
trigger1 = e||var(43) := 0
trigger1 = e||var(44) := 0
trigger1 = e||var(45) := 0
ignorehitpause = 1

[State -4, Buffer Reset] ;360/720
type = Null
triggerall = ishelper(10373)
triggerall = root,time <= 1
trigger1 = (root,stateno = [200,799]) && (((root,stateno = [400,599]) && (stateno%10 = 0)) || (root,stateno%10 = 5) || (root,stateno%10 = 7)) ;Crouching and Command Normals
trigger1 = e||var(20) := 0
trigger1 = e||var(21) := 0
trigger1 = e||var(22) := 0
trigger1 = e||var(23) := 0
trigger1 = e||var(24) := 0
trigger1 = e||var(25) := 0
trigger1 = e||var(26) := 0
trigger1 = e||var(27) := 0
trigger1 = e||var(40) := 0
trigger1 = e||var(41) := 0
trigger1 = e||var(42) := 0
trigger1 = e||var(43) := 0
trigger1 = e||var(44) := 0
trigger1 = e||var(45) := 0
trigger1 = e||var(46) := 0
trigger1 = e||var(47) := 0
ignorehitpause = 1

;-----------------[SUPERS ~ REGULAR]-----------------
[State -4, SGS Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = (var(44)&15)
trigger1 = e||var(44) := (var(44)^(var(44)&15) | ((var(44)&15) - 1))
ignorehitpause = 1

[State -4, SGSB Dec]
type = Null
triggerall = ishelper(10371)
triggerall = root,hitpausetime = 0
trigger1 = (var(45)&15)
trigger1 = e||var(45) := (var(45)^(var(45)&15) | ((var(45)&15) - 1))
ignorehitpause = 1

[State -4, QCF,QCB Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(46) > 9 + (2**4))) || (var(46) <= 9 + (2**4))
trigger1 = (var(46)&15)
trigger1 = e||var(46) := (var(46)^(var(46)&15) | ((var(46)&15) - 1))
ignorehitpause = 1

[State -4, QCB,QCF Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(47) > 9 + (2**4))) || (var(47) <= 9 + (2**4))
trigger1 = (var(47)&15)
trigger1 = e||var(47) := (var(47)^(var(47)&15) | ((var(47)&15) - 1))
ignorehitpause = 1

[State -4, QCFx2 Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(40) > 9 + (2**4))) || (var(40) <= 9 + (2**4))
trigger1 = (var(40)&15)
trigger1 = e||var(40) := (var(40)^(var(40)&15) | ((var(40)&15) - 1))
ignorehitpause = 1

[State -4, QCBx2 Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(41) > 9 + (2**4))) || (var(41) <= 9 + (2**4))
trigger1 = (var(41)&15)
trigger1 = e||var(41) := (var(41)^(var(41)&15) | ((var(41)&15) - 1))
ignorehitpause = 1

[State -4, HCFx2 Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(42) > 9 + (2**4))) || (var(42) <= 9 + (2**4))
trigger1 = (var(42)&15)
trigger1 = e||var(42) := (var(42)^(var(42)&15) | ((var(42)&15) - 1))
ignorehitpause = 1

[State -4, HCBx2 Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(43) > 9 + (2**4))) || (var(43) <= 9 + (2**4))
trigger1 = (var(43)&15)
trigger1 = e||var(43) := (var(43)^(var(43)&15) | ((var(43)&15) - 1))
ignorehitpause = 1

;------------------[SUPERS ~ CHARGE]-----------------
[State -4, Delta Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(42) > 9 + (2**4))) || (var(42) <= 9 + (2**4))
trigger1 = (var(42)&15)
trigger1 = e||var(42) := (var(42)^(var(42)&15) | ((var(42)&15) - 1))
ignorehitpause = 1

[State -4, Delta Alt Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(43) > 9 + (2**4))) || (var(43) <= 9 + (2**4))
trigger1 = (var(43)&15)
trigger1 = e||var(43) := (var(43)^(var(43)&15) | ((var(43)&15) - 1))
ignorehitpause = 1

[State -4, DeltaR Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(44) > 9 + (2**4))) || (var(44) <= 9 + (2**4))
trigger1 = (var(44)&15)
trigger1 = e||var(44) := (var(44)^(var(44)&15) | ((var(44)&15) - 1))
ignorehitpause = 1

[State -4, DeltaR Alt Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(45) > 9 + (2**4))) || (var(45) <= 9 + (2**4))
trigger1 = (var(45)&15)
trigger1 = e||var(45) := (var(45)^(var(45)&15) | ((var(45)&15) - 1))
ignorehitpause = 1

[State -4, CB,F,B,F Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(40) > 9 + (2**4))) || (var(40) <= 9 + (2**4))
trigger1 = (var(40)&15)
trigger1 = e||var(40) := (var(40)^(var(40)&15) | ((var(40)&15) - 1))
ignorehitpause = 1

[State -4, CF,B,F,B Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(41) > 9 + (2**4))) || (var(41) <= 9 + (2**4))
trigger1 = (var(41)&15)
trigger1 = e||var(41) := (var(41)^(var(41)&15) | ((var(41)&15) - 1))
ignorehitpause = 1

;-----------------[SUPERS ~ 360/720]-----------------
[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(40) > 9 + (2**4))) ||  (var(40) <= 9 + (2**4))
trigger1 = (var(40)&15)
trigger1 = e||var(40) := (var(40)^(var(40)&15) | ((var(40)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(41) > 9 + (2**4))) ||  (var(41) <= 9 + (2**4))
trigger1 = (var(41)&15)
trigger1 = e||var(41) := (var(41)^(var(41)&15) | ((var(41)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(42) > 9 + (2**4))) ||  (var(42) <= 9 + (2**4))
trigger1 = (var(42)&15)
trigger1 = e||var(42) := (var(42)^(var(42)&15) | ((var(42)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(43) > 9 + (2**4))) ||  (var(43) <= 9 + (2**4))
trigger1 = (var(43)&15)
trigger1 = e||var(43) := (var(43)^(var(43)&15) | ((var(43)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(44) > 9 + (2**4))) ||  (var(44) <= 9 + (2**4))
trigger1 = (var(44)&15)
trigger1 = e||var(44) := (var(44)^(var(44)&15) | ((var(44)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(45) > 9 + (2**4))) ||  (var(45) <= 9 + (2**4))
trigger1 = (var(45)&15)
trigger1 = e||var(45) := (var(45)^(var(45)&15) | ((var(45)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(46) > 9 + (2**4))) ||  (var(46) <= 9 + (2**4))
trigger1 = (var(46)&15)
trigger1 = e||var(46) := (var(46)^(var(46)&15) | ((var(46)&15) - 1))
ignorehitpause = 1

[State -4, 720 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(47) > 9 + (2**4))) ||  (var(47) <= 9 + (2**4))
trigger1 = (var(47)&15)
trigger1 = e||var(47) := (var(47)^(var(47)&15) | ((var(47)&15) - 1))
ignorehitpause = 1

;----------------[SPECIALS ~ REGULAR]----------------
[State -4, DP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(22) > 6 + (2**4))) || (var(22) <= 6 + (2**4))
trigger1 = (var(22)&15)
trigger1 = e||var(22) := (var(22)^(var(22)&15) | ((var(22)&15) - 1))
ignorehitpause = 1

[State -4, RDP Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(23) > 6 + (2**4))) || (var(23) <= 6 + (2**4))
trigger1 = (var(23)&15)
trigger1 = e||var(23) := (var(23)^(var(23)&15) | ((var(23)&15) - 1))
ignorehitpause = 1

[State -4, QCF Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(20) > 9 + (2**4))) || (var(20) <= 9 + (2**4))
trigger1 = (var(20)&15)
trigger1 = e||var(20) := (var(20)^(var(20)&15) | ((var(20)&15) - 1))
ignorehitpause = 1

[State -4, QCB Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(21) > 9 + (2**4))) || (var(21) <= 9 + (2**4))
trigger1 = (var(21)&15)
trigger1 = e||var(21) := (var(21)^(var(21)&15) | ((var(21)&15) - 1))
ignorehitpause = 1

[State -4, HCB Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(24) > 6 + (2**4))) || (var(24) <= 6 + (2**4))
trigger1 = (var(24)&15)
trigger1 = e||var(24) := (var(24)^(var(24)&15) | ((var(24)&15) - 1))
ignorehitpause = 1

[State -4, HCF Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(25) > 6 + (2**4))) || (var(25) <= 6 + (2**4))
trigger1 = (var(25)&15)
trigger1 = e||var(25) := (var(25)^(var(25)&15) | ((var(25)&15) - 1))
ignorehitpause = 1

[State -4, RQCB Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(26) > 9 + (2**4))) || (var(26) <= 9 + (2**4))
trigger1 = (var(26)&15)
trigger1 = e||var(26) := (var(26)^(var(26)&15) | ((var(26)&15) - 1))
ignorehitpause = 1

[State -4, RQCF Dec]
type = Null
triggerall = ishelper(10371)
triggerall = (root,hitpausetime = 0 && (var(27) > 9 + (2**4))) || (var(27) <= 9 + (2**4))
trigger1 = (var(27)&15)
trigger1 = e||var(27) := (var(27)^(var(27)&15) | ((var(27)&15) - 1))
ignorehitpause = 1

;-----------------[SPECIALS ~ CHARGE]----------------
[State -4, CB,F Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(20) > 9 + (2**4))) || (var(20) <= 9 + (2**4))
trigger1 = (var(20)&15)
trigger1 = e||var(20) := (var(20)^(var(20)&15) | ((var(20)&15) - 1))
ignorehitpause = 1

[State -4, CF,B Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(21) > 9 + (2**4))) || (var(21) <= 9 + (2**4))
trigger1 = (var(21)&15)
trigger1 = e||var(21) := (var(21)^(var(21)&15) | ((var(21)&15) - 1))
ignorehitpause = 1

[State -4, CD,U Dec]
type = Null
triggerall = ishelper(10372)
triggerall = (root,hitpausetime = 0 && (var(22) > 9 + (2**4))) || (var(22) <= 9 + (2**4))
trigger1 = (var(22)&15)
trigger1 = e||var(22) := (var(22)^(var(22)&15) | ((var(22)&15) - 1))
ignorehitpause = 1

;----------------[SPECIALS ~ 360/720]----------------
[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(20) > 9 + (2**4))) ||  (var(20) <= 9 + (2**4))
trigger1 = (var(20)&15)
trigger1 = e||var(20) := (var(20)^(var(20)&15) | ((var(20)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(21) > 9 + (2**4))) ||  (var(21) <= 9 + (2**4))
trigger1 = (var(21)&15)
trigger1 = e||var(21) := (var(21)^(var(21)&15) | ((var(21)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(22) > 9 + (2**4))) ||  (var(22) <= 9 + (2**4))
trigger1 = (var(22)&15)
trigger1 = e||var(22) := (var(22)^(var(22)&15) | ((var(22)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(23) > 9 + (2**4))) ||  (var(23) <= 9 + (2**4))
trigger1 = (var(23)&15)
trigger1 = e||var(23) := (var(23)^(var(23)&15) | ((var(23)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(24) > 9 + (2**4))) ||  (var(24) <= 9 + (2**4))
trigger1 = (var(24)&15)
trigger1 = e||var(24) := (var(24)^(var(24)&15) | ((var(24)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(25) > 9 + (2**4))) ||  (var(25) <= 9 + (2**4))
trigger1 = (var(25)&15)
trigger1 = e||var(25) := (var(25)^(var(25)&15) | ((var(25)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(26) > 9 + (2**4))) ||  (var(26) <= 9 + (2**4))
trigger1 = (var(26)&15)
trigger1 = e||var(26) := (var(26)^(var(26)&15) | ((var(26)&15) - 1))
ignorehitpause = 1

[State -4, 360 Dec]
type = Null
triggerall = ishelper(10373)
triggerall = (root,hitpausetime = 0 && (var(27) > 9 + (2**4))) ||  (var(27) <= 9 + (2**4))
trigger1 = (var(27)&15)
trigger1 = e||var(27) := (var(27)^(var(27)&15) | ((var(27)&15) - 1))
ignorehitpause = 1

;--------------------------[BUFFER DEFINITION]---------------------------------;
;----------------------------[BUTTON BUFFER]-----------------------------------;
;Leave the BUTTON BUFFER alone for compatibility.
;BUTTON:
;var(0) = PRESS
;var(1) = HOLD
;var(2) = RELEASE
;Final tick (pattern repeats going up, can store 4 ticks):
; 1 - LP
; 2 - MP
; 4 - HP
; 8 - Start
;16 - LK
;32 - MK
;64 - HK

;BUTTON HOLD:
[State -4, START Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "start"
trigger1 = e||var(1) := (var(1) - (var(1)&1032))
trigger1 = e||var(1) := (var(1)|1024)
trigger2 = command = "holdstart"
trigger2 = e||var(1) := (var(1)|1024)
ignorehitpause = 1

[State -4, HK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "c"
trigger1 = e||var(1) := (var(1) - (var(1)&8256))
trigger1 = e||var(1) := (var(1)|8192)
trigger2 = command = "holdc"
trigger2 = e||var(1) := (var(1)|8192)
ignorehitpause = 1

[State -4, HP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (command = "z" && command != "holdc") || ((command = "c") && command != "holdz")
trigger1 = e||var(1) := (var(1) - (var(1)&516))
trigger1 = e||var(1) := (var(1)|512)
trigger2 = command = "holdz" || command = "holdc"
trigger2 = e||var(1) := (var(1)|512)
ignorehitpause = 1

[State -4, MK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "b"
trigger1 = e||var(1) := (var(1) - (var(1)&4128))
trigger1 = e||var(1) := (var(1)|4096)
trigger2 = command = "holdb"
trigger2 = e||var(1) := (var(1)|4096)
ignorehitpause = 1

[State -4, MP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (command = "y" && command != "holdc") || ((command = "c") && command != "holdy")
trigger1 = e||var(1) := (var(1) - (var(1)&258))
trigger1 = e||var(1) := (var(1)|256)
trigger2 = command = "holdy" || command = "holdc"
trigger2 = e||var(1) := (var(1)|256)
ignorehitpause = 1

[State -4, LK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "a"
trigger1 = e||var(1) := (var(1) - (var(1)&2064))
trigger1 = e||var(1) := (var(1)|2048)
trigger2 = command = "holda"
trigger2 = e||var(1) := (var(1)|2048)
ignorehitpause = 1

[State -4, LP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (command = "x" && command != "holdc") || (command = "c" && command != "holdx")
trigger1 = e||var(1) := (var(1) - (var(1)&129))
trigger1 = e||var(1) := (var(1)|128)
trigger2 = command = "holdx" || command = "holdc"
trigger2 = e||var(1) := (var(1)|128)
ignorehitpause = 1

;BUTTON PRESS:
[State -4, START Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "start"
trigger1 = e||var(0) := (var(0)|1024)
ignorehitpause = 1

[State -4, HK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "c"
trigger1 = e||var(0) := (var(0)|8192)
ignorehitpause = 1

[State -4, HP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (command = "z" && (var(1)&8256) != 8256) || ((command = "c") && (var(1)&516) != 516)
trigger1 = e||var(0) := (var(0)|512)
ignorehitpause = 1

[State -4, MK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "b"
trigger1 = e||var(0) := (var(0)|4096)
ignorehitpause = 1

[State -4, MP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (command = "y" && (var(1)&8256) != 8256) || ((command = "c") && (var(1)&258) != 258)
trigger1 = e||var(0) := (var(0)|256)
ignorehitpause = 1

[State -4, LK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = command = "a"
trigger1 = e||var(0) := (var(0)|2048)
ignorehitpause = 1

[State -4, LP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (command = "x" && (var(1)&8256) != 8256) || (command = "c" && (var(1)&129) != 129)
trigger1 = e||var(0) := (var(0)|128)
ignorehitpause = 1

;BUTTON RELEASE:
[State -4, Neg START Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&1024) > 0
trigger1 = e||var(2) := (var(2)|8)
ignorehitpause = 1

[State -4, Neg HK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&8192) > 0
trigger1 = e||var(2) := (var(2)|64)
ignorehitpause = 1

[State -4, Neg HP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&512) > 0
trigger1 = e||var(2) := (var(2)|4)
ignorehitpause = 1

[State -4, Neg MK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&4096) > 0
trigger1 = e||var(2) := (var(2)|32)
ignorehitpause = 1

[State -4, Neg MP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&256) > 0
trigger1 = e||var(2) := (var(2)|2)
ignorehitpause = 1

[State -4, Neg LK Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&2048) > 0
trigger1 = e||var(2) := (var(2)|16)
ignorehitpause = 1

[State -4, Neg LP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(1)&128) > 0
trigger1 = e||var(2) := (var(2)|1)
ignorehitpause = 1

;---------------------------[DIRECTION BUFFER]---------------------------------;
;DIRECTIONAL:
;var(3) = PRESS
;var(4) = HOLD
;var(5) = RELEASE
;Final tick (pattern repeats going up, can store 8 ticks):
; 1 - U
; 2 - D
; 4 - B
; 8 - F

;DIRECTION PRESS:
[State -4, UP Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "up2"
trigger1 = e||var(3) := (var(3)|16)
ignorehitpause = 1

[State -4, DOWN Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "down2"
trigger1 = e||var(3) := (var(3)|32)
ignorehitpause = 1

[State -4, BWD Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "back2"
trigger1 = e||var(3) := (var(3)|64)
ignorehitpause = 1

[State -4, FWD Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "fwd2"
trigger1 = e||var(3) := (var(3)|128)
ignorehitpause = 1

;DIRECTION HOLD:
[State -4, UP Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "up2" || command = "holdup"
trigger1 = e||var(4) := (var(4)|16)
ignorehitpause = 1

[State -4, DOWN Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "down2" || command = "holddown"
trigger1 = e||var(4) := (var(4)|32)
ignorehitpause = 1

[State -4, BWD Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "back2" || command = "holdback"
trigger1 = e||var(4) := (var(4)|64)
ignorehitpause = 1

[State -4, FWD Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = command = "fwd2" || command = "holdfwd"
trigger1 = e||var(4) := (var(4)|128)
ignorehitpause = 1

;DIRECTION RELEASE:
[State -4, Neg UP Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = (var(4)&16) = 0 && (var(4)&1) > 0
trigger1 = e||var(5) := (var(5)|1)
ignorehitpause = 1

[State -4, Neg DOWN Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = (var(4)&32) = 0 && (var(4)&2) > 0
trigger1 = e||var(5) := (var(5)|2)
ignorehitpause = 1

[State -4, Neg BWD Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = (var(4)&64) = 0 && (var(4)&4) > 0
trigger1 = e||var(5) := (var(5)|4)
ignorehitpause = 1

[State -4, Neg FWD Init]
type = Null
triggerall = ishelper(10371)||ishelper(10372)
trigger1 = (var(4)&128) = 0 && (var(4)&8) > 0
trigger1 = e||var(5) := (var(5)|8)
ignorehitpause = 1

;---------------------------[MULTIPLE BUTTON BUFFER]---------------------------;
;DOUBLE BUTTON:
;var(30) = LP+MP
;var(31) = LP+HP
;var(32) = MP+HP
;var(33) = LK+LP
;var(34) = LK+MP
;var(35) = LK+HP
;var(36) = LP+MP+HP

[State -4, LP+MP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(30)
trigger1 = (var(0)&129) > 0 && (var(0)&258) > 0
trigger1 = e||var(30) := 2
ignorehitpause = 1
[State -4, LP+HP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(31)
trigger1 = (var(0)&129) > 0 && (var(0)&516) > 0
trigger1 = e||var(31) := 2
ignorehitpause = 1
[State -4, MP+HP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(32)
trigger1 = (var(0)&258) > 0 && (var(0)&516) > 0
trigger1 = e||var(32) := 2
ignorehitpause = 1

[State -4, LK+LP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(33)
trigger1 = (var(0)&2064) > 0 && (var(0)&129) > 0
trigger1 = e||var(33) := 2
ignorehitpause = 1
[State -4, LK+MP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(34)
trigger1 = (var(0)&2064) > 0 && (var(0)&258) > 0
trigger1 = e||var(34) := 2
ignorehitpause = 1
[State -4, LK+HP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(35)
trigger1 = (var(0)&2064) > 0 && (var(0)&516) > 0
trigger1 = e||var(35) := 2
ignorehitpause = 1

[State -4, LP+MP+HP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(36)
trigger1 = (var(0)&129) > 0 && (var(0)&258) > 0 && (var(0)&516) > 0
trigger1 = e||var(36) := 2
ignorehitpause = 1

[State -4, Hold LP+MP+HP init]
type = Null
triggerall = ishelper(10371)
;triggerall = !var(37)
trigger1 = (var(1)&129) > 0 && (var(1)&258) > 0 && (var(1)&516) > 0
trigger1 = e||var(37) := 2
ignorehitpause = 1

;----------------------------[COMMAND BUFFER]----------------------------------;
;This is where ONLY THE NECESSARY commands are buffered. The buffer requires
;both the regular command and its reversed equivalent.
;
;ALL COMMANDS SET HERE MUST ALSO BE PUT IN [Commands] UNDER [Buffer Decrease]
;
;One last thing, just like the CMD file, put the complicated commands on top.
;Command checklist:

;[REGULAR ~ 10371]
;var(20)  = QCF
;var(21)  = QCB
;var(22)  = DP
;var(23)  = RDP
;var(24)  = HCB
;var(25)  = HCF
;var(26)  = RQCB
;var(27)  = RQCF
;var(40)  = QCFx2
;var(41)  = QCBx2
;var(42)  = HCFx2
;var(43)  = HCBx2
;Lie you bitch
;var(44)  = SGS
;var(45)  = SGS
;You too Koa
;var(46)  = QCF,QCB
;var(47)  = QCB,QCF
;
;[CHARGE ~ 10372]
;var(20)  = [B]F
;var(21)  = [F]B
;var(22)  = [D]U
;var(40)  = [B]FBF
;var(41)  = [F]BFB
;var(42)  = Delta
;var(43)  = Delta (Alt)
;var(44)  = DeltaR
;var(45)  = DeltaR (Alt)
;
;[360/720 ~ 10373]
;var(20)-var(27)  = 360
;var(40)-var(47)  = 720

;-----------------[SUPERS ~ REGULAR]-----------------
[State -4, SGS Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(44)) && (var(0)&129) > 0 && (var(4)&128) = 0
trigger1 = e||(var(44) := 10 + (2**4))

trigger2 = (var(44)&(2**5 - 1)) > (2**4) && (var(0)&129) = 128 && (var(4)&128) = 0
trigger2 = e||(var(44) := 10 + (2**5))

trigger3 = (var(44)&(2**6 - 1)) > (2**5) && (((var(3)&128) > 0) || ((var(5)&8) > 0)) && ((var(4)&204) != [64,127]) && ((var(5)&4) = 0)
trigger3 = e||(var(44) := 10 + (2**6))

trigger4 = (var(44)&(2**7 - 1)) > (2**6) && (var(0)&258) > 0
trigger4 = e||(var(44) := 10 + (2**7))

trigger5 = var(44) && (var(44)&15) = 0
trigger5 = e||(var(44) := 0)
ignorehitpause = 1

[State -4, SGSB Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(45)) && (var(0)&129) > 0 && (var(4)&64) = 0
trigger1 = e||(var(45) := 9 + (2**4))

trigger2 = (var(45)&(2**5 - 1)) > (2**4) && (var(0)&129) = 128 && (var(4)&64) = 0
trigger2 = e||(var(45) := 9 + (2**5))

trigger3 = (var(45)&(2**6 - 1)) > (2**5) && (((var(3)&64) > 0) || ((var(5)&4) > 0)) && ((var(4)&204) != [128,204]) && ((var(5)&8) = 0)
trigger3 = e||(var(45) := 9 + (2**6))

trigger4 = (var(45)&(2**7 - 1)) > (2**6) && (var(0)&258) > 0
trigger4 = e||(var(45) := 9 + (2**7))

trigger5 = var(45) && (var(45)&15) = 0
trigger5 = e||(var(45) := 0)
ignorehitpause = 1

[State -4, QCF,QCB Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(46)) || (var(46) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(46) := 9 + (2**4))

trigger2 = (var(46)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger2 = e||(var(46) := 9 + (2**5))

trigger3 = (var(46)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 128 || (var(3)&15) = 8) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger3 = e||(var(46) := 9 + (2**6))

trigger4 = (var(46)&(2**7 - 1)) > (2**6) && (((var(3)&240) = 32 || (var(3)&15) = 2) || ((var(3)&240) = 160 || (var(3)&15) = 10))
trigger4 = e||(var(46) := 9 + (2**7))

trigger5 = (var(46)&(2**8 - 1)) > (2**7) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger5 = e||(var(46) := 9 + (2**8))

trigger6 = (var(46)&(2**9 - 1)) > (2**8) && (((var(3)&240) = 64 || (var(3)&15) = 4) || ((var(3)&240) = 80 || (var(3)&15) = 5))
trigger6 = e||(var(46) := 9 + (2**9))

trigger7 = var(46) && (var(46)&15) = 0
trigger7 = e||(var(46) := 0)
ignorehitpause = 1

[State -4, QCB,QCF Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(47)) || (var(47) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(47) := 9 + (2**4))

trigger2 = (var(47)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger2 = e||(var(47) := 9 + (2**5))

trigger3 = (var(47)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 64 || (var(3)&15) = 4) || ((var(3)&240) = 80 || (var(3)&15) = 5))
trigger3 = e||(var(47) := 9 + (2**6))

trigger4 = (var(47)&(2**7 - 1)) > (2**6) && (((var(3)&240) = 32 || (var(3)&15) = 2) || ((var(3)&240) = 96 || (var(3)&15) = 6))
trigger4 = e||(var(47) := 9 + (2**7))

trigger5 = (var(47)&(2**8 - 1)) > (2**7) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger5 = e||(var(47) := 9 + (2**8))

trigger6 = (var(47)&(2**9 - 1)) > (2**8) && (((var(3)&240) = 128 || (var(3)&15) = 8) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger6 = e||(var(47) := 9 + (2**9))

trigger7 = var(47) && (var(47)&15) = 0
trigger7 = e||(var(47) := 0)
ignorehitpause = 1

[State -4, QCFx2 Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(40)) || (var(40) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(40) := 9 + (2**4))

trigger2 = (var(40)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger2 = e||(var(40) := 9 + (2**5))

trigger3 = (var(40)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 128 || (var(3)&15) = 8) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger3 = e||(var(40) := 9 + (2**6))

trigger4 = (((var(40)&(2**7 - 1)) > (2**6)) || (var(40) > 9 + (2**8))) && (var(3)&3840) != 2560 && (var(3)&240) != 160 && ((var(3)&240) = 32 || (var(3)&15) = 2)
trigger4 = e||(var(40) := 9 + (2**7))

trigger5 = (var(40)&(2**8 - 1)) > (2**7) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger5 = e||(var(40) := 9 + (2**8))

trigger6 = (var(40)&(2**9 - 1)) > (2**8) && (((var(3)&240) = 128 || (var(3)&15) = 8) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger6 = e||(var(40) := 9 + (2**9))
trigger6 = e||(var(48) := (var(48)|1))

trigger7 = var(40) && (var(40)&15) = 0
trigger7 = e||(var(40) := 0)
ignorehitpause = 1

[State -4, QCBx2 Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(41)) || (var(41) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(41) := 9 + (2**4))

trigger2 = (var(41)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger2 = e||(var(41) := 9 + (2**5))

trigger3 = (var(41)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 64 || (var(3)&15) = 4) || ((var(3)&240) = 80 || (var(3)&15) = 5))
trigger3 = e||(var(41) := 9 + (2**6))

trigger4 = (((var(41)&(2**7 - 1)) > (2**6)) || (var(41) > 9 + (2**8))) && ((var(3)&240) = 32 || (var(3)&15) = 2)
trigger4 = e||(var(41) := 9 + (2**7))

trigger5 = (var(41)&(2**8 - 1)) > (2**7) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger5 = e||(var(41) := 9 + (2**8))

trigger6 = (var(41)&(2**9 - 1)) > (2**8) && (((var(3)&240) = 64 || (var(3)&15) = 4) || ((var(3)&240) = 80 || (var(3)&15) = 5))
trigger6 = e||(var(41) := 9 + (2**9))
trigger6 = e||(var(48) := (var(48)|2))

trigger7 = var(41) && (var(41)&15) = 0
trigger7 = e||(var(41) := 0)
ignorehitpause = 1

[State -4, HCFx2 Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(42)) || (var(42) <= 9 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(42) := 9 + (2**4))

trigger2 = (var(42)&(2**5 - 1)) > (2**4) && ((var(3)&32) > 0 || (var(3)&12) > 0)
trigger2 = e||(var(42) := 9 + (2**5))

trigger3 = (var(42)&(2**6 - 1)) > (2**5) && ((var(3)&128) > 0 || (var(3)&8) > 0)
trigger3 = e||(var(42) := 9 + (2**6))

trigger4 = (((var(42)&(2**7 - 1)) > (2**6)) || (var(42) > 9 + (2**8))) && ((var(3)&64) > 0 || (var(3)&4) > 0)
trigger4 = e||(var(42) := 9 + (2**7))

trigger5 = (var(42)&(2**8 - 1)) > (2**7) && ((var(3)&32) > 0 || (var(3)&12) > 0)
trigger5 = e||(var(42) := 9 + (2**8))

trigger6 = (var(42)&(2**9 - 1)) > (2**8) && ((var(3)&128) > 0 || (var(3)&8) > 0)
trigger6 = e||(var(42) := 9 + (2**9))
trigger6 = e||(var(48) := (var(48)|4))

trigger7 = var(42) && (var(42)&15) = 0
trigger7 = e||(var(42) := 0)
ignorehitpause = 1

[State -4, HCBx2 Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(43)) || (var(43) <= 9 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(43) := 9 + (2**4))

trigger2 = (var(43)&(2**5 - 1)) > (2**4) && ((var(3)&32) > 0 || (var(3)&12) > 0)
trigger2 = e||(var(43) := 9 + (2**5))

trigger3 = (var(43)&(2**6 - 1)) > (2**5) && ((var(3)&64) > 0 || (var(3)&4) > 0)
trigger3 = e||(var(43) := 9 + (2**6))

trigger4 = (((var(43)&(2**7 - 1)) > (2**6)) || (var(43) > 9 + (2**8))) && ((var(3)&128) > 0 || (var(3)&8) > 0)
trigger4 = e||(var(43) := 9 + (2**7))

trigger5 = (var(43)&(2**8 - 1)) > (2**7) && ((var(3)&32) > 0 || (var(3)&12) > 0)
trigger5 = e||(var(43) := 9 + (2**8))

trigger6 = (var(43)&(2**9 - 1)) > (2**8) && ((var(3)&64) > 0 || (var(3)&4) > 0)
trigger6 = e||(var(43) := 9 + (2**9))
trigger6 = e||(var(48) := (var(48)|8))

trigger7 = var(43) && (var(43)&15) = 0
trigger7 = e||(var(43) := 0)
ignorehitpause = 1

;------------------[SUPERS ~ CHARGE]-----------------
[State -4, Delta Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(42)) || (var(42) <= 9 + (2**4))) && (var(4)&240) = 96
trigger1 = e||(var(42) := 9 + (2**4))

trigger2 = (var(42)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger2 = e||(var(42) := 9 + (2**5))

trigger3 = (var(42)&(2**6 - 1)) > (2**5) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger3 = e||(var(42) := 9 + (2**6))

trigger4 = (var(42)&(2**7 - 1)) > (2**6) && (((var(3)&240) = 80 || (var(3)&15) = 5) || ((var(3)&240) = 16 || (var(3)&15) = 1) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger4 = e||(var(42) := 9 + (2**7))

trigger5 = var(42) && (var(42)&15) = 0
trigger5 = e||(var(42) := 0)
ignorehitpause = 1

[State -4, Delta (Alt) Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(43)) || (var(43) <= 9 + (2**4))) && (var(4)&240) = 96
trigger1 = e||(var(43) := 9 + (2**4))

trigger2 = (var(43)&(2**5 - 1)) > (2**4) && (((var(3)&240) = 160 || (var(3)&15) = 10) || ((var(3)&240) = 128 || (var(3)&15) = 8))
trigger2 = e||(var(43) := 9 + (2**5))

trigger3 = (var(43)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 80 || (var(3)&15) = 5) || ((var(3)&240) = 16 || (var(3)&15) = 1) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger3 = e||(var(43) := 9 + (2**6))

trigger4 = var(43) && (var(43)&15) = 0
trigger4 = e||(var(43) := 0)
ignorehitpause = 1

[State -4, DeltaR Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(44)) || (var(44) <= 9 + (2**4))) && (var(4)&240) = 160
trigger1 = e||(var(44) := 9 + (2**4))

trigger2 = (var(44)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger2 = e||(var(44) := 9 + (2**5))

trigger3 = (var(44)&(2**6 - 1)) > (2**5) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger3 = e||(var(44) := 9 + (2**6))

trigger4 = (var(44)&(2**7 - 1)) > (2**6) && (((var(3)&240) = 80 || (var(3)&15) = 5) || ((var(3)&240) = 16 || (var(3)&15) = 1) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger4 = e||(var(44) := 9 + (2**7))

trigger5 = var(44) && (var(44)&15) = 0
trigger5 = e||(var(44) := 0)
ignorehitpause = 1

[State -4, DeltaR (Alt) Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(45)) || (var(45) <= 9 + (2**4))) && (var(4)&240) = 160
trigger1 = e||(var(45) := 9 + (2**4))

trigger2 = (var(45)&(2**5 - 1)) > (2**4) && (((var(3)&240) = 96 || (var(3)&15) = 6) || ((var(3)&240) = 64 || (var(3)&15) = 4))
trigger2 = e||(var(45) := 9 + (2**5))

trigger3 = (var(45)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 80 || (var(3)&15) = 5) || ((var(3)&240) = 16 || (var(3)&15) = 1) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger3 = e||(var(45) := 9 + (2**6))

trigger4 = var(45) && (var(45)&15) = 0
trigger4 = e||(var(45) := 0)
ignorehitpause = 1

[State -4, CB,F,B,F Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(40)) || (var(40) <= 9 + (2**4))) && (var(4)&68) > 0
trigger1 = e||(var(40) := 9 + (2**4))

trigger2 = (var(40)&(2**5 - 1)) > (2**4) && (var(3)&136) > 0
trigger2 = e||(var(40) := 9 + (2**5))

trigger3 = (((var(40)&(2**6 - 1)) > (2**5)) || (var(40) > 9 + (2**6))) && (var(3)&68) > 0
trigger3 = e||(var(40) := 9 + (2**6))

trigger4 = (var(40)&(2**7 - 1)) > (2**6) && (var(3)&136) > 0
trigger4 = e||(var(40) := 9 + (2**7))
trigger4 = e||(var(48) := (var(48)|1))

trigger5 = var(40) && (var(40)&15) = 0
trigger5 = e||(var(40) := 0)
ignorehitpause = 1

[State -4, CF,B,F,B Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(41)) || (var(41) <= 9 + (2**4))) && (var(4)&136) > 0
trigger1 = e||(var(41) := 9 + (2**4))

trigger2 = (var(41)&(2**5 - 1)) > (2**4) && (var(3)&68) > 0
trigger2 = e||(var(41) := 9 + (2**5))

trigger3 = (((var(41)&(2**6 - 1)) > (2**5)) || (var(41) > 9 + (2**6))) && (var(3)&136) > 0
trigger3 = e||(var(41) := 9 + (2**6))

trigger4 = (var(41)&(2**7 - 1)) > (2**6) && (var(3)&68) > 0
trigger4 = e||(var(41) := 9 + (2**7))
trigger4 = e||(var(48) := (var(48)|2))

trigger5 = var(41) && (var(41)&15) = 0
trigger5 = e||(var(41) := 0)
ignorehitpause = 1

;-----------------[SUPERS ~ 360/720]-----------------
[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(40)) || (var(40) <= 9 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(40) := 9 + (2**4))

trigger2 = (var(40)&(2**5 - 1)) > (2**4) && (var(3)&34) > 0
trigger2 = e||(var(40) := 9 + (2**5))

trigger3 = (var(40)&(2**6 - 1)) > (2**5) && (var(3)&68) > 0
trigger3 = e||(var(40) := 9 + (2**6))

trigger4 = ((var(40)&(2**7 - 1)) > (2**6) || (var(40) > 9 + (2**9))) && (var(3)&17) > 0
trigger4 = e||(var(40) := 9 + (2**7))

trigger5 = (var(40)&(2**8 - 1)) > (2**7) && (var(3)&136) > 0
trigger5 = e||(var(40) := 9 + (2**8))

trigger6 = (var(40)&(2**9 - 1)) > (2**8) && (var(3)&34) > 0
trigger6 = e||(var(40) := 9 + (2**9))

trigger7 = (var(40)&(2**10 - 1)) > (2**9) && (var(3)&68) > 0
trigger7 = e||(var(40) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|1))

trigger8 = var(40) && (var(40)&15) = 0
trigger8 = e||(var(40) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(41)) || (var(41) <= 9 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(41) := 9 + (2**4))

trigger2 = (var(41)&(2**5 - 1)) > (2**4) && (var(3)&17) > 0
trigger2 = e||(var(41) := 9 + (2**5))

trigger3 = (var(41)&(2**6 - 1)) > (2**5) && (var(3)&68) > 0
trigger3 = e||(var(41) := 9 + (2**6))

trigger4 = ((var(41)&(2**7 - 1)) > (2**6) || (var(41) > 9 + (2**9))) && (var(3)&34) > 0
trigger4 = e||(var(41) := 9 + (2**7))

trigger5 = (var(41)&(2**8 - 1)) > (2**7) && (var(3)&136) > 0
trigger5 = e||(var(41) := 9 + (2**8))

trigger6 = (var(41)&(2**9 - 1)) > (2**8) && (var(3)&17) > 0
trigger6 = e||(var(41) := 9 + (2**9))

trigger7 = (var(41)&(2**10 - 1)) > (2**9) && (var(3)&68) > 0
trigger7 = e||(var(41) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|2))

trigger8 = var(41) && (var(41)&15) = 0
trigger8 = e||(var(41) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(42)) || (var(42) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(42) := 9 + (2**4))

trigger2 = (var(42)&(2**5 - 1)) > (2**4) && (var(3)&68) > 0
trigger2 = e||(var(42) := 9 + (2**5))

trigger3 = (var(42)&(2**6 - 1)) > (2**5) && (var(3)&17) > 0
trigger3 = e||(var(42) := 9 + (2**6))

trigger4 = ((var(42)&(2**7 - 1)) > (2**6) || (var(42) > 9 + (2**9))) && (var(3)&136) > 0
trigger4 = e||(var(42) := 9 + (2**7))

trigger5 = (var(42)&(2**8 - 1)) > (2**7) && (var(3)&34) > 0
trigger5 = e||(var(42) := 9 + (2**8))

trigger6 = (var(42)&(2**9 - 1)) > (2**8) && (var(3)&68) > 0
trigger6 = e||(var(42) := 9 + (2**9))

trigger7 = (var(42)&(2**10 - 1)) > (2**9) && (var(3)&17) > 0
trigger7 = e||(var(42) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|4))

trigger8 = var(42) && (var(42)&15) = 0
trigger8 = e||(var(42) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(43)) || (var(43) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(43) := 9 + (2**4))

trigger2 = (var(43)&(2**5 - 1)) > (2**4) && (var(3)&136) > 0
trigger2 = e||(var(43) := 9 + (2**5))

trigger3 = (var(43)&(2**6 - 1)) > (2**5) && (var(3)&17) > 0
trigger3 = e||(var(43) := 9 + (2**6))

trigger4 = ((var(43)&(2**7 - 1)) > (2**6) || (var(43) > 9 + (2**9))) && (var(3)&68) > 0
trigger4 = e||(var(43) := 9 + (2**7))

trigger5 = (var(43)&(2**8 - 1)) > (2**7) && (var(3)&34) > 0
trigger5 = e||(var(43) := 9 + (2**8))

trigger6 = (var(43)&(2**9 - 1)) > (2**8) && (var(3)&136) > 0
trigger6 = e||(var(43) := 9 + (2**9))

trigger7 = (var(43)&(2**10 - 1)) > (2**9) && (var(3)&17) > 0
trigger7 = e||(var(43) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|8))

trigger8 = var(43) && (var(43)&15) = 0
trigger8 = e||(var(43) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(44)) || (var(44) <= 9 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(44) := 9 + (2**4))

trigger2 = (var(44)&(2**5 - 1)) > (2**4) && (var(3)&17) > 0
trigger2 = e||(var(44) := 9 + (2**5))

trigger3 = (var(44)&(2**6 - 1)) > (2**5) && (var(3)&136) > 0
trigger3 = e||(var(44) := 9 + (2**6))

trigger4 = ((var(44)&(2**7 - 1)) > (2**6) || (var(44) > 9 + (2**9))) && (var(3)&34) > 0
trigger4 = e||(var(44) := 9 + (2**7))

trigger5 = (var(44)&(2**8 - 1)) > (2**7) && (var(3)&68) > 0
trigger5 = e||(var(44) := 9 + (2**8))

trigger6 = (var(44)&(2**9 - 1)) > (2**8) && (var(3)&17) > 0
trigger6 = e||(var(44) := 9 + (2**9))

trigger7 = (var(44)&(2**10 - 1)) > (2**9) && (var(3)&136) > 0
trigger7 = e||(var(44) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|16))

trigger8 = var(44) && (var(44)&15) = 0
trigger8 = e||(var(44) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(45)) || (var(45) <= 9 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(45) := 9 + (2**4))

trigger2 = (var(45)&(2**5 - 1)) > (2**4) && (var(3)&34) > 0
trigger2 = e||(var(45) := 9 + (2**5))

trigger3 = (var(45)&(2**6 - 1)) > (2**5) && (var(3)&136) > 0
trigger3 = e||(var(45) := 9 + (2**6))

trigger4 = ((var(45)&(2**7 - 1)) > (2**6) || (var(45) > 9 + (2**9))) && (var(3)&17) > 0
trigger4 = e||(var(45) := 9 + (2**7))

trigger5 = (var(45)&(2**8 - 1)) > (2**7) && (var(3)&68) > 0
trigger5 = e||(var(45) := 9 + (2**8))

trigger6 = (var(45)&(2**9 - 1)) > (2**8) && (var(3)&34) > 0
trigger6 = e||(var(45) := 9 + (2**9))

trigger7 = (var(45)&(2**10 - 1)) > (2**9) && (var(3)&136) > 0
trigger7 = e||(var(45) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|32))

trigger8 = var(45) && (var(45)&15) = 0
trigger8 = e||(var(45) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(46)) || (var(46) <= 9 + (2**4))) && (var(4)&240) = 16
trigger1 = e||(var(46) := 9 + (2**4))

trigger2 = (var(46)&(2**5 - 1)) > (2**4) && (var(3)&136) > 0
trigger2 = e||(var(46) := 9 + (2**5))

trigger3 = (var(46)&(2**6 - 1)) > (2**5) && (var(3)&34) > 0
trigger3 = e||(var(46) := 9 + (2**6))

trigger4 = ((var(46)&(2**7 - 1)) > (2**6) || (var(46) > 9 + (2**9))) && (var(3)&68) > 0
trigger4 = e||(var(46) := 9 + (2**7))

trigger5 = (var(46)&(2**8 - 1)) > (2**7) && (var(3)&17) > 0
trigger5 = e||(var(46) := 9 + (2**8))

trigger6 = (var(46)&(2**9 - 1)) > (2**8) && (var(3)&136) > 0
trigger6 = e||(var(46) := 9 + (2**9))

trigger7 = (var(46)&(2**10 - 1)) > (2**9) && (var(3)&34) > 0
trigger7 = e||(var(46) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|64))

trigger8 = var(46) && (var(46)&15) = 0
trigger8 = e||(var(46) := 0)
ignorehitpause = 1

[State -4, 720 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(47)) || (var(47) <= 9 + (2**4))) && (var(4)&240) = 16
trigger1 = e||(var(47) := 9 + (2**4))

trigger2 = (var(47)&(2**5 - 1)) > (2**4) && (var(3)&68) > 0
trigger2 = e||(var(47) := 9 + (2**5))

trigger3 = (var(47)&(2**6 - 1)) > (2**5) && (var(3)&34) > 0
trigger3 = e||(var(47) := 9 + (2**6))

trigger4 = ((var(47)&(2**7 - 1)) > (2**6) || (var(47) > 9 + (2**9))) && (var(3)&136) > 0
trigger4 = e||(var(47) := 9 + (2**7))

trigger5 = (var(47)&(2**8 - 1)) > (2**7) && (var(3)&17) > 0
trigger5 = e||(var(47) := 9 + (2**8))

trigger6 = (var(47)&(2**9 - 1)) > (2**8) && (var(3)&68) > 0
trigger6 = e||(var(47) := 9 + (2**9))

trigger7 = (var(47)&(2**10 - 1)) > (2**9) && (var(3)&34) > 0
trigger7 = e||(var(47) := 9 + (2**10))
trigger7 = e||(var(48) := (var(48)|128))

trigger8 = var(47) && (var(47)&15) = 0
trigger8 = e||(var(47) := 0)
ignorehitpause = 1

;----------------[SPECIALS ~ REGULAR]----------------
[State -4, RQCB Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(26)) || (var(26) <= 9 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(26) := 9 + (2**4))

trigger2 = (var(26)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger2 = e||(var(26) := 9 + (2**5))

trigger3 = (var(26)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 32 || (var(3)&15) = 2) || ((var(3)&240) = 160 || (var(3)&15) = 10))
trigger3 = e||(var(26) := 9 + (2**6))

trigger4 = var(26) && (var(26)&15) = 0
trigger4 = e||(var(26) := 0)
ignorehitpause = 1

[State -4, RQCF Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(27)) || (var(27) <= 9 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(27) := 9 + (2**4))

trigger2 = (var(27)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger2 = e||(var(27) := 9 + (2**5))

trigger3 = (var(27)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 32 || (var(3)&15) = 2) || ((var(3)&240) = 96 || (var(3)&15) = 6))
trigger3 = e||(var(27) := 9 + (2**6))

trigger4 = var(27) && (var(27)&15) = 0
trigger4 = e||(var(27) := 0)
ignorehitpause = 1

[State -4, HCB Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(24)) || (var(24) <= 6 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(24) := 6 + (2**4))

trigger2 = (var(24)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger2 = e||(var(24) := 9 + (2**5))

trigger3 = (var(24)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 32 || (var(3)&15) = 2) || ((var(3)&240) = 96 || (var(3)&15) = 6))
trigger3 = e||(var(24) := 9 + (2**6))

trigger4 = (var(24)&(2**7 - 1)) > (2**6) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger4 = e||(var(24) := 9 + (2**7))

trigger5 = (var(24)&(2**8 - 1)) > (2**7) && (((var(3)&240) = 64 || (var(3)&15) = 4) || ((var(3)&240) = 80 || (var(3)&15) = 5))
trigger5 = e||(var(24) := 9 + (2**8))

trigger6 = var(24) && (var(24)&15) = 0
trigger6 = e||(var(24) := 0)
ignorehitpause = 1

[State -4, HCF Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(25)) || (var(25) <= 6 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(25) := 6 + (2**4))

trigger2 = (var(25)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger2 = e||(var(25) := 9 + (2**5))

trigger3 = (var(25)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 32 || (var(3)&15) = 2) || ((var(3)&240) = 160 || (var(3)&15) = 10))
trigger3 = e||(var(25) := 9 + (2**6))

trigger4 = (var(25)&(2**7 - 1)) > (2**6) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger4 = e||(var(25) := 9 + (2**7))

trigger5 = (var(25)&(2**8 - 1)) > (2**7) && (((var(3)&240) = 128 || (var(3)&15) = 8) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger5 = e||(var(25) := 9 + (2**8))

trigger6 = var(25) && (var(25)&15) = 0
trigger6 = e||(var(25) := 0)
ignorehitpause = 1

[State -4, RDP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(23)) || (var(23) <= 6 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(23) := 6 + (2**4))

trigger2 = (var(23)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 32 || (var(3)&15) = 2)
trigger2 = e||(var(23) := 9 + (2**5))

trigger3 = (var(23)&(2**6 - 1)) > (2**5) && ((var(3)&64) > 0 || (var(3)&4) > 0)
trigger3 = e||(var(23) := 9 + (2**6))

trigger4 = var(23) && (var(23)&15) = 0
trigger4 = e||(var(23) := 0)
ignorehitpause = 1

[State -4, DP Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(22)) || (var(22) <= 6 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(22) := 6 + (2**4))

trigger2 = (var(22)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 32 || (var(3)&15) = 2)
trigger2 = e||(var(22) := 9 + (2**5))

trigger3 = (var(22)&(2**6 - 1)) > (2**5) && ((var(3)&128) > 0 || (var(3)&8) > 0)
trigger3 = e||(var(22) := 9 + (2**6))

trigger4 = var(22) && (var(22)&15) = 0
trigger4 = e||(var(22) := 0)
ignorehitpause = 1

[State -4, QCB Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(21)) || (var(21) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(21) := 9 + (2**4))

trigger2 = (var(21)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 96 || (var(3)&15) = 6)
trigger2 = e||(var(21) := 9 + (2**5))

trigger3 = (var(21)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 64 || (var(3)&15) = 4) || ((var(3)&240) = 80 || (var(3)&15) = 5))
trigger3 = e||(var(21) := 9 + (2**6))

trigger4 = var(21) && (var(21)&15) = 0
trigger4 = e||(var(21) := 0)
ignorehitpause = 1

[State -4, QCF Init]
type = Null
triggerall = ishelper(10371)
trigger1 = (!(var(20)) || (var(20) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(20) := 9 + (2**4))

trigger2 = (var(20)&(2**5 - 1)) > (2**4) && ((var(3)&240) = 160 || (var(3)&15) = 10)
trigger2 = e||(var(20) := 9 + (2**5))

trigger3 = (var(20)&(2**6 - 1)) > (2**5) && (((var(3)&240) = 128 || (var(3)&15) = 8) || ((var(3)&240) = 144 || (var(3)&15) = 9))
trigger3 = e||(var(20) := 9 + (2**6))

trigger4 = var(20) && (var(20)&15) = 0
trigger4 = e||(var(20) := 0)
ignorehitpause = 1

;-----------------[SPECIALS ~ CHARGE]----------------
[State -4, CB,F Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(20)) || (var(20) <= 9 + (2**4))) && (var(4)&68) = 68
trigger1 = e||(var(20) := 9 + (2**4))

trigger2 = (var(20)&(2**5 - 1)) > (2**4) && (var(3)&136) > 0
trigger2 = e||(var(20) := 9 + (2**5))

trigger3 = var(20) && (var(20)&15) = 0
trigger3 = e||(var(20) := 0)
ignorehitpause = 1

[State -4, CF,B Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(21)) || (var(21) <= 9 + (2**4))) && (var(4)&136) = 136
trigger1 = e||(var(21) := 9 + (2**4))

trigger2 = (var(21)&(2**5 - 1)) > (2**4) && (var(3)&68) > 0
trigger2 = e||(var(21) := 9 + (2**5))

trigger3 = var(21) && (var(21)&15) = 0
trigger3 = e||(var(21) := 0)
ignorehitpause = 1

[State -4, CD,U Init]
type = Null
triggerall = ishelper(10372)
trigger1 = (!(var(22)) || (var(22) <= 9 + (2**4))) && (var(4)&34) = 34
trigger1 = e||(var(22) := 9 + (2**4))

trigger2 = (var(22)&(2**5 - 1)) > (2**4) && (var(3)&17) > 0
trigger2 = e||(var(22) := 9 + (2**5))

trigger3 = var(22) && (var(22)&15) = 0
trigger3 = e||(var(22) := 0)
ignorehitpause = 1



;----------------[SPECIALS ~ 360/720]----------------
[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(20)) || (var(20) <= 9 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(20) := 9 + (2**4))

trigger2 = (var(20)&(2**5 - 1)) > (2**4) && (var(3)&34) > 0
trigger2 = e||(var(20) := 9 + (2**5))

trigger3 = (var(20)&(2**6 - 1)) > (2**5) && (var(3)&68) > 0
trigger3 = e||(var(20) := 9 + (2**6))

trigger4 = (var(20)&(2**7 - 1)) > (2**6) && (var(3)&17) > 0
trigger4 = e||(var(20) := 9 + (2**7))

trigger5 = var(20) && (var(20)&15) = 0
trigger5 = e||(var(20) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(21)) || (var(21) <= 9 + (2**4))) && (var(4)&240) = 128
trigger1 = e||(var(21) := 9 + (2**4))

trigger2 = (var(21)&(2**5 - 1)) > (2**4) && (var(3)&17) > 0
trigger2 = e||(var(21) := 9 + (2**5))

trigger3 = (var(21)&(2**6 - 1)) > (2**5) && (var(3)&68) > 0
trigger3 = e||(var(21) := 9 + (2**6))

trigger4 = (var(21)&(2**7 - 1)) > (2**6) && (var(3)&34) > 0
trigger4 = e||(var(21) := 9 + (2**7))

trigger5 = var(21) && (var(21)&15) = 0
trigger5 = e||(var(21) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(22)) || (var(22) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(22) := 9 + (2**4))

trigger2 = (var(22)&(2**5 - 1)) > (2**4) && (var(3)&68) > 0
trigger2 = e||(var(22) := 9 + (2**5))

trigger3 = (var(22)&(2**6 - 1)) > (2**5) && (var(3)&17) > 0
trigger3 = e||(var(22) := 9 + (2**6))

trigger4 = (var(22)&(2**7 - 1)) > (2**6) && (var(3)&136) > 0
trigger4 = e||(var(22) := 9 + (2**7))

trigger5 = var(22) && (var(22)&15) = 0
trigger5 = e||(var(22) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(23)) || (var(23) <= 9 + (2**4))) && (var(4)&240) = 32
trigger1 = e||(var(23) := 9 + (2**4))

trigger2 = (var(23)&(2**5 - 1)) > (2**4) && (var(3)&136) > 0
trigger2 = e||(var(23) := 9 + (2**5))

trigger3 = (var(23)&(2**6 - 1)) > (2**5) && (var(3)&17) > 0
trigger3 = e||(var(23) := 9 + (2**6))

trigger4 = (var(23)&(2**7 - 1)) > (2**6) && (var(3)&68) > 0
trigger4 = e||(var(23) := 9 + (2**7))

trigger5 = var(23) && (var(23)&15) = 0
trigger5 = e||(var(23) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(24)) || (var(24) <= 9 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(24) := 9 + (2**4))

trigger2 = (var(24)&(2**5 - 1)) > (2**4) && (var(3)&17) > 0
trigger2 = e||(var(24) := 9 + (2**5))

trigger3 = (var(24)&(2**6 - 1)) > (2**5) && (var(3)&136) > 0
trigger3 = e||(var(24) := 9 + (2**6))

trigger4 = (var(24)&(2**7 - 1)) > (2**6) && (var(3)&34) > 0
trigger4 = e||(var(24) := 9 + (2**7))

trigger5 = var(24) && (var(24)&15) = 0
trigger5 = e||(var(24) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(25)) || (var(25) <= 9 + (2**4))) && (var(4)&240) = 64
trigger1 = e||(var(25) := 9 + (2**4))

trigger2 = (var(25)&(2**5 - 1)) > (2**4) && (var(3)&34) > 0
trigger2 = e||(var(25) := 9 + (2**5))

trigger3 = (var(25)&(2**6 - 1)) > (2**5) && (var(3)&136) > 0
trigger3 = e||(var(25) := 9 + (2**6))

trigger4 = (var(25)&(2**7 - 1)) > (2**6) && (var(3)&17) > 0
trigger4 = e||(var(25) := 9 + (2**7))

trigger5 = var(25) && (var(25)&15) = 0
trigger5 = e||(var(25) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(26)) || (var(26) <= 9 + (2**4))) && (var(4)&240) = 16
trigger1 = e||(var(26) := 9 + (2**4))

trigger2 = (var(26)&(2**5 - 1)) > (2**4) && (var(3)&136) > 0
trigger2 = e||(var(26) := 9 + (2**5))

trigger3 = (var(26)&(2**6 - 1)) > (2**5) && (var(3)&34) > 0
trigger3 = e||(var(26) := 9 + (2**6))

trigger4 = (var(26)&(2**7 - 1)) > (2**6) && (var(3)&68) > 0
trigger4 = e||(var(26) := 9 + (2**7))

trigger5 = var(26) && (var(26)&15) = 0
trigger5 = e||(var(26) := 0)
ignorehitpause = 1

[State -4, 360 Init]
type = Null
triggerall = ishelper(10373)
trigger1 = (!(var(27)) || (var(27) <= 9 + (2**4))) && (var(4)&240) = 16
trigger1 = e||(var(27) := 9 + (2**4))

trigger2 = (var(27)&(2**5 - 1)) > (2**4) && (var(3)&68) > 0
trigger2 = e||(var(27) := 9 + (2**5))

trigger3 = (var(27)&(2**6 - 1)) > (2**5) && (var(3)&34) > 0
trigger3 = e||(var(27) := 9 + (2**6))

trigger4 = (var(27)&(2**7 - 1)) > (2**6) && (var(3)&136) > 0
trigger4 = e||(var(27) := 9 + (2**7))

trigger5 = var(27) && (var(27)&15) = 0
trigger5 = e||(var(27) := 0)
ignorehitpause = 1

;-------------------[DOUBLE MOTION CHECK RESET]--------------------------------;
; Placed below the inits instead of with the decrementers so they trigger
; immediately after the motion resets.

;---------------------[REGULAR]----------------------
[State -4, QCFx2 Check Reset]
type = Null
triggerall = ishelper(10371)
trigger1 = var(40)=0 && (var(48)&1) != 0
trigger1 = e||var(48) := var(48)-1
ignorehitpause = 1

[State -4, QCBx2 Check Reset]
type = Null
triggerall = ishelper(10371)
trigger1 = var(41)=0 && (var(48)&2) != 0
trigger1 = e||var(48) := var(48)-2
ignorehitpause = 1

[State -4, HCFx2 Check Reset]
type = Null
triggerall = ishelper(10371)
trigger1 = var(42)=0 && (var(48)&4) != 0
trigger1 = e||var(48) := var(48)-4
ignorehitpause = 1

[State -4, HCBx2 Check Reset]
type = Null
triggerall = ishelper(10371)
trigger1 = var(43)=0 && (var(48)&8) != 0
trigger1 = e||var(48) := var(48)-8
ignorehitpause = 1

;----------------------[CHARGE]----------------------
[State -4, CB,F,B,F Check Reset]
type = Null
triggerall = ishelper(10372)
trigger1 = var(40)=0 && (var(48)&1) != 0
trigger1 = e||var(48) := var(48)-1
ignorehitpause = 1

[State -4, CF,B,F,B Check Reset]
type = Null
triggerall = ishelper(10372)
trigger1 = var(41)=0 && (var(48)&2) != 0
trigger1 = e||var(48) := var(48)-2
ignorehitpause = 1

;---------------------[360/720]----------------------
[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(40)=0 && (var(48)&1) != 0
trigger1 = e||var(48) := var(48)-1
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(41)=0 && (var(48)&2) != 0
trigger1 = e||var(48) := var(48)-2
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(42)=0 && (var(48)&4) != 0
trigger1 = e||var(48) := var(48)-4
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(43)=0 && (var(48)&8) != 0
trigger1 = e||var(48) := var(48)-8
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(44)=0 && (var(48)&16) != 0
trigger1 = e||var(48) := var(48)-16
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(45)=0 && (var(48)&32) != 0
trigger1 = e||var(48) := var(48)-32
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(46)=0 && (var(48)&64) != 0
trigger1 = e||var(48) := var(48)-64
ignorehitpause = 1

[State -4, 720 Check Reset]
type = Null
triggerall = ishelper(10373)
trigger1 = var(47)=0 && (var(48)&128) != 0
trigger1 = e||var(48) := var(48)-128
ignorehitpause = 1

;-----------------------------[DIRECTIONAL BUFFER]-----------------------------;
[State -4, F/B Timer]
type = Null
triggerall = ishelper(10371)
trigger1 = var(51) <= 0
trigger1 = e||var(51) := 0
trigger2 = (var(4)&204) = 0
trigger2 = e||var(51) := 0
ignorehitpause = 1
[State -4, Timer Inc]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(4)&192) > 0 && var(51) < 8
trigger1 = var(51) := var(51) + cond((var(4)&192) > 0, 1, -1)
ignorehitpause = 1

[State -4, D/U Timer]
type = Null
triggerall = ishelper(10371)
trigger1 = var(52) <= 0
trigger1 = e||var(52) := 0
trigger2 = (var(4)&51) = 0
trigger2 = e||var(52) := 0
ignorehitpause = 1
[State -4, Timer Inc]
type = Null
triggerall = ishelper(10371)
trigger1 = (var(4)&48) > 0 && var(52) < 8
trigger1 = var(52) := var(52) + cond((var(4)&48) > 0, 1, -1)
ignorehitpause = 1

[State -4, DDD Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(58)) && (var(5)&15) = 2
trigger1 = e||(var(58) := 9 + (2**4))

trigger2 = (var(58)&(2**5 - 1)) > (2**4) && (var(3)&240) = 32
trigger2 = e||(var(58) := 9 + (2**5))

trigger3 = (var(58)&(2**6 - 1)) > (2**5) && (var(3)&240) = 32
trigger3 = e||(var(58) := 9 + (2**6))

trigger4 = var(58) && (var(58)&15) = 0
trigger4 = e||(var(58) := 0)
ignorehitpause = 1
[State -4, DD Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(54)) && cond(root,name="Kanako_RP",(var(5)&2) > 0 && var(52) < 8,(var(5)&15) = 2)
trigger1 = e||(var(54) := 9 + (2**4))

trigger2 = (var(54)&(2**5 - 1)) > (2**4) && cond(root,name="Kanako_RP",(var(3)&32) > 0,(var(3)&240) = 32)
trigger2 = e||cond(root,name="Kanako_RP",(var(54) := 6 + (2**5)),(var(54) := 9 + (2**5)))

trigger3 = var(54) && cond(root,name="Kanako_RP",((var(54)&15) = 0 || (var(3)&51) > 0),(var(54)&15) = 0)
trigger3 = e||(var(54) := 0)
ignorehitpause = 1
[State -4, UU Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(57)) && cond(root,name="Kanako_RP",(var(5)&1) > 0 && var(52) < 8,(var(5)&15) = 1)
trigger1 = e||(var(57) := 9 + (2**4))

trigger2 = (var(57)&(2**5 - 1)) > (2**4) && cond(root,name="Kanako_RP",(var(3)&16) > 0,(var(3)&240) = 16)
trigger2 = e||cond(root,name="Kanako_RP",(var(57) := 6 + (2**5)),(var(57) := 9 + (2**5)))

trigger3 = var(57) && cond(root,name="Kanako_RP",((var(57)&15) = 0 || (var(3)&51) > 0),(var(57)&15) = 0)
trigger3 = e||(var(57) := 0)
ignorehitpause = 1
[State -4, FF Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(55)) && ((var(5)&15) = [8,9]) && var(51) < 8
trigger1 = e||(var(55) := 9 + (2**4))

trigger2 = (var(55)&(2**5 - 1)) > (2**4) && (var(3)&240) = 128
trigger2 = e||(var(55) := 6 + (2**5))

trigger3 = var(55) && ((var(55)&15) = 0 || ((var(4)&204) > 0) || ((var(3)&240) > 0 && (var(3)&240) != 128) || ((var(5)&15) > 0 && ((var(5)&15) != [8,9]) && ((var(5)&15) != 1)))
trigger3 = e||(var(55) := 0)
ignorehitpause = 1
[State -4, BB Init]
type = Null
triggerall = ishelper(10371)
trigger1 = !(var(56)) && ((var(5)&15) = [4,5]) && var(51) < 8
trigger1 = e||(var(56) := 9 + (2**4))

trigger2 = (var(56)&(2**5 - 1)) > (2**4) && (var(3)&240) = 64
trigger2 = e||(var(56) := 6 + (2**5))

trigger3 = var(56) && ((var(56)&15) = 0 || ((var(4)&204) > 0) || ((var(3)&240) > 0 && (var(3)&240) != 64) || ((var(5)&15) > 0 && ((var(5)&15) != [4,5]) && ((var(5)&15) != 1)))
trigger3 = e||(var(56) := 0)
ignorehitpause = 1

[State -4, No dash]
type = Null
triggerall = ishelper(10371)
triggerall = var(55)
trigger1 = ((var(3)&240) > 0 && (var(3)&240) != 128) || ((var(5)&15) > 0 && ((var(5)&15) != [8,9]) && ((var(5)&15) != 1)) ;Resets FF buffer if anything other than forward is pressed, or if anything other than forward, up-forward, or up is released.
trigger1 = e||var(55) := 0
trigger2 = var(51) >= 8
trigger2 = e||var(55) := 0
ignorehitpause = 1

[State -4, No dash]
type = Null
triggerall = ishelper(10371)
triggerall = var(56)
trigger1 = ((var(3)&240) > 0 && (var(3)&240) != 64) || ((var(5)&15) > 0 && ((var(5)&15) != [4,5]) && ((var(5)&15) != 1)) ;Same as above but for the BB buffer.
trigger1 = e||var(56) := 0
trigger2 = var(51) >= 8
trigger2 = e||var(56) := 0
ignorehitpause = 1

[State -4, No dash]
type = Null
triggerall = ishelper(10371)
triggerall = var(54)
trigger1 = root,name="Kanako_RP" && var(52) >= 8      ; Held for 8 ticks or more
trigger1 = e||var(54) := 0
ignorehitpause = 1

[State -4, No dash]
type = Null
triggerall = ishelper(10371)
triggerall = var(57)
trigger1 = root,name="Kanako_RP" && var(52) >= 8      ; Held for 8 ticks or more
trigger1 = e||var(57) := 0
ignorehitpause = 1

;---------------------------[COMMAND BUFFER ACTIVE]----------------------------;
; This is a single variable for two bits for each command: regular and reversed.
; These should be built upon all previous commands.
;
; Order doesn't really matter since the CMD's going to pick it all up in the
; same tick.
;
; Stores up to 32 commands. If you have even that many unique commands, either
; you're making MvC3 Dante or doing something completely wrong.
;
; I'm doing this for cleanliness, but if you're making a SF2 character, this is
; pretty much required.
;
[State -4, Command Active] ;Regular
type = Null
triggerall = ishelper(10371)
trigger1 = e||(var(59) := 0) ; INIT
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 1, 0))*((var(20)&(2**7  - 1)) > (2**6))))) ; QCF
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 0, 1))*((var(21)&(2**7  - 1)) > (2**6))))) ; QCB
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 3, 2))*((var(22)&(2**7  - 1)) > (2**6))))) ; DP
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 2, 3))*((var(23)&(2**7  - 1)) > (2**6))))) ; RDP
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 5, 4))*((var(24)&(2**9  - 1)) > (2**8))))) ; HCB
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 4, 5))*((var(25)&(2**9  - 1)) > (2**8))))) ; HCF
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 7, 6))*((var(26)&(2**7  - 1)) > (2**6))))) ; RQCF
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 6, 7))*((var(27)&(2**7  - 1)) > (2**6))))) ; RQCB
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 9, 8))*(((var(40)&(2**10  - 1)) > (2**9))||((var(48)&1)=1))))) ; QCFx2
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 8, 9))*(((var(41)&(2**10  - 1)) > (2**9))||((var(48)&2)=2))))) ; QCBx2
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 11, 10))*(((var(42)&(2**10  - 1)) > (2**9))||((var(48)&4)=4))))) ; HCFx2
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 10, 11))*(((var(43)&(2**10  - 1)) > (2**9))||((var(48)&8)=8))))) ; HCBx2
trigger1 = e||(var(59) := (var(59)|((2**12)*((var(54)&(2**6  - 1)) > (2**5))))) ; DD
trigger1 = e||(var(59) := (var(59)|((2**13)*((var(57)&(2**6  - 1)) > (2**5))))) ; UU
trigger1 = e||(var(59) := (var(59)|((2**14)*((var(58)&(2**7  - 1)) > (2**6))))) ; DDD
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 16, 15))*((var(44)&(2**8  - 1)) > (2**7))))) ; SGS
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 15, 16))*((var(45)&(2**8  - 1)) > (2**7))))) ; SGSB
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 18, 17))*((var(46)&(2**10  - 1)) > (2**9))))) ; QCF,QCB
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A && numenemy,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 17, 18))*((var(47)&(2**10  - 1)) > (2**9))))) ; QCB,QCF
trigger1 = e||(var(59) := (var(59)|(cond(cond(root,statetype != A && numenemy && !(root,name="Utsuho_RP" && root,stateno=[1000,1999]),(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), -2147483648, 2**30)*((var(55)&(2**6  - 1)) > (2**5))))) ; FF
trigger1 = e||(var(59) := (var(59)|(cond(cond(root,statetype != A && numenemy && !(root,name="Utsuho_RP" && root,stateno=[1000,1999]),(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 2**30, -2147483648)*((var(56)&(2**6  - 1)) > (2**5))))) ; BB
ignorehitpause = 1

[State -4, Command Active] ;Charge
type = Null
triggerall = ishelper(10372)
trigger1 = e||(var(59) := 0) ; INIT
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 1, 0))*((var(20)&(2**6  - 1)) > (2**5))))) ; [B]F
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 0, 1))*((var(21)&(2**6  - 1)) > (2**5))))) ; [F]B
trigger1 = e||(var(59) := (var(59)|((2**2)*((var(22)&(2**6  - 1)) > (2**5))))) ; [D]U
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 4, 3))*(((var(40)&(2**8  - 1)) > (2**7))||((var(48)&1)=1))))) ; [B]FBF
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 3, 4))*(((var(41)&(2**8  - 1)) > (2**7))||((var(48)&2)=2))))) ; [F]BFB
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 6, 5))*((var(42)&(2**8  - 1)) > (2**7))))) ; Delta
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 6, 5))*((var(43)&(2**7  - 1)) > (2**6))))) ; Delta (Alt)
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 5, 6))*((var(44)&(2**8  - 1)) > (2**7))))) ; DeltaR
trigger1 = e||(var(59) := (var(59)|((2**cond(cond(root,statetype != A,(P2Dist X < 0),root,facing=cond(teamside=2,1,-1)), 5, 6))*((var(45)&(2**7  - 1)) > (2**6))))) ; DeltaR (Alt)
ignorehitpause = 1

[State -4, Command Active] ;360/720
type = Null
triggerall = ishelper(10373)
trigger1 = e||(var(59) := 0) ; INIT
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(20)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(21)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(22)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(23)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(24)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(25)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(26)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**0)*((var(27)&(2**8  - 1)) > (2**7))))) ; 360
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(40)&(2**11  - 1)) > (2**10))||((var(48)&1)=1))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(41)&(2**11  - 1)) > (2**10))||((var(48)&2)=2))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(42)&(2**11  - 1)) > (2**10))||((var(48)&4)=4))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(43)&(2**11  - 1)) > (2**10))||((var(48)&8)=8))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(44)&(2**11  - 1)) > (2**10))||((var(48)&16)=16))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(45)&(2**11  - 1)) > (2**10))||((var(48)&32)=32))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(46)&(2**11  - 1)) > (2**10))||((var(48)&64)=64))))) ; 720
trigger1 = e||(var(59) := (var(59)|((2**1)*(((var(47)&(2**11  - 1)) > (2**10))||((var(48)&128)=128))))) ; 720
ignorehitpause = 1