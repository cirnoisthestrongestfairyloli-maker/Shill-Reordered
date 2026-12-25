
;-| Default Values |------------------------------------------------------------
[Defaults]
command.time = 15
command.buffer.time = 4

;-| Single Button |-------------------------------------------------------------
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
command = a   ;Abstract Reordered
time = 1

[Command]
name = "y"
command = b   ;Abstract Reordered
time = 1

[Command]
name = "z"
command = c   ;Abstract Reordered
time = 1

[Command]
name = "start"
command = s
time = 1

;-| Hold Dir |------------------------------------------------------------------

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

;-| Hold Button |---------------------------------------------------------------

[Command]
name = "holdbutton"
command = /a
time = 1

[Command]
name = "holdbutton"
command = /b
time = 1

[Command]
name = "holdbutton"
command = /c
time = 1

[Command]
name = "holdbutton"
command = /a   ;Abstract Reordered
time = 1

[Command]
name = "holdbutton"
command = /b   ;Abstract Reordered
time = 1

[Command]
name = "holdbutton"
command = /c   ;Abstract Reordered
time = 1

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
command = /a   ;Abstract Reordered
time = 1

[Command]
name = "holdy"
command = /b   ;Abstract Reordered
time = 1

[Command]
name = "holdz"
command = /c   ;Abstract Reordered
time = 1

[Command]
name = "holdstart"
command = /s
time = 1

[Command]
name = "holdp"
command = /a   ;Abstract Reordered
time = 1
[Command]
name = "holdp"
command = /b   ;Abstract Reordered
time = 1
[Command]
name = "holdp"
command = /c   ;Abstract Reordered
time = 1

[Command]
name = "holdk"
command = /a
time = 1
[Command]
name = "holdk"
command = /b
time = 1
[Command]
name = "holdk"
command = /c
time = 1

;===============================================================================
;================================= COMMANDS ====================================
;=| System Motions |============================================================

[Command]
name = "x+a"
command = a+b+c+x+y+z   ;Abstract Reordered
time = 1

[Command]
name = "y+b"
command = a+b+c+x+y+z   ;Abstract Reordered
time = 1

[Command]
name = "z+c"
command = a+b+c+x+y+z   ;Abstract Reordered
time = 1
;=| Super Motions |=============================================================

[Command]
name = "QCFx2PP"
command = ~D, DF, F, D, DF, F, a+b   ;Abstract Reordered
time = 25
[Command]
name = "QCFx2PP"
command = ~D, DF, F, D, DF, F, a+c   ;Abstract Reordered
time = 25
[Command]
name = "QCFx2PP"
command = ~D, DF, F, D, DF, F, b+c   ;Abstract Reordered
time = 25

;-------------------------------------------------------------------------------

[Command]
name = "QCFx2KK"
command = ~D, DF, F, D, DF, F, a+b
time = 25
[Command]
name = "QCFx2KK"
command = ~D, DF, F, D, DF, F, a+c
time = 25
[Command]
name = "QCFx2KK"
command = ~D, DF, F, D, DF, F, b+c
time = 25

;-------------------------------------------------------------------------------

[Command]
name = "QCFx2P"
command = ~D, DF, F, D, DF, F, a   ;Abstract Reordered
time = 25
[Command]
name = "QCFx2P"
command = ~D, DF, F, D, DF, F, b   ;Abstract Reordered
time = 25
[Command]
name = "QCFx2P"
command = ~D, DF, F, D, DF, F, c   ;Abstract Reordered
time = 25

[Command]
name = "QCFx2P"
command = ~D, DF, F, D, DF, F, ~a   ;Abstract Reordered
time = 25
[Command]
name = "QCFx2P"
command = ~D, DF, F, D, DF, F, ~b   ;Abstract Reordered
time = 25
[Command]
name = "QCFx2P"
command = ~D, DF, F, D, DF, F, ~c   ;Abstract Reordered
time = 25

;-------------------------------------------------------------------------------

[Command]
name = "QCFx2K"
command = ~D, DF, F, D, DF, F, a
time = 25
[Command]
name = "QCFx2K"
command = ~D, DF, F, D, DF, F, b
time = 25
[Command]
name = "QCFx2K"
command = ~D, DF, F, D, DF, F, c
time = 25

[Command]
name = "QCFx2K"
command = ~D, DF, F, D, DF, F, ~a
time = 25
[Command]
name = "QCFx2K"
command = ~D, DF, F, D, DF, F, ~b
time = 25
[Command]
name = "QCFx2K"
command = ~D, DF, F, D, DF, F, ~c
time = 25

;-------------------------------------------------------------------------------

[Command]
name = "QCBx2P"
command = ~D, DB, B, D, DB, B, a   ;Abstract Reordered
time = 20
[Command]
name = "QCBx2P"
command = ~D, DB, B, D, DB, B, b   ;Abstract Reordered
time = 20
[Command]
name = "QCBx2P"
command = ~D, DB, B, D, DB, B, c   ;Abstract Reordered
time = 20

[Command]
name = "QCBx2P"
command = ~D, DB, B, D, DB, B, ~a   ;Abstract Reordered
time = 20
[Command]
name = "QCBx2P"
command = ~D, DB, B, D, DB, B, ~b   ;Abstract Reordered
time = 20
[Command]
name = "QCBx2P"
command = ~D, DB, B, D, DB, B, ~c   ;Abstract Reordered
time = 20

;-------------------------------------------------------------------------------

[Command]
name = "DD2KK"
command = ~D, D, a+b
time = 30
[Command]
name = "DD2KK"
command = ~D, D, a+c
time = 30
[Command]
name = "DD2KK"
command = ~D, D, b+c
time = 30

;-------------------------------------------------------------------------------

[Command]
name = "DD2PP"
command = ~D, D, a+b   ;Abstract Reordered
time = 30
[Command]
name = "DD2PP"
command = ~D, D, b+c   ;Abstract Reordered
time = 30
[Command]
name = "DD2PP"
command = ~D, D, a+c   ;Abstract Reordered
time = 30

;-------------------------------------------------------------------------------

[Command]
name = "RagingDemon"
command = a, a, F, a, c   ;Abstract Reordered
time = 40

[Command]
name = "RagingDemon"
command = a, a, F, a+c   ;Abstract Reordered
time = 34

[Command]
name = "RagingDemon"
command = a, a, F+a+c   ;Abstract Reordered
time = 28

[Command]
name = "RagingDemon"
command = a, a, F, a, c   ;Abstract Reordered
time = 40
buffer.time = 5

[Command]
name = "RagingDemon"
command = a, a, F, a+c   ;Abstract Reordered
time = 32
buffer.time = 5

[Command]
name = "RagingDemon"
command = a, a, F+a+c   ;Abstract Reordered
time = 24
buffer.time = 5

;=| EX Motions |================================================================

[Command]
name = "ChargeDU_PP"
command = ~35$D, $U, a+b   ;Abstract Reordered
time = 15
[Command]
name = "ChargeDU_PP"
command = ~35$D, $U, b+c   ;Abstract Reordered
time = 15
[Command]
name = "ChargeDU_pp"
command = ~35$D, $U, a+c   ;Abstract Reordered
time = 15

;-------------------------------------------------------------------------------

[Command]
name = "HCF_PP"
command = ~B, D, F, a+b   ;Abstract Reordered
[Command]
name = "HCF_PP"
command = ~B, D, F, a+c   ;Abstract Reordered
[Command]
name = "HCF_PP"
command = ~B, D, F, b+c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "HCB_PP"
command = ~F, D, B, a+b   ;Abstract Reordered
[Command]
name = "HCB_PP"
command = ~F, D, B, a+c   ;Abstract Reordered
[Command]
name = "HCB_PP"
command = ~F, D, B, b+c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "QCF_PPP"
command = ~D, DF, F, a+b+c   ;Abstract Reordered

[Command]
name = "QCF_PPP"
command = ~D, F, a+b+c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "QCF_PP"
command = ~D, DF, F, a+b   ;Abstract Reordered
[Command]
name = "QCF_PP"
command = ~D, DF, F, a+c   ;Abstract Reordered
[Command]
name = "QCF_PP"
command = ~D, DF, F, b+c   ;Abstract Reordered
;-------------------------------------------------------------------------------

[Command]
name = "QCB_PP"
command = ~D, DB, B, a+b   ;Abstract Reordered
[Command]
name = "QCB_PP"
command = ~D, DB, B, a+c   ;Abstract Reordered
[Command]
name = "QCB_PP"
command = ~D, DB, B, b+c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "DP_PP"
command = ~F, D, DF, a+b   ;Abstract Reordered
[Command]
name = "DP_PP"
command = ~F, D, DF, a+c   ;Abstract Reordered
[Command]
name = "DP_PP"
command = ~F, D, DF, b+c   ;Abstract Reordered
;-------------------------------------------------------------------------------

[Command]
name = "DP_KK"
command = ~F, D, DF, a+b
[Command]
name = "DP_KK"
command = ~F, D, DF, a+c
[Command]
name = "DP_KK"
command = ~F, D, DF, b+c
;-------------------------------------------------------------------------------

[Command]
name = "QCB_KK"
command = ~D, DB, B, a+b
[Command]
name = "QCB_KK"
command = ~D, DB, B, b+c
[Command]
name = "QCB_KK"
command = ~D, DB, B, a+c

;-------------------------------------------------------------------------------

[Command]
name = "QCF_KK"
command = ~D, DF, F, a+b
[Command]
name = "QCF_KK"
command = ~D, DF, F, b+c
[Command]
name = "QCF_KK"
command = ~D, DF, F, a+c



;=| Special Motions |===========================================================

[Command]
name = "DP_a"
command = ~F, D, DF, a
[Command]
name = "DP_b"
command = ~F, D, DF, b
[Command]
name = "DP_c"
command = ~F, D, DF, c

[Command]
name = "DP_a"
command = ~F, D, DF, ~a
[Command]
name = "DP_b"
command = ~F, D, DF, ~b
[Command]
name = "DP_c"
command = ~F, D, DF, ~c

;-------------------------------------------------------------------------------

[Command]
name = "DP_x"
command = ~F, D, DF, a   ;Abstract Reordered
[Command]
name = "DP_y"
command = ~F, D, DF, b   ;Abstract Reordered
[Command]
name = "DP_z"
command = ~F, D, DF, c   ;Abstract Reordered

[Command]
name = "DP_x"
command = ~F, D, DF, ~a   ;Abstract Reordered
[Command]
name = "DP_y"
command = ~F, D, DF, ~b   ;Abstract Reordered
[Command]
name = "DP_z"
command = ~F, D, DF, ~c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "DPB_x"
command = ~B, D, DB, a   ;Abstract Reordered
[Command]
name = "DPB_y"
command = ~B, D, DB, b   ;Abstract Reordered
[Command]
name = "DPB_z"
command = ~B, D, DB, c   ;Abstract Reordered

[Command]
name = "DPB_x"
command = ~B, D, DB, ~a   ;Abstract Reordered
[Command]
name = "DPB_y"
command = ~B, D, DB, ~b   ;Abstract Reordered
[Command]
name = "DPB_z"
command = ~B, D, DB, ~c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "QCF_x"
command = ~D, DF, F, a   ;Abstract Reordered
time = 20
[Command]
name = "QCF_y"
command = ~D, DF, F, b   ;Abstract Reordered
time = 20
[Command]
name = "QCF_z"
command = ~D, DF, F, c   ;Abstract Reordered
time = 20

[Command]
name = "QCF_x"
command = ~D, DF, F, ~a   ;Abstract Reordered
time = 20
[Command]
name = "QCF_y"
command = ~D, DF, F, ~b   ;Abstract Reordered
time = 20
[Command]
name = "QCF_z"
command = ~D, DF, F, ~c   ;Abstract Reordered
time = 20

;-------------------------------------------------------------------------------

[Command]
name = "QCF_a"
command = ~D, DF, F, a
time = 20
[Command]
name = "QCF_b"
command = ~D, DF, F, b
time = 20
[Command]
name = "QCF_c"
command = ~D, DF, F, c
time = 20

[Command]
name = "QCF_a"
command = ~D, DF, F, ~a
time = 20
[Command]
name = "QCF_b"
command = ~D, DF, F, ~b
time = 20
[Command]
name = "QCF_c"
command = ~D, DF, F, ~c
time = 20

;-------------------------------------------------------------------------------

[Command]
name = "QCB_x"
command = ~D, DB, B, a   ;Abstract Reordered
[Command]
name = "QCB_y"
command = ~D, DB, B, b   ;Abstract Reordered
[Command]
name = "QCB_z"
command = ~D, DB, B, c   ;Abstract Reordered

[Command]
name = "QCB_x"
command = ~D, DB, B, ~a   ;Abstract Reordered
[Command]
name = "QCB_y"
command = ~D, DB, B, ~b   ;Abstract Reordered
[Command]
name = "QCB_z"
command = ~D, DB, B, ~c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "QCB_a"
command = ~D, DB, B, a
[Command]
name = "QCB_b"
command = ~D, DB, B, b
[Command]
name = "QCB_c"
command = ~D, DB, B, c

[Command]
name = "QCB_a"
command = ~D, DB, B, ~a
[Command]
name = "QCB_b"
command = ~D, DB, B, ~b
[Command]
name = "QCB_c"
command = ~D, DB, B, ~c

;-------------------------------------------------------------------------------

[Command]
name = "HCF_x"
command = ~B, D, F, a   ;Abstract Reordered
[Command]
name = "HCF_y"
command = ~B, D, F, b   ;Abstract Reordered
[Command]
name = "HCF_z"
command = ~B, D, F, c   ;Abstract Reordered

[Command]
name = "HCF_x"
command = ~B, D, F, ~a   ;Abstract Reordered
[Command]
name = "HCF_y"
command = ~B, D, F, ~b   ;Abstract Reordered
[Command]
name = "HCF_z"
command = ~B, D, F, ~c   ;Abstract Reordered

[Command]
name = "HCF_x"
command = ~DB, D, F, a   ;Abstract Reordered
[Command]
name = "HCF_y"
command = ~DB, D, F, b   ;Abstract Reordered
[Command]
name = "HCF_z"
command = ~DB, D, F, c   ;Abstract Reordered

[Command]
name = "HCF_x"
command = ~DB, D, F, ~a   ;Abstract Reordered
[Command]
name = "HCF_y"
command = ~DB, D, F, ~b   ;Abstract Reordered
[Command]
name = "HCF_z"
command = ~DB, D, F, ~c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "HCB_x"
command = ~F, D, B, a   ;Abstract Reordered
[Command]
name = "HCB_y"
command = ~F, D, B, b   ;Abstract Reordered
[Command]
name = "HCB_z"
command = ~F, D, B, c   ;Abstract Reordered

[Command]
name = "HCB_x"
command = ~F, D, B, ~a   ;Abstract Reordered
[Command]
name = "HCB_y"
command = ~F, D, B, ~b   ;Abstract Reordered
[Command]
name = "HCB_z"
command = ~F, D, B, ~c   ;Abstract Reordered

[Command]
name = "HCB_x"
command = ~DF, D, B, a   ;Abstract Reordered
[Command]
name = "HCB_y"
command = ~DF, D, B, b   ;Abstract Reordered
[Command]
name = "HCB_z"
command = ~DF, D, B, c   ;Abstract Reordered

[Command]
name = "HCB_x"
command = ~DF, D, B, ~a   ;Abstract Reordered
[Command]
name = "HCB_y"
command = ~DF, D, B, ~b   ;Abstract Reordered
[Command]
name = "HCB_z"
command = ~DF, D, B, ~c   ;Abstract Reordered

;-------------------------------------------------------------------------------

[Command]
name = "DP_PPP"
command = ~F, D, DF, a+b+c   ;Abstract Reordered
[Command]
name = "DP_KKK"
command = ~F, D, DF, a+b+c

[Command]
name = "DPB_PPP"
command = ~B, D, DB, a+b+c   ;Abstract Reordered
[Command]
name = "DPB_KKK"
command = ~B, D, DB, a+b+c

;-------------------------------------------------------------------------------

[Command]
name = "ChargeDU_x"
command = ~35$D, $U, ~a   ;Abstract Reordered
time = 15

[Command]
name = "ChargeDU_y"
command = ~35$D, $U, ~b   ;Abstract Reordered
time = 15

[Command]
name = "ChargeDU_z"
command = ~35$D, $U, ~c   ;Abstract Reordered
time = 15

[Command]
name = "ChargeDU_x"
command = ~35$D, $U, a   ;Abstract Reordered
time = 15

[Command]
name = "ChargeDU_y"
command = ~35$D, $U, b   ;Abstract Reordered
time = 15

[Command]
name = "ChargeDU_z"
command = ~35$D, $U, c   ;Abstract Reordered
time = 15

;=| Double Tap |================================================================
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;=| Recover |===================================================================
[Command]
name = "recoverf"     ;Required (do not remove)
command = F, F
time = 20

[Command]
name = "recoverb"     ;Required (do not remove)
command = B, B
time = 20

;=| Button Combination |========================================================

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







;=| Dir + Button |==============================================================

[Command]
name = "back_x"
command = /$B,a   ;Abstract Reordered
time = 1

[Command]
name = "back_y"
command = /$B,b   ;Abstract Reordered
time = 1

[Command]
name = "back_z"
command = /$B,c   ;Abstract Reordered
time = 1

[Command]
name = "down_x"
command = /$D,a   ;Abstract Reordered
time = 1

[Command]
name = "down_y"
command = /$D,b   ;Abstract Reordered
time = 1

[Command]
name = "down_z"
command = /$D,c   ;Abstract Reordered
time = 1

[Command]
name = "fwd_x"
command = /$F,a   ;Abstract Reordered
time = 1

[Command]
name = "fwd_y"
command = /$F,b   ;Abstract Reordered
time = 1

[Command]
name = "fwd_z"
command = /$F,c   ;Abstract Reordered
time = 1

[Command]
name = "up_x"
command = /$U,a   ;Abstract Reordered
time = 1

[Command]
name = "up_y"
command = /$U,b   ;Abstract Reordered
time = 1

[Command]
name = "up_z"
command = /$U,c   ;Abstract Reordered
time = 1

[Command]
name = "back_a"
command = /$B,a
time = 1

[Command]
name = "back_b"
command = /$B,b
time = 1

[Command]
name = "back_c"
command = /$B,c
time = 1

[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

[Command]
name = "down_c"
command = /$D,c
time = 1

[Command]
name = "fwd_a"
command = /$F,a
time = 1

[Command]
name = "fwd_b"
command = /$F,b
time = 1

[Command]
name = "fwd_c"
command = /$F,c
time = 1

[Command]
name = "up_a"
command = /$U,a
time = 1

[Command]
name = "up_b"
command = /$U,b
time = 1

[Command]
name = "up_c"
command = /$U,c
time = 1
;=| Single Direction |==========================================================

[Command]
name = "Up"
command = U
time = 5
[Command]
name = "Forward"
command = F
time = 5
[Command]
name = "Down"
command = D
time = 5
[Command]
name = "Back"
command = B
time = 1

;=| Release Direction |=========================================================

[Command]
name="rlsfwd"
command=~$F
time=1

[Command]
name="rlsback"
command=~$B
time=1

[Command]
name="rlsup"
command=~$U
time=1

[Command]
name="rlsdown"
command=~$D
time=1

;=| Release Button |============================================================

[Command]
name="rlsx"
command=~a   ;Abstract Reordered
time=1

[Command]
name="rlsy"
command=~b   ;Abstract Reordered
time=1

[Command]
name="rlsz"
command=~c   ;Abstract Reordered
time=1

[Command]
name="rlsa"
command=~a
time=1

[Command]
name="rlsb"
command=~b
time=1

[Command]
name="rlsc"
command=~c
time=1

;=| Order |=================================================================

;Tick Fix
;Supers
;Ex Moves
;Special Moves
;System
;Normal Attacks
;AI

;===========================================================================
;--------------------------------- Statedef -1 -----------------------------
;===========================================================================

;==============================================================================
;Abstract Reordered: A/B/C = light/medium/heavy, X = Ashura Senku, Y = grab, Z = parry,
;A+B+C = burst, hold B+C = power charge. Raging Demon: A, A, F, A, C (his own input).
;==============================================================================
[Command]
name = "ar_lv3"
command = ~F, B, DB, D, DF, F, c
time = 25

[Command]
name = "ar_236236_lv2"
command = ~D, DF, F, D, DF, F, b+c
time = 25

[Command]
name = "ar_236236"
command = ~D, DF, F, D, DF, F, a+b
time = 25

[Command]
name = "ar_236236"
command = ~D, DF, F, D, DF, F, a+c
time = 25

[Command]
name = "ar_214214_lv2"
command = ~D, DB, B, D, DB, B, b+c
time = 25

[Command]
name = "ar_214214"
command = ~D, DB, B, D, DB, B, a+b
time = 25

[Command]
name = "ar_214214"
command = ~D, DB, B, D, DB, B, a+c
time = 25

[Command]
name = "ar_623_ex"
command = ~F, D, DF, a+b
time = 15

[Command]
name = "ar_623_ex"
command = ~F, D, DF, b+c
time = 15

[Command]
name = "ar_623_ex"
command = ~F, D, DF, a+c
time = 15

[Command]
name = "ar_623a"
command = ~F, D, DF, a
time = 15

[Command]
name = "ar_623"
command = ~F, D, DF, a
time = 15

[Command]
name = "ar_623b"
command = ~F, D, DF, b
time = 15

[Command]
name = "ar_623"
command = ~F, D, DF, b
time = 15

[Command]
name = "ar_623c"
command = ~F, D, DF, c
time = 15

[Command]
name = "ar_623"
command = ~F, D, DF, c
time = 15

[Command]
name = "ar_236_ex"
command = ~D, DF, F, a+b
time = 15

[Command]
name = "ar_236_ex"
command = ~D, DF, F, b+c
time = 15

[Command]
name = "ar_236_ex"
command = ~D, DF, F, a+c
time = 15

[Command]
name = "ar_236a"
command = ~D, DF, F, a
time = 15

[Command]
name = "ar_236"
command = ~D, DF, F, a
time = 15

[Command]
name = "ar_236b"
command = ~D, DF, F, b
time = 15

[Command]
name = "ar_236"
command = ~D, DF, F, b
time = 15

[Command]
name = "ar_236c"
command = ~D, DF, F, c
time = 15

[Command]
name = "ar_236"
command = ~D, DF, F, c
time = 15

[Command]
name = "ar_214_ex"
command = ~D, DB, B, a+b
time = 15

[Command]
name = "ar_214_ex"
command = ~D, DB, B, b+c
time = 15

[Command]
name = "ar_214_ex"
command = ~D, DB, B, a+c
time = 15

[Command]
name = "ar_214a"
command = ~D, DB, B, a
time = 15

[Command]
name = "ar_214"
command = ~D, DB, B, a
time = 15

[Command]
name = "ar_214b"
command = ~D, DB, B, b
time = 15

[Command]
name = "ar_214"
command = ~D, DB, B, b
time = 15

[Command]
name = "ar_214c"
command = ~D, DB, B, c
time = 15

[Command]
name = "ar_214"
command = ~D, DB, B, c
time = 15

[Command]
name = "ar_22_ex"
command = ~D, D, a+b
time = 15

[Command]
name = "ar_22_ex"
command = ~D, D, b+c
time = 15

[Command]
name = "ar_22_ex"
command = ~D, D, a+c
time = 15

[Command]
name = "ar_22a"
command = ~D, D, a
time = 15

[Command]
name = "ar_22"
command = ~D, D, a
time = 15

[Command]
name = "ar_22b"
command = ~D, D, b
time = 15

[Command]
name = "ar_22"
command = ~D, D, b
time = 15

[Command]
name = "ar_22c"
command = ~D, D, c
time = 15

[Command]
name = "ar_22"
command = ~D, D, c
time = 15

[Command]
name = "ar_x"
command = x
time = 1

[Command]
name = "ar_y"
command = y
time = 1

[Command]
name = "ar_parry"
command = z
time = 1

[Command]
name = "BURST"
command = y+z
time = 4
buffer.time = 4

[Command]
name = "BURST"
command = a+b+c
time = 4
buffer.time = 4

[Command]
name = "ar_hold_b"
command = /b
time = 1

[Command]
name = "ar_hold_c"
command = /c
time = 1

[Command]
name = "ar_two"
command = a+b
time = 1

[Command]
name = "ar_two"
command = b+c
time = 1

[Command]
name = "ar_two"
command = a+c
time = 1

[Statedef -1]

[State -1, Tick Fix]
type = ctrlset
triggerall = !ctrl
trigger1 = (stateno=52 || stateno=105 || stateno=5120) && !animtime
trigger2 = (stateno=[200,499]) && !animtime
trigger3 = (stateno=5001 || stateno=5011 || stateno=151 || stateno=153) && hitover
value = 1
;---------------------------------------------------------------------------

;Abstract Reordered: burst cooldown map(ar_bcd) (75 s); a combo that took 15% of life shortens it
[State -1, AR burst round reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_bcd"
value = 0
ignorehitpause = 1

[State -1, AR burst recharge]
type = MapAdd
triggerall = !IsHelper
triggerall = RoundState = 2
trigger1 = map(ar_bcd) > 0
map = "ar_bcd"
value = -1
ignorehitpause = 1

[State -1, AR burst comeback]
type = MapAdd
triggerall = !IsHelper
triggerall = map(ar_bcd) > 0
trigger1 = movetype = H && Life < map(ar_llife) && map(ar_cstart) - Life > LifeMax * 0.15
map = "ar_bcd"
value = -30
ignorehitpause = 1

[State -1, AR burst clamp]
type = MapSet
triggerall = !IsHelper
trigger1 = map(ar_bcd) < 0
map = "ar_bcd"
value = 0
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
value = 4000
ignorehitpause = 1

[State -1, AR tag super _ar_c3]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "_ar_c3"
value = 3000
ignorehitpause = 1

[State -1, AR shared burst]
type = MapSet
triggerall = !IsHelper && map(_ar_bshare) > 0
trigger1 = 1
map = "ar_bcd"
value = map(_ar_bshare) - 1
ignorehitpause = 1

[State -1, AR burst combo start]
type = MapSet
triggerall = !IsHelper
trigger1 = movetype != H
map = "ar_cstart"
value = Life
ignorehitpause = 1

[State -1, AR burst last life]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_llife"
value = Life
ignorehitpause = 1

;Abstract Reordered: Satsui no Hado (fills on damage dealt and taken; full = 8 s of free Ashura Senku)
[State -1, AR satsui round reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_satsui"
value = 0

[State -1, AR mode round reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState != 2
map = "ar_mode"
value = 0

[State -1, AR satsui dealt]
type = MapAdd
triggerall = !IsHelper
triggerall = RoundState = 2 && map(ar_mode) <= 0 && numenemy
triggerall = map(ar_elife) > (enemynear, life)
trigger1 = enemynear, movetype = H
map = "ar_satsui"
value = floor((map(ar_elife) - (enemynear, life)) * 1.8)
ignorehitpause = 1

[State -1, AR satsui taken]
type = MapAdd
triggerall = !IsHelper
triggerall = RoundState = 2 && map(ar_mode) <= 0
trigger1 = map(ar_mylife) > life
map = "ar_satsui"
value = floor((map(ar_mylife) - life) * 2.2)
ignorehitpause = 1

[State -1, AR enemy life]
type = MapSet
triggerall = !IsHelper
trigger1 = numenemy
map = "ar_elife"
value = enemynear, life
ignorehitpause = 1

[State -1, AR my life]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_mylife"
value = life
ignorehitpause = 1

[State -1, AR mode drain]
type = MapAdd
triggerall = !IsHelper
trigger1 = map(ar_mode) > 0
map = "ar_mode"
value = -1

[State -1, AR mode start]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState = 2 && map(ar_satsui) >= 1000 && map(ar_mode) <= 0
map = "ar_mode"
value = 480
ignorehitpause = 1

[State -1, AR mode sound]
type = PlaySnd
triggerall = !IsHelper
trigger1 = map(ar_mode) = 480
value = s3,3

[State -1, AR mode spent]
type = MapSet
triggerall = !IsHelper
trigger1 = map(ar_mode) > 0
map = "ar_satsui"
value = 0
ignorehitpause = 1

[State -1, AR mode no recharge]
type = MapSet
triggerall = !IsHelper
trigger1 = map(ar_mode) > 0
map = "ar_ash"
value = 0
ignorehitpause = 1

[State -1, AR mode glow]
type = PalFX
triggerall = !IsHelper
trigger1 = map(ar_mode) > 0 && movetype != H
time = 1
add = 30, -20, 20
sinadd = 80, 0, 60, 24

[State -1, AR ashura ready flash]
type = PalFX
triggerall = !IsHelper
trigger1 = map(ar_ash) = 1
time = 8
add = 140, 60, 170

;Abstract Reordered: Ashura Senku cooldown
[State -1, AR ashura round reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_ash"
value = 0
ignorehitpause = 1

[State -1, AR ashura recharge]
type = MapAdd
triggerall = !IsHelper
triggerall = RoundState = 2
trigger1 = map(ar_ash) > 0
map = "ar_ash"
value = -1
ignorehitpause = 1

[State -1, AR ashura used]
type = MapSet
triggerall = !IsHelper
trigger1 = (stateno = 1400 || stateno = 1401) && Time = 0
map = "ar_ash"
value = 180
ignorehitpause = 1

[State -1, AR lifebar ar_mlabel]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_mlabel"
value = 27
ignorehitpause = 1

[State -1, AR lifebar ar_meter]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_meter"
value = ifelse(map(ar_mode) > 0, 1000.0 * map(ar_mode) / 480.0, map(ar_satsui))
ignorehitpause = 1

[State -1, AR shared gauge]
type = MapSet
triggerall = !IsHelper && map(_ar_gshare) > 0 && map(ar_mode) <= 0
trigger1 = 1
map = "ar_satsui"
value = map(_ar_gshare) - 1
ignorehitpause = 1

[State -1, AR lifebar ar_bhas]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_bhas"
value = 1
ignorehitpause = 1

[State -1, AR burst]
type = SelfState   ;always this character's own burst, even while held in one of the opponent's states
value = ifelse(StateType = A, 7751, 7750)
triggerall = !IsHelper
triggerall = command = "BURST" || (InputTime(y) = [1, 4] && InputTime(z) = [1, 4]) || (InputTime(a) = [1, 4] && InputTime(b) = [1, 4] && InputTime(c) = [1, 4])   ;all pressed within 4 frames of each other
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
triggerall = RoundState = 2
triggerall = command = "ar_parry"
trigger1 = ctrl

[State -1, Lvl3 Raging Demon]
type = changestate
value = 4000
triggerall = !AIlevel
triggerall = stateno != 4000
triggerall = command = "RagingDemon"
triggerall = power >=3000
triggerall = roundstate = 2 && statetype != A
trigger1 = ctrl || stateno = 40 || stateno = 52 || stateno = [200,230]
trigger2 = (stateno=[200,699]) && movecontact
trigger3 = stateno = 1000 && numhelper(1080) && var(20);Hadoken
trigger4 = (stateno=[1100,1302]) && movecontact
trigger5 = stateno = 1001 && numhelper(1089) && var(20);Fire Hadoken
trigger6 = stateno = 1010 && numhelper(1085) && var(20);Zanku Hadoken
trigger7 = (stateno=[2000,2210]) && movecontact
trigger8 = stateno = 2000 && numhelper(2085) && var(20);Ex Hadoken
;---------------------------------------------------------------------------

;Abstract Reordered: supers
[State -1, Lvl3 Sip of Calamity]
type = changestate
triggerall = command = "ar_lv3"
value = 3200
triggerall = !AIlevel
triggerall = stateno != 3200
;triggerall = power >=3000
triggerall = roundstate = 2 && statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
trigger3 = stateno = 1000 && numhelper(1080) && var(20);Hadoken
trigger4 = (stateno=[1100,1302]) && movecontact
trigger5 = stateno = 1001 && numhelper(1089) && var(20);Fire Hadoken
trigger6 = stateno = 1010 && numhelper(1085) && var(20);Zanku Hadoken
trigger7 = (stateno=[2000,2210]) && movecontact
trigger8 = stateno = 2000 && numhelper(2085) && var(20);Ex Hadoken
;---------------------------------------------------------------------------

[State -1, Lvl2 Adamant Cleaver]
type = changestate
triggerall = command = "ar_214214_lv2"
value = 3300
triggerall = !AIlevel
triggerall = stateno != 3300
triggerall = power >=2000
triggerall = roundstate = 2 && statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
trigger3 = stateno = 1000 && numhelper(1080) && var(20);Hadoken
trigger4 = (stateno=[1100,1302]) && movecontact
trigger5 = stateno = 1001 && numhelper(1089) && var(20);Fire Hadoken
trigger6 = stateno = 1010 && numhelper(1085) && var(20);Zanku Hadoken
trigger7 = (stateno=[2000,2210]) && movecontact
trigger8 = stateno = 2000 && numhelper(2085) && var(20);Ex Hadoken
;---------------------------------------------------------------------------

[State -1, Lvl2 Empyrean's End]
type = changestate
triggerall = command = "ar_214214"
value = 3100
triggerall = !AIlevel
triggerall = stateno != 3100
triggerall = power >=2000
triggerall = roundstate = 2 && statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
trigger3 = stateno = 1000 && numhelper(1080) && var(20);Hadoken
trigger4 = (stateno=[1100,1302]) && movecontact
trigger5 = stateno = 1001 && numhelper(1089) && var(20);Fire Hadoken
trigger6 = stateno = 1010 && numhelper(1085) && var(20);Zanku Hadoken
trigger7 = (stateno=[2000,2210]) && movecontact
trigger8 = stateno = 2000 && numhelper(2085) && var(20);Ex Hadoken
;---------------------------------------------------------------------------

[State -1, Lvl1 Tenma Gou Zankuu]
type = changestate
triggerall = command = "ar_236236"
value = 3010
triggerall = !AIlevel
triggerall = stateno != 3010
triggerall = power >=1000
triggerall = roundstate = 2 && statetype = A
;triggerall = (numhelper(3075) = 0);shinku hadoken
trigger1 = ctrl
trigger2 = (stateno=[600,699]) && movecontact
trigger3 = stateno = 1010 && numhelper(1085) && var(20);Zanku Hadoken
trigger4 = (stateno=[1100,1302]) && movecontact
trigger5 = (stateno=[2000,2210]) && movecontact
trigger6 = stateno = 2010 && numhelper(2087) && var(20);Ex Zanku Hadoken

;===========================================================================
;----------------------------- EX Attacks ----------------------------------
;===========================================================================
;[State -1, EX 100 Shiki: Oniyaki]
;type = ChangeState
;value = 2100
;triggerall = !AIlevel
;triggerall = power >=500
;triggerall = Statetype != A
;triggerall = helper(9999), command = "DP_PP"
;trigger1 = ctrl
;trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Lvl1 Messatsu Gou Hadou]
type = changestate
triggerall = command = "ar_236236"
value = 3000
triggerall = !AIlevel
triggerall = stateno != 3000
triggerall = power >=1000
triggerall = roundstate = 2 && statetype != A
;triggerall = (numhelper(3070) = 0);shinku hadoken
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
trigger3 = stateno = 1000 && numhelper(1080) && var(20);Hadoken
trigger4 = (stateno=[1100,1302]) && movecontact
trigger5 = stateno = 1001 && numhelper(1089) && var(20);Fire Hadoken
trigger6 = stateno = 1010 && numhelper(1085) && var(20);Zanku Hadoken
trigger7 = (stateno=[2000,2210]) && movecontact
trigger8 = stateno = 2000 && numhelper(2085) && var(20);Ex Hadoken
;---------------------------------------------------------------------------

;Abstract Reordered: EX specials (two attacks, half a bar)
[State -1, EX Gou Shoryuuken]
type = ChangeState
triggerall = command = "ar_623_ex"
value = 2100
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, EX Zanku Hadoken]
type = ChangeState
triggerall = command = "ar_236_ex"
value = 2010
triggerall = !AIlevel
triggerall = power >= 500
triggerall = Statetype = A
triggerall = (numhelper(2085) = 0);ex hadoken
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, EX Gou Hadoken]
type = ChangeState
triggerall = command = "ar_236_ex"
value = 2000
triggerall = !AIlevel
triggerall = power >= 500
triggerall = Statetype != A
triggerall = (numhelper(2085) = 0);ex hadoken
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, EX Air Tatzumaki]
type = ChangeState
triggerall = command = "ar_214_ex"
value = 2210
triggerall = !AIlevel
triggerall = Statetype = A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, EX Tatzumaki]
type = ChangeState
triggerall = command = "ar_214_ex"
value = 2200
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, EX Demon Raid]
type = ChangeState
triggerall = command = "ar_22_ex"
value = 2300
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact


;===========================================================================
;----------------------------- Special Attacks -----------------------------
;===========================================================================

;Abstract Reordered: Demon Raid follow-ups (A / B = Demon Blade, C = Demon Guillotine)
[State -1, AR raid teleport]
type = ChangeState
triggerall = !IsHelper
value = 7795
triggerall = !AIlevel && RoundState = 2 && statetype = A
triggerall = command = "ar_x"
triggerall = (stateno = [1300,1302]) || stateno = 2300
trigger1 = time = [16,28]

[State -1, Demon Blade]
type = ChangeState
triggerall = command = "a" || command = "b"
value = 1320
triggerall = !AIlevel
triggerall = Statetype = A
triggerall = (stateno = [1300,1302]) || stateno = 2300
trigger1 = time = [20,25]
;---------------------------------------------------------------------------

[State -1, Demon Guillotine]
type = ChangeState
triggerall = command = "c"
value = 1350
triggerall = !AIlevel
triggerall = Statetype = A
triggerall = (stateno = [1300,1302]) || stateno = 2300
trigger1 = time = [20,25]
;---------------------------------------------------------------------------

;Abstract Reordered: specials
[State -1, Gou Shoryuuken Light]
type = ChangeState
triggerall = command = "ar_623a"
value = 1100
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,449]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Gou Shoryuuken Medium]
type = ChangeState
triggerall = command = "ar_623b"
value = 1101
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Gou Shoryuuken Heavy]
type = ChangeState
triggerall = command = "ar_623c"
value = 1102
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Air Tatzumaki Light]
type = ChangeState
triggerall = command = "ar_214a"
value = 1210
triggerall = !AIlevel
triggerall = Statetype = A
triggerall = stateno !=[100,106]
triggerall = stateno != 646;dive kick
trigger1 = ctrl
trigger2 = (stateno=[600,650]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Tatzumaki Light]
type = ChangeState
triggerall = command = "ar_214a"
value = 1200
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Air Tatzumaki Medium]
type = ChangeState
triggerall = command = "ar_214b"
value = 1211
triggerall = !AIlevel
triggerall = Statetype = A
triggerall = stateno !=[100,106]
triggerall = stateno != 646;dive kick
trigger1 = ctrl
trigger2 = (stateno=[600,650]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Tatzumaki Medium]
type = ChangeState
triggerall = command = "ar_214b"
value = 1201
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Air Tatzumaki Heavy]
type = ChangeState
triggerall = command = "ar_214c"
value = 1212
triggerall = !AIlevel
triggerall = Statetype = A
triggerall = stateno !=[100,106]
triggerall = stateno != 646;dive kick
trigger1 = ctrl
trigger2 = (stateno=[600,650]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Tatzumaki Heavy]
type = ChangeState
triggerall = command = "ar_214c"
value = 1202
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;ignorehitpause = 1
;---------------------------------------------------------------------------

[State -1, Light Demon Raid]
type = ChangeState
triggerall = command = "ar_22a"
value = 1300
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;---------------------------------------------------------------------------

[State -1, Medium Demon Raid]
type = ChangeState
triggerall = command = "ar_22b"
value = 1301
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;---------------------------------------------------------------------------

[State -1, Heavy Demon Raid]
type = ChangeState
triggerall = command = "ar_22c"
value = 1302
triggerall = !AIlevel
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;---------------------------------------------------------------------------

[State -1, Air Gou Hadoken]
type = ChangeState
triggerall = command = "ar_236"
value = 1010
triggerall = !AIlevel
triggerall = (numhelper(1080) = 0);hadoken
triggerall = (numhelper(1085) = 0);gou hadoken
triggerall = (numhelper(1089) = 0);fire hadoken
triggerall = stateno != 646;dive kick
triggerall = Statetype = A
trigger1 = ctrl
trigger2 = (stateno=[600,650]) && movecontact
;---------------------------------------------------------------------------
;[State -1, Shakunetsu Hadoken]
;type = ChangeState
;value = 1700
;triggerall = !AIlevel
;triggerall = (numhelper(1080) = 0)
;triggerall = (numhelper(1090) = 0)
;triggerall = (numhelper(2090) = 0)
;triggerall = Statetype != A
;triggerall = command = "QCF_a"
;trigger1 = ctrl
;trigger2 = (stateno=[200,449]) && movecontact
;---------------------------------------------------------------------------

[State -1, Gou Hadoken]
type = ChangeState
triggerall = command = "ar_236"
value = 1000
triggerall = !AIlevel
triggerall = (numhelper(1080) = 0);hadoken
triggerall = (numhelper(1085) = 0);gou hadoken
triggerall = (numhelper(1089) = 0);fire hadoken
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = (stateno=[200,699]) && movecontact
;---------------------------------------------------------------------------

;Abstract Reordered: Ashura Senku on X (back + X goes backwards), Oboro Throw and throw on Y, charge hold B+C
[State -1, AR guard cancel cost]
type = PowerAdd
triggerall = !AIlevel && !IsHelper
triggerall = command = "ar_two"
triggerall = command = "holdfwd"
triggerall = RoundState = 2 && power >= 1000
triggerall = statetype != A
trigger1 = stateno = [150,153]
value = -1000

[State -1, AR guard cancel]
type = ChangeState
value = 1100
triggerall = !AIlevel && !IsHelper
triggerall = command = "ar_two"
triggerall = command = "holdfwd"
triggerall = RoundState = 2
triggerall = statetype != A
trigger1 = stateno = [150,153]

[State -1, AR launcher jump]
type = ChangeState
value = 40
triggerall = !AIlevel && !IsHelper
triggerall = command = "holdup"
trigger1 = stateno = 420
trigger1 = movehit

[State -1, AR air dash reset]
type = MapSet
triggerall = !IsHelper
trigger1 = statetype != A
map = "ar_airdash"
value = 0
ignorehitpause = 1

[State -1, AR air dash]
type = ChangeState
value = 7770
triggerall = !AIlevel && !IsHelper
triggerall = command = "FF"
triggerall = statetype = A && pos y < -25 && map(ar_airdash) = 0
trigger1 = ctrl
trigger2 = (stateno = [600,650]) && movecontact

[State -1, AR air back dash]
type = ChangeState
value = 7771
triggerall = !AIlevel && !IsHelper
triggerall = command = "BB"
triggerall = statetype = A && pos y < -25 && map(ar_airdash) = 0
trigger1 = ctrl
trigger2 = (stateno = [600,650]) && movecontact

[State -1, AR ashura back]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "ar_x"
triggerall = map(ar_ash) = 0
triggerall = RoundState = 2
triggerall = command = "holdback"
trigger1 = ctrl
trigger2 = stateno = 100
trigger3 = map(ar_mode) > 0 && stateno = [200, 699]
trigger3 = movecontact
value = 1401

[State -1, AR ashura forward]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "ar_x"
triggerall = map(ar_ash) = 0
triggerall = RoundState = 2
triggerall = command != "holdback"
trigger1 = ctrl
trigger2 = stateno = 100
trigger3 = map(ar_mode) > 0 && stateno = [200, 699]
trigger3 = movecontact
value = 1400

[State -1, Oboro Throw]
type = changestate
triggerall = command = "ar_y"
value = 1402
triggerall = !AIlevel
triggerall = statetype != A
trigger1 = stateno = 1400 && animelemtime(4) >= 10
;trigger1 = ctrl
;===========================================================================
;--------------------------------- System ----------------------------------
;===========================================================================
;Throw

[State -1, AR throw]
type = ChangeState
triggerall = !AIlevel
triggerall = command = "ar_y"
trigger1 = statetype != A && ctrl && stateno != 100
trigger2 = stateno = 100
value = 800

[State -1, AR power charge]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = power < powermax
triggerall = command = "ar_hold_b"
triggerall = command = "ar_hold_c"
trigger1 = ctrl
value = 4200

[State -1, Taunt]
type = ChangeState
value = 195
triggerall = !AIlevel
triggerall = command = "start"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1, Dash]
type = changestate
value = ifelse(command = "BB", 105, 102)
triggerall = !AIlevel
trigger1 = !AIlevel
trigger1 = command = "FF" || command = "BB" ;|| command = "b"
trigger1 = roundstate = 2 && (stateno != [100, 106]) && statetype = S && ctrl

;===========================================================================
;----------------------------- Super Attacks -------------------------------
;===========================================================================
;---------------------------------------------------------------------------

;Abstract Reordered: normals
[State -1, AR axe kick]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "c"
trigger1 = stateno = 240 && movecontact
trigger1 = animelemtime(8) <= 0
value = 246

[State -1, AR 3C sweep]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = command = "holdfwd"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
trigger4 = movecontact
trigger4 = (stateno = 210) || (stateno = 240) || (stateno = 245) || (stateno = 410) || (stateno = 440)
trigger5 = movecontact
trigger5 = (stateno = 220)
value = 450

[State -1, AR 2C]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = command != "holdfwd"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
trigger4 = movecontact
trigger4 = (stateno = 210) || (stateno = 240) || (stateno = 245) || (stateno = 410) || (stateno = 440)
trigger5 = movecontact
trigger5 = (stateno = 220)
value = 420

[State -1, AR 6C]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "c"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
trigger4 = movecontact
trigger4 = (stateno = 210) || (stateno = 240) || (stateno = 245) || (stateno = 410) || (stateno = 440)
trigger5 = movecontact
trigger5 = (stateno = 220)
value = 225

[State -1, AR 4C]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "c"
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
trigger4 = movecontact
trigger4 = (stateno = 210) || (stateno = 240) || (stateno = 245) || (stateno = 410) || (stateno = 440)
value = 250

[State -1, AR 5C]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "c"
triggerall = command != "holddown"
triggerall = command != "holdfwd"
triggerall = command != "holdback"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
trigger4 = movecontact
trigger4 = (stateno = 210) || (stateno = 240) || (stateno = 245) || (stateno = 410) || (stateno = 440)
value = 220

[State -1, AR 3B]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = command = "holdfwd"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
value = 245

[State -1, AR 2B]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = command != "holdfwd"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
value = 440

[State -1, AR 6B skull splitter]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "b"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
value = 300

[State -1, AR 4B]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "b"
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
value = 240

[State -1, AR 5B]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = command != "holdfwd"
triggerall = command != "holdback"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = (stateno = 200) || (stateno = 230) || (stateno = 400) || (stateno = 430)
value = 210

[State -1, AR 2A crouch punch]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "a"
triggerall = command = "holddown"
triggerall = command = "holdback"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
value = 400

[State -1, AR 2A]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
trigger3 = movecontact
trigger3 = stateno = 200
value = 430

[State -1, AR 4A]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "a"
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
value = 230

[State -1, AR 5A]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype != A
triggerall = command = "a"
triggerall = command != "holddown"
triggerall = command != "holdback"
trigger1 = ctrl
trigger2 = stateno = 100 || stateno = 101
value = 200

[State -1, AR j.6C]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "c"
triggerall = command = "holdfwd"
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 600) || (stateno = 630) || (stateno = 610) || (stateno = 640)
value = 650

[State -1, AR j.C]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "c"
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 600) || (stateno = 630) || (stateno = 610) || (stateno = 640)
value = 620

[State -1, AR dive kick]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 600) || (stateno = 630)
value = 646

[State -1, AR j.4B]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "b"
triggerall = command = "holdback"
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 600) || (stateno = 630)
value = 640

[State -1, AR j.B]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "b"
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 600) || (stateno = 630)
value = 610

[State -1, AR j.4A]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "a"
triggerall = command = "holdback"
trigger1 = ctrl
value = 630

[State -1, AR j.A]
type = ChangeState
triggerall = !AIlevel
triggerall = statetype = A
triggerall = command = "a"
triggerall = stateno != 600
trigger1 = ctrl
value = 600

[State -1, AI Raging Demon]
type = changestate
value = 4000
triggerall = AIlevel && numenemy
triggerall = ifelse(p2statetype = A && p2movetype = H, (enemynear, hitfall), 1) && (enemynear, stateno != [1115301, 1115309])
triggerall = roundstate = 2 && statetype != A
triggerall = power >= 3000
triggerall = p2movetype != H
triggerall = !(enemynear, ctrl) && (p2stateno != 40) && (p2stateno != [5030, 5119])
triggerall = (fvar(16) = [-160, 160]) && (p2dist y = [-120, 0]) && p2statetype != L
triggerall = (enemynear, vel y = 0) || (enemynear, vel y > 0 && enemynear, vel x < 0)
trigger1 = ctrl && (fvar(16) = [0, 60]) && (enemynear, statetype != A) && random < (200 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------

[State -1, AI Shinku Hadoken]
type = ChangeState
value = 3000
triggerall = power >=1000
triggerall = AIlevel && numenemy && roundstate = 2
triggerall = P2statetype != A
triggerall = ctrl
trigger1 = P2BodyDist X = [0,130]
trigger1 = P2BodyDist Y = [-180,0]
trigger1 = p2movetype = A
trigger1 = Random < 300
;---------------------------------------------------------------------------

[State -1, AI Empyreans End]
type = ChangeState
value = 3100
triggerall = power >=2000
triggerall = AIlevel && numenemy && roundstate = 2
triggerall = P2statetype != A
triggerall = ctrl
trigger1 = P2BodyDist X = [0,130]
trigger1 = P2BodyDist Y = [-180,0]
trigger1 = p2movetype = A
trigger1 = Random < 300
;---------------------------------------------------------------------------

[State -1, AI Light Shoryu]
type = changestate
value = 1100
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = statetype != A
trigger1 = p2bodydist x = [14,60]
trigger1 = p2bodydist y = [-82,-55]
trigger1 = ctrl
ignorehitpause = 0
;---------------------------------------------------------------------------

[State -1, AI Hadouken]
type = ChangeState
value = 1000
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = (numhelper(1080) = 0);hadoken
triggerall = (numhelper(1085) = 0);gou hadoken
triggerall = (numhelper(1089) = 0);fire hadoken
triggerall = statetype != A
trigger1 = stateno = 210 && movehit && p2statetype !=A && random <=160
trigger2 = (p2bodydist x >= 180) && (random <=160) && ctrl
trigger3 = (p2bodydist x = [31,179]) && (p2statetype !=A) && (p2movetype = A) && ctrl && (random <=200) && ctrl
ignorehitpause = 0

;---------------------------------------------------------------------------

[State -1, AI Light Shoryuken]
type = changestate
value = 1100
triggerall = AIlevel && numenemy && random <= 100
triggerall = ifelse(p2statetype = A && p2movetype = H, (enemynear, hitfall), 1)
triggerall = roundstate = 2 && statetype != A
triggerall = !(enemynear, ctrl) && (enemynear, stateno != [120, 155])
triggerall = (p2statetype != L || p2stateno = 5120) && (fvar(16) = [0, 40]) && (p2dist y = [-120, 0])
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
triggerall != (enemynear,stateno=[5100,5150])
trigger1 = (ctrl || (stateno = [100, 101])) && p2statetype = A && random < (ifelse(prevstateno = 1200, 333, 200) * (AIlevel ** 2 / 64.0))
trigger2 = (stateno = [200, 499])
trigger2 = (movehit = [1, 16]) && (fvar(16) = [0, 12]) && random < (500 * (AIlevel ** 2 / 64.0))
trigger4 = (ctrl || (stateno = [100, 101])) && enemynear, movetype = A && (fvar(16) = [0, 40]) && random < (500 * (AIlevel ** 2 / 64.0))
trigger5 = stateno = 0 && prevstateno = 5120 && time <= 1
trigger5 = (ctrl || (stateno = [100, 101])) && (fvar(16) = [-40, 40]) && random < (500 * (AIlevel ** 2 / 64.0))
trigger6 = (ctrl || (stateno = [100, 101])) && (fvar(16) = [-30, 30])
trigger6 = (enemynear, stateno = 5120) && (enemynear, animtime = [-6, -3]) && random < (250 * (AIlevel ** 2 / 64.0))
ignorehitpause = 0
;---------------------------------------------------------------------------

[State -1, AI Tatsumaki Light]
type = ChangeState
value = 1200
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = statetype != A
trigger1 = stateno = 440 && movecontact  && random<300
trigger2 = stateno = 240 && movecontact  && random<300
ignorehitpause = 0
;---------------------------------------------------------------------------

[State -1, AI Gou Hadoken]
type = ChangeState
value = 1000
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = statetype != A
trigger1 = stateno = 440 && movecontact  && random<300
trigger2 = stateno = 240 && movecontact  && random<300
ignorehitpause = 0
;---------------------------------------------------------------------------

[State -1, AI Tatzumaki Light]
type = ChangeState
value = 1200
triggerall = AIlevel && numenemy
triggerall = roundstate = 2 && Statetype != A && enemynear,statetype=S
trigger1 = (stateno=440) && movecontact && random = [1,400]
;---------------------------------------------------------------------------

[State -1, AI Medium Shoryuken]
type=changestate
value = 1101
triggerall = AIlevel && numenemy && roundstate = 2 && random <= 100
triggerall= roundstate=2 && statetype!=A
triggerall= !(enemynear,ctrl) && (enemynear,stateno!=[120,155])
triggerall= (p2statetype!=L || p2stateno=5120) && (p2bodydist x=[0,160]) && (p2dist y=[-240,0])
triggerall= (enemynear,const(size.head.pos.y)<=-80) || (enemynear,statetype=A)
trigger1= ctrl && p2statetype=A && random<100
trigger2= (stateno=[200,250])
trigger2= movehit && (p2bodydist x=[0,12]) && random<70
trigger3= ctrl && enemynear,movetype=A && (p2bodydist x=[0,80]) && random<150
trigger4= stateno=0 && prevstateno=5120 && time<=1
trigger4= ctrl && (p2bodydist x=[-80,80]) && random<200
trigger5= ctrl && (p2bodydist x=[-60,60])
trigger5= (enemynear,stateno=5120) && (enemynear,animtime=[-12,-6]) && random<150
;---------------------------------------------------------------------------

[State -1,AI Heavy Shoryuken]
type=changestate
value = 1102
triggerall = AIlevel && numenemy && roundstate = 2 && random <= 100
triggerall = roundstate=2 && statetype!=A
triggerall = !(enemynear,ctrl) && (enemynear,stateno!=[120,155])
trigger1 = ctrl
trigger1 = p2movetype = H
trigger1 = p2bodydist x <= 160
trigger1 = p2bodydist y = [-100,-2]
;---------------------------------------------------------------------------

[State -1, AI Stand Medium Kick]
type = ChangeState
value = 240
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = random <=200
triggerall = statetype != A
triggerall = p2stateno != [5000,5999]
trigger1 = p2bodydist x <=30
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1, AI Crouch Light Kick]
type = ChangeState
value = 430
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = random <=600
triggerall = statetype != A
triggerall = p2stateno != [5000,5999]
trigger1 = p2bodydist x <=30
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1, AI Crouch Medium Kick]
type = ChangeState
value = 440
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = random <=600
triggerall = statetype != A
trigger1 = (stateno = 430 || stateno = 400) && movecontact
;---------------------------------------------------------------------------

[State -1, AI Crouch Heavy Kick]
type = ChangeState
value = 450
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = p2stateno != [5000,5999]
trigger1 = stateno = 400 && movehit && p2statetype !=A
;---------------------------------------------------------------------------

[State -1, AI Jump Light Punch]
type = ChangeState
value = 600
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = p2stateno != [5000,5999]
trigger1 = statetype = A
trigger1 = stateno = 7001
trigger1 = p2bodydist x <=30
trigger1 = p2bodydist y >=-25
trigger1 = p2movetype= H
;---------------------------------------------------------------------------

[State -1, AI Jump Light Punch]
type = ChangeState
value = 600
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = p2stateno != [5000,5999]
trigger1 = statetype = A
trigger1 = stateno = 600 && movehit
;---------------------------------------------------------------------------

[State -1, AI Jump Medium Kick]
type = ChangeState
value = 640
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = p2stateno != [5000,5999]
trigger1 = statetype = A
trigger1 = stateno = 630 && movehit
;---------------------------------------------------------------------------

[State -1, AI Jump Medium Kick]
type = ChangeState
value = 640
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = p2stateno != [5000,5999]
trigger1 = statetype = A
trigger1 = stateno = 610 && movehit && random <=300
;---------------------------------------------------------------------------

[State -1, AI Jump Heavy Punch]
type = ChangeState
value = 620
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = random <=300
triggerall = p2stateno != [5000,5999]
trigger1 = statetype = A
trigger1 = stateno = 640 && movehit
;---------------------------------------------------------------------------

[State -1, AI Crouch Light Kick]
type = ChangeState
value = 430
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = random <=500
triggerall = statetype != A
triggerall = p2statetype != A
triggerall = p2stateno != [5000,5999]
trigger1 = p2bodydist x <=30
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1, AI Grab]
type = ChangeState
value = 800
triggerall = AIlevel
triggerall = roundstate = 2
triggerall = P2statetype = C
triggerall = statetype != A
triggerall = p2stateno = [120,162]
triggerall = p2stateno != [5000,5999]
trigger1 = p2bodydist x <= 30
trigger1 = p2bodydist y = [-5,10]
trigger1 = ctrl

