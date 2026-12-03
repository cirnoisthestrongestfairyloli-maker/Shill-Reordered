
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s





[Defaults]

command.time = 15


command.buffer.time = 4
 

[command]
name = "qcf"
command = ~D, DF, F
time = 20

[command]
name = "qcb"
command = ~D, DB, B
time = 20

[command]
name = "GC"
command = ~B, DB, D
time = 20

[command]
name = "reGC"
command = ~F, DF, D
time = 20

[command]
name = "qcfx2"
command = ~D, DF, F,~D, DF, F
time = 20

[command]
name = "qcbx2"
command = ~D, DB, B,~D, DB, B
time = 20

[command]
name = "dx2"
command = ~D, >D
time = 9


[command]
name = "dx3"
command = ~D, D, D
time = 20

[Command]
name = "a"
command = a+b+c+x+y+z   ;Abstract Reordered
time = 1

[Command]
name = "b"
command = a+b+c+x+y+z   ;Abstract Reordered
time = 1

[Command]
name = "c"
command = a+b+c+x+y+z   ;Abstract Reordered
time = 1

[Command]
name = "x"
command = a   ;Abstract Reordered
time = 1
buffer.time = 2
[Command]
name = "x2"
command = a   ;Abstract Reordered
time = 1
buffer.time = 1

[Command]
name = "y"
command = b   ;Abstract Reordered
time = 1
buffer.time = 2
[Command]
name = "y2"
command = b   ;Abstract Reordered
time = 1
buffer.time = 1

[Command]
name = "z"
command = c   ;Abstract Reordered
time = 1
buffer.time = 2
[Command]
name = "z2"
command = c   ;Abstract Reordered
time = 1
buffer.time = 1

[Command]
name = "start"
command = s
time = 1



[Command]
name = "holdfwd"
command=/$F
time=1

[Command]
name = "holdback"
command = /$B
time = 1

[Command]
name = "holdup"
command = /$U
time=1

[Command]
name = "holddown"
command = /$D
time = 1



[Command]
name = "holda"
command = /x   ;Abstract Reordered
time = 1

[Command]
name = "holdb"
command = /y   ;Abstract Reordered
time = 1

[Command]
name = "holdc"
command = /z   ;Abstract Reordered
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
name = "fwd"
command = F
time = 1

[Command]
name = "back"
command = B
time = 1

[Command]
name = "up"
command = U
time = 1

[Command]
name = "down"
command = D
time = 1

[Command]
name = "dfwd"
command = DF
time = 1

[Command]
name = "dback"
command = DB
time = 1

[Command]
name = "ufwd"
command = UF
time = 1

[Command]
name = "uback"
command = UB
time = 1





[Command]
name = "rlsfwd"
command = ~$F
time = 1

[Command]
name = "rlsback"
command = ~$B
time = 1

[Command]
name = "rlsup"
command = ~$U
time = 1

[Command]
name = "rlsdown"
command = ~$D
time = 1





[Command]
name = "rlsx"
command = ~a   ;Abstract Reordered
time = 1

[Command]
name = "rlsy"
command = ~b   ;Abstract Reordered
time = 1

[Command]
name = "rlsz"
command = ~c   ;Abstract Reordered
time = 1

[Command]
name = "rlsa"
command = ~x   ;Abstract Reordered
time = 1

[Command]
name = "rlsb"
command = ~y   ;Abstract Reordered
time = 1

[Command]
name = "rlsc"
command = ~z   ;Abstract Reordered
time = 1



[Command]
name = "FF"
command = F, F
time = 10

[Command]
name = "BB"
command = B, B
time = 10



[Command]
name = "highjump"
command = $D, $U
time = 15
buffer.time = 3



[Command]
name = "recovery"
command = x
time = 1

[Command]
name = "recovery"
command = y
time = 1

[Command]
name = "recovery"
command = z
time = 1

[Command]
name = "recovery"
command = a
time = 1

[Command]
name = "recovery"
command = b
time = 1

[Command]
name = "recovery"
command = c
time = 1













;   --- Uno Tag System [Type-R] Command definition ---

[Command]
name = "aHsoNn"
command = ~D, D, D, s
Time = 25

[Command]
name = "sheoun"
command = ~D, DF, F, x+y+z
Time = 25

[Command]
name = "palit"
command = x+y+z
Time = 2

[Command]
name = "turtleuno"
command = s
Time = 2


;Abstract Reordered: A/B/C = light/medium/heavy (her x/y/z), X = glyphs, Y = grab, Z = parry,
;A+B+C = burst, DP + C = Snow Globe, ~F,B,DB,D,DF,F + C = White Night
[Command]
name = "BURST"
command = a+b+c
time = 1

[Command]
name = "ar_x"
command = x
time = 1

[Command]
name = "ar_holdx"
command = /x
time = 1

[Command]
name = "ar_236x"
command = ~D, DF, F, x
time = 20

[Command]
name = "ar_grab"
command = y
time = 1

[Command]
name = "ar_parry"
command = z
time = 1

[Command]
name = "ar_dp"
command = ~F, D, DF, c
time = 15

[Command]
name = "ar_bankai"
command = ~F, B, DB, D, DF, F, c
time = 60

;Abstract Reordered: the same without the diagonals, for pads and keyboards that skip them
[Command]
name = "ar_bankai"
command = ~F, B, D, F, c
time = 60

[Statedef -1]


[State -1, Partner Assist]
type = VarSet
sysvar(4) = 10
triggerall = sysvar(4) = 1 || sysvar(4) = 15
triggerall = NumPartner
triggerall = RoundState = 2
triggerall = Partner, StateNo = [1251112,1251114]
triggerall = Partner, Time >= 60 && Time > 0
triggerall = teammode = Simul
triggerall = StateNo != [3000,1251199]
triggerall = hitdefattr != SCA, HA, HP, HT
triggerAll = StateNo != [130,152]
triggerall = !(StateNo = [5000,5500]) 
triggerall = stateno != [1000,1500]
trigger1 = command = "turtleuno"
trigger1 = AILevel <=  0
trigger2 = AILevel >  0
trigger2 = !ctrl && Movetype = A
trigger2 = Random < (((2 * ifelse(MoveContact, ifelse(MoveHit, 2, 3),1)) + (UniqHitCount * 2)) *(AILevel**2/64.0))
trigger3 = AILevel >  0
trigger3 = StateNo = [190,199]
trigger3 = AnimElemNo(0) = 2
ignorehitpause = 1

[State -1, Team Hyper Attack]
type = ChangeState
value = 1251125
triggerall = sysvar(4) = 1 || sysvar(4) = 15
triggerall = NumPartner
triggerall = Partner, life > 0
triggerall = power >= 3000
triggerall = RoundState = 2
triggerall = Partner, StateNo = [1251112,1251114]
triggerall = Partner, Time >= 9		
triggerall= (StateType != A)
trigger1 = command = "sheoun"
trigger1 = (Ctrl = 1)
trigger1 = AILevel <=  0
trigger2 = command = "sheoun"
trigger2 = Anim = [200,1000]
trigger2 = movetype = A
trigger2 = hitdefattr = SC, NA
trigger2 = MoveContact
trigger2 = AILevel <=  0
trigger3 = AILevel > 0 && ctrl
trigger3 = Random < (10 + ((Life < Lifemax/6)*3))
trigger3 = NumEnemy && enemy, pos x = [0,200]
trigger4 = AILevel >  0
trigger4 = Anim = [200,1000]
trigger4 = movetype = A
trigger4 = hitdefattr = SC, NA
trigger4 = MoveContact
trigger4 = Random < (11 + ((MoveHit)*5) + ((Life < Lifemax/6)*5))
trigger5 = command = "sheoun"
trigger5 = stateno = [1000,1621]
ignorehitpause = 1

[State -1, Delayed Hyper]
type = ChangeState
value = 1251127
triggerall = sysvar(4) = 1 || sysvar(4) = 15
triggerall = NumPartner
triggerall = RoundState = 2
triggerall = Partner, life > 0
triggerall = power >= 1000
triggerall = Partner, StateNo = [1251112,1251114]
triggerall = Partner, Time > 1 && Time > 45 
triggerall = StateNo = [2000,1251100]
triggerall = hitdefattr = SCA, HA, HP, HT || (StateNo >= 2000 && StateNo < 4000 && (hitcount < 8 || NumTarget && Target, GetHitVar(hitTime) >= 0))
trigger1 = command = "sheoun"
trigger1 = AILevel <=  0
trigger2 = AILevel >  0
trigger2 = NumTarget && MoveContact
trigger2 = Random < (10*(AILevel**2/64.0) + (Uniqhitcount*((Life < Partner,Life)*2)))
trigger2 = Partner, Time > 35
trigger3 = AILevel >  0
trigger3 = Partner, Time > 30 && Time > 25
trigger3 = HitCount >= 6
trigger3 = Random < (2 * Uniqhitcount * ifelse(hitcount > 9, 2, 1))
ignorehitpause = 1

[State -1, Change Attack]
type = ChangeState
value = 1251126
triggerall = NumPartner
triggerall = (sysvar(4) = 1 && power >= ifelse(((ID < Partner,ID && PowerMax <= 1000) || (ID > Partner,ID && Partner, PowerMax <= 1000)),250,500)) || (sysvar(4) = 15 && power >= ifelse(((ID < Partner,ID && PowerMax <= 1000) || (ID > Partner,ID && Partner, PowerMax <= 1000)),500,1000))
triggerall = Partner, life > 0
triggerall = !MoveReversed
triggerall = (Partner, StateNo = 1251112 || Partner, StateNo = 1251114)  && Time > 1
triggerall = StateNo = [200,4850]
triggerall = StateNo != [1251102,1251105]
triggerall = NumTarget > 0
triggerall = Target, pos Y > -160
triggerall = (Target, StateNo != [5110,5955])
triggerall = Hitdefattr != SCA, NT && ((Target, Statetype = A || (Hitdefattr != A, NA && Target, Statetype != A)) && ((!Target, HitOver || EnemyNear, StateNo = [5000,5900]) && (MoveContact || ProjContactTime(0) < 8)))
trigger1 = command = "palit"
trigger1 = AILevel <=  0
trigger2 = AILevel >  0
trigger2 = UniqHitCount >= 2
trigger2 = Random < (((ifelse(sysvar(4)=15,25,50)*(AILevel**2/64.0)) + ((hitdefattr = SCA, SA, HA)*15) + ifelse(lifemax/life > 15, 15, lifemax/life)))
trigger2 = Partner, Life > Lifemax/10 || Life <= Partner, Life
trigger2 = Partner, Time > 25
trigger3 = AILevel >  0
trigger3 = Partner, Time > 27
trigger3 = Random < (25*(2*(Life = (Lifemax/4) && Life < Partner, Life)) *(AILevel**2/64.0))
trigger3 = MoveContact
ignorehitpause = 1

[State -1, TagIn]
type = ChangeState
value = 1251110
triggerall = sysvar(4) = 1 || sysvar(4) = 15
triggerall = NumPartner && NumEnemy
triggerall = RoundState = 2 
triggerall = Partner, life > 0
triggerall = Partner, StateNo = [1251112,1251114]
triggerall = Partner, Time >= 40	
triggerall = (MoveType != A && StateType != A) && (Ctrl = 1) || StateNo = 0
trigger1 = command = "palit"
trigger1 = AILevel <=  0
trigger2 = AILevel >  0
trigger2 = Random < (ifelse((LifeMax/Life > 120), 120, LifeMax/Life)+((EnemyNear,statetype=L)*25))
trigger2 = Life < Partner, Life && Partner, Time > 1 * TicksPerSecond
trigger2 = EnemyNear, movetype != A
trigger3 = AILevel >  0
trigger3 = Life < Partner, Life && Partner, Time > 1 * TicksPerSecond && Life < LifeMax * (LifeMax*0.55)
trigger3 = Random < ((ifelse(LifeMax/Life > 10, 10, LifeMax/Life) + (10+ifelse((EnemyNear, StateNo > 5000),25,1))) * ifelse((Life < Partner, Life), 1.45, 0.5))
trigger3 = Partner, Time > 1 * TicksPerSecond
trigger3= EnemyNear, statetype = L || p2bodydist x > 250 && EnemyNear, movetype != A
trigger4 = AILevel >  0
trigger4 = Life < 150 && Life < Partner, Life
trigger4 = EnemyNear, statetype = L || p2bodydist x > 200 && EnemyNear, movetype != A
trigger4 = Random < (125*(AILevel**2/64.0))

[State -1, C_6]
type = CtrlSet
value = 1
triggerall = RoundState = 2 && NumPartner
triggerall = NumTarget
triggerall = Target, StateNo != [200,4999]
triggerall = StateNo != 1251106 && !Ctrl
triggerall = (Partner, StateNo != [1251128,1251129]) && (Partner, PrevStateNo != [1251128,1251129])
trigger1 = command="x"||command="y"||command="z"||command="a"||command="b"||command="c"
trigger1 = sysvar(4) = 7
trigger1 = Movetype = A
trigger1 = MoveContact
trigger1 = hitdefattr = SCA, NA, SA
trigger1 = StateNo != PrevStateNo
trigger1 = Time > 3
trigger2 = PrevStateNo = 1251106
ignorehitpause = 0

; ------ Uno Tag System [Type-R] END LINE -------

;  ;]

;Abstract Reordered: burst cooldown fvar(30) (A+B+C while being hit, 75 s); a combo that took 15% of life shortens it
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

;Abstract Reordered: lifebar Burst lamp (external/mods/ar_lifebar.lua)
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
value = 3900
ignorehitpause = 1

[State -1, AR tag super _ar_c3]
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

;Abstract Reordered: glyph follow-up detection (from the old Weiss)
[State -1, AR glyph reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_g0"
value = 0
ignorehitpause = 1

[State -1, AR glyph reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_g1"
value = 0
ignorehitpause = 1

[State -1, AR glyph reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_g2"
value = 0
ignorehitpause = 1

[State -1, AR glyph reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_g3"
value = 0
ignorehitpause = 1

[State -1, AR glyph reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "ar_gc"
value = 0
ignorehitpause = 1

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
trigger1 = (stateno = [400301,400302])
trigger1 = (anim != [400310,400311])
trigger2 = (stateno = [400310,400311])
trigger2 = (anim != [400330,400331])
trigger3 = (stateno = [400320,400323]) && (anim != [400340,400341])
ignorehitpause = 1
map = "ar_gc"
value = 1

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
trigger1 = (stateno != [400301,400303]) && (stateno != [400310,400311]) && (stateno != [400320,400323])
trigger2 = (stateno = [400301,400302]) && (anim = [400310,400311])
trigger3 = (stateno = [400310,400311]) && (anim = [400330,400331])
trigger4 = (stateno = [400320,400323]) && (anim = [400340,400341])
ignorehitpause = 1
map = "ar_gc"
value = 0

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = numhelper(470303)
triggerall = (helper(470303),rootdist y = [-80,80]) && (helper(470303),rootdist x = [-80,80])
trigger1 = map(ar_g0) = 0 && map(ar_g1) = 0 && map(ar_g2) = 0
trigger1 = helper(470303),stateno = 470300
trigger2 = (stateno = [400320,400323]) && movecontact
trigger2 = helper(470303),stateno = 470300
trigger2 = map(ar_g0) = 0 && map(ar_g1) = 0 && map(ar_g2) = 0
ignorehitpause = 1
map = "ar_g3"
value = 1

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
triggerall = numhelper(470302)
triggerall = (helper(470302),rootdist y = [-80,80]) && (helper(470302),rootdist x = [-80,80])
trigger1 = map(ar_g0) = 0 && map(ar_g1) = 0 && map(ar_g3) = 0
trigger1 = helper(470302),stateno = 470300
trigger2 = (stateno = [400320,400323]) && movecontact
trigger2 = helper(470302),stateno = 470300
trigger2 = map(ar_g0) = 0 && map(ar_g1) = 0 && map(ar_g3) = 0
ignorehitpause = 1
map = "ar_g2"
value = 1

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
triggerall = numhelper(470301)
triggerall = (helper(470301),rootdist y = [-80,80]) && (helper(470301),rootdist x = [-80,80])
trigger1 = map(ar_g0) = 0 && map(ar_g2) = 0 && map(ar_g3) = 0
trigger1 = helper(470301),stateno = 470300
trigger2 = (stateno = [400320,400323]) && movecontact
trigger2 = helper(470301),stateno = 470300
trigger2 = map(ar_g0) = 0 && map(ar_g2) = 0 && map(ar_g3) = 0
ignorehitpause = 1
map = "ar_g1"
value = 1

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
triggerall = numhelper(470300)
triggerall = (helper(470300),rootdist y = [-80,80]) && (helper(470300),rootdist x = [-80,80])
trigger1 = map(ar_g1) = 0 && map(ar_g2) = 0 && map(ar_g3) = 0
trigger1 = helper(470300),stateno = 470300
trigger2 = (stateno = [400320,400323]) && movecontact
trigger2 = helper(470300),stateno = 470300
trigger2 = map(ar_g1) = 0 && map(ar_g2) = 0 && map(ar_g3) = 0
ignorehitpause = 1
map = "ar_g0"
value = 1

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
trigger1 = numhelper(470303)
trigger1 = (helper(470303),rootdist y != [-80,80]) || (helper(470303),rootdist x != [-80,80])
trigger2 = numhelper(470303)
trigger2 = map(ar_g0) = 1 || map(ar_g1) = 1 || map(ar_g2) = 1
trigger3 = numhelper(470303)
trigger3 = (stateno = [400320,400323]) && !movecontact
trigger4 = !numhelper(470303)
ignorehitpause = 1
map = "ar_g3"
value = 0

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
trigger1 = numhelper(470302)
trigger1 = (helper(470302),rootdist y != [-80,80]) || (helper(470302),rootdist x != [-80,80])
trigger2 = map(ar_g0) = 1 || map(ar_g1) = 1 || map(ar_g3) = 1
trigger2 = numhelper(470302)
trigger3 = numhelper(470302)
trigger3 = (stateno = [400320,400323]) && !movecontact
trigger4 = !numhelper(470302)
ignorehitpause = 1
map = "ar_g2"
value = 0

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
trigger1 = numhelper(470301)
trigger1 = (helper(470301),rootdist y != [-80,80]) || (helper(470301),rootdist x != [-80,80])
trigger2 = numhelper(470301)
trigger2 = map(ar_g0) = 1 || map(ar_g2) = 1 || map(ar_g3) = 1
trigger3 = numhelper(470301)
trigger3 = (stateno = [400320,400323]) && !movecontact
trigger4 = !numhelper(470301)
ignorehitpause = 1
map = "ar_g1"
value = 0

[State Black Glyph Cancel, VarSet]
type = MapSet
triggerall = !IsHelper
triggerall = alive
trigger1 = numhelper(470300)
trigger1 = (helper(470300),rootdist y != [-80,80]) || (helper(470300),rootdist x != [-80,80])
trigger2 = numhelper(470300)
trigger2 = map(ar_g1) = 1 || map(ar_g2) = 1 || map(ar_g3) = 1
trigger3 = numhelper(470300)
trigger3 = (stateno = [400320,400323]) && !movecontact
trigger4 = !numhelper(470300)
ignorehitpause = 1
map = "ar_g0"
value = 0

[State -1, AR burst]
type = ChangeState
value = ifelse(StateType = A, 7751, 7750)
triggerall = !ishelper
triggerall = command = "BURST"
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

[State -1, White Night]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 3900
triggerall = command = "ar_bankai"   ;Abstract Reordered
triggerall = var(59)=0
triggerall = power >= 5000   ;Abstract Reordered: it spends all 5 bars
triggerall = statetype != A
triggerall = roundstate = 2
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 830) && animelemtime(6) >= 0 
trigger6 = (stateno = 621) && animelemtime(1) >= 0 && animelemtime(2) <= 2
trigger7 = (stateno = 810) && movecontact
trigger8 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger9 = (stateno = 203) && movecontact
trigger10 = (stateno = 819) && movecontact
trigger11 = stateno = 1300
trigger11 = animelemtime(10) >= 0
trigger12 = stateno = 1370
trigger12 = animelemtime(10) >= 0
trigger13 = stateno = 1504
trigger13 = movecontact
trigger14 = stateno = 1500
trigger14 = animelemtime(7) >= 0
trigger15 = stateno = 1501
trigger15 = animelemtime(8) >= 0
trigger16 = stateno = [1000,1018]
trigger16 = movecontact
trigger17 = (stateno = 204)
trigger18 = stateno = [1301,1307]
trigger18 = var(18)	
trigger19 = stateno = [1610,1612]
trigger19 = var(18)	
trigger20 = stateno = 1200
trigger20 = movecontact

[State -1, Glacial Torrent]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 3000
triggerall = var(59)=0
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(23)
triggerall = (helper(10371),var(0) = [1,3]) || (helper(10371),var(1) = [1,3]) || (helper(10371),var(2) = [1,3])
triggerall = power >= 1000
triggerall = statetype != A
triggerall = roundstate = 2
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 830) && animelemtime(6) >= 0 
trigger6 = (stateno = 621) && animelemtime(1) >= 0 && animelemtime(2) <= 2
trigger7 = (stateno = 810) && movecontact
trigger8 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger9 = (stateno = 203) && movecontact
trigger10 = (stateno = 819) && movecontact
trigger11 = stateno = 1300
trigger11 = animelemtime(10) >= 0
trigger12 = stateno = 1370
trigger12 = animelemtime(10) >= 0
trigger13 = stateno = 1504
trigger13 = movecontact
trigger14 = stateno = 1500
trigger14 = animelemtime(7) >= 0
trigger15 = stateno = 1501
trigger15 = animelemtime(8) >= 0
trigger16 = stateno = [1000,1018]
trigger16 = movecontact
trigger17 = (stateno = 204)
trigger18 = stateno = [1301,1307]
trigger18 = var(18)	
trigger19 = stateno = [1610,1612]
trigger19 = var(18)	
trigger20 = stateno = 1200
trigger20 = movecontact

[State -1, Snow Flurry]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 3050
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(24)
triggerall = (helper(10371),var(0) = [1,3]) || (helper(10371),var(1) = [1,3]) || (helper(10371),var(2) = [1,3])
triggerall = power >= 1000
triggerall = statetype != A
triggerall = roundstate = 2
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 830) && animelemtime(6) >= 0 
trigger6 = (stateno = 621) && animelemtime(1) >= 0 && animelemtime(2) <= 2
trigger7 = (stateno = 810) && movecontact
trigger8 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger9 = (stateno = 203) && movecontact
trigger10 = (stateno = 819) && movecontact
trigger11 = stateno = 1300
trigger11 = animelemtime(10) >= 0
trigger12 = stateno = 1370
trigger12 = animelemtime(10) >= 0
trigger13 = stateno = 1504
trigger13 = movecontact
trigger14 = stateno = 1500
trigger14 = animelemtime(7) >= 0
trigger15 = stateno = 1501
trigger15 = animelemtime(8) >= 0
trigger16 = stateno = [1000,1018]
trigger16 = movecontact
trigger17 = (stateno = 204)
trigger18 = stateno = [1301,1307]
trigger18 = var(18)	
trigger19 = stateno = [1610,1612]
trigger19 = var(18)	
trigger20 = stateno = 1200
trigger20 = movecontact

[State -1, Guard Cancel]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 203
triggerall = var(59)=0
triggerall = statetype != A
triggerall = numhelper(10371)
triggerall = helper(10371),var(40)
triggerall = (helper(10371),var(0) = [1,3]) || (helper(10371),var(1) = [1,3]) || (helper(10371),var(2) = [1,3])
triggerall = !ishelper
trigger1 = power >= 1000
trigger1 = StateNo = 150 || StateNo = 152 || StateNo = 151 || StateNo = 153

[State -1, Snow Globe]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1200
triggerall = var(59)=0
triggerall = command = "ar_dp"   ;Abstract Reordered: DP + C
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = stateno = 5120 && time >= 3
trigger6 = (stateno = 810) && movecontact
trigger7 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger8 = (stateno = 203)
trigger9 = (stateno = 819) && movecontact

;Abstract Reordered: glyphs on X (the old Weiss's D button)
[State -1, Glyph follow-up U+A]
type = ChangeState
value = 400320
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = command = "x"
triggerall = command = "holdup"
triggerall = map(ar_gc) = 1
trigger1 = map(ar_g0) = 1
trigger2 = map(ar_g1) = 1
trigger3 = map(ar_g2) = 1
trigger4 = map(ar_g3) = 1

[State -1, Glyph follow-up U+B]
type = ChangeState
value = 400321
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = command = "y"
triggerall = command = "holdup"
triggerall = map(ar_gc) = 1
trigger1 = map(ar_g0) = 1
trigger2 = map(ar_g1) = 1
trigger3 = map(ar_g2) = 1
trigger4 = map(ar_g3) = 1

[State -1, Glyph follow-up U+C]
type = ChangeState
value = 400322
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = command = "z"
triggerall = command = "holdup"
triggerall = map(ar_gc) = 1
trigger1 = map(ar_g0) = 1
trigger2 = map(ar_g1) = 1
trigger3 = map(ar_g2) = 1
trigger4 = map(ar_g3) = 1

[State -1, Glyph follow-up U+X]
type = ChangeState
value = 400323
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = command = "ar_x"
triggerall = command = "holdup"
triggerall = map(ar_gc) = 1
trigger1 = map(ar_g0) = 1
trigger2 = map(ar_g1) = 1
trigger3 = map(ar_g2) = 1
trigger4 = map(ar_g3) = 1

[State -1, Glyph special 236X]
type = ChangeState
value = 401200
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = statetype != A
triggerall = command = "ar_236x"
trigger1 = ctrl
trigger2 = (stateno = [200,203]) || (stateno = [210,211]) || (stateno = [400,420])
trigger2 = movecontact

[State -1, Glyph air 6X]
type = ChangeState
value = 400311
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = statetype = A
triggerall = command = "ar_x"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = (stateno = [600,620]) || stateno = 221
trigger2 = movecontact

[State -1, Glyph air X]
type = ChangeState
value = 400310
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = statetype = A
triggerall = command = "ar_x"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = (stateno = [600,620]) || stateno = 221
trigger2 = movecontact

[State -1, Glyph 6X]
type = ChangeState
value = 400301
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = statetype != A
triggerall = command = "ar_x"
triggerall = command = "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 100
trigger3 = (stateno = [200,203]) || (stateno = [210,211]) || (stateno = [400,420])
trigger3 = movecontact
trigger4 = stateno = 400300
trigger4 = command = "ar_holdx"
trigger4 = (anim = 400301 && animelemtime(5) > 0) || anim = 400302

[State -1, Glyph 4X]
type = ChangeState
value = 400302
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = statetype != A
triggerall = command = "ar_x"
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = (stateno = [200,203]) || (stateno = [210,211]) || (stateno = [400,420])
trigger2 = movecontact
trigger3 = stateno = 400300
trigger3 = command = "ar_holdx"
trigger3 = (anim = 400301 && animelemtime(5) > 0) || anim = 400302

[State -1, Glyph 5X]
type = ChangeState
value = 400300
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = statetype != A
triggerall = command = "ar_x"
triggerall = command != "holdfwd"
triggerall = command != "holdback"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = (stateno = [200,203]) || (stateno = [210,211]) || (stateno = [400,420])
trigger2 = movecontact

[State -1, Glyph Dash Strike X]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1000
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(0) = [1,3])
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Glyph Dash Strike Y]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1003
triggerall = var(59)=0
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(1) = [1,3])
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Glyph Dash Strike Z]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1017
triggerall = var(59)=0
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(2) = [1,3])
triggerall = statetype != A
triggerall = power >= 500
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Ice Shard]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1300
triggerall = numhelper(10371)
triggerall = helper(10371),var(21)
triggerall = (helper(10371),var(0) = [1,3]) || (helper(10371),var(1) = [1,3])
triggerall = !ishelper
triggerall = statetype != A
triggerall = !numhelper(1350)
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Snow Fall X]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1301
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(0) = [1,3])
triggerall = statetype = A
trigger1 = ctrl
trigger2 = (stateno = [600,620]) && movecontact

[State -1, Snow Fall Y]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1303
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(1) = [1,3])
triggerall = statetype = A
trigger1 = ctrl
trigger2 = (stateno = [600,620]) && movecontact

[State -1, Snow Fall Z]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1305
triggerall = !ishelper 
triggerall = numhelper(10371)
triggerall = helper(10371),var(22)
triggerall = (helper(10371),var(2) = [1,3])
triggerall = statetype = A
triggerall = power >= 500
trigger1 = ctrl
trigger2 = (stateno = [600,620]) && movecontact

[State -1, EX Ice Shard]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1370
triggerall = !ishelper
triggerall = numhelper(10371)
triggerall = helper(10371),var(21)
triggerall = (helper(10371),var(2) = [1,3]) 
triggerall = power >= 500
triggerall = statetype != A
triggerall = !numhelper(1350)
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)

[State -1 - Precision Parry]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1503
triggerall = numhelper(10371)
triggerall = helper(10371),var(41)
triggerall = (helper(10371),var(2) = [1,3])
triggerall = power >= 500
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Ice Pillar X]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1500
triggerall = var(59)=0
triggerall = numhelper(10371)
triggerall = helper(10371),var(41)
triggerall = (helper(10371),var(0) = [1,3])
triggerall = !ishelper
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Ice Pillar Y]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 1501
triggerall = var(59)=0 
triggerall = numhelper(10371)
triggerall = helper(10371),var(41)
triggerall = (helper(10371),var(1) = [1,3])
triggerall = !ishelper
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [400,420]) && movecontact
trigger3 = (stateno = [200,201]) && movecontact
trigger4 = (stateno = [210,211]) && movecontact
trigger5 = (stateno = 810) && movecontact
trigger6 = (stateno = 202) && movecontact && animelemtime(8) >= 0
trigger7 = (stateno = 203)
trigger8 = (stateno = 819) && movecontact

[State -1, Run Fwd]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 100
triggerall = var(59)=0
trigger1 = command = "FF"
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Back Dash]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 105
triggerall = var(59)=0
trigger1 = command = "BB"
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Grab]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 800
triggerall = var(59)=0
triggerall = command = "ar_grab"
triggerall = statetype != A
triggerall = ctrl
trigger1 = stateno != 100

[State -1, Running Grab]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 820
triggerall = var(59)=0
triggerall = command = "ar_grab"
triggerall = statetype != A
trigger1 = stateno = 100

[State -1, Air Grab]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 840
triggerall = var(59)=0
triggerall = command = "ar_grab"
triggerall = statetype = A
trigger1 = ctrl

;Abstract Reordered: no auto combos; A > B > C upward only, on hit or block, one press per hit
[State -1, 6C jumping overhead]
type = ChangeState
value = 220
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(2) = [1,3]
triggerall = statetype != A
triggerall = command = "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact
trigger3 = (stateno = 210 || stateno = 410 || stateno = 211) && movecontact
trigger4 = stateno = 202
trigger4 = movecontact
trigger4 = animelemtime(8) >= 0
trigger5 = stateno = 100

[State -1, 2C]
type = ChangeState
value = 420
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(2) = [1,3]
triggerall = statetype != A
triggerall = command = "holddown"
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact
trigger3 = (stateno = 210 || stateno = 410 || stateno = 211) && movecontact
trigger4 = stateno = 202
trigger4 = movecontact
trigger4 = animelemtime(8) >= 0
trigger5 = stateno = 100

[State -1, 5C]
type = ChangeState
value = 203
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(2) = [1,3]
triggerall = statetype != A
triggerall = command != "holddown"
triggerall = command != "holdfwd"
triggerall = stateno != [150,155]
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact
trigger3 = (stateno = 210 || stateno = 410 || stateno = 211) && movecontact
trigger4 = stateno = 202
trigger4 = movecontact
trigger4 = animelemtime(8) >= 0

[State -1, AR 2C OTG reset]
type = MapSet
triggerall = !IsHelper
trigger1 = !NumEnemy || (EnemyNear, MoveType != H)
map = "ar_otg"
value = 0
ignorehitpause = 1

[State -1, 6B hop overhead]
type = ChangeState
value = 202
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
triggerall = statetype != A
triggerall = command = "holdfwd"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact
trigger3 = stateno = 420   ;Abstract Reordered: 2C > 6B
trigger3 = movecontact

[State -1, 4B launcher]
type = ChangeState
value = 211
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
triggerall = statetype != A
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact
trigger3 = stateno = 210   ;Abstract Reordered: 5B > 4B
trigger3 = movecontact

[State -1, 2B]
type = ChangeState
value = 410
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
triggerall = statetype != A
triggerall = command = "holddown"
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact
trigger3 = stateno = 100

[State -1, 5B]
type = ChangeState
value = 210
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
triggerall = statetype != A
triggerall = command != "holddown"
triggerall = command != "holdfwd"
triggerall = command != "holdback"
trigger1 = ctrl
trigger2 = stateno = 200 || stateno = 201 || stateno = 400
trigger2 = movecontact

[State -1, 2A]
type = ChangeState
value = 400
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(0) = [1,3]
triggerall = statetype != A
triggerall = command = "holddown"
trigger1 = ctrl
trigger2 = stateno = 100

[State -1, 4A]
type = ChangeState
value = 201
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(0) = [1,3]
triggerall = statetype != A
triggerall = command = "holdback"
triggerall = command != "holddown"
trigger1 = ctrl

[State -1, 5A]
type = ChangeState
value = 200
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(0) = [1,3]
triggerall = statetype != A
triggerall = command != "holddown"
triggerall = command != "holdback"
trigger1 = ctrl

[State -1, j.C]
type = ChangeState
value = 620
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(2) = [1,3]
triggerall = statetype = A
trigger1 = ctrl
trigger2 = (stateno = 600 || stateno = 610)
trigger2 = movecontact

[State -1, j.B]
type = ChangeState
value = 610
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(1) = [1,3]
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact

[State -1, j.A]
type = ChangeState
value = 600
triggerall = !IsHelper
triggerall = RoundState = 2
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114]))
triggerall = var(59) = 0
triggerall = numhelper(10371)
triggerall = helper(10371),var(0) = [1,3]
triggerall = statetype = A
trigger1 = ctrl

[State -1, Taunt]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 195
triggerall = teammode != Simul  
triggerall = command = "start"
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Taunt]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 195
triggerall = teammode = Simul 
triggerall = numpartner
triggerall = partner,life = 0 
triggerall = command = "start"
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Jump Cancel]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 40
triggerall = var(59)=0
triggerall = command = "holdup"
trigger1 = Stateno = 100
trigger2 = (Stateno = [200,201]) && Movecontact
trigger3 = (Stateno = [210,211]) && Movecontact
trigger4 = (Stateno = 202) && Movecontact && animelemtime(8) >= 0

[State -1, Air Jump]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 45
triggerall = var(59)=0
triggerall = command = "holdup"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl && vel y > 0
trigger2 = (stateno = 410) && movecontact
trigger3 = (stateno = [600,611]) && movecontact

[State -1, Air Dash]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 102
triggerall = var(59)=0
triggerall = command = "FF"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl
trigger2 = (stateno = [600,611]) && movecontact

[State -1, Air Dash Back]
type = ChangeState
triggerall = !NumPartner || (NumPartner && (sysvar(4) != [8,9]) && (sysvar(4) != 12) && (StateNo != [1251109,1251114])) 
value = 103
triggerall = var(59)=0
triggerall = command = "BB"
triggerall = statetype = A
triggerall = var(11) = 1
trigger1 = ctrl
trigger2 = (stateno = [600,611]) && movecontact

