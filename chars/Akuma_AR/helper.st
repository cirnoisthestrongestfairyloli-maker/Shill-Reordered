;================================ HADOKEN ======================================
[Statedef 1080]
type = S
physics = N
movetype = A
anim = 1080
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, SprPriority]
type = SprPriority
trigger1 = parent,stateno = [3000,4100]
value = -2
ignorehitpause = 1
persistent = 2

;---------------------------------
[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)
;---------------------------------

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 1005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = 1081
ignorehitpause = 1

[State 1005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 1005, Strength]
type = varset
trigger1 = !time
var(10) = root, var(10)

[State 1005, Vel]
type = velset
trigger1 = 1
x = ifelse(var(10) = 3, 6, ifelse(var(10) = 2, 5, 4))
y = 0

[State 0, Explod]
type = Explod
trigger1 = numexplod(1080) <= 1;time = 0
anim = 1080
ID = 1080
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .375,.375
sprpriority = 2
ownpal = 1
removeongethit = 1
supermovetime = 0
pausemovetime = 0
trans = addalpha
alpha = 175,256

[State 0, Explod]
type = Explod
trigger1 = numexplod(1085) <= 0
anim = 1081
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .375,.375
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 0
pausemovetime = 0

[State 0, Explod]
type = Explod
trigger1 = numexplod(1086) <= 0
anim = 1081
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .375*.7,.375*.7
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 0
pausemovetime = 0

[State 1005, Miss]
type = hitdef
trigger1 = 1
attr = S, SP
hitflag =
sparkxy = -10, 0

[State 1005, Hit]
type = hitdef
trigger1 = 1
priority = 4, Hit
attr = S, SP
damage = ceil(70*fvar(12)),0
guard.dist = const(size.proj.attack.dist)
animtype = Hard
hitflag = MAF
guardflag = MA
pausetime = 0, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
hitsound = -1;s1,6
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = -10.52, 0
ground.cornerpush.veloff = 0
air.velocity = -4.0, -5.25
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 160,80
givepower = 80,40
sprpriority = 4
yaccel = 0.4850
airguard.ctrltime = 16
airguard.velocity = -6.00, -1.00
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
id = 4580

[State 1005, HitSound]
type = playsnd
trigger1 = movehit && numtarget
trigger1 = target, time = 0 && target, movetype = H
value = s1,6
channel = 6
persistent = 0
ignorehitpause = 1
volumescale = 80

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = !(target, hitshakeover)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
postype = p1
pos = 10, 0
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

;Projectile combo detector ------------------
[State 3005, ProjContact]
type = parentvarset
trigger1 = prevstateno != stateno
trigger1 = time = 0
var(20) = 0
ignorehitpause = 1
persistent = 0

[State 3005, ProjContact]
type = parentvarset
trigger1 = movecontact = 1 && numenemy
trigger1 = (enemynear, movetype = H) && !(enemynear, time)
trigger1 = root, stateno = 1000
var(20) = 1
ignorehitpause = 1
;--------------------------------------------

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = movecontact
trigger2 = frontedgedist < -80 || backedgedist < -80
ignorehitpause = 1

[State 1005, End]
type = changestate
trigger1 = movecontact
value = 1081

ignorehitpause = 1
[State 1005, End]
type = destroyself
trigger1 = frontedgedist < -80 || backedgedist < -80

;============================== HADOKEN END ====================================
[Statedef 1081]
type = A
physics = N
movetype = I
anim = 9741
velset = 0, 0
ctrl = 0
sprpriority = 4

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1086) <= 0
anim = 1086
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .6,.625
sprpriority = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1087) <= 0
anim = 1086
ID = 1087
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .55,.575
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 1007, End]
type = destroyself
trigger1 = time >= 12
;============================ ZANKUU HADOKEN ===================================
[Statedef 1085]
type = S
physics = N
movetype = A
anim = 1089
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, SprPriority]
type = SprPriority
trigger1 = parent,stateno = [3000,4100]
value = -2
ignorehitpause = 1
persistent = 2

;---------------------------------
[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)
;---------------------------------

;Projectile combo detector ------------------
[State 3005, ProjContact]
type = parentvarset
trigger1 = prevstateno != stateno
trigger1 = time = 0
var(20) = 0
ignorehitpause = 1
persistent = 0

[State 3005, ProjContact]
type = parentvarset
trigger1 = movecontact = 1 && numenemy
trigger1 = (enemynear, movetype = H) && !(enemynear, time)
trigger1 = (root, stateno = 1010)
var(20) = 1
ignorehitpause = 1
;--------------------------------------------

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 1005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = 1086
ignorehitpause = 1

[State 1005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 1005, Strength]
type = varset
trigger1 = !time
var(10) = root, var(10)

[State 1005, Vel]
type = velset
trigger1 = parent,stateno != 2010
x = ifelse(var(10) = 3, 5, ifelse(var(10) = 2, 4, 3))
y = ifelse(var(10) = 3, 5, ifelse(var(10) = 2, 4.5, 4))

[State 1005, Vel]
type = velset
trigger1 = parent,stateno = 2010
x = 5
y = 4.5

[State 0, Explod]
type = Explod
trigger1 = numexplod(1080) <= 1;time = 0
anim = 1090
ID = 1080
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .3625,.3825
sprpriority = 2
ownpal = 1
removeongethit = 1
supermovetime = 0
pausemovetime = 0
trans = addalpha
alpha = 175,256

[State 0, Explod]
type = Explod
trigger1 = numexplod(1085) <= 0
anim = 1091
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .3625,.3825
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 0
pausemovetime = 0

[State 0, Explod]
type = Explod
trigger1 = numexplod(1086) <= 0
anim = 1091
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .3625*.65,.3825*.65
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 0
pausemovetime = 0

[State 1005, Miss]
type = hitdef
trigger1 = 1
attr = S, SP
hitflag =
sparkxy = -10, 0

[State 1005, Hit]
type = hitdef
trigger1 = 1
priority = 4, Hit
attr = S, SP
damage = ceil(40*fvar(12)),0
guard.dist = const(size.proj.attack.dist)
animtype = Hard
hitflag = MAF
guardflag = MA
pausetime = 0, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
hitsound = -1;s1,6
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = -10.52, 0
ground.cornerpush.veloff = 0
air.velocity = -4.0, -5.25
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 160,80
givepower = 80,40
sprpriority = 4
yaccel = 0.4850
airguard.ctrltime = 16
airguard.velocity = -6.00, -1.00
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
id = 4580

[State 1005, HitSound]
type = playsnd
trigger1 = movehit && numtarget
trigger1 = target, time = 0 && target, movetype = H
value = s1,6
channel = 6
persistent = 0
ignorehitpause = 1
volumescale = 80

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = !(target, hitshakeover)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
postype = p1
pos = 10, 0
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = movecontact
trigger2 = frontedgedist < -80 || backedgedist < -80
trigger3 = Pos Y >= 0 && Vel Y > 0
ignorehitpause = 1

[State 1005, End]
type = changestate
trigger1 = movecontact
value = 1086

ignorehitpause = 1
[State 1005, End]
type = destroyself
trigger1 = frontedgedist < -80 || backedgedist < -80

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(3) > 0
value = 1086

;============================== HADOKEN END ====================================
[Statedef 1086]
type = A
physics = N
movetype = I
anim = 9741
velset = 0, 0
ctrl = 0
sprpriority = 4

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s1080,3
channel = 5
ignorehitpause = 1
volumescale = 75

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1086) <= 0
anim = 1096
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .5,.5
sprpriority = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1087) <= 0
anim = 1096
ID = 1087
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
scale = .45,.45
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 1007, End]
type = destroyself
trigger1 = time >= 12;2
;========================== SHAKUNETSU HADOKEN =================================
[Statedef 1780]
type = S
physics = N
movetype = A
ctrl = 0
velset = 0, 0
sprpriority = 1

[State 0, SprPriority]
type = SprPriority
trigger1 = parent,stateno = [3000,4100]
value = -2
ignorehitpause = 1
persistent = 2

;---------------------------------
[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)
;---------------------------------

;Projectile combo detector ------------------
[State 3005, ProjContact]
type = parentvarset
trigger1 = prevstateno != stateno
trigger1 = time = 0
var(20) = 0
ignorehitpause = 1
persistent = 0

[State 3005, ProjContact]
type = parentvarset
trigger1 = movecontact = 1 && numenemy
trigger1 = (enemynear, movetype = H) && !(enemynear, time)
trigger1 = root, stateno = 1001
var(20) = 1
ignorehitpause = 1
;--------------------------------------------

[State 1005, Strength]
type = varset
trigger1 = !time
var(10) = root, var(10)

[State 3005, AR full charge]
type = VarSet
trigger1 = !time && prevstateno != 1780
var(3) = ((root, map(ar_chg)) >= 13)

[State 3005, Vel]
type = velset
trigger1 = time < 2 && var(2) > 1
x = .5
y = 0

[State 3005, Vel]
type = velset
trigger1 = 1
x = ifelse(var(10) = 3, 6, ifelse(var(10) = 2, 5, 4))
y = 0

[State 3005, Vel]
type = velset
trigger1 = time <= ifelse(numtarget, 4, 0)
x = 1
y = 0

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(1780) = 0
anim = 1780
ID = 1780
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .75,.75
sprpriority = 2
ownpal = 1
removeongethit = 1
supermovetime = 0
pausemovetime = 0
trans = add

[State 3005, AR big]
type = ModifyExplod
trigger1 = var(3) = 1 && numexplod(1780)
id = 1780
scale = 1.05, 1.05

[State 3005, Hit Number]
type = varadd
trigger1 = 1
var(2) = 1
persistent = 0
ignorehitpause = 1

[State 3005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = ifelse(var(2) < 3, 1780, 1781)
ignorehitpause = 1

[State 3005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 3005, Button]
type = varset
trigger1 = !time && !prevstateno
var(11) = root, var(11)

[State 3005, Anim]
type = changeanim
trigger1 = anim != 1780
value = 1780

[State 3005, Miss]
type = hitdef
trigger1 = 1
attr = S, HP
hitflag =
sparkxy = -10, 0

[State 3005, Hit]
type = hitdef
triggerall = var(3) = 0
trigger1 = time >= ifelse(numtarget, 4, 0)
priority = 4, Hit
attr = S, SP
damage = 40,0
guard.dist = const(size.proj.attack.dist)
animtype = Back
hitflag = MAF
guardflag = MA
pausetime = 2, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = ifelse(var(2) < 3, -5, -4), ifelse(var(2) < 3, 0, -5.25)
guard.velocity = -10.52
ground.cornerpush.veloff = 0
air.velocity = -6.25, -5.25
fall = (var(2) >= 3)
air.fall = 1
fall.recover = 0
getpower = 0, 0
givepower = 40, 40
sprpriority = 4
yaccel = 0.4850
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
ID = 1705
palfx.time = 4
palfx.add = 7,-120,-250
palfx.mul = 256,256,256
palfx.sinadd = 60,30,-50,6
palfx.color = 0

[State 3005, Hit full]
type = hitdef
triggerall = var(3) = 1
trigger1 = time >= ifelse(numtarget, 4, 0)
priority = 4, Hit
attr = S, SP
damage = 55,0
guard.dist = const(size.proj.attack.dist)
animtype = Back
hitflag = MAF
guardflag =
pausetime = 2, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = ifelse(var(2) < 3, -5, -4), ifelse(var(2) < 3, 0, -5.25)
guard.velocity = -10.52
ground.cornerpush.veloff = 0
air.velocity = -6.25, -5.25
fall = (var(2) >= 3)
air.fall = 1
fall.recover = 0
getpower = 0, 0
givepower = 40, 40
sprpriority = 4
yaccel = 0.4850
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
ID = 1705
palfx.time = 4
palfx.add = 7,-120,-250
palfx.mul = 256,256,256
palfx.sinadd = 60,30,-50,6
palfx.color = 0

[State 1005, HitSound]
type = playsnd
trigger1 = movehit && numtarget
trigger1 = target, time = 0 && target, movetype = H
trigger1 = (target, movetype = H) && !(target, time)
value = s1,7
channel = -1
persistent = 0
ignorehitpause = 1
volumescale = 80

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = (target, movetype = H) && !(target, time)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
facing = ifelse(moveguarded,1,ifelse(random < 500,1,-1))
postype = p1
pos = 5,0;(target, const(size.ground.front) -15), (target, const(size.mid.pos.y))-10
ownpal = 1
size.xscale = .45
size.yscale = .45
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
trigger1 = var(2) >= 3
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 3005, Underground Juggle Prevention]
type = targetbind
trigger1 = movecontact = 1
trigger1 = numtarget = 1 && numenemy
trigger1 = target, time <= 0
trigger1 = target, ID = enemynear, ID
trigger1 = !(target, hitshakeover) && (target, pos y > 0)
pos = ceil(p2dist x), ceil(-pos y)
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1780
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1781
ignorehitpause = 1

[State 3005, End]
type = changestate
trigger1 = movecontact
value = ifelse(var(2) < 3, 1780, 1781)

[State 3005, End]
type = destroyself
trigger1 = frontedgedist < -120 || backedgedist < -120

;============================ SHAKUNETSU END ===================================
[Statedef 1781]
type = A
physics = N
movetype = I
anim = 9741
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1780
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1781
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(1) = 0
anim = 1785
ID = 1785
pos = 0,0
postype = p1
bindtime = 1
removetime = -2
scale = .6,.5
sprpriority = 4
ownpal = 1
vel = .5,0
removeongethit = 1
pausemovetime = 999
supermovetime = 999
trans = add

[State 3006, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256, 256
ignorehitpause = 1

[State 3006, End]
type = destroyself
;triggerall = !animtime
;trigger1 = !numtarget
;trigger2 = numtarget
trigger1 = time >= 12
;trigger3 = time = 1
;============================================================== EX HADOKEN =====
[Statedef 2085]
type = S
movetype = A
physics = N
ctrl = 0
juggle  = 0
velset = 0, 0
sprpriority = 3

[State 0, SprPriority]
type = SprPriority
trigger1 = parent,stateno = [3000,4100]
value = -2
ignorehitpause = 1
persistent = 2

;Projectile combo detector ------------------
[State 3005, ProjContact]
type = parentvarset
trigger1 = prevstateno != stateno
trigger1 = time = 0
var(20) = 0
ignorehitpause = 1
persistent = 0

[State 3005, ProjContact]
type = parentvarset
trigger1 = movecontact = 1 && numenemy
trigger1 = (enemynear, movetype = H) && !(enemynear, time)
trigger1 = root, stateno = 2000
var(20) = 1
ignorehitpause = 1
;--------------------------------------------

[State 3005, Anim]
type = changeanim
trigger1 = !time && !prevstateno
value = 2085

[State 0, Trans]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 3005, Hit Number]
type = varadd
trigger1 = 1
var(2) = 1
persistent = 0
ignorehitpause = 1

[State 3005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = ifelse(var(2) < 3, 2085, 2086)
ignorehitpause = 1

[State 3005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 3005, Strength]
type = varset
trigger1 = !time && !prevstateno
var(10) = 5

[State 3005, Button]
type = varset
trigger1 = !time && !prevstateno
var(11) = root, var(11)

;Projectile combo detector ------------------
[State 3005, ProjContact]
type = parentvarset
trigger1 = prevstateno != stateno
trigger1 = time = 0
var(20) = 0
ignorehitpause = 1
persistent = 0

[State 3005, ProjContact]
type = parentvarset
trigger1 = movecontact = 1 && numenemy
trigger1 = (enemynear, movetype = H) && !(enemynear, time)
trigger1 = root, stateno = 2020
var(20) = 1
ignorehitpause = 1

;--------------------------------------------

[State 3005, Vel]
type = velset
trigger1 = 1
x = 8
y = 0

[State 3005, HitSound]
type = playsnd
trigger1 = movecontact = 1
value = ifelse((movehit && numtarget), 1, 2), ifelse((movehit && numtarget), 6, 1)
channel = 2
volumescale = 75
ignorehitpause = 1

[State 3005, Freeze]
type = posfreeze
trigger1 = time <= ifelse(numtarget, 3, 0)
value = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(1081) = 0
anim = 1081
ID = 1081
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = Const(size.xscale)*.75,Const(size.yscale)*.75
sprpriority = 4
ownpal = 1
supermovetime = 0
pausemovetime = 0
removeongethit = 1
ignorehitpause = 1
trans = sub

;[State 0, Explod]
;type = Explod
;trigger1 = numexplod(1083) = 0
;anim = 1083
;ID = 1083
;pos = -2,0
;postype = p1
;facing = 1
;bindtime = -1
;removetime = -1
;scale = .5,.5
;sprpriority = 4
;ownpal = 1
;removeongethit = 1
;trans = add

[State 3005, Miss]
type = hitdef
trigger1 = 1
attr = S, SP
hitflag =
sparkxy = -10, 0

[State 3005, Hit]
type = hitdef
trigger1 = time >= ifelse(numtarget, 3, 0)
priority = 4, Hit
attr = S, HP
damage = ceil(55*root, fvar(12)),0
guard.dist = 320
animtype = Back
hitflag = MAF
guardflag = MA
pausetime = 0, ifelse(var(2) < 3, 12, 2)
sparkno = -1
sparkxy = -10, 0
guard.sparkno = -1
guardsound = -1
ground.type = High
ground.velocity = ifelse(var(2) < 3, -6, -4), ifelse(var(2) < 3, 0, -6)
air.velocity = -6, -4
ground.slidetime = 18
ground.hittime = 18
ground.cornerpush.veloff = 0
yaccel = 0.5
guard.velocity = -10
fall = (var(2) >= 3)
air.fall = 1
fall.recover = 0
getpower = 0,0
givepower = 66,33
envshake.time = 12
envshake.ampl = ifelse((gametime % 2), -2, 2)
envshake.freq = 180
sprpriority = 3
airguard.ctrltime = 16
airguard.velocity = -6, -1
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
ID = 2085

[State 3005, Spark]
type = helper
;trigger1 = root, fvar(31)
trigger1 = movecontact = 1 && numtarget
trigger1 = (target, movetype = H) && !(target, time)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
postype = p1
pos = 0, -5
facing = ifelse(moveguarded,-1,1)
;vfacing = ifelse(moveguarded,-1,ifelse(random < 500,1,-1))
ownpal = 1
size.xscale = 1
size.yscale = 1
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
trigger1 = var(2) >= 3
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 3005, Underground Juggle Prevention]
type = targetbind
trigger1 = movecontact = 1
trigger1 = numtarget = 1 && numenemy
trigger1 = target, time <= 0
trigger1 = target, ID = enemynear, ID
trigger1 = !(target, hitshakeover) && (target, pos y > 0)
pos = ceil(p2dist x), ceil(-pos y)
ignorehitpause = 1

[State 3005, End]
type = removeexplod
trigger1 = movecontact
trigger2 = frontedgedist < -120 || backedgedist < -120
;trigger3 = parent,stateno = [3000,4100]

[State 3005, End]
type = changestate
trigger1 = movecontact
value = ifelse(var(2) < 3, 2085, 2086)

[State 3005, End]
type = destroyself
trigger1 = frontedgedist < -120 || backedgedist < -120
;trigger2 = parent,stateno = [3000,4100]

;===================================================================== END =====
[Statedef 2086]
type = A
movetype = I
physics = N
anim = 9741
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = time = 0
id = 1081
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .6,.625
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1086) <= 0
anim = 1086
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .6,.625
sprpriority = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1087) <= 0
anim = 1086
ID = 1087
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .55,.575
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1
supermovetime = 999
pausemovetime = 999

[State 1007, End]
type = destroyself
trigger1 = time > 12 ;match with pausetime
;trigger1 = time >= 1

;======================================================= EX ZANKUU HADOKEN =====
[Statedef 2087]
type = S
physics = N
movetype = A
anim = 1089
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, SprPriority]
type = SprPriority
trigger1 = parent,stateno = [3000,4100]
value = -2
ignorehitpause = 1
persistent = 2

;---------------------------------
[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)
;---------------------------------

;Projectile combo detector ------------------
[State 3005, ProjContact]
type = parentvarset
trigger1 = prevstateno != stateno
trigger1 = time = 0
var(20) = 0
ignorehitpause = 1
persistent = 0

[State 3005, ProjContact]
type = parentvarset
trigger1 = movecontact = 1 && numenemy
trigger1 = (enemynear, movetype = H) && !(enemynear, time)
trigger1 = root, stateno = 2010
var(20) = 1
ignorehitpause = 1
;--------------------------------------------

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 1005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = 1086
ignorehitpause = 1

[State 1005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 1005, Strength]
type = varset
trigger1 = !time
var(10) = root, var(10)

[State 1005, Vel]
type = velset
trigger1 = 1
x = 5
y = 4.5

[State 0, Explod]
type = Explod
trigger1 = numexplod(1080) <= 1;time = 0
anim = 1090
ID = 1080
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .3625,.3825
sprpriority = 2
ownpal = 1
removeongethit = 1
supermovetime = 0
pausemovetime = 0
trans = addalpha
alpha = 175,256

[State 0, Explod]
type = Explod
trigger1 = numexplod(1085) <= 0
anim = 1091
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .3625,.3825
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 0
pausemovetime = 0

[State 0, Explod]
type = Explod
trigger1 = numexplod(1086) <= 0
anim = 1091
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .3625*.65,.3825*.65
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 0
pausemovetime = 0

[State 1005, Miss]
type = hitdef
trigger1 = 1
attr = S, SP
hitflag =
sparkxy = -10, 0

[State 1005, Hit]
type = hitdef
trigger1 = 1
priority = 4, Hit
attr = S, SP
damage = ceil(40*fvar(12)),0
guard.dist = const(size.proj.attack.dist)
animtype = Hard
hitflag = MAF
guardflag = MA
pausetime = 0, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
hitsound = -1;s1,6
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = -10.52, 0
ground.cornerpush.veloff = 0
air.velocity = -4.0, -5.25
air.fall = 1
fall.recover = 1
fall.recovertime = 120
getpower = 0,0
givepower = 80,40
sprpriority = 4
yaccel = 0.4850
airguard.ctrltime = 16
airguard.velocity = -6.00, -1.00
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
id = 4580

[State 1005, HitSound]
type = playsnd
trigger1 = movehit && numtarget
trigger1 = target, time = 0 && target, movetype = H
value = s1,6
channel = 6
persistent = 0
ignorehitpause = 1
volumescale = 80

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = !(target, hitshakeover)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
postype = p1
pos = 10, 0
facing = ifelse(random<500,-1,1)
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = movecontact
trigger2 = frontedgedist < -80 || backedgedist < -80
trigger3 = Pos Y >= 0 && Vel Y > 0
ignorehitpause = 1

[State 1005, End]
type = changestate
trigger1 = movecontact
value = 1086

ignorehitpause = 1
[State 1005, End]
type = destroyself
trigger1 = frontedgedist < -80 || backedgedist < -80

[State 1100, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0 && Vel Y > 0
trigger1 = AnimElemTime(3) > 0
value = 1086
;========================== METSU GOU HADOKEN ==================================
[Statedef 3070]
type = S
physics = N
movetype = A
ctrl = 0
velset = 0, 0
sprpriority = 4

;---------------------------------
[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)
;---------------------------------

[State 0, Explod]
type = Explod
trigger1 = numexplod(1080) <= 1;time = 0
anim = 1080
ID = 1080
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .6625,.7625
sprpriority = 2
ownpal = 1
removeongethit = 1
supermovetime = 999
pausemovetime = 999
trans = addalpha
alpha = 175,256

[State 0, Explod]
type = Explod
trigger1 = numexplod(1082) <= 0
anim = 1081
ID = 1082
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .6625,.7625
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = numexplod(1083) <= 0
anim = 1081
ID = 1083
pos = -4,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .6625*.7,.7625*.7
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 999
pausemovetime = 999

[State 3005, Hit Number]
type = varadd
trigger1 = 1
var(2) = 1
persistent = 0
ignorehitpause = 1

[State 3005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = ifelse(var(2) < 5, 3070, 3071)
ignorehitpause = 1

[State 3005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 3005, Button]
type = varset
trigger1 = !time && !prevstateno
var(11) = root, var(11)

[State 3005, Anim]
type = changeanim
trigger1 = anim != 3070
value = 3070

[State 3005, Vel]
type = velset
trigger1 = 1
x = 10.5
y = 0

[State 3005, Vel]
type = velset
trigger1 = time < 2 && var(2) > 1
x = 1
y = 0

[State 3005, Vel]
type = velset
trigger1 = time <= ifelse(numtarget, 4, 0)
x = .5
y = 0

[State 3005, Miss]
type = hitdef
trigger1 = 1
attr = S, HP
hitflag =
sparkxy = -10, 0

[State 3005, Hit]
type = hitdef
trigger1 = time >= ifelse(numtarget, 4, 0)
priority = 4, Hit
attr = S, HP
damage = ceil(46*fvar(12)),4
guard.dist = const(size.proj.attack.dist)
animtype = Back
hitflag = MAF
guardflag = MA
pausetime = 0, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
hitsound = s1,2
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = ifelse(var(2) < 5, -6, -5), ifelse(var(2) < 5, 0, -4.25)
air.velocity = -6, -4
guard.velocity = -10
ground.cornerpush.veloff = 0
fall = (var(2) >= 5)
air.fall = 1
fall.recover = 0
getpower = 0, 0
givepower = 40, 40
sprpriority = 4
yaccel = 0.5
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
fall.envshake.time = 8
fall.envshake.freq = 90
fall.envshake.ampl = -4
ID = 2005

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = (target, movetype = H) && !(target, time)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
facing = ifelse(moveguarded,1,ifelse(random < 500,1,-1))
postype = p1
pos = 10,0;(target, const(size.ground.front) -15), (target, const(size.mid.pos.y))-10
ownpal = 1
size.xscale = .45
size.yscale = .45
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

[State 3005, Underground Juggle Prevention]
type = targetbind
trigger1 = movecontact = 1
trigger1 = numtarget = 1 && numenemy
trigger1 = target, time <= 0
trigger1 = target, ID = enemynear, ID
trigger1 = !(target, hitshakeover) && (target, pos y > 0)
pos = ceil(p2dist x), ceil(-pos y)
ignorehitpause = 1

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
trigger1 = var(2) >= 5
trigger2 = time >= 10
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1080
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1082
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1083
ignorehitpause = 1

[State 3005, End]
type = changestate
trigger1 = movecontact
value = ifelse(var(2) < 5, 3070, 3071)

[State 3005, End]
type = destroyself
trigger1 = frontedgedist < -120 || backedgedist < -120

;======================== METSU GOU HADOKEN END ================================
[Statedef 3071]
type = A
physics = N
movetype = I
anim = 9741
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1080
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1082
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1083
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1085) <= 3
anim = 1085
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
trans = add
ignorehitpause = 1
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1086) <= 0
anim = 1086
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = !time
trigger1 = numexplod(1087) <= 0
anim = 1086
ID = 1087
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .75,.775
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1

[State 3006, End]
type = destroyself
trigger1 = time >= 50
;trigger1 = !numtarget
;trigger2 = numtarget
;trigger2 = target, time <= 1 && !(target, hitshakeover)

;========================== TENMA ZANKUU HADOKEN ===============================
[Statedef 3075]
type = S
physics = N
movetype = A
ctrl = 0
velset = 0, 0
sprpriority = 4

;---------------------------------
[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)
;---------------------------------

[State 0, Explod]
type = Explod
trigger1 = numexplod(1080) <= 1;time = 0
anim = 1090
ID = 1080
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .75,.75
sprpriority = 2
ownpal = 1
removeongethit = 1
supermovetime = 999
pausemovetime = 999
trans = addalpha
alpha = 175,256

[State 0, Explod]
type = Explod
trigger1 = numexplod(1082) <= 0
anim = 1091
ID = 1082
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .75,.75
sprpriority = 0
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 999
pausemovetime = 999

[State 0, Explod]
type = Explod
trigger1 = numexplod(1083) <= 0
anim = 1091
ID = 1083
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -1
scale = .75*.7,.75*.7
sprpriority = 4
ownpal = 1
removeongethit = 1
trans = sub
supermovetime = 999
pausemovetime = 999

[State 3005, Hit Number]
type = varadd
trigger1 = 1
var(2) = 1
persistent = 0
ignorehitpause = 1

[State 3005, hitoverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = ifelse(var(2) < 5, 3075, 3076)
ignorehitpause = 1

[State 3005, HB]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 3005, Button]
type = varset
trigger1 = !time && !prevstateno
var(11) = root, var(11)

[State 3005, Anim]
type = changeanim
trigger1 = anim != 3075
value = 3075

[State 3005, Vel]
type = velset
trigger1 = 1
x = 7
y = 7

[State 3005, Vel]
type = velset
trigger1 = time < 2 && var(2) > 1
x = 1
y = 1

[State 3005, Vel]
type = velset
trigger1 = time <= ifelse(numtarget, 4, 0)
x = .5
y = .5

[State 3005, Miss]
type = hitdef
trigger1 = 1
attr = S, HP
hitflag =
sparkxy = -10, 0

[State 3005, Hit]
type = hitdef
trigger1 = time >= ifelse(numtarget, 4, 0)
priority = 4, Hit
attr = S, HP
damage = ceil(46*fvar(12)),4
guard.dist = const(size.proj.attack.dist)
animtype = Back
hitflag = MAF
guardflag = MA
pausetime = 0, 12
sparkno = -1
guard.sparkno = -1
sparkxy = -10, 0
hitsound = s1,2
guardsound = s2,1
ground.type = High
ground.slidetime = 24
ground.hittime = 24
ground.velocity = ifelse(var(2) < 5, -6, -5), ifelse(var(2) < 5, 0, -4.25)
air.velocity = -6, -4
guard.velocity = -10
ground.cornerpush.veloff = 0
fall = (var(2) >= 5)
air.fall = 1
fall.recover = 0
getpower = 0, 0
givepower = 40, 40
sprpriority = 4
yaccel = 0.5
p2facing = ifelse((p2stateno != [5020, 5119]) && p2statetype != L, 1, 0)
forcestand = 1
fall.envshake.time = 8
fall.envshake.freq = 90
fall.envshake.ampl = -4
ID = 2005

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = (target, movetype = H) && !(target, time)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
facing = ifelse(moveguarded,1,ifelse(random < 500,1,-1))
postype = p1
pos = 10,0;(target, const(size.ground.front) -15), (target, const(size.mid.pos.y))-10
ownpal = 1
size.xscale = .45
size.yscale = .45
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

[State 3005, Underground Juggle Prevention]
type = targetbind
trigger1 = movecontact = 1
trigger1 = numtarget = 1 && numenemy
trigger1 = target, time <= 0
trigger1 = target, ID = enemynear, ID
trigger1 = !(target, hitshakeover) && (target, pos y > 0)
pos = ceil(p2dist x), ceil(-pos y)
ignorehitpause = 1

;dampener && combo detector -------------
[State 0, Helper]
type = Helper
trigger1 = numhelper(1099) = 0
trigger1 = movecontact = 1 && numtarget
trigger1 = var(2) >= 5
trigger2 = time >= 10
helpertype = normal
name = "ProjectileHitDetector"
ID = 1099
stateno = 1099
pos = 0,0
postype = p1
keyctrl = 0
supermovetime = 999
pausemovetime = 999
ignorehitpause = 1
persistent = 0
;----------------------------------------

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1080
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1082
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = frontedgedist < -120 || backedgedist < -120
id = 1083
ignorehitpause = 1

[State 3005, End]
type = changestate
trigger1 = movecontact
trigger2 = Pos Y >= 0 && Vel Y > 0
value = ifelse(var(2) < 5, 3075, 3076)

[State 3005, End]
type = destroyself
trigger1 = frontedgedist < -120 || backedgedist < -120

;======================== METSU GOU HADOKEN END ================================
[Statedef 3076]
type = A
physics = N
movetype = I
anim = 9741
ctrl = 0
velset = 0, 0
sprpriority = 4

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s1080,3
channel = 5
ignorehitpause = 1
volumescale = 75

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1080
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1082
ignorehitpause = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 1083
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = numexplod(1085) <= 3
anim = 1095
ID = 1085
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 2
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = numexplod(1086) <= 0
anim = 1096
ID = 1086
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .8,.825
sprpriority = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
trigger1 = numexplod(1087) <= 0
anim = 1096
ID = 1087
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
scale = .75,.775
sprpriority = 4
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = sub
persistent = 1

[State 3006, End]
type = destroyself
trigger1 = time >= 50
;trigger1 = !numtarget
;trigger2 = numtarget
;trigger2 = target, time <= 1 && !(target, hitshakeover)

;============================ ADAMANT CLEAVER ==================================
[Statedef 3380]
type = S
physics = N
movetype = A
ctrl = 0
velset = 0, 0
sprpriority = 5

[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)

[State 4206, HitOverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = 3380
ignorehitpause = 1

[State 4206, hitby]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 4206, Anim]
type = changeanim
trigger1 = !time && !prevstateno
value = 3390

[State 4206, Hit]
type = hitdef
trigger1 = animelem = 2 || animelem = 4 ;
attr = S, HA
damage = ceil(33*fvar(12)),ceil(3*fvar(12))
animtype = Hard
fall.animtype = Up
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 0, 1
sparkno = -1
guard.sparkno = -1
hitsound = s1,2
guardsound = S2,1
ground.type = High
ground.slidetime = 16
ground.hittime = 16
ground.velocity = 0, -4
ground.cornerpush.veloff = 0
air.velocity = 0, -2
getpower = 0
givepower = 20,10
fall = 1
air.fall = 1
fall.recover = 0
ID = 3380
sprpriority = 4
forcestand = 1
airguard.ctrltime = 16
airguard.cornerpush.veloff = 0
airguard.velocity = -8, -1.5
fall.envshake.time = 12
fall.envshake.ampl = -6

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = !(target, hitshakeover)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
postype = p2
pos = 0, -60
facing = -1
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4206, End]
type = destroyself
trigger1 = !animtime

;============================== SHOCKWAVES =====================================
[Statedef 3381]
type = S
physics = N
movetype = A
ctrl = 0
velset = 0, 0
sprpriority = 5

[State 0, VarSet]; damage dampener
type = VarSet
trigger1 = time = 0
fv = 12
value = root,fvar(12)

[State 4206, HitOverride]
type = hitoverride
trigger1 = 1
time = -1
attr = SCA, AA, AP, AT
stateno = 3381
ignorehitpause = 1

[State 4206, hitby]
type = hitby
trigger1 = 1
time = -1
value = SCA, NP, SP, HP
ignorehitpause = 1

[State 4206, Anim]
type = changeanim
trigger1 = !time && !prevstateno
value = 3390

[State 4206, Hit]
type = hitdef
trigger1 = animelem = 2 || animelem = 4;|| animelem = 6 || animelem = 8
attr = S, HA
damage = ceil(28*fvar(12)),ceil(1*fvar(12))
animtype = diagup
;fall.animtype = Up
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 0, 1
sparkno = -1
guard.sparkno = -1
hitsound = s1,2
guardsound = S2,1
ground.type = High
ground.slidetime = 16
ground.hittime = 16
ground.velocity = ifelse((animelem = 4), -4, 0), ifelse((animelem = 4), -9, -1.5)
ground.cornerpush.veloff = 0
air.velocity = ifelse((animelem = 4), -4, 0), ifelse((animelem = 4), -9, -1.5)
getpower = 0
givepower = 20,10
fall = 1
air.fall = 1
fall.recover = 0
ID = 4206
sprpriority = 4
forcestand = 1
airguard.ctrltime = 16
airguard.cornerpush.veloff = 0
airguard.velocity = -8, -1.5
fall.envshake.time = 12
fall.envshake.ampl = -6
yaccel = .6

[State 1006, Spark]
type = helper
trigger1 = movecontact = 1 && numtarget
trigger1 = !(target, hitshakeover)
helpertype = normal
stateno = ifelse(moveguarded, 8305, 8053)
ID = 8000
name = "Spark"
postype = p2
pos = 0, -60
facing = -1
ownpal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
size.xscale = .45
size.yscale = .45

[State 4206, End]
type = destroyself
trigger1 = !animtime

