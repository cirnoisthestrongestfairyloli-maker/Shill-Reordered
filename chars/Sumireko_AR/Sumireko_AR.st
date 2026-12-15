; Abstract Reordered additions for Sumireko: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)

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
; Abstract Reordered: 8-way air dash (like Magneto in MvC2). X in the air + any direction (none = forward).
; Straight line, no gravity, 3 per jump (map sm_ad). Also comes out of j.C on hit or block.
[Statedef 7800]
type = A
physics = N
ctrl = 0
anim = 110
velset = 0,0
sprpriority = 1

[State 7800, Flags]
type = AssertSpecial
trigger1 = 1
flag = NoAirGuard
flag2 = noautoturn
ignorehitpause = 1

[State 7800, Count]
type = MapAdd
trigger1 = time = 0
map = "sm_ad"
value = 1

[State 7800, Latch Y]
type = MapSet
trigger1 = time = 0
map = "sm_dy"
value = cond((command = "holddown"), cond(pos y > -15, 0, 1), cond((command = "holdup"), -1, 0))

[State 7800, Latch X]
type = MapSet
trigger1 = time = 0
map = "sm_dx"
value = cond((command = "holdfwd"), 1, cond((command = "holdback"), -1, cond(map(sm_dy) != 0, 0, 1)))

[State 7800, Back anim]
type = ChangeAnim
trigger1 = time = 0
trigger1 = map(sm_dx) < 0
value = 115

[State 7800, Hover]
type = VelSet
trigger1 = time = 0
x = 0
y = 0

[State 7800, Go]
type = VelSet
trigger1 = animelemtime(2) = 0
x = map(sm_dx) * const(velocity.run.fwd.x) * cond(map(sm_dy) != 0, 0.78, 1)
y = map(sm_dy) * const(velocity.run.fwd.x) * cond(map(sm_dx) != 0, 0.78, 0.9)

[State 7800, Sound]
type = playsnd
trigger1 = animelemtime(2)=0
value = 100,0
persistent = 0

[State 7800, Explod]
type = Explod
trigger1 = animelemtime(2)=0
anim = 10100
ID = 10100
removeongethit = 1
pos = -4,-50
postype = p1
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1

[State 7800, Effect]
type = helper
trigger1 = animelemtime(2)=0
helpertype = normal
name = "Dash_FX"
ID = 10100
pos = 32,-53
postype = p1
stateno = 10100
ownpal = 1
facing = 1

[State 7800, Trail]
type = Explod
trigger1 = animelemtime(2)>=0 && animelemtime(4)<0
trigger1 = time%3=0
trigger1 = random%2=0
anim = 10102
ID = 10102
pos = 10-floor(65.0*random/1000.0),-5-floor(86.0*random/1000.0)
postype = p1
facing = 1
removetime = -2
scale = 1,1
sprpriority = 5
ownpal = 1
removeongethit = 1

[State 7800, Slow]
type = VelSet
trigger1 = time = 17
x = vel x * 0.35
y = vel y * 0.35

[State 7800, Down cancel]
type = VelSet
trigger1 = time >= 5 && map(sm_dy) != 1
trigger1 = (command = "holddown")
x = vel x * 0.35
y = 2

[State 7800, Down cancel go]
type = ChangeState
trigger1 = time >= 5 && map(sm_dy) != 1
trigger1 = (command = "holddown")
value = 50
ctrl = 1

[State 7800, Floor window]
type = MapSet
trigger1 = time > 4
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = map(sm_ad) < 2
map = "sm_gd"
value = 24

[State 7800, Floor pos]
type = PosSet
trigger1 = time > 4
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = map(sm_ad) < 2
y = 0

[State 7800, Floor vel]
type = VelSet
trigger1 = time > 4
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger1 = map(sm_ad) < 2
y = 0

[State 7800, Land]
type = ChangeState
trigger1 = time > 4
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = cond(map(sm_ad) < 2, 0, 52)
ctrl = 1

[State 7800, End]
type = ChangeState
trigger1 = time >= 18
value = 50
ctrl = 1
