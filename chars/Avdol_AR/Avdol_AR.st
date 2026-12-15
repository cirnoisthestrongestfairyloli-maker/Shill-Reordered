; Abstract Reordered additions for Avdol: parry (Z, 7740-7749), burst (7750/7751), Stand Cancel (7760)

;---------------------------------------------------------------------------
; Abstract Reordered: high jump after a launcher (Spirit Level 2+)
[Statedef 7770]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0, 0
anim = 41
facep2 = 1

[State 7770, Off the ground]
type = PosAdd
trigger1 = Time = 0
y = -4

[State 7770, Leap]
type = VelSet
trigger1 = Time = 1
x = ifelse(numtarget && p2bodydist x > 20, 3.5, 1.5)
y = -9.2

[State 7770, Go]
type = ChangeState
trigger1 = Time = 2
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Stand Cancel: a short freeze, switch Magician's Red, control back
[Statedef 7760]
type = S
movetype = I
physics = N
ctrl = 0
velset = 0, 0
anim = 195
sprpriority = 2

[State 7760, Freeze]
type = SuperPause
trigger1 = Time = 1
time = 12
movetime = 12
anim = -1
sound = -1
darken = 0
p2defmul = 1
poweradd = -500 * (map(ar_sc) + 1)

[State 7760, Flash]
type = PalFX
trigger1 = Time < 12
time = 1
add = 160, 70, 0

[State 7760, Sound]
type = PlaySnd
trigger1 = Time = 1
value = 100, 5

[State 7760, Count]
type = MapAdd
trigger1 = Time = 13
map = "ar_sc"
value = 1

[State 7760, Switch]
type = VarSet
trigger1 = Time = 13
var(0) = cond(var(0), 0, 10000)

[State 7760, Cooldown]
type = VarSet
trigger1 = Time = 13
var(19) = 20

[State 7760, Done]
type = ChangeState
trigger1 = Time = 13
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; AR: air jump (once per airtime)
[Statedef 7781]
type = A
movetype = I
physics = N
ctrl = 0
anim = 41

[State 7781, Move]
type = VelSet
trigger1 = Time = 0
x = ifelse(command = "holdfwd", 3, ifelse(command = "holdback", -3, 0))
y = -8

[State 7781, Used]
type = MapSet
trigger1 = Time = 0
map = "ar_aj"
value = 1

[State 7781, Gravity]
type = Gravity
trigger1 = 1

[State 7781, Land]
type = ChangeState
trigger1 = vel y > 0 && pos y >= 0
value = 52

[State 7781, Done]
type = ChangeState
trigger1 = Time >= 3
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AR: air combo jump (once per combo)
[Statedef 7782]
type = A
movetype = I
physics = N
ctrl = 0
anim = 41

[State 7782, Move]
type = VelSet
trigger1 = Time = 0
x = 2
y = -7

[State 7782, Used]
type = MapSet
trigger1 = Time = 0
map = "ar_acj"
value = 1

[State 7782, Gravity]
type = Gravity
trigger1 = 1

[State 7782, Land]
type = ChangeState
trigger1 = vel y > 0 && pos y >= 0
value = 52

[State 7782, Done]
type = ChangeState
trigger1 = Time >= 3
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AR: air dash
[Statedef 7783]
type = A
movetype = I
physics = N
ctrl = 0
anim = 100

[State 7783, Move]
type = VelSet
trigger1 = Time = 0
x = 7.5
y = 0

[State 7783, Used]
type = MapSet
trigger1 = Time = 0
map = "ar_ad"
value = 1

[State 7783, Done]
type = ChangeState
trigger1 = Time >= 14
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AR: air back dash
[Statedef 7784]
type = A
movetype = I
physics = N
ctrl = 0
anim = 105

[State 7784, Move]
type = VelSet
trigger1 = Time = 0
x = -6.5
y = -1

[State 7784, Used]
type = MapSet
trigger1 = Time = 0
map = "ar_ad"
value = 1

[State 7784, Done]
type = ChangeState
trigger1 = Time >= 14
value = 50
ctrl = 1
