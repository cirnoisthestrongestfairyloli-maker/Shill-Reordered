;---------------------------------------------------------------------------
; 623xy Kanako - Thrust
[Statedef 1000]
type = U
movetype = A
physics = N
ctrl = 0
anim = 1000+1*(var(10)=2)+2*(var(10)>=3)+5*(statetype=A)
poweradd = 45
sprpriority = 1 
juggle = 0

[State 1000, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S
ignorehitpause = 1

[State 1000, Facep2]
type = turn
trigger1 = time = 0
trigger1 = statetype != A
trigger1 = p2dist x < 0

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(8)=0
physics = N
ignorehitpause = 1

[State 1000, VelMul]
type = velmul
trigger1 = time = 0
trigger1 = statetype = A
x = 0.2
y = 0.2

[State Give 'em a lil' 40, taken from The_None]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = var(34) | floor(exp(3*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(9)=-11
value = 1000,10

[State 1000, PSND]
type = playsnd
trigger1 = animelemtime(8)=0
value = 1000,11
persistent = 0

[State 215, Kanako]
type = Helper
trigger1 = animelemtime(9)=-11
trigger1 = (fvar(15):=-1.0)||1 ;Variable off switch
trigger1 = (fvar(16):=(181.8/30.0))||1 ;Add 36.36% Kanako gauge per second during recharge (2.75 second recharge)
helpertype = normal ;player
name = "Kanako"
ID = 21000
stateno = 21000
pos = 53,-28
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 1000, VelS]
type = velset
trigger1 = animelemtime(8)=0
x = 5
y = 0
persistent = 0

[State 1000, ProjInv]
type = nothitby
trigger1 = animelemtime(8)>=0
value = ,AP
ignorehitpause = 1

[State 1000, VelS]
type = veladd
trigger1 = animelemtime(8)>=0
trigger1 = numhelper(31000)
x = helper(31000),fvar(0)
y = helper(31000),fvar(1)
persistent = 0

[State 1000, VelS]
type = velset
trigger1 = animelemtime(8)=0
trigger1 = numhelper(31000) = 0
y = 0

[State 1000, VelS]
type = velset
trigger1 = vel y > 0
trigger1 = pos Y >= -(vel y)
trigger1 = statetype = A
y = 0

[State 300, Ground Gravity]
type = posset
trigger1 = animelemtime(4)>=0
trigger1 = vel y > 0
trigger1 = pos y >= 0
y = 0

[State 300, STS]
type = statetypeset
trigger1 = time
trigger1 = pos y >= 0
statetype = S
ignorehitpause = 1

[State 301, STS]
type = statetypeset
trigger1 = time
trigger1 = pos y < 0
statetype = A
ignorehitpause = 1

[State Hitdef Ground Type]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(3*ln(2)) + 0.5)),0,1)
trigger1 = statetype != A
trigger1 = animelemtime(9)>=0
trigger1 = !movecontact && !movereversed
attr = S,SA
hitflag = MAF
guardflag = M
animtype = hard
priority = 4,Hit
damage = ceil((110+10*(var(10)=2)+20*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),24+2*(var(10)=2)+4*(var(10)>=3)
getpower = 120,120
givepower = 60,60
pausetime = 10,10
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-55
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24+3*((var(42)>=1))
ground.hittime = 24+3*((var(42)>=1))
air.hittime = 24+3*((var(42)>=1))
guard.slidetime = 21
guard.hittime = 21
yaccel = 0.5
ground.velocity = -12.5,-5.5
guard.velocity = -12.5
air.velocity = -12.5,-5.5
down.velocity = -12.5,-5.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 123

[State Hitdef Ground Type]
type = HitDef
trigger1 = ifelse((var(34)&floor(exp(3*ln(2)) + 0.5)),0,1)
trigger1 = statetype = A
trigger1 = animelemtime(9)>=0
trigger1 = !movecontact && !movereversed
attr = A,SA
hitflag = MAF
guardflag = HA
animtype = hard
priority = 4,Hit
damage = ceil((110+10*(var(10)=2)+20*(var(10)>=3))*fvar(11)*ifelse(var(42),1.25,1.0)),24+2*(var(10)=2)+4*(var(10)>=3)
getpower = 120,120
givepower = 60,60
pausetime = 10,10
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-55
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24+3*((var(42)>=1))
ground.hittime = 24+3*((var(42)>=1))
air.hittime = 24+3*((var(42)>=1))
guard.slidetime = 21
guard.hittime = 21
yaccel = 0.5
ground.velocity = -12.5,-5.5
guard.velocity = -12.5
air.velocity = -12.5,-5.5
down.velocity = -12.5,-5.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 123

[State 200, Damage Proration]
type = varset
trigger1 = Movehit
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,fvar(30),1.0)
ignorehitpause = 1
persistent = 0

[State 1000, CS]
type = changestate
trigger1 = time >= 24+20*(var(10)=2)+32*(var(10)=3)
value = 1001

;---------------------------------------------------------------------------
; 623xy Kanako - Thrust End

[State AR, other goddess refills on hit]
type = VarAdd
trigger1 = movehit && fvar(17) >= 0
fvar(17) = 250.0
persistent = 0
ignorehitpause = 1

[Statedef 1001]
type = U
movetype = I
physics = N
ctrl = 0
anim = 1003+5*(statetype=A)
poweradd = 0
sprpriority = 1 

[State 1000, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S
ignorehitpause = 1

[State 1001, VS]
type = velset
trigger1 = statetype != A
y = 0

[State 1001, PS]
type = posset
trigger1 = statetype != A
y = 0

[State 1001, Friction]
type = veladd
trigger1 = statetype != A
trigger1 = vel x > 0.25
x = -0.25

[State 1001, VelAdd]
type = veladd
trigger1 = statetype = A
y = 0.5

[State 1001, CS]
type = ChangeState
trigger1 = animtime = 0
trigger1 = statetype != A
value = 0
ctrl = 1

[State 1001, CS]
type = ChangeState
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1002

;---------------------------------------------------------------------------
; 623xy Kanako - Thrust End
[Statedef 1002]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1010
velset = 0,0
poweradd = 0
sprpriority = 1 
movehitpersist=1

[State 1002, PSND]
type = playsnd
trigger1 = time = 0
value = 40,0

[State 1002, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1002, CS]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 623xy Kanako
[Statedef 21000]
type = A
movetype = I
physics = N
juggle = 0
anim = 21000
sprpriority = -1

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, AD]
type = AngleDraw
trigger1 = time <= 5
scale = 0.166*time,2-0.166*time
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = time <= 5
trans = addalpha
alpha = floor(256.0*time/5.0),256-floor(256.0*time/5.0)
ignorehitpause = 1

[State 1010, BTR]
type = BindtoRoot
trigger1 = 1
pos = 53,-28
ignorehitpause = 1

[State 1010, CS]
type = changestate
trigger1 = root,stateno != 1000
trigger2 = root,alive = 0
trigger3 = root,movetype = H
value = 21001

;--------------------------
; 623xy Kanako Disappear
[Statedef 21001]
type = A
movetype = I
physics = N
juggle = 0
sprpriority = -1

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, Scale]
type = AngleDraw
trigger1 = 1
scale = 1-0.05*time,1+0.1*time
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/18.0),floor(256.0*time/18.0)
ignorehitpause = 1

[State 21502, Variable On Switch]
type = parentvarset
trigger1 = time = 17
fvar(15) = 0

[State 21502, Changestate]
type = destroyself
trigger1 = time >= 18

;---------------------------------------------------------------------------
; 236xy Wind Call
[Statedef 1100]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1100+0*floor(var(57)=0)
poweradd = 20
sprpriority = 1
facep2 = 1

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(4)=0
value = 1100,10
channel = 1

[State 1200, WindCall]
type = Helper
trigger1 = animelemtime(4)=0
name = "WindGust"
stateno = 21100
ID = 21100
postype = p1
pos = 65+75*(var(10)=2)+150*(var(10)>=3),-62;75,-62
ownpal = 1
ignorehitpause = 1

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(5)=0
movetype = I
ignorehitpause = 1

[State 200, 7]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 236 Wind Call
[Statedef 21100]
type = A
movetype = I
physics = N
juggle = 0
anim = 21100
sprpriority = 5

[State 1210, VS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1210, AD]
type = angledraw
trigger1 = time <= 12
scale = (time/12.0),(time/12.0)
ignorehitpause = 1

[State 1210, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1210, VS]
type = velset
trigger1 = time = 0
x = 1.25;0+2.5*(var(10)<=1)+1.77*(var(10)=2)
y = 0.0;0-1.77*(var(10)=2)

[State 1210, Friction]
type = velmul
trigger1 = time >= 18
trigger1 = vel x > 0.1
x = 0.9
y = 0.9

[State 1210, Friction]
type = velset
trigger1 = time >= 12
x = 0.0
y = 0.0

[State 1210, Activate]
type = ChangeState
trigger1 = time > 12
trigger1 = root,numhelper(31000)
trigger1 = helper(31000),var(1)>0
value = 21101

[State 1210, Destruction State]
type = changestate
trigger1 = time >= 180
trigger2 = root,stateno = 1100
trigger2 = root,time <= 1
trigger3 = !root,alive
trigger4 = root,movetype=H && (root,stateno != [120,155])
value = 21105

;--------------------------
; 236 Wind Call - Active State
[Statedef 21101]
type = A
movetype = A
physics = N
juggle = 0
sprpriority = 5

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21105
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1210, AD]
type = angledraw
trigger1 = time <= 8
scale = 1.0,1.0;1.0+0.5*(time/8.0),1.0+0.5*(time/8.0)
ignorehitpause = 1

[State 1210, AD]
type = angledraw
trigger1 = time > 8
scale = 1.0,1.0;1.5,1.5
ignorehitpause = 1

[State 1210, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1211, VelS]
type = velset
trigger1 = root,numhelper(31000)
x = helper(31000),fvar(0)
y = helper(31000),fvar(1)

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit=1
fvar(10) = (root,fvar(10))*0.947*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
;ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(4*ln(2)) + 0.5))||var(41)
trigger1 = time
trigger1 = !movecontact && !movereversed
attr = S,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(30*(root,fvar(11)/cond(root,var(57)=2,(root,fvar(30)),1))),6
pausetime = 1,10
getpower = 20,20;60,60
givepower = 10,10
sparkno = s8000+(random%2)
guard.sparkno = s8030
sparkxy = -10,-15
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -3.5,-5.5
guard.velocity = -3.5
air.velocity = -3.5,-5.5
airguard.velocity = -3.5,-5.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 123
;NoChainID = ifelse(((root,var(41))&floor(exp(8*ln(2)) + 0.5)),ifelse(var(41)<1,123,1234),1234) ;Use this

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(123)
trigger1 = target(123),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 2;Change index
ignorehitpause = 1
persistent = 0

[State 1210, VS]
;Set flag if move hits once. If it does, ignore the juggle flag for the remaining 2 hits
type = varset
trigger1 = movecontact
ignorehitpause = 1
persistent = 0
var(41) = 1

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 1210, VA]
type = movehitreset
trigger1 = var(40)<2
trigger1 = movecontact=9||movereversed=9
trigger1 = (var(40):=var(40)+1)

[State 1210, Destruction State]
type = changestate
trigger1 = time >= 60;180
trigger2 = var(40)>=3;movecontact||movereversed
;trigger3 = root,numhelper(31000)=0
trigger3 = !root,alive
trigger4 = root,movetype=H && (root,stateno != [120,155])
value = 21105

;--------------------------
; 236 Wind Call - Destroy State
[Statedef 21105]
type = A
movetype = I
physics = N
juggle = 0
anim = 21105
sprpriority = 5
movehitpersist = 1

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 1215, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1215, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1215, AD]
type = angledraw
trigger1 = 1
scale = 1.0,1.0;1.0+0.5*(prevstateno=21101),1.0+0.5*(prevstateno=21101)
ignorehitpause = 1

[State 1215, Friction]
type = velmul
trigger1 = 1
x = 0.9
y = 0.9

[State 1215, Zeeky]
type = Changestate
trigger1 = animtime = 0
value = 999

;---------------------------------------------------------------------------
; 22xyz Fortune Bomb
[Statedef 1200]
type = S
movetype = A
physics = S
ctrl = 0
anim = 1200+0*floor(var(57):=0)
poweradd = 20
sprpriority = 1
facep2 = 1

[State 1200, Increment Bomb Counter]
type = varadd
trigger1 = time = 0
var(24) = 1

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1200,10
channel = 1

[State 1300, Bomb Toss]
type = Helper
trigger1 = animelemtime(6)=0
name = "Fortune_Bomb"
stateno = 21200
id = 21200
pos = -17,-100
ownpal = 1
ignorehitpause = 1

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(6)=1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1300, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 236ab Fortune Slip
[Statedef 21200]
type = A
movetype = A
physics = N
juggle = 0
anim = 21200
sprpriority = 5

[State 21200, VS]
type = varset
trigger1 = time = 0
var(24) = root,var(24)

[State 1310, MultiVarSet]
;Resets wind trajectory setting flags
type = null
triggerall = root,stateno = 300
triggerall = root,animelemtime(4)=0
trigger1 = (var(0):=0)||1
trigger1 = (var(1):=0)||1

[State 21200, Type Set]
type = varset
trigger1 = time = 0
var(13) = (root,var(29))%4

[State 21200, Bitshift]
type = parentvarset
trigger1 = time = 0
var(29) = floor(root,var(29)/4.0)+((root,var(29))%4)*4194304 ;Bitwise shift 2 spaces + loop

[State 1310, VS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 1310, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = (21210 + cond((root,life>0.33*(root,lifemax)),10*(random%4),cond((random%10)<=6,10*(random%2),20+10*(random%2))))
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1310, Spin Me Right Round Baby Right Round]
type = angledraw
trigger1 = 1
value = 18*time
scale = 0.25,0.25
ignorehitpause = 1

[State 1310, VelSet]
type = velset
trigger1 = time = 0
x = 4+4*(var(10)=2)-3*(var(10)>=3)
y = -4-4*(var(10)>=3)

[State 1310, Gravity]
type = veladd
trigger1 = time
y = 0.33

[State 1310, Wind Trajectory Alter]
type = veladd
trigger1 = root,numhelper(31000)
x = 0.1*(helper(31000),fvar(0))*ifelse(facing=(helper(31000),facing),1,-1)

[State 1310, Wind Trajectory Alter]
type = veladd
trigger1 = root,numhelper(31000)
y = 0.1*(helper(31000),fvar(1))

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(5*ln(2)) + 0.5))
trigger1 = time
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(10*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),1
pausetime = 1,10
getpower = 0,0
givepower = 0,0
sparkno = s8000+(random%2)
guard.sparkno = s8030
sparkxy = -10,-20
hitsound = -1
guardsound = -1
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -1.5;,-5.5
guard.velocity = -1.5
air.velocity = -1.5,-5.5
airguard.velocity = -1.5,-5.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
air.fall = 1
fall.recover = 0
id = 1200

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1200)
trigger1 = target(1200),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.99*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1310, Detonate]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
trigger2 = movecontact||movereversed
value = 21210 + 10*var(13)

[State 1310, Zeeky]
type = DestroySelf
trigger1 = root,stateno = 1200
trigger1 = root,animelemtime(5)=0
trigger2 = !root,alive
trigger3 = root,movetype=H && (root,stateno != [120,155])

;--------------------------
; 236ab - Packet Explosion
[Statedef 21205]
type = A
movetype = I
physics = N
juggle = 0
anim = 21201+1*ishelper(21226)
velset = 0,0
sprpriority = 5

[State 1315, AD]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1315, AD]
type = angledraw
trigger1 = ishelper(21215) ;Good Luck Explosion
scale = 1.5+0.4*time,1.5+0.4*time
ignorehitpause = 1

[State 1315, AD]
type = angledraw
trigger1 = ishelper(21225)||ishelper(21245) ;Great/Poor Luck Explosion
scale = 2.0+0.5*time,2.0+0.5*time
ignorehitpause = 1

[State 1315, AD]
type = angledraw
trigger1 = ishelper(21226) ;Great Luck Fireworks
scale = ifelse(time<=25,0.5+0.06*time,2.0+0.005*(time-25)),ifelse(time<=25,0.5+0.06*time,2.0+0.005*(time-25))
ignorehitpause = 1

[State 1315, Trans]
type = trans
trigger1 = ishelper(21215) ;Good Luck Explosion
trans = addalpha
alpha = 256-floor(256.0*time/8.0),256
ignorehitpause = 1

[State 1315, Trans]
type = trans
trigger1 = ishelper(21225) ;Great Luck Explosion
trans = addalpha
alpha = 256-floor(256.0*time/12.0),256
ignorehitpause = 1

[State 1315, Trans]
type = trans
trigger1 = ishelper(21245) ;Poor Luck Explosion
trans = sub
ignorehitpause = 1

[State 1315, Trans]
type = palfx
trigger1 = ishelper(21245) ;Poor Luck Explosion
time = 2
mul = 256-floor(256.0*time/12.0),256-floor(256.0*time/12.0),256-floor(256.0*time/12.0)
ignorehitpause = 1

[State 1315, Trans]
type = trans
trigger1 = ishelper(21226) ;Great Luck Fireworks
trigger1 = time <= 40
trans = addalpha
alpha = 256-64*(time%4<2),256
ignorehitpause = 1
[State 1315, Trans]
type = trans
trigger1 = ishelper(21226) ;Great Luck Fireworks
trigger1 = time > 40
trans = addalpha
alpha = 256-floor(256.0*(time-40)/20.0),256
ignorehitpause = 1

[State 1315, Zeeky]
type = destroyself
trigger1 = ishelper(21215)
trigger1 = time >= 8
trigger2 = ishelper(21225)||ishelper(21245)
trigger2 = time >= 12
trigger3 = ishelper(21226)
trigger3 = time >= 60

;--------------------------
; 236ab - Good Luck
[Statedef 21210]
type = A
movetype = A
physics = N
juggle = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1320, Movehitreset]
type = movehitreset
trigger1 = var(20)=0

[State 1300, Explosion]
type = Helper
trigger1 = var(20)=0
name = "Explosion"
stateno = 21205
id = 21215
pos = 0,0
ownpal = 0
ignorehitpause = 1

[State 1320, ChangeAnim]
type = changeanim
trigger1 = var(20)=0
value = 21210
ignorehitpause = 1

[STate 1310, PSND]
type = playsnd
trigger1 = var(20)=0
value = 1200,11
channel = 1
ignorehitpause = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21210
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1310, Good Luck Text]
type = Explod
trigger1 = var(20)=0
anim = 21205
ID = 21210
pos = 0,0
removetime = -2
vel = 0,-1.2
facing = ifelse(facing=1,1,-1)
ownpal = 0
ontop = 1
ignorehitpause = 1

[State 1310, AD]
type = angledraw
trigger1 = 1
scale = 2.0,2.0
ignorehitpause = 1

[State 1310, Trans]
type = Trans
trigger1 = var(20)<=15
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1310, Trans]
type = Trans
trigger1 = var(20)>15
trans = addalpha
alpha = 256-floor(256.0*(var(20)-15)/15.0),256
ignorehitpause = 1

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,gethitvar(fall)) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(5*ln(2)) + 0.5))
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(75*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),15
pausetime = 0,10
getpower = 60,60
givepower = 30,30
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,-15
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -6.25,-5.0
guard.velocity = -6.25
air.velocity = -6.25,-5.0
airguard.velocity = -6.25,-5.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 1200;123
;NoChainID = ifelse(((root,var(42))&floor(exp(0*ln(2)) + 0.5)),123,1234) ;Use this

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1200)
trigger1 = target(1200),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1215, Zeeky]
type = Changestate
trigger1 = var(20)>=30
value = 999

[State 1320, Time]
type = varadd
trigger1 = 1
var(20)=1

;--------------------------
; 236ab - Great Luck
[Statedef 21220]
type = A
movetype = A
physics = N
juggle = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1320, Movehitreset]
type = movehitreset
trigger1 = var(20)=0

[State 1300, Explosion]
type = Helper
trigger1 = var(20)=0
name = "Explosion"
stateno = 21205
id = 21225
pos = 0,0
ownpal = 0
ignorehitpause = 1
[State 1300, Explosion]
type = Helper
trigger1 = var(20)=0
name = "Fireworks"
stateno = 21205
id = 21226
pos = 0,0
ownpal = 0
ignorehitpause = 1

[State 1320, ChangeAnim]
type = changeanim
trigger1 = var(20)=0
value = 21220
ignorehitpause = 1

[STate 1310, PSND]
type = playsnd
trigger1 = var(20)=0
value = 1200,12
channel = 1
ignorehitpause = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21220
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1310, Great Luck Text]
type = Explod
trigger1 = var(20)=0
anim = 21206
ID = 21210
pos = 0,0
removetime = -2
vel = 0,-1.2
facing = ifelse(facing=1,1,-1)
ownpal = 0
ontop = 1
ignorehitpause = 1

[State 1310, AD]
type = angledraw
trigger1 = var(20)=0||time
scale = 3.0,3.0
ignorehitpause = 1

[State 1310, Trans]
type = Trans
trigger1 = var(20)<=25
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1310, Trans]
type = Trans
trigger1 = var(20)>25
trans = addalpha
alpha = 256-floor(256.0*(var(20)-25)/15.0),256
ignorehitpause = 1

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,gethitvar(fall)) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(5*ln(2)) + 0.5))
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(130*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),26
pausetime = 0,10
getpower = 60,60
givepower = 30,30
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-15
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -15.0,-8.5
guard.velocity = -15.0
air.velocity = -15.0,-8.5
airguard.velocity = -15.0,-8.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
id = 1200;123
;NoChainID = ifelse(((root,var(42))&floor(exp(0*ln(2)) + 0.5)),123,1234) ;Use this

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1200)
trigger1 = target(1200),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

[State 0, Hard Knockdown]
type = TargetState
trigger1 = p2statetype=A && movehit && (p2stateno!=[6020,6110])
value = 6020
ID = 2000
ignorehitpause = 1

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1215, Zeeky]
type = Changestate
trigger1 = var(20)>=40
value = 999

[State 1320, Time]
type = varadd
trigger1 = 1
var(20)=1

;--------------------------
; 236ab - Bad Luck
[Statedef 21230]
type = A
movetype = A
physics = N
juggle = 0
;anim = 1320
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1320, Movehitreset]
type = movehitreset
trigger1 = var(20)=0

[State 1300, Bomb Toss]
type = Helper
trigger1 = prevstateno = 21200
trigger1 = time = 0
name = "BadLuck1"
stateno = 21231
id = 21231
pos = 0,0
ownpal = 1
ignorehitpause = 1

[State 1320, ChangeAnim]
type = changeanim
trigger1 = var(20)=0
value = 21231
ignorehitpause = 1

[State 1300, Bomb Toss]
type = Helper
trigger1 = 1
name = "BadLuck1"
stateno = 21233
id = 21232
pos = 0,0
ownpal = 1
ignorehitpause = 1
persistent = 5

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21232
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1241, VelSet]
type = velset
trigger1 = time = 0
x = 2.0-3.0
y = -0.7-0.3

;[State 1341, VS]
;type = varset
;trigger1 = time = 0
;trigger1 = (fvar(0):=0.01*(random%21))||1
;fvar(1) = 0.01*(random%21)
;ignorehitpause = 1

;[State 1341, Veladd]
;type = veladd
;trigger1 = time
;trigger1 = p2dist x < 0 || p2dist x > 0
;x = fvar(0)*ifelse(p2dist x<0,-1,1)

;[State 1341, Veladd]
;type = veladd
;triggerall = time
;trigger1 = (p2dist y + enemynear(0),const(size.mid.pos.y)) < 0 
;trigger2 = (p2dist y + enemynear(0),const(size.mid.pos.y))> 0
;y = fvar(1)*ifelse((p2dist y + enemynear(0),const(size.mid.pos.y))<0,-1,1)

[State 1341, Homing]
type = null
trigger1 = numenemy
trigger1 = (fvar(0):=((enemynear(0),pos x - pos x)*facing))||1
trigger1 = (fvar(1):=(enemynear(0),pos y + enemynear(0),const(size.mid.pos.y) - pos y))||1
trigger1 = (fvar(2):=(((fvar(0)**2)+(fvar(1)**2))**0.5))||1
trigger2 = !numenemy
trigger2 = (fvar(0):=1)||1
trigger2 = (fvar(1):=0)||1
trigger2 = (fvar(2):=(((fvar(0)**2)+(fvar(1)**2))**0.5))||1

[State 1341, VS]
type = velset
trigger1 = 1
x = 2.0*fvar(0)/fvar(2)
y = 2.0*fvar(1)/fvar(2)

[State 1340, Trans]
type = trans
trigger1 = 1
trans = sub
ignorehitpause = 1

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(5*ln(2)) + 0.5))
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(60*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),12
pausetime = 0,10
getpower = 60,60
givepower = 30,30
sparkno = s8000+(random%2)
guard.sparkno = s8030
sparkxy = -10,-15
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -2.5
guard.velocity = -2.5
air.velocity = -2.5,-3.25
airguard.velocity = -2.5,-3.25
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 0
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 1200;123

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1200)
trigger1 = target(1200),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1215, Zeeky]
type = Changestate
trigger1 = var(20)>=120
trigger2 = movecontact||movereversed
trigger3 = root,stateno = 1200
trigger3 = root,animelemtime(5)=0
trigger4 = !root,alive
trigger5 = root,movetype=H && (root,stateno != [120,155])
value = 21232

[State 1320, Time]
type = varadd
trigger1 = 1
var(20)=1

;--------------------------
; 236ab - Bad Luck
[Statedef 21231]
type = A
movetype = I
physics = N
juggle = 0
;anim = 1320
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1340, VS]
type = varset
trigger1 = time = 0
fvar(10)=1.0

[State 1320, Movehitreset]
type = movehitreset
trigger1 = var(20)=0

[State 1320, ChangeAnim]
type = changeanim
trigger1 = var(20)=0
value = 21230
ignorehitpause = 1

[STate 1310, PSND]
type = playsnd
trigger1 = var(20)=0
value = 1200,13
channel = 1
ignorehitpause = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21230
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1310, Great Luck Text]
type = Explod
trigger1 = var(20)=0
anim = 21207
ID = 21210
pos = 0,0
removetime = -2
vel = 0,-1.2
facing = ifelse(facing=1,1,-1)
ownpal = 0
ontop = 1
ignorehitpause = 1

[State 1340, VS]
type = varset
trigger1 = time<=30
fvar(0) = ifelse(var(20)=0,2.0,fvar(0)*0.92)
ignorehitpause = 1

[State 1340, Trans]
type = trans
trigger1 = 1
trans = sub
ignorehitpause = 1

[State 1340, AD]
type = angledraw
trigger1 = 1
scale = fvar(0),fvar(0)
ignorehitpause = 1

[State 1215, Zeeky]
type = Destroyself;Changestate
trigger1 = var(20)>=133

[State 1320, Time]
type = varadd
trigger1 = 1
var(20)=1

;--------------------------
; 236ab - Bad Luck Wisp Dissipate
[Statedef 21232]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

;[State 1241, VelSet]
;type = bindtoparent
;trigger1 = ishelper(21232)
;pos = ceil(25.0*cos(var(0)*pi/180.0)),ceil(25.0*sin(var(0)*pi/180.0))

[State 1342, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1342, Trans]
type = trans
trigger1 = 1
trans = sub
ignorehitpause = 1

[State 1342, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1342, AD]
type = angledraw
trigger1 = 1
scale = 0.95**time,0.95**time
ignorehitpause = 1

[State 1342, PFX]
type = palfx
trigger1 = 1
time = 2
mul = 256-floor(256.0*time/16.0),256-floor(256.0*time/16.0),256-floor(256.0*time/16.0)
ignorehitpause = 1

[State 1215, Zeeky]
type = Changestate
trigger1 = time >= 16
value = 999

;--------------------------
; 236ab - Bad Luck Wisp
[Statedef 21233]
type = A
movetype = I
physics = N
juggle = 0
anim = 21231
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State -2, Dampener itself]
type = Attackmulset
trigger1 = 1
value = (root,fvar(11))*ifelse(root,var(44),1.25,1.0)
ignorehitpause = 1

[State 1343, AD]
type = angledraw
trigger1 = time <= 7
scale = (time/7.0),(time/7.0)

[State 1341, VS]
type = varset
trigger1 = time = 0
var(0) = floor(360.0*random/1000.0)

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1241, VelSet]
type = bindtoparent
trigger1 = 1
pos = ceil(25.0*cos(var(0)*pi/180.0)),ceil(25.0*sin(var(0)*pi/180.0))

[State 1340, Trans]
type = trans
trigger1 = 1
trans = sub
ignorehitpause = 1

[State 1215, Zeeky]
type = Changestate
trigger1 = time >= 10
trigger2 = root,stateno = 1200
trigger2 = root,animelemtime(5)=0
value = 21232

;--------------------------
; 236ab - Poor Luck
[Statedef 21240]
type = A
movetype = A
physics = N
juggle = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1300, Explosion]
type = Helper
trigger1 = var(20)=0
name = "Explosion"
stateno = 21205
id = 21245
pos = 0,0
ownpal = 0
ignorehitpause = 1

[State 1320, Movehitreset]
type = movehitreset
trigger1 = var(20)=0

[State 1320, ChangeAnim]
type = changeanim
trigger1 = var(20)=0
value = 21240
ignorehitpause = 1

[STate 1310, PSND]
type = playsnd
trigger1 = var(20)=0
value = 1200,14
channel = 1
ignorehitpause = 1

[State 1211, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21240
time = -1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1310, Poor Luck Text]
type = Explod
trigger1 = var(20)=0
anim = 21208
ID = 21210
pos = 0,0
removetime = -2
vel = 0,-1.2
facing = ifelse(facing=1,1,-1)
ownpal = 0
ontop = 1
ignorehitpause = 1

[State 1310, AD]
type = angledraw
trigger1 = var(20)=0||time
scale = 2.5+0.01*(var(20)%4<2),2.5+0.01*(var(20)%4<2)
ignorehitpause = 1

[State 1310, Trans]
type = Trans
trigger1 = 1;var(20)<=25
trans = sub;addalpha
ignorehitpause = 1

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(5*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(5*ln(2)) + 0.5))||var(40)>0
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(17*(root,fvar(11)/cond(root,var(57)=3,(root,fvar(30)),1))),3
pausetime = 0,10
affectteam = B
getpower = 6,6
givepower = 3,3
sparkno = s8020+(random%2)
guard.sparkno = s8030
sparkxy = -10,-15
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = -1.5,-2.5
guard.velocity = -1.5
air.velocity = -1.5,-2.5
airguard.velocity = -1.5,-2.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 1
fall.recovertime = 120
id = 1200;123
;NoChainID = ifelse(((root,var(42))&floor(exp(0*ln(2)) + 0.5)),ifelse(var(41)<1,123,1234),1234) ;Use this

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1200)
trigger1 = target(1200),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 3;Change index
ignorehitpause = 1
persistent = 0

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.95*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1215, Zeeky]
type = Changestate
trigger1 = movecontact||movereversed
trigger1 = var(40)<9
value = 21241

[State 1215, Zeeky]
type = Changestate
trigger1 = var(20)>=40
value = 21242

[State 1320, Time]
type = varadd
trigger1 = 1
var(20) = 1

;--------------------------
; 236ab - Poor Luck
[Statedef 21241]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
sprpriority = 5

[State 1351, Ass]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1351, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT

[State 1351, AD]
type = angledraw
trigger1 = time
scale = 2.5,2.5
ignorehitpause = 1

[State 1351, Trans]
type = trans
trigger1 = 1
trans = sub
ignorehitpause = 1

[State 1210, VA]
type = varadd
trigger1 = var(40)<9
var(40) = 1
ignorehitpause = 1
persistent = 0

[State 21242, Return]
type = changestate
trigger1 = time>=8
value = 21240

;--------------------------
; 236ab - Poor Luck
[Statedef 21242]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 1351, Ass]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1351, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT

[State 1351, AD]
type = angledraw
trigger1 = time
scale = 2.5*(0.92**time),2.5*(0.92**time)
ignorehitpause = 1

[State 1351, Trans]
type = trans
trigger1 = 1
trans = sub
ignorehitpause = 1

[State 1351, PalFx]
type = palfx
trigger1 = time >= 6
time = 2
mul = 256-floor(256.0*(time-6)/24.0),256-floor(256.0*(time-6)/24.0),256-floor(256.0*(time-6)/24.0)
ignorehitpause = 1

[State 1351, Zeeky]
type = Changestate
trigger1 = time >= 30
value = 999

;---------------------------------------------------------------------------
; 421xy Kanako - Pillar
[Statedef 1300]
type = U
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 1300+1*(var(10)=2)+2*(var(10)>=3)+5*(statetype=A)+floor(var(57):=0)
poweradd = 45*(prevstateno!=1900)
sprpriority = 1

[State 1400, Startup Inv]
type = nothitby
trigger1 = time = 0 && (prevstateno!=1900)
trigger1 = var(10)<=1
time = 18
value = SCA,AA,AP,AT
ignorehitpause = 1 

[State 1400, GC Startup Inv]
type = nothitby
trigger1 = time = 0 && (prevstateno=1900)
time = 24
value = SCA,AA,AP,AT
ignorehitpause = 1 

[State 1000, STS]
type = statetypeset
trigger1 = time = 0
trigger1 = statetype != A
statetype = S
physics = S
ignorehitpause = 1

[State 1000, Facep2]
type = turn
trigger1 = time = 0
trigger1 = statetype != A
trigger1 = p2dist x < 0

[State 215, Kanako]
type = Helper
triggerall = animelemtime(2)=0
trigger1 = prevstateno!=1900
trigger1 = (fvar(15):=-1.0)||1 ;Variable off switch, doesn't occur for the GCC
trigger1 = (fvar(16):=(250.0/37.5))||1 ;Add 40% Kanako gauge per second during recharge (2.5 second recharge)
trigger2 = prevstateno=1900
helpertype = normal ;player
name = "Kanako"
ID = 21300;1410
stateno = 21300
pos = 0,-63;-113
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 215, Kanako]
type = Helper
trigger1 = animelemtime(2)=0
helpertype = normal ;player
name = "Pillar"
ID = 21310;+1*(var(10)=2)+2*(var(10)>=3)
stateno = 21310
pos = 50+50*(var(10)=2)+100*(var(10)>=3),-240
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 215, Kanako]
type = Helper
trigger1 = animelemtime(2)=0
helpertype = normal ;player
name = "Pillar"
ID = 21310;+1*(var(10)=2)+2*(var(10)>=3)
stateno = 21310
pos = -50-50*(var(10)=2)-100*(var(10)>=3),-240
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 1000, STS]
type = statetypeset
trigger1 = animelemtime(7)=1
movetype = I
ignorehitpause = 1
persistent = 0

[State 1001, VelAdd]
type = veladd
trigger1 = statetype = A
trigger1 = animelemtime(13)>=0
y = 0.5

[State 1001, CS]
type = ChangeState
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 1002

[State 1300, CS]
type = ChangeState
trigger1 = statetype != A
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 421xy Kanako
[Statedef 21300]
type = S
movetype = I
physics = N
juggle = 0
anim = 21300
sprpriority = -1

[State 1410, Psnd]
type = playsnd
trigger1 = time = 0
value = 1300,10

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, AD]
type = AngleDraw
trigger1 = time <= 5
scale = 0.166*time,2-0.166*time
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = time <= 5
trans = addalpha
alpha = floor(256.0*time/6.0),256-floor(256.0*time/6.0)
ignorehitpause = 1

[State 22505, Changestate]
type = changestate
triggerall = time > 5
trigger1 = time >= 69
trigger2 = root,movetype=H && (root,stateno != [120,155])
trigger3 = !root,alive
value = 21301

;--------------------------
; 421xy Kanako Disappear
[Statedef 21301]
type = S
movetype = I
physics = N
juggle = 0
sprpriority = -1

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, Scale]
type = AngleDraw
trigger1 = 1
scale = 1-0.05*time,1+0.1*time
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/20.0),floor(256.0*time/20.0)
ignorehitpause = 1

[State 21300, Variable On Switch]
type = parentvarset
trigger1 = root,fvar(15)=-1
trigger1 = time = 19
fvar(15) = 0

[State 21502, Changestate]
type = destroyself
trigger1 = time >= 20

;--------------------------
; 421xy Kanako Pillar
[Statedef 21310]
type = A
movetype = A
physics = N
juggle = 0
anim = 21310+1*ishelper(21311)+2*ishelper(21312)+3*ishelper(21313)+4*ishelper(21314)+5*ishelper(21315)+0*floor(var(50):=0)
sprpriority = 5

[State 21310, GCC Flag]
type = varset
trigger1 = time = 0
trigger1 = root,prevstateno=1900
var(20) = 1

[State 1420, VS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 1420, VelSet]
type = velset
trigger1 = animelemtime(2)=0
y = 48.0

[State 1420, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1300,11

[State 1420, CS]
type = changestate
trigger1 = animelemtime(2)=0
value = 21311

[State 1420, CS]
type = ChangeState
trigger1 = !root,alive
trigger2 = root,movetype=H
value = 999

;--------------------------
; 421xy Kanako Pillar
[Statedef 21311]
type = A
movetype = A
physics = N
juggle = 0
sprpriority = 5
movehitpersist = 1

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21311
time = -1
;ignorehitpause = 
;persistent = 

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
trigger1 = (var(50)=0)
trigger1 = (var(50):=1)||1
fvar(10) = (root,fvar(10))*0.72*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(6*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
;trigger1 = prevstateno != 1421
triggerall = !((root,var(34))&floor(exp(6*ln(2)) + 0.5))
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAFD
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil((100)*root,fvar(11)),20
pausetime = 0,10
getpower = 40*(var(20)!=1),40*(var(20)!=1)
givepower = 20,20
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,-20
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = 0.0,7.5
guard.velocity = -8.0
air.velocity = 0.0,7.5
airguard.velocity = -8.0,-4.0
down.velocity = 0.0,7.5
;fall.xvelocity = -1
;fall.yvelocity = -13
p2facing = 1
;down.bounce = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
id = 123
;NoChainID = ifelse(((root,var(41))&floor(exp(7*ln(2)) + 0.5)),123,1234) ;Use this

[State I'm sorry for taking this None]
type = TargetState
trigger1 = numtarget(123)
trigger1 = var(31) = 1
trigger1 = !(target(123),ishelper) || (PlayerIDExist((target(123),id)) )
trigger1 = var(12)=0
trigger1 = (var(12):=1)||1
persistent = 0
value = 450 ;Added these on custom
ID=123
ignorehitpause=1

[State 21001, PVS]
type = parentvarset
trigger1 = movehit=1
persistent=0
var(12)=1

[State 1420, CS]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 21312

;--------------------------
; 421xy Kanako Pillar

[State AR, other goddess refills on hit]
type = RootVarAdd
trigger1 = movehit && root, fvar(17) >= 0
fvar(17) = 250.0
persistent = 0
ignorehitpause = 1

[State AR, pillar hit flag]
type = RootVarSet
trigger1 = movehit
var(45) = 1

[Statedef 21312]
type = S
movetype = A
physics = N
juggle = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Give 'em a lil' 40, taken from The_None]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(6*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(6*ln(2)) + 0.5))
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAFD
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(100.0*root,fvar(11)),20
pausetime = 1,10
getpower = 40*(var(20)!=1),40*(var(20)!=1)
givepower = 20,20
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,-20
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = 0.0,7.5
guard.velocity = -8.0
air.velocity = 0.0,7.5
airguard.velocity = -8.0,-4.0
down.velocity = 0.0,7.5
;fall.xvelocity = -1
;fall.yvelocity = -13
p2facing = 1
down.bounce = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
id = 123

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
trigger1 = (var(50)=0)
trigger1 = (var(50):=1)||1
fvar(10) = (root,fvar(10))*0.72
ignorehitpause = 1
persistent = 0

[State This issue had us puzzled for minutes]
type = StateTypeSet
trigger1 = Time > 1
movetype = I

[State I'm sorry for taking this None]
type = TargetState
trigger1 = numtarget(123)
trigger1 = var(31) = 1
trigger1 = !(target(123),ishelper) || (PlayerIDExist((target(123),id)) )
trigger1 = var(12)=0
trigger1 = (var(12):=1)||1
persistent=0
value = 450 ;Added these on custom
ID=123
ignorehitpause=1

[State 21001, PVS]
type = parentvarset
trigger1 = movehit=1
persistent=0
var(12)=1

[State 1420, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21311
time = -1
;ignorehitpause = 
;persistent = 

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1422, PS]
type = posset
trigger1 = time = 0
y = 0

[State 1422, Shake]
type = Envshake
trigger1 = time = 0
time = 30
freq = 60
ampl = -8

[State 1422, PSND]
type = playsnd
trigger1 = time = 0
value = 1300,12

[State 1422, T]
type = Trans
trigger1 = time >= 32
trans = addalpha
alpha = 256-floor(256.0*(time-32)/27.0),floor(256.0*(time-32)/27.0)
ignorehitpause = 1

[State 1420, CS]
type = ChangeState
trigger1 = time >= 59
value = 999

;---------------------------------------------------------------------------
; 214ab Suwako - Shield

[State AR, other goddess refills on hit]
type = RootVarAdd
trigger1 = movehit && root, fvar(17) >= 0
fvar(17) = 250.0
persistent = 0
ignorehitpause = 1

[State AR, pillar hit flag]
type = RootVarSet
trigger1 = movehit
var(45) = 1

[Statedef 1400]
type = S
movetype = I
physics = S
ctrl = 0
anim = 1400
poweradd = 0
sprpriority = 1

[State 1400, Autocorrect]
type = turn
trigger1 = time = 0
trigger1 = p2dist x < 0

[State 1100, PSND]
type = playsnd
trigger1 = animelemtime(5)=0
value = 1400,10

[State 215, Suwako]
type = Helper
trigger1 = animelemtime(5)=0
trigger1 = (fvar(17):=-1.0)||1 ;Variable off switch
trigger1 = (fvar(18):=(200.0/30.0))||1 ;Add 40% Suwako gauge per second during recharge (2.5 second recharge)
helpertype = normal ;player
name = "Suwako"
ID = 21400
stateno = 21400
pos = 84+36*(var(10)<=1),-52-30*(var(10)=2)
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 1
supermovetime = 0
pausemovetime = 0

[State 1100, CS]
type = changestate
trigger1 = animTime = 0
value = 0
ctrl = 1

;--------------------------
; 214ab Suwako Shield
[Statedef 21400]
type = A
movetype = I
physics = N
juggle = 0
anim = 21400
sprpriority = 4

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21505, AD]
type = AngleDraw
trigger1 = time <= 12
scale = (time/12.0),2-(time/12.0)
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = time <= 12
trans = addalpha
alpha = floor(256.0*time/12.0),256-floor(256.0*time/12.0)
ignorehitpause = 1

[State 1111, PSD]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1400,11

[State 215, Suwako]
type = Helper
trigger1 = animelemtime(6)=0
helpertype = normal ;player
name = "Shield"
ID = 21410
stateno = 21410
pos = 0,0
postype = p1 ;p2,front,back,left,right
facing = 1
ownpal = 0
supermovetime = 0
pausemovetime = 0

[State 1110, Wind Blown]
type = velset
trigger1 = root,numhelper(31000)
x = (helper(31000),fvar(0))*facing*(helper(31000),facing)
y = helper(31000),fvar(1)

[State 1110, Land]
type = posset
trigger1 = vel y > 0
trigger1 = pos y >= -52
y = -52

[State 1110, Land]
type = velset
trigger1 = vel y > 0
trigger1 = pos y >= -52
Y = 0

[State 1110, Friction]
type = velmul
trigger1 = root,numhelper(31000);=0
trigger1 = helper(31000),fvar(0) = 0
x = 0.9

[State 1110, Friction]
type = velmul
trigger1 = root,numhelper(31000);=0
trigger1 = helper(31000),fvar(1) = 0
y = 0.9

[State 1110, CS]
type = changestate
trigger1 = time >= 266
trigger2 = (root,movetype = H) && (root,stateno != [120,159])
trigger3 = numhelper(21410) = 0
trigger3 = animelemtime(6)>=0
value = 21401

;--------------------------
; 214ab Suwako Shield Burst
[Statedef 21401]
type = A
movetype = I
physics = N
juggle = 0
sprpriority = 4

[State 21505, NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1111, PSD]
type = playsnd
trigger1 = time = 0
value = 1400,12

[State 21505, Scale]
type = AngleDraw
trigger1 = 1
scale = 1-0.05*time,1+0.1*time
ignorehitpause = 1

[State 21505, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/18.0),floor(256.0*time/18.0)
ignorehitpause = 1

[State 21604, Variable on swtch]
type = parentvarset
trigger1 = time = 17
fvar(17) = 0

[State 21502, Changestate]
type = destroyself
trigger1 = time >= 18

;--------------------------
; 214ab Suwako Shield
[Statedef 21410]
type = A
movetype = I
physics = N
juggle = 0
anim = 21401
sprpriority = 5

[State 1120, Ass]
type = Assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1120, BTP]
type = Bindtoparent
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 1120, AD]
type = Angledraw
trigger1 = 1
scale = 1.0+(time/16.0),1.0+(time/16.0)
ignorehitpause = 1

[State 1120, T]
type = trans
trigger1 = 1;time <= 16
trans = addalpha
alpha = floor(256.0*time/16.0),256
ignorehitpause = 1

[State 1120, CS]
type = changestate
trigger1 = animelemtime(2)=0
value = 21411

;--------------------------
; 214ab Suwako Shield
[Statedef 21411]
type = A
movetype = I
physics = N
juggle = 0
sprpriority = 5

[State 1121, SprPriority]
type = SprPriority
trigger1 = 1 
value = 5
ignorehitpause = 1
;persistent = 

[State 1120, Ass]
type = Assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1121, NHB]
type = Nothitby
trigger1 = 1
value = ,AT
ignorehitpause = 1

[State 1121, HOR]
type = Hitoverride
trigger1 = 1
attr = SCA,AA,AP,AT
slot = 1
time = -1
stateno = 21411
ignorehitpause = 1

[State 1120, BTP]
type = Bindtoparent
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 1120, AD]
type = Angledraw
trigger1 = var(1);1;time
scale = 2.0+0.06*cos(5.0*var(1)*pi/180.0),2.0-0.06*sin(5.0*var(1)*pi/180.0)
ignorehitpause = 1

[State 1120, T]
type = trans
trigger1 = 1;time <= 16
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1120, VA]
type = varadd
trigger1 = gethitvar(damage)>0
var(0) = gethitvar(damage)
persistent = 0

[State 1121, CS]
type = destroyself;changestate
trigger1 = var(0)>200
trigger2 = root,numhelper(21400)=0
trigger3 = root,numhelper(21400)
trigger3 = helper(21400),stateno != 21400
;value = 1122

[State 1121, VA]
type = varadd
trigger1 = 1
var(1) = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; 214yz Cobalt Spread
[Statedef 1500]
type = S
movetype = A
physics = S
ctrl = 0
anim = 1200
poweradd = 20
sprpriority = 1
facep2 = 1

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1200,10
channel = 1

[State 1300, Bomb Toss]
type = Helper
trigger1 = animelemtime(6)=0
name = "Fortune_Bomb"
stateno = 21500;1310
id = 21500;1310
pos = 20,-80
ownpal = 1
ignorehitpause = 1

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(6)=1
movetype = I
ignorehitpause = 1

[State 1300, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;--------------------------
; 214 Cobalt Proj
[Statedef 21500]
type = A
movetype = I
physics = N
juggle = 0
anim = 21200
sprpriority = 5

[State 1310, VS]
type = varset
trigger1 = time = 0
var(10) = root,var(10)

[State 1310, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1210, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AP,AT
ignorehitpause = 1

[State 1310, Spin Me Right Round Baby Right Round]
type = angledraw
trigger1 = 1
value = 18*time
scale = 0.25,0.25
ignorehitpause = 1

[State 1310, VelSet]
type = velset
trigger1 = time = 0
x = 1
y = -6

[State 1310, Gravity]
type = veladd
trigger1 = time
y = 0.5

[State 1310, Wind Trajectory Alter]
type = veladd
trigger1 = root,numhelper(31000)
;trigger1 = var(0)=0
;trigger1 = (var(0):=1)||1
x = 0.1*(helper(31000),fvar(0))*ifelse(facing=(helper(31000),facing),1,-1)

[State 1310, Wind Trajectory Alter]
type = veladd
trigger1 = root,numhelper(31000)
;trigger1 = var(1)=0
;trigger1 = (var(1):=1)||1
y = 0.1*(helper(31000),fvar(1))

[State 21501, Zeeky]
type = destroyself
trigger1 = root,stateno = 1500
trigger1 = root,time<=1
trigger2 = !root,alive
trigger3 = root,movetype=H && (root,stateno != [120,155])

[State 1310, Detonate]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 21501

;--------------------------
; 214 Cobalt Proj
[Statedef 21501]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
anim = 1998
sprpriority = 5

[State 21501, PS]
type = posset
trigger1 = time = 0
y = 0

[State 21501, PSND]
type = playsnd
trigger1 = time = 0
value = 1500,10
channel = 3

[State 1300, Bomb Toss]
type = Helper
trigger1 = numhelper(21510)<10
persistent = 4
name = "Debris"
stateno = 21510;1310
id = 21510;1310
pos = 0,0
ownpal = 0
ignorehitpause = 1

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1310, VelSet]
type = velset
trigger1 = 1
x = 1.0+1.0*(var(10)>=3)

[State 1310, Wind Trajectory Alter]
type = veladd
trigger1 = root,numhelper(31000)
;trigger1 = var(0)=0
;trigger1 = (var(0):=1)||1
x = 0.5*(helper(31000),fvar(0))*ifelse(facing=(helper(31000),facing),1,-1)

[State 21501, Explod]
Type = Explod
trigger1 = p2dist x = [-40,40]
Anim = 21500
ID = 21500
Pos = 0,10
Scale = 0.75,0.75
SprPriority = 5
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0

[State 21501, PSND]
type = playsnd
trigger1 = p2dist x = [-40,40]
persistent = 0
value = 1500,11
channel = 3

[State 21501, CS]
type = changestate
trigger1 = p2dist x = [-40,40]
value = 21502

[State 21501, Zeeky]
type = destroyself
trigger1 = frontedgedist < -20
trigger2 = var(30)>=60
trigger3 = root,stateno = 1500
trigger3 = root,time<=1
trigger4 = !root,alive
trigger5 = root,movetype=H && (root,stateno != [120,155])

[State 21501, Destroyself]
type = varadd
trigger1 = frontedgedist < 0
var(30) = 1

;--------------------------
; 214 Cobalt Proj
[Statedef 21502]
type = A
movetype = A
physics = N
anim = 21510+1*(prevstateno=21502)
sprpriority = 5
movehitpersist = 1

[State 21502, STS]
type = statetypeset
trigger1 = prevstateno = 21502
movetype = I

[State 21510, VS]
type = velset
trigger1 = time = 0
trigger1 = prevstateno = 21501
x = 3
y = -8

[State 21502, Grav]
type = veladd
trigger1 = time
y = 0.5

[State 1210, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1420, NHB]
type = nothitby
trigger1 = prevstateno != 21502
value = ,AA,AT
ignorehitpause = 1
[State 1420, NHB]
type = nothitby
trigger1 = prevstateno = 21502
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21502
time = -1
;ignorehitpause = 
;persistent = 

[State Movehitoner (From None's Beavis)]
type = VarSet
trigger1 = numenemy
var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(7*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State 1211, HitDef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(7*ln(2)) + 0.5))
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Hard
air.animtype = Back
priority = 4,Hit
damage = ceil(60*root,fvar(11)),12
pausetime = 0,10
getpower = 60,60
givepower = 30,30
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,-15
hitsound = S1,2
guardsound = S2,0
ground.type = High
ground.slidetime = 14
guard.slidetime = 11
ground.hittime = 14
guard.hittime = 11
air.hittime = 14
yaccel = 0.5
ground.velocity = -1.0,cond(var(10)=2,-7.5,0.0)
guard.velocity = -1.0
air.velocity = -1.0,-7.5
airguard.velocity = -1.0,-7.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = cond(var(10)=2,1,0)
air.fall = 1
fall.recover = 1
fall.recovertime = 120
id = 123
;NoChainID = ifelse(((root,var(42))&floor(exp(0*ln(2)) + 0.5)),123,1234) ;Use this

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit
fvar(10) = (root,fvar(10))*0.85*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

;-------FORCE GROUND RECOVERY-------
[State -2, P2 Safe Fall]
type = targetstate
triggerall = numtarget=1 ;Just to prevent Simul mode shenanigans
triggerall = target,pos y>=-20 && target,vel y>0
triggerall = target,alive && target,hitfall && target,gethitvar(fall.recover)
triggerall = target,stateno=5030 || target,stateno=5035 || target,stateno=5050 || target,stateno=5071
trigger1 = target,AILevel <= 0
trigger1 = target,command="recovery"
trigger2 = target,AILevel > 0
trigger2 = random%100 <= 10*ceil((target,AILevel)*(target,AILevel)/64.0)
value = 5205
ignorehitpause = 1

[State 1659, ChangeState]
Type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
Value = 21503

;--------------------------
; 214 Cobalt Proj
[Statedef 21503]
type = A
movetype = I
physics = N
anim = 1998
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 21503, PS]
type = posset
trigger1 = time = 0
y = 0

[State 21501, Explod]
Type = Explod
trigger1 = time = 0
Anim = 21500
ID = 21500
Pos = 0,10
Scale = 0.5,0.5
SprPriority = 5
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0

[State 21503, Zeeky]
type = changestate
trigger1 = time >= 5
value = 999

;--------------------------
; 214 Cobalt Debris
[Statedef 21510]
type = A
movetype = I
physics = N
juggle = 0
velset = 0,0
anim = 21501+(random%2)
sprpriority = 5

[State 21510, VS]
type = null
triggerall = time = 0
trigger1 = (var(0):=30+floor(41.0*random/1000.0))||1
trigger1 = (var(1):=10+floor(6.0*random/1000.0))||1
trigger1 = (var(2):=0+floor(360.0*random/1000.0))||1

[State 21510, VA]
type = varadd
trigger1 = time
var(2) = 3

[State 21510, VS]
type = velset
trigger1 = time = 0
x = var(1)*0.1*(IfElse((Random%2=1),-1,1))
y = -(var(0))*0.1

[State 21510, Grav]
type = VelAdd
Trigger1 = 1
y = 0.5

[State 2517, AngleDraw]
type = AngleDraw
trigger1 = 1
value = Var(2)
scale = 0.35,0.35

[State 21510, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21510, Trans]
type = trans
trigger1 = time >= 10
trans = addalpha
alpha = 256-floor(256.0*(time-10)/20.0),floor(256.0*(time-10)/20.0)
ignorehitpause = 1

[State 21510, Zeeky]
type = destroyself
trigger1 = animtime = 0

;---------------------------------------------------------------------------
; 421xyz Suwako Trap
[Statedef 1600]
type = S
movetype = A
physics = S
ctrl = 0
anim = 1400
poweradd = 0
sprpriority = 1
facep2 = 1

[State 1200, PSND]
type = playsnd
trigger1 = animelemtime(6)=0
value = 1400,10
channel = 1

[State 1300, Bomb Toss]
type = Helper
trigger1 = animelemtime(5)=0
trigger1 = (fvar(17):=-1.0)||1 ;Variable off switch
trigger1 = (fvar(18):=(200.0/36.0))||1 ;Add 33.33% Suwako gauge per second during recharge (3 second recharge)
helpertype = normal ;player
name = "Suwako"
ID = 21600
stateno = 21600
pos = 51+102*(var(10)=2)+204*(var(10)>=3),-25
postype = p1
facing = 1
ownpal = 1

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(7)=0
movetype = I
ignorehitpause = 1

[State 1300, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 421xyz Suwako Trap
[Statedef 1605]
type = S
movetype = A
physics = S
ctrl = 0
anim = 1400
poweradd = 0
sprpriority = 1
facep2 = 1

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = animelemtime(7)=0
movetype = I
ignorehitpause = 1

[State 1300, CS]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;-----------------------
;Suwako Trap
[Statedef 21600]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0,-2
anim = 21600
sprpriority = 5

[State 21505, AD]
type = AngleDraw
trigger1 = time <= 9
scale = 0.1*time,2-0.1*time
ignorehitpause = 1

[State fuck]
type = Trans
trigger1 = Time<=10
trans = addalpha
alpha = ceil(256*(Time/10.0)),ceil(256*(1-Time/10.0))
ignorehitpause=1

[State FUCK]
type = VelAdd
trigger1 = Time>=10
y = .4

[State Shove it up your azz]
type = VarSet
trigger1 = time = 0
var(10) = (root,var(10))

[State Ass]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause=1

[State lol he said fuck]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= -(vel y)
value = 21601
ctrl = 0

[State 21601, Changestate]
type = ChangeState
trigger1 = root,movetype=H && (root,stateno != [120,155])
trigger2 = !root,alive
value = 21605

;----------------------
; Suwako Trap
[Statedef 21601]
type = S
movetype = I
physics = N
ctrl = 0
anim = 21601
velset = 0,0
sprpriority = 5 

[State 1500, PlaySnd]
type = PlaySnd
trigger1 = time=0
value = 1600,10

[State To the ground!]
type = PosSet
trigger1 = Time = 0
y = 0

[State Ass]
type = AssertSpecial
trigger1 = Animelemtime(8)>=1
flag = invisible
ignorehitpause=1
[State Ass]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause=1

[State 1511, Helper]
type = helper
trigger1 = animelemtime(8)=1
helpertype = normal
name = "Bluestar"
id = 21610
stateno = 21610
pos = 0,0
postype = p1
ownpal = 1
facing = 1
size.xscale = 1.0
size.yscale = 0.20
[State 1511, Helper]
type = helper
trigger1 = animelemtime(8)=1
helpertype = normal
name = "Greenstar"
id = 21611
stateno = 21610
pos = 0,0
postype = p1
ownpal = 1
facing = 1
size.xscale = 1.0
size.yscale = 0.20

[State 21601, You just activated my trap card!]
type = ChangeState
triggerall = animelemtime(8)>=0
trigger1 = Animtime = 0
trigger2 = root,stateno = 1605
trigger3 = p2dist X = [-40,40]
value = 21602
ctrl = 0

[State 21601, Varset]
type = parentvarset
triggerall = animelemtime(8)>=0
trigger1 = root,movetype=H && (root,stateno != [120,155])
trigger2 = !root,alive
fvar(17) = 0
ignorehitpause = 1
persistent = 0

[State 21601, Changestate]
type = ChangeState
triggerall = animelemtime(8)>=0
trigger1 = root,movetype=H && (root,stateno != [120,155])
trigger2 = !root,alive
value = 999

;--------------------
;Suwako Jump
[Statedef 21602]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0,0
anim = 21602
poweradd=30
sprpriority = 1

[State 1512, CS]
type = changestate
trigger1 = 1
value = 21603

;--------------------
;Suwako Jump
[Statedef 21603]
type = A
movetype = A
physics = N
ctrl = 0
sprpriority = 3
movehitpersist = 1

[State 1513, NHB]
type = nothitby
trigger1 = 1
value = ,AA,AT
ignorehitpause = 1

[State 1513, PSND]
type = playsnd
trigger1 = animelemtime(2)=0
value = 1500,11

[State 1513, Debris]
type = helper
trigger1 = animelemtime(6)=0
trigger1 = (fvar(0):=1.0+((random%200)/200.0))||1
helpertype = normal
name = "Debris"
id = 21510
stateno = 21510
pos = 0,0
postype = p1
ownpal = 0
facing = 1
size.xscale = fvar(0)
size.yscale = fvar(0)

[State 1513, Debris]
type = helper
trigger1 = animelemtime(6)=0
trigger1 = (fvar(0):=1.0+((random%200)/200.0))||1
helpertype = normal
name = "Debris"
id = 21510
stateno = 21510
pos = 0,0
postype = p1
ownpal = 0
facing = 1
size.xscale = fvar(0)
size.yscale = fvar(0)

[State 1513, Debris]
type = helper
trigger1 = animelemtime(6)=0
trigger1 = (fvar(0):=1.0+((random%200)/200.0))||1
helpertype = normal
name = "Debris"
id = 21510
stateno = 21510
pos = 0,0
postype = p1
ownpal = 0
facing = 1
size.xscale = fvar(0)
size.yscale = fvar(0)

[State 1513, Debris]
type = helper
trigger1 = animelemtime(6)=0
trigger1 = (fvar(0):=1.0+((random%200)/200.0))||1
helpertype = normal
name = "Debris"
id = 21510
stateno = 21510
pos = 0,0
postype = p1
ownpal = 0
facing = 1
size.xscale = fvar(0)
size.yscale = fvar(0)

[State 0, HitOverride]
type = HitOverride
trigger1 = time = 0 
attr = SCA,AA,AP
slot = 0
stateno = 21603
time = -1
;ignorehitpause = 
;persistent = 

[State COX]
type = VelAdd
trigger1 = anim=21603 || (anim=21602 && animelemtime(6)>0)
y = .4

[State COX]
type = Velset
trigger1 = animelem=6 && anim=21602
y = -10

[State Peak down]
type = ChangeAnim
triggerall = anim=21602
trigger1 = animtime = 0
trigger2 = vel y > 0
value = anim+1

;[State 200, Damage Proration]
;type = parentvarset
;trigger1 = Movehit=1
;fvar(10) = (root,fvar(10))*0.96
;ignorehitpause = 1

[State Shit so many normals already?]
type = parentVarSet
trigger1 = var(31) = [1,2]
trigger1 = numtarget
trigger1 = (target,statetype = A) || (target,statetype = L)
var(34) = (root,var(34)) | floor(exp(8*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

;[State Movehitoner (From None's Beavis)]
;type = VarSet
;trigger1 = numenemy
;var(31) = ifelse(movehit=1&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
;ignorehitpause = 1

[State 21603, Hitdef]
type = HitDef
triggerall = !((root,var(34))&floor(exp(8*ln(2)) + 0.5))||var(41)
trigger1 = var(0);=0
trigger1 = !movecontact && !movereversed
attr = A,SP
hitflag = MAF
guardflag = MA
animtype = Up
priority = 4,Hit
damage = ceil(42*(root,fvar(11)/cond(root,var(57)=4,(root,fvar(30)),1))),8
pausetime = 4,4
sparkno = s8010+(random%2)
guard.sparkno = s8030
sparkxy = -10,-45
hitsound = S1,1
guardsound = S2,0
ground.type = High
ground.slidetime = 24
guard.slidetime = 21
ground.hittime = 24
guard.hittime = 21
air.hittime = 24
yaccel = 0.5
ground.velocity = 0,-9.5
guard.velocity = -5
air.velocity = 0,-9.5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
down.cornerpush.veloff = 0
guard.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0
fall = 1
fall.recover = 0
getpower = 30,30
givepower = 15,15
ID = 1600;123
;NoChainID = ifelse(((root,var(41))&floor(exp(9*ln(2)) + 0.5)),ifelse(var(41)<1,123,1234),1234) ;Use this

[State 220, First Combo Hit]
type = parentvarset
triggerall = numtarget(1600)
trigger1 = target(1600),gethitvar(hitcount)=1
trigger1 = root,var(57)=0
var(57) = 4;Change index
ignorehitpause = 1
persistent = 0

[State 1210, VS];Set flag if move hits once. If it does, ignore the juggle flag for the remaining 2 hits
type = varset
trigger1 = movecontact
ignorehitpause = 1
persistent = 0
var(41) = 1

[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit;=1
fvar(10) = (root,fvar(10))*0.947*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit && var(40)>0;=1
fvar(10) = (root,fvar(10))*0.947*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0
[State 200, Damage Proration]
type = parentvarset
trigger1 = Movehit && var(40)>1;=1
fvar(10) = (root,fvar(10))*0.947*cond(root,fvar(10)>=1.0,(root,fvar(30)),1.0)
ignorehitpause = 1
persistent = 0

[State 1210, VA]
type = movehitreset
trigger1 = var(40)<2
trigger1 = movecontact=4||movereversed=4
trigger1 = (var(40):=var(40)+1)

[State Ded]
type = Statetypeset
trigger1 = anim = 21603
trigger2 = var(40)>=3
movetype = I

[State Ass]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause=1

[State ass]
type = varadd
trigger1 = anim = 21603
var(17) = 1

[State fuck]
type = Trans
trigger1 = Anim=21603
trans = addalpha
alpha = ceil(256*(1-var(17)/30.0)),ceil(256*(var(17)/30.0))
ignorehitpause=1

[State FUCK YOU ASSHOLE]
type = changestate
trigger1 = Anim=21603 && var(17) >= 30
value = 999

[State 1513, End]
type = changestate
trigger1 = anim = 21603
value = 21604

[State 1513, Timer Increment]
type = varadd
trigger1 = 1
var(0) = 1

;--------------------
;Suwako Disappear

[State AR, other goddess refills on hit]
type = RootVarAdd
trigger1 = movehit && root, fvar(15) >= 0
fvar(15) = 250.0
persistent = 0
ignorehitpause = 1

[Statedef 21604]
type = A
movetype = I
physics = N
ctrl = 0
sprpriority = 5
movehitpersist = 1

[State 1513, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State COX]
type = VelAdd
trigger1 = time
y = .15

[State Ass]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause=1

[State fuck]
type = Trans
trigger1 = time >= 13
trans = addalpha
alpha = 256-floor(256.0*(time-12)/16.0),floor(256.0*(time-12)/16.0)
ignorehitpause=1

[State 21604, Variable on swtch]
type = parentvarset
trigger1 = time = 27
fvar(17) = 0

[State FUCK YOU ASSHOLE]
type = changestate
trigger1 = time >= 28
value = 999

;-----------------------
;Suwako Disappear (Early)
[Statedef 21605]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0,0
sprpriority = 5
movehitpersist = 1

[State 21501, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 21501, NHB]
type = nothitby
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State 24501, AD]
type = AngleDraw
trigger1 = time <= 16
scale = 1-0.05*time,1+0.1*time
ignorehitpause = 1

[State 24501, Trans]
type = Trans
trigger1 = time <= 16
trans = addalpha
alpha = 256-floor(256.0*time/16.0),floor(256.0*time/16.0)
ignorehitpause = 1

[State 21605, Variable On Switch]
type = parentvarset
trigger1 = time = 15
fvar(17) = 0

[State 21502, Changestate]
type = changestate
trigger1 = time >= 16
value = 999

;-----------------------
; Suwako Star
[Statedef 21610]
type = A
movetype = I
physics = N
anim = 21610+1*ishelper(21611)
velset = 0,0
sprpriority = -1-1*ishelper(21611)

[State 0, VarAdd]
type = VarAdd
trigger1 = Time
v = 0
value = 1

[State 0, PalFX]
type = PalFX
trigger1 = !ishelper(21611)
time = 2
add = 0,0,0
mul = Ceil(256*Abs(Sin(Var(0)*pi/45.0))),Ceil(256*Abs(Sin(Var(0)*pi/45.0))),256-Ceil(256*Abs(Sin(Var(0)*pi/45.0)))
color = 0;256

[State 0, PalFX]
type = PalFX
trigger1 = ishelper(21611)
time = 2
add = 0,0,0
mul = 0+Ceil(256*Abs(Sin(Var(0)*pi/45.0))),256-Ceil(256*Abs(Sin(Var(0)*pi/45.0))),0+Ceil(256*Abs(Sin(Var(0)*pi/45.0)))
color = 0;256

[State 1515, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1515, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256,256
ignorehitpause = 1

[State 1515, Zeeky]
type = changestate;destroyself
trigger1 = parent,stateno != 21601
value = 21611

;-----------------------
; Suwako Star
[Statedef 21611]
type = A
movetype = I
physics = N
velset = 0,0
sprpriority = -1

[State 0, VarAdd]
type = VarAdd
trigger1 = 1
v = 0
value = 1

[State 0, PalFX]
type = PalFX
trigger1 = !ishelper(21611)
time = 2
add = 0,0,0
mul = Ceil(256*Abs(Sin(Var(0)*pi/45.0))),Ceil(256*Abs(Sin(Var(0)*pi/45.0))),256-Ceil(256*Abs(Sin(Var(0)*pi/45.0)))
color = 0;256

[State 0, PalFX]
type = PalFX
trigger1 = ishelper(21611)
time = 2
add = 0,0,0
mul = 0+Ceil(256*Abs(Sin(Var(0)*pi/45.0))),256-Ceil(256*Abs(Sin(Var(0)*pi/45.0))),0+Ceil(256*Abs(Sin(Var(0)*pi/45.0)))
color = 0;256

[State 1515, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1515, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/16.0),256
ignorehitpause = 1

[State 1515, Zeeky]
type = destroyself
trigger1 = time >= 16

;---------------------------------------------------------------------------
; Guard Cancel Counter
[Statedef 1900]
type = U
movetype = A
physics = N
velset = 0,0
;anim = 1900
poweradd = 0
ctrl = 0
sprpriority = 1
;facep2 = 1

[State 2000, NotHitBy]
type = NotHitBy
trigger1 = time=0
value = SCA,AA,AP,AT
time = 30
;ignorehitpause = 
;persistent = 

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_FX"
id = 21900;1999
stateno = 21900;1999
pos = 0,-50
postype = p1
ownpal = 1
facing = 1
pausemovetime = 40
supermovetime = 40

[state 1010, Za Warudo!]
type = SuperPause
trigger1 = time = 0
time = 20;0
anim = -1
sound = S4,3
p2defmul = 1
poweradd = -1000
unhittable = 1
movetime = 20;30
darken = 0

[State 1900, CS]
type = changestate
trigger1 = time>=20
trigger1 = (var(10):=1)||1
value = 1300

;-----------------------
; Guard Cancel Use Effect
[Statedef 21900]
anim = 1999
velset = 0,0
sprpriority = 3

[State 1112, NoShadow]
type = AssertSpecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 1999, Angleset]
type = angleadd
trigger1 = 1
value = -10

[State 1999, Varadd]
type = varadd
trigger1 = time <= 20
var(0) = 1

[State 1999, Angledraw]
type = angledraw
trigger1 = 1
scale = 0.5+0.15*var(0),0.5+0.15*var(0)

[State 700, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-ifelse(time<30,0,floor(256.0*(time-30)/40.0)),256

[State 700, Zeeky]
type = destroyself
trigger1 = time >= 70