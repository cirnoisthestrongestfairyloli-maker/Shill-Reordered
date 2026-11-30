;============================================================ ROLL FORWARD =====
[Statedef 4100]
type = S
movetype = I
physics = N
anim = 4100
ctrl = 0
velset = 0,0
sprpriority = 1

[State 700, PlayerPush]
type = PlayerPush
trigger1 = animelemtime(9) < 0
value = 0
ignorehitpause = 1

[State 700, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AT
time = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s3,0+(random%2)
volumescale = 125
channel = 0

[State 710, Snd]
type = playsnd
trigger1 = animelem = 1
value = s0,3
volumescale = 100

[State 710, Snd]
type = playsnd
trigger1 = animelem = 6
value = s100,2
volumescale = 50

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 2
x = 10.5*Const(size.xscale)


[State 0, VelSet]
type = VelSet
trigger1 = animelem = 9
x = 0*Const(size.xscale)

[State 710, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1

;============================================================ ROLL FORWARD =====
[Statedef 4110]
type = S
movetype = I
physics = N
anim = 4110
ctrl = 0
velset = 0,0
sprpriority = 1

[State 700, PlayerPush]
type = PlayerPush
trigger1 = animelemtime(9) < 0
value = 0
ignorehitpause = 1

[State 700, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AT
time = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 1
value = s3,0+(random%2)
volumescale = 125
channel = 0

[State 710, Snd]
type = playsnd
trigger1 = animelem = 1
value = s0,3
volumescale = 50

[State 710, Snd]
type = playsnd
trigger1 = animelem = 6
value = s100,2
volumescale = 50

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 2
x = -10*Const(size.xscale)

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 9
x = 0*Const(size.xscale)

[State 710, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;=============================== POWER CHARGE ==================================
[Statedef 4200]
type = S
physics = S
movetype = I
anim = 4200
velset = 0, 0
ctrl = 0
sprpriority = 1

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
y = 0
ignorehitpause = 1

[State 730, Power]
type = poweradd
trigger1 = power < const(data.power) && power < powermax
;trigger1 = (command = "powercharge");|| command = "holdc");(command = "holdy" || command = "holdb")
value = ceil((2 + ifelse(time < 60, 0, (time -60) / 12))*1.5)

[State 730, Snd]
type = playsnd
trigger1 = !time
value = s3,9
channel = 0
volumescale = 200

[State 730, Snd]
type = playsnd
trigger1 = time = 0
value = s4200,1
channel = 5
volumescale = 125

[State 730, End]
type = changestate
triggerall = time > 20
trigger1 = command != "holdbutton"
trigger2 = power >= const(data.power) || power >= powermax || roundstate != 2
trigger3 = command = "b"
trigger4 = command = "holdb"
value = 4205
ctrl = 0
;================================== END ========================================
[Statedef 4205]
type = S
physics = S
movetype = I
anim = 4205
velset = 0, 0
ctrl = 0

[State 731, Snd]
type = stopsnd
trigger1 = !time
channel = 0

[State 731, Snd]
type = stopsnd
trigger1 = !time
channel = 5

[State 730, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1

;============================== -2 STATES ======================================
[Statedef -2]

;=============================== KO SOUND ======================================
[State -2, KO snd]
type = varset
trigger1 = alive && var(18) > 0
trigger2 = !alive && var(18) < 2
var(18) = ifelse(alive, 0, var(18) + 1)
ignorehitpause = 1

[State -2, KO snd]
type = playsnd
trigger1 = !alive && var(18) = 1
trigger1 = var(18) := 2
value = 5500,0
;================================= DEBUG =======================================
[State -2, Debug]
type = displaytoclipboard
trigger1 = 1
text = "Damage=%f Power=%f Juggle=%f Combo=%f  Akuma by Vyn"
params = fvar(12),power,var(19),var(20)
ignorehitpause = 1
;=============================== HITSPARKS =====================================
[State -2, Hit Detection]
type = VarSet
trigger1 = movecontact = 1 && var(30) < 0
var(30) = hitpausetime
ignorehitpause = 1

[State -2, Hit Sparks]
type = Helper
triggerall = movecontact = 1 && var(30) = hitpausetime
trigger1 = movehit = 1 && numenemy
trigger1= var(33) = [8050,8070]
trigger2 = moveguarded = 1 && numenemy
trigger2 = var(34) = 8300 || var(34) = 8305
helpertype = normal
stateno = ifelse(moveguarded, var(34), var(33))
ID = 8000
name = "HitSpark"
postype = p1
pos = ifelse(frontedgedist < (var(35)/2),(frontedgedist+3),ceil(var(35)*const(size.xscale))),ceil(var(36)*const(size.yscale))
facing = ifelse(moveguarded,-1,ifelse(random < 500,1,-1))
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State -2, Hit Detection]
type = VarSet
trigger1 = 1
var(30) = -1

[State -2, Hit Detection]
type = VarRangeSet
trigger1 = MoveType = I
trigger2 = MoveType = H && Time
first = 30
last = 36
value = -1
ignoreHitPause = 1
;============================== P2 FACING ======================================
[State -2, P2 Facing]
type = targetfacing
trigger1 = movecontact = 1 && numtarget
trigger1 = !(target, hitshakeover) && !(target, hitfall) && (target, time <= 1)
value = ifelse(p2dist x >= 0, -1, 1)
ignorehitpause = 1
;=============================== JUGGLE ========================================
[State -2, Juggle Flag]
type = VarSet
triggerall = NumEnemy && !var(19)
triggerall = numhelper(4150) = 0
trigger1 = !(EnemyNear, Ctrl) && (EnemyNear, StateNo = 5040)
trigger2 = (EnemyNear, Statetype = A) && (EnemyNear, Movetype = H)
var(19) = 1
ignorehitpause = 1

[State -2, Juggle Flag Reset Single]
type = VarSet
triggerAll = NumEnemy = 1 && var(19)
trigger1 = (Enemy, MoveType != H) && (Enemy, StateNo != 5040)
trigger2 = !(Enemy, HitShakeOver) || (Enemy, StateType = L) || (Enemy, Ctrl)
var(19) = 0
ignoreHitPause = 1

;=============================================================== -3 STATES =====
[Statedef -3]

;=================================================================== FIXES =====
[State -3, No Guard Cheating]
type = assertspecial
trigger1 = ctrl
trigger1 = !AIlevel
trigger1 = command = "holdfwd" && command = "holdback"
flag = nostandguard
flag2 = nocrouchguard
flag3 = noairguard
ignorehitpause = 1

[State -3, Turning Threshold]
type = assertspecial
trigger1 = roundstate = 2
trigger1 = backedgebodydist > 0
trigger1 = p2dist x >= -const(size.ground.back)
flag = noautoturn

[State -3, Unguardable Freeze]
type = assertspecial
triggerall = movetype = A
triggerall = !movecontact && !numtarget
triggerall = var(20) || stateno = 4100
trigger1 = numenemy >= 1
trigger1 = enemynear(0), time <= 0
trigger1 = enemynear(0), stateno = 120
trigger1 = enemynear(0), anim != [120, 155]
trigger2 = numenemy >= 2
trigger2 = enemynear(0), time <= 0 && enemynear(1), time <= 0
trigger2 = enemynear(0), stateno = 120 && enemynear(1), stateno = 120
trigger2 = (enemynear(0), anim != [120, 155]) && (enemynear(1), anim != [120, 155])
flag = unguardable

;========================================================= DAMAGE DAMPENER =====
[state -3];NORMAL ATTACKS
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
triggerall = movehit = 1
triggerall = hitpausetime = 6 ;Counts how many ticks of hitpause are left
trigger1 = (stateno = [200,650]) && hitcount <= 1
fvar(12) = fvar(12) -.07;-.10
ignorehitpause = 1

[state -3];SPECIAL ATTACKS
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
triggerall = movehit = 1
triggerall = hitpausetime = 8 ;Counts how many ticks of hitpause are left
trigger1 = (stateno = [1100,1102]) && hitcount <= 1 ;Shoryuken
trigger2 = (stateno = [1200,1202]) && hitcount <= 1 ;Tatsumaki
trigger3 = (stateno = 1220) && hitcount <= 1 ;Air Tatsumaki
trigger4 = (stateno = [1300,1350]) && hitcount <= 1 ;Demon Raid
;trigger4 = (stateno = [1700,1702]) && hitcount <= 1 ;Ryusokyaku
fvar(12) = fvar(12) -.10
ignorehitpause = 1

[state -3];SPECIAL PROJECTILES
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
trigger1 = numhelper(1080) && numhelper(1099)
trigger1 = helper(1099),var(3) ;Hadoken
trigger2 = numhelper(1089) && numhelper(1099)
trigger2 = helper(1099),var(3) ;Fire Hadoken
fvar(12) = fvar(12) -.10
ignorehitpause = 1

[state -3];EX ATTACKS
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
triggerall = movehit = 1
;;triggerall = hitpausetime = 8 ;Counts how many ticks of hitpause are left
trigger1 = stateno = 2100 && hitcount <= 1 && hitpausetime = 4 ;Ex Gou Shoryu
trigger2 = (stateno = [2200,2210]) && hitcount <= 1 && hitpausetime = 4 ;Ex Tatsumaki
fvar(12) = fvar(12) -.12
ignorehitpause = 1

[state -3];EX PROJECTILES
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
trigger1 = numhelper(2085) && numhelper(1099)
trigger1 = helper(1099),var(3) ;Ex Hadoken
;trigger2 = numhelper(2087) && numhelper(1099)
;trigger2 = helper(1099),var(3) ;Zanku Hadoken
fvar(12) = fvar(12) -.12
ignorehitpause = 1

[state -3];SUPER ATTACKS
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
triggerall = movehit = 1
;triggerall = hitpausetime = 8 ;Counts how many ticks of hitpause are left
trigger1 = (stateno = 3150) && hitcount <= 1 && hitpausetime = 2 ;Messatsu Goshoryu
fvar(12) = fvar(12) -.15
ignorehitpause = 1

[state -3];SUPER PROJECTILES
type = varset
triggerall = 0   ;Abstract Reordered: own proration off
triggerall = (fvar(12)) > .10
trigger1 = (stateno = [3000,3010]) && numhelper(1099)
trigger1 = helper(1099),var(3) ;Shinku Hadoken

fvar(12) = fvar(12) -.15
ignorehitpause = 0

[state -3];STAY AT .10
type = varset
triggerall = (fvar(12)) < .10
trigger1 = 1
fvar(12) = .10
ignorehitpause = 1

[State -3, Reset var when the opponent recovers]
type=varset
trigger1 = numenemy
trigger1 = (enemynear,movetype!=H)
trigger2 = !numenemy
fvar(12) = 1

;============================== GET HIT SOUNDS =================================
[State -3, GetHit Snd];usar canal cero para voz
type = playsnd
triggerall = alive && time = 1
triggerall = stateno = 5000 || stateno = 5010
trigger1 = gethitvar(animtype) >= 2 && random < 700
trigger2 = gethitvar(animtype) = 1 && random < 700
trigger3 = gethitvar(animtype) = 0 && random < 700
value= 5000,(0+(random%4))
channel = 0
ignorehitpause = 1
volumescale = 150

[State -3, GetHit Snd]
type = playsnd
triggerall = alive && time = 1
trigger1 = (stateno = 5000 || stateno = 5010) && numenemy
trigger1 = gethitvar(fall) || (enemynear, hitdefattr = SCA, SA, HA)
trigger2 = (stateno = 5020 || stateno = 5070 || stateno = 5080)
trigger3 = (stateno = 5050 || stateno = 5100) && (prevstateno != [5000, 5199])
value= 5000,(0+(random%4))
channel = 0
ignorehitpause = 1
volumescale = 150

[State 0, StopSnd]; usar canales 5 y 6 para efectos
type = StopSnd
trigger1 = movetype = h
channel = 5
ignorehitpause = 1
persistent = 1

[State 0, StopSnd]; usar canales 5 y 6 para efectos
type = StopSnd
trigger1 = movetype = h
channel = 6
ignorehitpause = 1
persistent = 1
;=============================== CORNER PUSH ===================================
[State -3, Corner Push]
type = VarSet
trigger1 = fvar(5)
trigger1 = NumTarget
trigger1 = Target, HitOver || (Target, GetHitVar(HitShakeTime) > 0 && Target, Time <= 0)
fvar(5) = 0

[State -3, Corner Push]
type = VarSet
triggerAll = MoveType != H
trigger1 = MoveContact = 1 && NumTarget
fvar(5) = Target, GetHitVar(xVel)
ignoreHitPause = 1

[State -3, Corner Push]
type = PosAdd
triggerall = stateno != [0,105]
triggerall = stateno != 230;launcher
triggerall = stateno != [1000,1999]
triggerall = stateno != [2000,2999]
triggerall = stateno != [3000,3999]
triggerAll = fvar(5)
triggerAll = (StateType = S || StateType = C) && NumTarget
triggerAll = !HitPauseTime && Target, GetHitVar(HitShakeTime) <= 0
triggerAll = (Target, StateType = S || Target, StateType = C) && !(Target, GetHitVar(yvel)) && !(Target, HitFall)
trigger1 = Target, FrontEdgeBodyDist <= abs(Target, vel x)
trigger1 = (Target, GetHitVar(xvel) * Target, Facing) > 0
trigger2 = Target, BackEdgeBodyDist <= abs(target, vel x)
trigger2 = (Target, GetHitVar(xvel) * Target, Facing) < 0
x = ifElse(Target, FrontEdgeBodyDist <= 0, -1, 1) * (Target, Facing) * fvar(5)

[State -3, Corner Push]
type = VarSet
trigger1 = fvar(5)
trigger1 = abs(fvar(5)) < 1.0
fvar(5) = 0

[State -3, Corner Push]
type = VarSet
trigger1 = NumTarget
trigger1 = Target, GetHitVar(HitShakeTime) <= 0
fvar(5) = fvar(5) * 0.85

;==================================================================== TURN =====

[State -3, Turning Threshold]
type = assertspecial
trigger1 = roundstate = 2
trigger1 = backedgebodydist > 0
trigger1 = p2dist x >= -const(size.ground.back)
flag = noautoturn


;============================== ASHURA AFTERIMAGE ==============================
[State -3, AfterImage]
type = afterimage
triggerall = animelem = 4
trigger1 = stateno = 1400
trigger2 = stateno = 1401
time = 2
timegap = 10
framegap = 1
length = 7
paladd =  -256,-256,-256
trans = add1
ignorehitpause = 1

;=============================== AFTER IMAGE STOP ==============================
[State -3, AfterImage]
type = afterimage
trigger1 = stateno = 1410 && time >= 5 ;Ashura
trigger2 = stateno = 1402 && time >= 5 ;Ashura combo
trigger3 = stateno = 1403 && time >= 0 ;Ashura combo
trigger4 = stateno = 3000 && time = 1 ;Messatsu gou hadou
trigger5 = stateno = 3010 && time = 1 ;Tenma Gou Zanku
trigger6 = stateno = 3100 && time = 1 ;Empyrean End
time = 1
timegap = 1
framegap = 10
length = 1
palbright = 0, 0, 0
palcontrast = 0, 0, 0
palpostbright = 0, 0, 0
paladd = 0, 0, 0
palmul = 0.75, 0.75, 0.75
trans = add1
;=========================== SUPER LVL1 AFTERIMAGE =============================
;[State -3, AfterImage]
;type = afterimage
;trigger1 = stateno = 3000 && time = 61
;trigger2 = stateno = 3010 && time = 61
;;trigger3 = stateno = 3100 && time = 61
;time = 2
;timegap = 1
;framegap = 10
;length = 21
;palbright = 0, 0, 0
;palcontrast = 152, 152, 152
;palpostbright = 0, 0, 0
;paladd = 0, 0, 0
;palmul = 0.75, 0.75, 0.75
;trans = add1

;=========================== SUPER LVL2 AFTERIMAGE =============================
;[State -3, AfterImage]
;type=afterimage
;trigger1 = stateno = 3000 && time = 41
;;trigger2 = stateno = 3300 && time = 41
;time = 2
;timegap = 1
;framegap = 10
;length = 21
;palcolor = 0
;palbright = 0, 0, 0
;palcontrast = 256, 0, 0
;palpostbright = 0, 0, 0
;paladd = 0, 0, 0
;palmul = 0.75, 0.75, 0.75
;trans = add1
;=========================== SUPER LVL3 AFTERIMAGE =============================
;[State -3, AfterImage]
;type=afterimage
;trigger1 = stateno = 4000 && time = 61
;time = 2
;timegap = 1
;framegap = 10
;length = 21
;palcolor = 0
;palbright = 0, 0, 0
;palcontrast = 256, 0, 0
;palpostbright = 0, 0, 0
;paladd = 0, 0, 0
;palmul = 0.75, 0.75, 0.75
;trans = add1
;============================ AFTERIMAGE PERSIST ===============================
[State -3, AfterImage persist]
type = afterimagetime
;triggerall = stateno !=3601 [3000,3001])
triggerall = stateno !=52
trigger1 = stateno = 1400 ;Ashura fwd
trigger2 = stateno = 1401 ;Ashura back
trigger3 = stateno = 3000 && animelemtime(31) <= 0;Shinku Hadoken
trigger4 = stateno = 3010 ;Air Shinku Hadoken
;trigger5 = stateno = 4000 ;Raging Demon
;trigger5 = (stateno = [3100,3101]);Empyrean End
;trigger4 = = stateno = 2000 && animelemtime(6) <= 0 ;Ashura Combo
;trigger4 = stateno = 3000 && animelemtime(27) <= 0 ;Shinku Hadoken
;trigger5 = stateno = 3300 ;&& movetype = A ;Messatsu Shoryu
;trigger6 = stateno = 3310 && animelemtime(5) <= 0;&& movetype = A ;Messatsu Shoryu
;trigger7 = stateno = 3600
;trigger8 = (stateno = [3200,3210])
time = 2
ignorehitpause = 0
;=============================== EX EFFECT =====================================
;[State -3, Ex Flash]
;type = palfx
;triggerall = stateno != 2110;E.Ryu Patch -----
;trigger1 = time <= 45
;trigger1 = stateno = [2000,2900]
;trigger1 = gametime % 3 = 0
;time = 1
;add = 110,80,0
;;add = 0,76,254
;color = 256
;ignorehitpause = 1
;persistent = 100
;pausemovetime = 999

;[State -3, Ex Flash]
;type = palfx
;triggerall = stateno != 2110;E.Ryu Patch -----
;trigger1 = time <= 45
;trigger1 = stateno = [2000,2900]
;trigger1 = gametime % 3 = 1
;time = 1
;add = 60,30,0
;;add = 0,36,184
;color = 256
;ignorehitpause = 1
;persistent = 100
;pausemovetime = 999

;================================= PATCHES =====================================
[State -3, Prevent Crossup]
type = width
trigger1 = movetype != H
edge = 8, 0
ignorehitpause = 1

[State -3, Underground Juggle Prevention]
type = targetbind
trigger1 = movecontact = 1
trigger1 = numtarget && numenemy
trigger1 = (target, time = 0) && (target, ID = enemynear, ID)
trigger1 = !(target, hitshakeover) && (target, pos y > 0)
pos = ceil(p2dist x), ceil(-pos y)
ignorehitpause = 1

[State -3,Afterimage]
type = Afterimage
trigger1 = movetype = H
time = 0

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno != [1400,1401]

id = 1450

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno != [1400,1401]
id = 1470

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno != 1001
id = 1089

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno = [3000,4000]
id = 7100

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno = [3000,4000]
id = 7201

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno = [3000,4000]
id = 7202

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno = [3000,4000]
id = 7203

[State -3, RemoveExplod]
type = RemoveExplod
trigger1 = stateno != 4000
id = 4073

;--------------------------------- Test --------------------
[State -3, Shin P2BodyDist X]
type = varset
trigger1 = numenemy
trigger1 = p2dist x <= (const(size.ground.front) + ifelse(enemynear, facing != facing, enemynear, const(size.ground.front), enemynear, const(size.ground.back)))
trigger1 = p2dist x >= (-const(size.ground.back) - ifelse(enemynear, facing != facing, enemynear, const(size.ground.back), enemynear, const(size.ground.front)))
fvar(16) = 0
[State -3, Shin P2BodyDist X]
type = varset
trigger1 = numenemy
trigger1 = p2dist x > 0
trigger1 = p2dist x > (const(size.ground.front) + ifelse(enemynear, facing != facing, enemynear, const(size.ground.front), enemynear, const(size.ground.back)))
fvar(16) = p2dist x - (const(size.ground.front) + ifelse(enemynear, facing != facing, enemynear, const(size.ground.front), enemynear, const(size.ground.back)))
[State -3, Shin P2BodyDist X]
type = varset
trigger1 = numenemy
trigger1 = p2dist x < 0
trigger1 = p2dist x < (-const(size.ground.back) - ifelse(enemynear, facing != facing, enemynear, const(size.ground.back), enemynear, const(size.ground.front)))
fvar(16) = p2dist x - (-const(size.ground.back) - ifelse(enemynear, facing != facing, enemynear, const(size.ground.back), enemynear, const(size.ground.front)))

[State -3, Variable Height]
type = playerpush
triggerall = statetype = A
triggerall = movetype != H && numenemy
triggerall = !(vel y > 0 && (pos y > -vel y))
triggerall = (vel x > 0 && (fvar(16) = [-vel x, 0])) || (vel x < 0 && (fvar(16) = [0, -vel x]))
trigger1 = p2statetype = S
trigger1 = (p2dist y - vel y) > (enemynear, const(size.height) + 13 - ifelse((stateno = [100, 106]), 16, 32))
trigger2 = p2statetype = C
trigger2 = (p2dist y - vel y) > (enemynear, const(size.height) - 13 - ifelse((stateno = [100, 106]), 16, 32))
trigger3 = p2statetype = L
trigger3 = (p2dist y - vel y) > (12 - ifelse((stateno = [100, 106]), 16, 32))
value = 0
ignorehitpause = 1



