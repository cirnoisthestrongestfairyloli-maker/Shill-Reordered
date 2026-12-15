; Abstract Reordered additions for Sanae: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)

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
; Wind cancel: 7780 up (lift both), 7781 forward (carry), 7782 air / 7783 ground (just recover)
[Statedef 7780]
type = A
movetype = I
physics = N
anim = 41
ctrl = 0

[State 7780, off the floor]
type = PosAdd
trigger1 = time = 0 && pos y >= 0
y = -2

[State 7780, lift them]
type = TargetVelSet
trigger1 = time = 0 && numtarget
x = -1.5
y = -8.0

[State 7780, follow]
type = VelSet
trigger1 = time = 0
x = 2.0
y = -7.5

[State 7780, go]
type = ChangeState
trigger1 = time >= 2
value = 50
ctrl = 1

[Statedef 7781]
type = U
movetype = I
physics = N
anim = 100
ctrl = 0

[State 7781, carry them]
type = TargetVelSet
trigger1 = time = 0 && numtarget
x = -6.0

[State 7781, ride the wind]
type = VelSet
trigger1 = time = 0
x = 7.0
y = cond(statetype = A, -2.0, 0)

[State 7781, fall]
type = VelAdd
trigger1 = statetype = A
y = 0.4

[State 7781, act early]
type = CtrlSet
trigger1 = time >= 5
value = 1

[State 7781, slow]
type = VelMul
trigger1 = time >= 5
x = 0.85

[State 7781, end]
type = ChangeState
trigger1 = time >= 12
value = cond(statetype = A, 50, 0)
ctrl = 1

[Statedef 7782]
type = A
movetype = I
physics = N

[State 7782, end]
type = ChangeState
trigger1 = 1
value = 50
ctrl = 1

[Statedef 7783]
type = S
movetype = I
physics = S
anim = 0

[State 7783, end]
type = ChangeState
trigger1 = 1
value = 0
ctrl = 1

