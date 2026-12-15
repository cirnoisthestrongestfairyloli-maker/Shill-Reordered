;---------------------------------------------------------------------------
; "Spear the Gungnir"
[Statedef 2000]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2000
ctrl = 0
sprpriority = 1
facep2 = 1

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2000,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 46;0
supermovetime = 46;0

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 46;0
supermovetime = 46;0

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 46;0
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 46;0
darken = 0

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2000,10
channel = 1

[State 4000, Effect]
type = helper
trigger1 = animelemtime(1)=0
helpertype = normal
name = "Spear"
ID = 22000
pos = -38,-93
postype = p1
stateno = 22000
ownpal = 1
facing = 1
pausemovetime = 46;0
supermovetime = 46;0

[State 4000, Effect]
type = helper
trigger1 = animelemtime(13)=0
helpertype = normal
name = "Spear"
ID = 22010
pos = 51,0
postype = p1
stateno = 22010
ownpal = 1
facing = 1

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(11)=0
value = 2000,1
channel = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(13)=0
value = 2000,11

[State 2000, STS]
type = statetypeset
trigger1 = animelemtime(14)=0
movetype = I

[State 2002, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Gungnir Spear
[Statedef 22000]
type = A
movetype = I
physics = N
velset = 0,0
anim = 22000
ctrl = 0
sprpriority = 5

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time < 40
pos = -38,-93

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time = [40,41]
pos = -19,-152

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time = [42,44]
pos = -8,-138

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time = [45,47]
pos = -6,-138

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time = [48,53]
pos = -4,-136

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time = [54,56]
pos = 89,-176

[State 22001, BTR]
type = bindtoroot
trigger1 = root,stateno = 2000
trigger1 = time = [57,59]
pos = 228,-122

[State 1000, 0]
type = Angleset
trigger1 = time < 40
value = 180

[State 1000, 0]
type = Angleset
trigger1 = time = [40,41]
value = 123

[State 1000, 0]
type = Angleset
trigger1 = time = [42,44]
value = 112.5

[State 1000, 0]
type = Angleset
trigger1 = time = [45,47]
value = 111

[State 1000, 0]
type = Angleset
trigger1 = time = [48,53]
value = 109.5

[State 1000, 0]
type = Angleset
trigger1 = time = [54,56]
value = 73

[State 1000, 0]
type = Angleset
trigger1 = time = [57,59]
value = 22

[State 1000, 0]
type = AngleDraw
trigger1 = 1
scale = 2.0,2.0
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1000, 0]
type = Angleset
trigger1 = time = 60
value = 0
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = 1
attr = SCA,AA,AP,AT
slot = 0
stateno = 22005
time = -1
forceair = 0
;ignorehitpause = 1
;persistent = 

[State 20000, CS]
type = changestate
trigger1 = time>=60
value = 22001

[State 22000, Zeeky]
type = destroyself
trigger1 = root,stateno != 2000
trigger1 = root,stateno != 4100

;---------------------------------------------------------------------------
; Gungnir Spear
[Statedef 22001]
type = A
movetype = A
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
movehitpersist = 1

[State 0, Explod]
type = Explod
trigger1 = numexplod(22002)=0
anim = 22002
ID = 22002
pos = -50,0
postype = p1 ;p2,front,back,left,right
facing = 1
bindtime = -1
removetime = 30
pausemovetime = 0
scale = 1.25,1.1
sprpriority = 0
ontop = 0
shadow = 0,0,0
ownpal = 0
removeongethit = 1
ignorehitpause = 1

[State 4000, Effect]
type = helper
trigger1 = var(0)%2
helpertype = normal
name = "Spear"
ID = 22011
pos = -114,0
postype = p1
stateno = 22011
ownpal = 0
facing = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = 1
attr = SCA,AA,AP,AT
slot = 0
stateno = 22005
time = -1
forceair = 0
ignorehitpause = 1

[State 20000, CS]
type = changeanim
trigger1 = anim != 22001
value = 22001

[State 22001, VS]
type = velset
trigger1 = 1
x = 52.0
y = 0.0

[State 22001, Offset]
type = null; posadd
trigger1 = Var(0)=0
x = 114

[State 22001, PS]
type = posset
trigger1 = 1
y = -79

[State 1000, 0]
type = AngleDraw
trigger1 = time
scale = 2.0,2.0
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 200, Safeguard]
type = varset
triggerall = movecontact
triggerall = numtarget(2000)
trigger1 = target(2000),ishelper = 0
var(30) = 1
ignorehitpause = 1
;persistent = 0

[State 22000, MHR]
type = null; movehitreset
trigger1 = var(30)=0

[State 1010, HitDef]
type = Hitdef
trigger1 = var(30)=0
trigger1 = !movecontact; && !movereversed
attr = S,HP
animtype = Hard
damage = ceil(240*root,fvar(11)),48
priority = 4,Hit
hitflag = MAFP
guardflag = MA
pausetime = 6,6
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,0+cond(numenemy,floor(enemynear,const(size.mid.pos.y))+floor(p2dist y),1)
p1sprpriority=5
hitsound = s1,3
guardsound = s2,0
ground.type = High
ground.slidetime = 24
ground.hittime = 24
air.hittime = 24
guard.slidetime = 17
guard.hittime = 17
ground.velocity = -25.0,-7.5
guard.velocity = -25.0
air.velocity = -25.0,-7.5
airguard.velocity = -25.0,-7.5
yaccel = 0.5
fall = 1
fall.recover = 0
getpower = 0,0
givepower = 300,300
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
ID = 2000

[State 200, Damage Dampen]
type = parentvarset
trigger1 = movehit
fvar(10) = (root,fvar(10))*0.55*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 220, TS]
type = targetstate
trigger1 = movehit
ignorehitpause = 1
persistent = 0
value = 260

[State 22001, REX]
type = removeexplod
trigger1 = var(0)>=100
id = 22002
ignorehitpause = 1

[State 22001, CS]
type = changestate
trigger1 = var(0)>=100
value = 999

[State 22001, Custom Timer]
type = varadd
trigger1 = 1
var(0) = 1

;---------------------------------------------------------------------------
; Gungnir Spear
[Statedef 22005]
type = A
movetype = A
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5
movehitpersist = 1

[State 22001, VS]
type = velset
trigger1 = 1
x = 0.0
y = 0.0

[State 22001, PS]
type = posset
trigger1 = 1
y = -79

[State 1000, 0]
type = AngleDraw
trigger1 = time
scale = 2.0,2.0
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 22001, REX]
type = removeexplod
trigger1 = var(0)>=100
id = 22002
ignorehitpause = 1

[State 22001, CS]
type = changestate
trigger1 = var(0)>=100
value = 999

[State 22001, CS]
type = changestate
trigger1 = 1
value = 22001

;---------------------------------------------------------------------------
; Gungnir Spear FX
[Statedef 22010]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
anim = 22003
sprpriority = 5

[State 1000, VS]
type = Varset
trigger1 = time = 0
fvar(0) = 1.0

[State 1000, VS]
type = Varadd
trigger1 = time
fvar(0) = 0.1

[State 1000, 0]
type = AngleDraw
trigger1 = 1
scale = 1.5*0.23*fvar(0),1.5*0.63*fvar(0)
ignorehitpause = 1

[State 1000, 0]
type = posset
trigger1 = 1
y = -79

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/52.0),256
ignorehitpause = 1

[State 22010, Zeeky]
type = destroyself
trigger1 = time >= 52

;---------------------------------------------------------------------------
; Gungnir Spear FX
[Statedef 22011]
type = S
movetype = I
physics = N
velset = 0,0
ctrl = 0
anim = 22004
sprpriority = 5

[State 22011, PS]
type = posset
trigger1 = time = 0
y = 0

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, AD]
type = AngleDraw
trigger1 = 1
scale = 1.5+time*0.03,1-time*0.019
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/52.0),256
ignorehitpause = 1

[State 22010, Zeeky]
type = destroyself
trigger1 = time >= 52

;---------------------------------------------------------------------------
; "Demon King Cradle"
[Statedef 2100]
type = S
movetype = A
physics = S
velset = 0,0
anim = 2100+0*floor(var(57):=0);+0*floor(var(11):=0)
ctrl = 0
sprpriority = 1
facep2 = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2100,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 40
darken = 0

[State 2100, NHB]
type = nothitby
trigger1 = animelemtime(9)<0
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 2100,10
channel = 1

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(8)=0
statetype = A
physics = N
ignorehitpause = 1

[State 1100, VelS]
type = velset
trigger1 = animelemtime(8)=0
x = 15.0
y = -7.5

[State 1100, VelS]
type = velset
trigger1 = animelemtime(29)=0
x = 2.5
y = -2.5

[State 1100, Grav]
type = veladd
trigger1 = animelemtime(29)>0
y = 0.5

[State 2000, Spellcard Effect]
type = helper
triggerall = animelemtime(8)>0
trigger1 = animelemtime(28)<0
persistent = 2
helpertype = normal
name = "Rings"
id = 22100
stateno = 22100
pos = 42,-62
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(8)=0
helpertype = normal
name = "Rings"
id = 22101
stateno = 22101
pos = 42,-62
postype = p1
ownpal = 1
facing = 1

[State 2100, MHR]
type = movehitreset
trigger1 = animelemtime(9)>=0 && animelemtime(27)<=0
persistent = 2

[State 200, 1]
type = HitDef
trigger1 = animelemtime(8)>=0 && animelemtime(28)<0
trigger1 = !movecontact && !movereversed
attr = S,HA
damage = ceil(14.0*(fvar(11)/cond(var(57)=4,(fvar(30)),1))*ifelse(var(42),1.25,1.0)),7
animtype = Back
guardflag = MA
hitflag = MAF
priority = 4,Hit
pausetime = 6,6
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,2
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 25
guard.hittime = 25
ground.velocity = -12.5,-7.5
air.type = Low
air.velocity = -12.5,-7.5
getpower = 0,0
givepower = 15,15
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 0
p2facing = 1
ID = 2100

[State 220, First Combo Hit]
type = varset
triggerall = numtarget(2100)
trigger1 = target(2100),gethitvar(hitcount)=1
trigger1 = var(57)=0
var(57) = 4;Change index
ignorehitpause = 1
persistent = 0

[State 200, Damage Dampen]
type = varset
trigger1 = movehit=1
fvar(10) = fvar(10)*0.98*cond(fvar(10)>=1.0,(fvar(30)),1.0)
;ignorehitpause = 1
;persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype = A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2100
ignorehitpause = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = animelemtime(28)=0
trigger2 = animelemtime(27)>=1 && animelemtime(28)<0
trigger2 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 2101

;---------------------------------------------------------------------------
; Demon King Cradle Land
[Statedef 2101]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1105
movehitpersist=1
facep2 = 0

[State 2101, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Demon King Cradle FX
[Statedef 22100]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
anim = 22003
sprpriority = 5

[State 22101, CA]
type = changeanim
trigger1 = time = 0
value = 22101
elem = floor(360.0*random/1000.0)

[State 1000, VS]
type = Varset
trigger1 = time = 0
fvar(0) = 1.0

[State 1000, VS]
type = Varadd
trigger1 = time
fvar(0) = 0.1

[State 1000, 0]
type = AngleDraw
trigger1 = 1
value = -60+120*ishelper(22200)
scale = 0.65*(1+(time+1)*0.2),0.65*0.375*(1+(time+1)*0.2)
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/26.0),256
ignorehitpause = 1

[State 22010, Zeeky]
type = destroyself
trigger1 = time >= 26

;---------------------------------------------------------------------------
; Demon King Cradle FX
[Statedef 22101]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
anim = 22100
sprpriority = 5

[State 22100, BTR]
type = bindtoroot
trigger1 = !ishelper(22201)
pos = 31,-53
ignorehitpause = 1

[State 22100, BTR]
type = bindtoroot
trigger1 = ishelper(22201)
pos = 33,-9
ignorehitpause = 1

[State 1000, VS]
type = Varadd
trigger1 = time = [1,24]
trigger1 = fVar(0) < 2
fvar(0) = 0.25-(time+1)*0.01

[State 1000, 0]
type = AngleDraw
trigger1 = 1
value = 120-60*ishelper(22201)
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 22010, Zeeky]
type = destroyself
trigger1 = ishelper(22101)
trigger1 = root,stateno != 2100
trigger2 = ishelper(22101)
trigger2 = root,stateno = 2100
trigger2 = root,animelemtime(29)>=0
trigger3 = ishelper(22201)
trigger3 = root,stateno != 2200

;---------------------------------------------------------------------------
; "Bad Lady Scramble"
[Statedef 2200]
type = A
movetype = A
physics = N
velset = 0,0
anim = 2200
ctrl = 0
sprpriority = 1
facep2 = 0

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 40
ignorehitpause = 1

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 2200,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,0
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 40
darken = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 2100,10
channel = 1

[State 1100, VelS]
type = velset
trigger1 = animelemtime(5)=0
x = 25.0
y = 12.5

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)>0
persistent = 2
helpertype = normal
name = "Rings"
id = 22200
stateno = 22100
pos = 55,0
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "Rings"
id = 22201
stateno = 22101
pos = 42,-62
postype = p1
ownpal = 1
facing = 1

[State 200, 1]
type = HitDef
trigger1 = animelemtime(5)>=0
trigger1 = !movecontact && !movereversed
attr = A,HA
damage = ceil(240.0*fvar(11)*ifelse(var(42),1.25,1.0)),48
animtype = Back
guardflag = HA
hitflag = MAF
priority = 4,Hit
pausetime = 10,10
sparkno = S8020+(random%2)
guard.sparkno = S8030
sparkxy = -10,-50
hitsound = s1,8
guardsound = s2,0
ground.type = High
ground.slidetime = 23+3*(var(42))
ground.hittime = 23+3*(var(42))
air.hittime = 23+3*(var(42))
guard.slidetime = 19
guard.hittime = 19
ground.velocity = -12.5,-10.5
air.type = Low
air.velocity = -12.5,-10.5
getpower = 0,0
givepower = 300,300
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
yaccel = 0.5
fall = 1
fall.recover = 0
p2facing = 1
ID = 2200

[State 200, Damage Dampen]
type = varset
trigger1 = movehit
fvar(10) = fvar(10)*0.75*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype = A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2200
ignorehitpause = 1

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = movecontact||movereversed
movetype = I
ignorehitpause = 1
persistent = 0

[State 1000, Air CS]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 2201

;---------------------------------------------------------------------------
; Demon King Cradle Land
[Statedef 2201]
type = S
movetype = I
physics = S
ctrl = 0
anim = 2201
movehitpersist=1
facep2 = 0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; "Scarlet Devil"
[Statedef 4000]
type = U
movetype = A
physics = N
velset = 0,0
anim = 4000
ctrl = 0
sprpriority = 1
facep2 = 0

[State 4000, Facep2]
type = turn
trigger1 = time = 0
trigger1 = statetype != A
trigger1 = p2dist x < 0

[State 4000, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 4000,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 3999
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 40
anim = -1
sound = S4,2
p2defmul = 1
poweradd = -3000
unhittable = 1
movetime = 40
darken = 0

[State 2100, NHB]
type = nothitby
trigger1 = animelemtime(42)<0
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(5)=0
statetype = A
physics = N
ignorehitpause = 1

[State 4000, VelS]
type = velset
trigger1 = animelemtime(5)=0
y = -8.0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 4000,10
channel = 1

[State 4000, VelS]
type = velset
trigger1 = animelemtime(5)=20
trigger2 = pos y <= -160
trigger2 = animelemtime(42)<0
y = 0.0

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "WeCameAsRomans"
id = 24000
stateno = 24000
pos = 0,0
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "AtLeastItsNotASwastika"
id = 24010
stateno = 24010
pos = 0,0
postype = p1
ownpal = 1
facing = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "FX"
id = 24011
stateno = 24011
pos = 0,0
postype = p1
ownpal = 1
facing = 1

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype = A && (projhit24010=1) && (p2stateno!=[6020,6110])
value = 6020
ID = 4000
ignorehitpause = 1

[State 4000, PP]
type = playerpush
trigger1 = animelemtime(42)<0
value = 0
ignorehitpause = 1

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(42)=0
movetype = I
ignorehitpause = 1

[State 4000, Grav]
type = veladd
trigger1 = animelemtime(44)>=0
y = 0.35

[State 4000, CS]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 4001

;---------------------------------------------------------------------------
; Scarlet Devil Land
[Statedef 4001]
type = S
movetype = I
physics = S
ctrl = 0
anim = 4001
movehitpersist=1
facep2 = 0

[State 4001, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 4]
type = VelSet
trigger1 = abs(vel x) < Const(movement.stand.friction.threshold)
x = 0

[State -2, FLAG RECOVERY FRAMES]
type = statetypeset
trigger1 = 1
movetype = I
ignorehitpause = 1
persistent = 0

[State 52, 5]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Scarlet Devil FX
[Statedef 24000]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24000
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4000
trigger1 = root,animelemtime(42)<0
pos = 0,-(root,pos y)
ignorehitpause = 1

[State 24000, 0]
type = AngleDraw
trigger1 = 1
scale = 4.0,4.0
ignorehitpause = 1

[State 1000, 5]
type = Projectile
trigger1 = root,stateno = 4000
trigger1 = root,animelemtime(42)<0
persistent = 6
attr = S,HA
projanim = 24010
projid = 24010
projremove = 0
projremovetime = 4
projscale = 1.0,1.0
projpriority = 9999
velocity = 0
offset = 0,0
animtype = Back
damage = ceil(17*ifelse(root,var(42),1.25,1.0)),3
priority = 4,Hit
hitflag = MAFPD
guardflag = MA
pausetime = 0,6
sparkxy = -10+floor(p2dist x),cond(numenemy,floor(p2dist y)+(enemynear,const(size.mid.pos.y)),1)
sparkno = s8020+(random%2)
guard.sparkno = s8030
hitsound = -1;s1,2
guardsound = -1;s2,0
ground.type = High
ground.slidetime = 29+3*(root,var(42))
ground.hittime = 29+3*(root,var(42))
air.hittime = 29+3*(root,var(42))
guard.slidetime = 17
ground.slidetime = 17
ground.velocity = 0.0,-10.0
guard.velocity = 0.0
air.velocity = 0.0,-10.0
airguard.velocity = 0.0,-10.0
down.velocity = 0.0,-10.0
fall = 1
fall.recover = 0
ground.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
air.cornerpush.veloff = 0
getpower = 0,0
givepower = 24,24
id = 4000
p2facing = 1

[State 24000, CS]
type = changestate
trigger1 = root,stateno != 4000
trigger2 = root,stateno = 4000
trigger2 = root,animelemtime(42)>=0
value = 24001

;---------------------------------------------------------------------------
; Scarlet Devil FX
[Statedef 24001]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24001
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, 0]
type = AngleDraw
trigger1 = time
scale = 4.0,4.0
ignorehitpause = 1

[State 24000, CS]
type = destroyself
trigger1 = animtime = 0

;---------------------------------------------------------------------------
; Scarlet Devil FX
[Statedef 24010]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24011
ctrl = 0
sprpriority = 5

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4000
trigger1 = root,animelemtime(42)<0
pos = 0,-107
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/43.0),256
ignorehitpause = 1

[State 24000, CS]
type = destroyself
trigger1 = time >= 43

;---------------------------------------------------------------------------
; Scarlet Devil FX
[Statedef 24011]
type = A
movetype = I
physics = N
velset = 0,0
anim = 22100
ctrl = 0
sprpriority = 5

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4000
trigger1 = root,animelemtime(42)<0
pos = 0,-(root,pos y)
ignorehitpause = 1

[State 24011, VA]
type = varadd
trigger1 = fvar(0) < 5.0
fvar(0) = 0.25

[State 24011, VS]
type = varset
trigger1 = fvar(0) > 5.0
fvar(0) = 5.0

[State 24011, VS]
type = varset
trigger1 = 1
var(0) = floor(360.0*random/1000.0)

[State 24011, VS]
type = varset
trigger1 = 1
var(1) = floor(201.0*random/1000.0)

[State 2000, Spellcard Effect]
type = helper
trigger1 = fvar(0)>= 5.0
persistent = 4
helpertype = normal
name = "Debris"
id = 24012
stateno = 24012
pos = floor(var(1)*cos(var(0)*pi/180.0)),floor(var(1)*0.2*sin(var(0)*pi/180.0))
postype = p1
ownpal = 0
facing = 1

[State 24000, 0]
type = AngleDraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, CS]
type = destroyself
trigger1 = root,stateno != 4000
trigger2 = root,stateno = 4000
trigger2 = root,animelemtime(42)>=0

;---------------------------------------------------------------------------
; Scarlet Devil FX
[Statedef 24012]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24012
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/35.0),256
ignorehitpause = 1

[State 24012, VelS]
type = velset
trigger1 = 1
y = -15.0

[State 24012, Size Me Up]
type = varset
trigger1 = 1
var(0) = 25+floor(76.0*random/1000.0)
ignorehitpause = 1

[State 24012, AD]
type = Angledraw
trigger1 = 1
value = 90
scale = 1.0,var(0)*0.01
ignorehitpause = 1

[State 24012, Zeeky]
type = destroyself
trigger1 = time >=35

;---------------------------------------------------------------------------
; "Millenium Vampire"
[Statedef 4100]
type = S
movetype = I
physics = S
velset = 0,0
anim = 4100
ctrl = 0
sprpriority = 1
facep2 = 1

[State 2000, IKEMEN Safeguard];IKEMEN ignores unhittable=1 in the superpause for some dumb fucking reason
type = nothitby
trigger1 = time = 0
value = SCA,AA,AP,AT
time = 80
ignorehitpause = 1

[State 4100, TimerSet]
type = varset
trigger1 = time = 0
var(10) = power

[State 4100, VS]
type = varset
trigger1 = time =0
trigger1 = var(10)>3000
var(10) = 3000

[State 200, PSND]
type = PlaySnd
trigger1 = time=0
value = 4100,0
channel = 0

[State 2000, VS]
type = varset
trigger1 = time=0
trigger1 = fvar(10)<1.0
fvar(10)=fvar(10)*0.925

[State 4000, Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Blackout Effect"
ID = 701
pos = 0,0
postype = p1
stateno = 701
ownpal = 1
facing = 1
pausemovetime = 80
supermovetime = 80

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 1999+1000*(var(10)=[2000,2999])+2000*(var(10)>=3000)
stateno = 20000
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 80
supermovetime = 80

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 80
anim = -1
sound = S4,0+1*(var(10)>=2000)+1*(var(10)>=3000)
p2defmul = 1
poweradd = -3000
unhittable = 1
movetime = 80
darken = 0

[State 200, PSND]
type = PlaySnd
trigger1 = animelemtime(5)=0
value = 4100,10
channel = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "VampireTimer"
id = 24100
stateno = 24100
pos = 0,0
postype = p1
ownpal = 1
facing = 1
pausemovetime = 999999
supermovetime = 999999

[State 2000, Spellcard Effect]
type = helper
trigger1 = animelemtime(5)=0
helpertype = normal
name = "VampireTimer"
id = 30000
stateno = 30000
pos = 0,0
postype = p1
ownpal = 1
facing = 1
pausemovetime = 999999
supermovetime = 999999

[State 4100, VS]
type = varset
trigger1 = time = 0
var(50) = 240+floor((var(10)-1500)*480.0/1500.0)

[State 2002, CS]
type = changestate
trigger1 = animtime=0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Millenium Vampire FX
[Statedef 24100]
type = A
movetype = I
physics = N
velset = 0,0
anim = 24100
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 24000, 0]
type = AngleDraw
trigger1 = 1
scale = 1.5,1.5
ignorehitpause = 1

[State 24000, CS]
type = changestate
trigger1 = root,var(50)<=0
value = 24101

;---------------------------------------------------------------------------
; Millenium Vampire FX
[Statedef 24101]
type = A
movetype = I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 5

[State 22000, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 22000, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 22000, CA]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/20),256
ignorehitpause = 1

[State 24000, BTR]
type = bindtoroot
trigger1 = root,stateno = 4000
trigger1 = root,animelemtime(42)<0
pos = 0,0
ignorehitpause = 1

[State 24000, 0]
type = AngleDraw
trigger1 = time
scale = 1.5,1.5
ignorehitpause = 1

[State 24101, Zeeky]
type = destroyself
trigger1 = time >= 20