;---------------------------------------------------------------------------
; Abstract Reordered additions for Yuuka: parry (Z, 7740-7749), burst (A+B+C, 7750/7751)
;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
; Abstract Reordered: Garden Snare - vines lunge her forward and grab (41236 + A/B/C, new input).
; A = short lunge, B = medium, C = long. A connected grab flows into Soil Tilling (1001) and its follow-ups.
[Statedef 7800]
type = S
movetype = A
physics = S
velset = 0,0
anim = 1000+1*(var(10)=2)+2*(var(10)>=3)
poweradd = 60
ctrl = 0
sprpriority = 1
facep2 = 1

[State 7800, Link into Soil Tilling]
type = changestate
trigger1 = numtarget(1000)
trigger1 = movehit
value = ifelse(var(62) = 1, 1010, 1001)
ignorehitpause = 1
persistent = 0

[State 7800, Lunge]
type = velset
trigger1 = animelemtime(1) >= 0 && animelemtime(3) < 0
x = ifelse(var(10) = 1, 3.2, ifelse(var(10) = 2, 4.6, 6.2))

[State 7800, Stop]
type = velset
trigger1 = animelemtime(3) >= 0
x = 0

[State 7800, Snd]
type = playsnd
trigger1 = animelemtime(2) = 0
value = 220,0
channel = 0

[State 7800, Grab]
type = hitdef
trigger1 = animelemtime(2) >= 0 && animelemtime(3) < 0
trigger1 = var(30) = 0
attr = S,ST
hitflag = M-
guardflag =
fall.animtype = Diagup
priority = 7,Miss
damage = 0,0
pausetime = 0,0
sparkno = -1
hitsound = -1
yaccel = 0.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
p1facing = 1
p2facing = 1
id = 1000
numhits = 0

[State 7800, Flag recovery frames]
type = statetypeset
trigger1 = animelemtime(3) = 0
trigger2 = movecontact || movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 7800, Do not guard]
type = attackdist
trigger1 = 1
value = 0

[State 7800, End]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Abstract Reordered: air grab hitstate - the opponent stays down for about 3/4 of a second
; (hittable OTG) before getting up, so Yuuka can follow with 22L.
[Statedef 7803]
type = L
movetype = H
physics = N
velset = 0,0
ctrl = 0
sprpriority = 0

[State 7803, Anim]
type = ChangeAnim2
trigger1 = time = 0
value = 4151

[State 7803, Get up]
type = SelfState
trigger1 = time >= 45
value = ifelse(alive,5120,5150)

