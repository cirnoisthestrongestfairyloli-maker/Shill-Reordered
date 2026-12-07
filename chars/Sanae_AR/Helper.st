;================================
; Helper States
;================================

;---------------------------------------------------------------------------
; Universal Projectile Destruction
[Statedef 999]
type = A
physics = N
movetype = I
anim = 1998 ;Your blank animation
velset = 0,0
ctrl = 0
movehitpersist = 1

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

[State 1112, nothitby]
type = nothitby
trigger1 = ishelper
time = 1
value = SCA
ignorehitpause = 1

[State 1112, Noshadow]
type = assertspecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 1112, End]
type = destroyself
triggerall = ishelper
trigger1 = !numtarget
trigger2 = numtarget
trigger2 = target,time <= 1 && !(target,hitshakeover)
ignorehitpause = 1

;-----------------------
; Spellcard Use Effect
[Statedef 20000]
anim = 1999
velset = 0,0
sprpriority = 3

[State 20000, Noshadow]
type = assertspecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 2000, Spellcard Effect]
type = helper
trigger1 = time = 0
helpertype = normal
name = "Spellcard_Name"
id = 1998
stateno = 20001
pos = 0,-floor(pos y)
postype = left
ownpal = 1
facing = 1
pausemovetime = 9999999
supermovetime = 9999999

[State 4000, Superportrait]
type = explod
triggerall = time = 0
trigger1 = root,stateno = 4000
trigger2 = root,stateno = 4100
id = 4000
removetime = 60;40
;scale = 0.5,0.5
anim = 3998
pos = floor(const240p(gamewidth/2.0))+16,floor(const240p(gameheight/2.0))-38;50
postype = back
bindtime = -1
ownpal = 1
sprpriority = -2
scale = const240p(0.5*0.8),const240p(0.5*0.8)
removeongethit = 1
ignorehitpause = 1
pausemovetime = 60
supermovetime = 60

[State 4000, MEX]
type = modifyexplod
trigger1 = numexplod(4000) = 1
trigger1 = time >= 30
id = 4000
scale = const240p(0.8*(0.5+(0.25*(time-30)))),const240p(0.8*(0.5+(0.25*(time-30))))
trans = addalpha
alpha = 256-floor(256.0*(time-30)/30.0),0+floor(256.0*(time-30)/30.0)

[State 1999, CA]
type = changeanim
trigger1 = time = 0
value = ifelse(ishelper(2999),2999,ifelse(ishelper(3999),3999,1999))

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

;-----------------------
; Spellcard Name Effect
[Statedef 20001]
velset = 0,0
anim = 1998

[State Screen Scretch?]
type = VarSet
trigger1 = 1
fvar(0) = Gamewidth/320.0
[State friction coefficient (for text scaling and vertical movement) (0 to 1)]
type = VarSet
trigger1 = 1
fvar(1) = 0.75
[State friction coefficient 2 (for text horizontal movement) (0 to 1)]
type = VarSet
trigger1 = 1
fvar(2) = 0.75
[State friction coefficient 3 (for text final vertical movement) (0 to 1)]
type = VarSet
trigger1 = 1
fvar(3) = 0.85

[State 10000, Explod]
type = Explod
trigger1 = Time = 0
pos = 0,0
Anim = 20015+ifelse(teamside=1,0,1)
postype = left
ownpal = 1
bindtime = -1
removetime = -1
pausemovetime = -1
supermove = 1
ontop = 1
ID = 20011
[State 10000, Explod]
type = Explod
trigger1 = Time = 0
Anim = 2090+ifelse(teamside=1,0,1)+100*(root,stateno=2100)+2000*(root,stateno=[4000,4001])+2100*(root,stateno=[4100,4101])
pos = 0,0
postype = left
ownpal = 1
bindtime = -1
removetime = -1
pausemovetime = -1
supermove = 1
ontop = 1
ID = 20010

[State Zoom Out]
type = ModifyExplod
trigger1 = Time<=60
ID = 20010
pos = ifelse(teamside=2,0,floor(Gamewidth/1.0))-floor((1-fvar(2)**(time))*310*fvar(0)*ifelse(teamside=2,-1,1)),250-floor((1-fvar(1)**(time))*85)
postype = left
facing = 1
bindtime = -1
scale = .25+8.75*(fvar(1)**(time)),.25+8.75*(fvar(1)**(time))

[State Zoom Out]
type = ModifyExplod
trigger1 = Time>60 && time < 125
ID = 20010
pos = ifelse(teamside=2,0,floor(Gamewidth/1.0))-floor((1-fvar(2)**(time))*310*fvar(0)*ifelse(teamside=2,-1,1)),250-floor((1-fvar(1)**(time))*85)-floor((1-fvar(3)**(time-60))*120)
postype = left
facing = 1
bindtime = -1
scale = .25+8.75*(fvar(1)**(time)),.25+8.75*(fvar(1)**(time))

[State Zoom Out]
type = ModifyExplod
trigger1 = Time<=60
ID = 20011
pos = ifelse(teamside=2,0,floor(Gamewidth/1.0))-floor((1-fvar(2)**(time))*345*fvar(0)*ifelse(teamside=2,-1,1)),250-floor((1-fvar(1)**(time))*85)
postype = left
facing = 1
bindtime = -1
scale = 4*(.25+8.75*(fvar(1)**(time))),4*(.25+8.75*(fvar(1)**(time)))

[State Zoom Out]
type = ModifyExplod
trigger1 = Time>60 && time < 125
ID = 20011
pos = ifelse(teamside=2,0,floor(Gamewidth/1.0))-floor((1-fvar(2)**(time))*345*fvar(0)*ifelse(teamside=2,-1,1)),250-floor((1-fvar(1)**(time))*85)-floor((1-fvar(3)**(time-60))*120)
postype = left
facing = 1
bindtime = -1
scale = 4*(.25+8.75*(fvar(1)**(time))),4*(.25+8.75*(fvar(1)**(time)))

[State Sas]
type = VarAdd
trigger1 = var(0)>=1
var(0) = 1

[State Sas]
type = VarSet
triggerall = var(0)<=0
trigger1 = root,stateno != 2000 ;Charm of Commerce
trigger1 = root,stateno != 2100 ;Forgotten Ritual
trigger1 = root,stateno != 4000 ;Supernova Storm
trigger1 = root,stateno != [4100,4102] ;Moses' Miracle
var(0) = 1

[State Zoom Out]
type = ModifyExplod
trigger1 = var(0)>0
ID = 20010
trans = addalpha
alpha = ceil(256*(1-var(0)/30.0)),ceil(256*(var(0)/30.0))
[State Zoom Out]
type = ModifyExplod
trigger1 = var(0)>0
ID = 20011
trans = addalpha
alpha = ceil(256*(1-var(0)/30.0)),256
[State ass]
type = RemoveExplod
trigger1 = var(0)>=30
id = 20010
[State ass]
type = RemoveExplod
trigger1 = var(0)>=30
id = 20011
[State thend]
type = DestroySelf
trigger1 = var(0)>=30

;-----------------------
; Palette Selector
; The following state utilizes pieces of code from Flawless's X-Costume selector
; with modifications by RicePigeon.
[Statedef 20002]
velset = 0,0
anim = 20002
sprpriority = 8

[State 20002, REX]
type = removeexplod
trigger1 = 1
id = 20020
ignorehitpause = 1

[State 20002, VS]
type = varset
trigger1 = time = 0
var(10) = 1+(random%2*(root,AILevel>0))

[State 20002, AD]
type = angledraw
trigger1 = 1
scale = 0.25,0.25
ignorehitpause = 1

[State 20002, VS]
type = varset
trigger1 = time = 0
var(5) = 15 ;MAXIMUM # OF PALETTES

[State 12345, PosSet]
type = PosSet
trigger1 =!time 
x = floor(root,pos x);root,facing*-90
y = floor(root,pos y)-25
ignorehitpause = 1

[State 12345, AS]
type=assertspecial
trigger1=1
flag=intro
flag2=noshadow
flag3=nobardisplay

[State 12345, Reset]
type=varset
trigger1=!time
var(0)=200

[State 12345, Pal]
type=varset
trigger1=!time
var(1)=root,palno

[State 12345, Varset]
type=varset
trigger1=var(1)<1||var(1)>var(5) ; last palette
var(1)=1+(var(1)<1)*(var(5)-1) ; subtract -1 from your last palette

[State 12345, Varset]
type=varset
trigger1=var(10)<1||var(10)>2 ; last palette
var(10)=1+(var(1)<1) ; subtract -1 from your last palette

[State 12345, PlaySnd]
type = PlaySnd
trigger1 =fvar(39)=2 
value = S12345,0
volumescale = 100
channel = 20

[State 12345, PlaySnd]
type = PlaySnd
triggerall=ishelper(20002)
trigger1=root,command="a"||root,command="b"||root,command="c"||root,command="x"||root,command="y"||root,command="z"||root,command="start"||(roundstate=2&&roundno!=-1)
trigger2=root,AILevel
trigger2=time>=60
value = S20002,1
volumescale = 100
channel = 20
persistent =0 

[State 12345, Countdown]
type = VarAdd
trigger1 =1 
var(0)=-1

[State 12345, Countdown]
type = VarAdd
trigger1=!var(2)&&var(0)<150
trigger1=root,command="up"||root,command="down"||root,command="back"||root,command="fwd"
var(0)=25

[State 12345, Countdown]
type = VarAdd
trigger1=!var(2)&&var(0)<150
trigger1=var(20)>30||var(21)>30||var(22)>30||var(23)>30
var(0)=25
persistent=5

[State 12345, PlaySnd]
type = PlaySnd
triggerall=ishelper(20002) && !var(2)
trigger1=root,command="up"||root,command="down"||root,command="back"||root,command="fwd"
value = S20002,0
volumescale = 100
channel = 20
;persistent =0

[State 12345, PlaySnd]
type = PlaySnd
triggerall=ishelper(20002) && !var(2)
trigger1=var(20)>30||var(21)>30||var(22)>30||var(23)>30
value = S20002,0
volumescale = 100
channel = 20
persistent=5

[State 12345, Varadd]
type=varadd
trigger1=!var(2)
trigger1=root,command="back"||root,command="fwd"
var(1)=1-(root,command="back"&&facing=1||root,command="fwd"&&facing=-1)*2

[State 12345, Varadd]
type=varadd
trigger1=!var(2)
trigger1=var(20)>30||var(21)>30
var(1)=1-(var(20)>30&&facing=1||var(21)>30&&facing=-1)*2
persistent = 5

[State 12345, Varadd]
type=varadd
trigger1=!var(2)
trigger1=root,command="up"||root,command="down"
var(10)=1

[State 12345, Varadd]
type=varadd
trigger1=!var(2)
trigger1=(var(22)>30)||(var(23)>30)
var(10)=1
persistent = 5

[State 12345, Varadd]
type=varadd
trigger1=(root,command="up"||root,command="down"||root,command="back"||root,command="fwd")&&!fvar(39)||fvar(39)
var(2)=1

[State 12345, Varadd]
type=varadd
trigger1=(var(20)>30||var(21)>30||var(22)>30||var(23)>30)&&!fvar(39)||fvar(39)
var(2)=1
persistent=5

[State 12345, Varset]
type=varset
trigger1=!time||var(2)>=1;6;17
var(2)=0

[State 12345, Varset]
type=varadd
trigger1=root,command="holdback"
var(20)=1
[State 12345, Varset]
type=varadd
trigger1=root,command="holdfwd"
var(21)=1
[State 12345, Varset]
type=varadd
trigger1=root,command="holdup"
var(22)=1
[State 12345, Varset]
type=varadd
trigger1=root,command="holddown"
var(23)=1

[State 12345, Varset]
type=varset
trigger1=root,command!="holdback"
var(20)=0
[State 12345, Varset]
type=varset
trigger1=root,command!="holdfwd"
var(21)=0
[State 12345, Varset]
type=varset
trigger1=root,command!="holdup"
var(22)=0
[State 12345, Varset]
type=varset
trigger1=root,command!="holddown"
var(23)=0

[State 181, EXPLOD]
type = explod
trigger1 = 1
anim = 20009+var(10)
removetime = 24
id = 20020
postype = left;p1
pos = 15+floor(gamewidth-30)*(teamside!=1),floor(screenpos y);+30
;pos = -50,-90
scale = 0.5*0.667,0.5*0.667
ownpal = 0
sprpriority = 5
removeongethit = 1
ignorehitpause = 0

[State 181, EXPLOD]
type = explod
trigger1 = 1
anim = 20020+ifelse(teamside=1,0,1)
removetime = 24;1
id = 20020
;postype = p1
;pos = 0,-100
postype = left;p1
pos = 3+floor(gamewidth-6)*(teamside!=1),floor(screenpos y)+25
scale = 0.2,0.2
ownpal = 0
trans = addalpha
alpha = 256-128*(var(10)=2),0
sprpriority = 5
removeongethit = 1
ignorehitpause = 0

[State 181, EXPLOD]
type = explod
trigger1 = 1
anim = 20022+ifelse(teamside=1,0,1)
removetime = 24
id = 20020
;postype = p1
;pos = 0,-100
postype = left;p1
pos = 3+floor(gamewidth-6)*(teamside!=1),floor(screenpos y)+35
scale = 0.2,0.2
ownpal = 0
trans = addalpha
alpha = 256-128*(var(10)=1),0
sprpriority = 5
removeongethit = 1
ignorehitpause = 0

[State 181, EXPLOD]
type = explod
triggerall=ishelper(20002)
trigger1=root,command="a"||root,command="b"||root,command="c"||root,command="x"||root,command="y"||root,command="z"||root,command="start"||(roundstate=2&&roundno!=-1)
trigger2=root,AILevel
trigger2=time>=60
persistent = 0
anim = 20003
removetime = 24
postype = p1
;space = stage ;;MUGEN 1.1 ONLY
pos = 0,0
scale = 0.25,0.25
;pos = pos x + camerapos x + 25*facing,pos y - 75 ;;MUGEN 1.1 ONLY
;facing = facing ;;MUGEN 1.1 ONLY
ownpal = 0
sprpriority = 5
;bindid = playerid ;;MUGEN 1.1 ONLY
removeongethit = 1
ignorehitpause = 0

[State 12345, End]
type=changestate;destroyself
triggerall=ishelper(20002)
trigger1=root,command="a"||root,command="b"||root,command="c"||root,command="x"||root,command="y"||root,command="z"||root,command="start"||(roundstate=2&&roundno!=-1)
trigger2=root,AILevel
trigger2=time>=60
value = 20003

;-----------------------
; Palette Selector End
[Statedef 20003]
velset = 0,0
anim = 1998
sprpriority = 8

[State 20003, Zeeky]
type = destroyself
trigger1 = time>=30

;-----------------------
; Dash FX
[Statedef 10100]
physics = N
velset = 0,0
anim = 10100
sprpriority = 5

[State 10100, Noshadow]
type = assertspecial
trigger1 = ishelper
flag = noshadow
ignorehitpause = 1

[State 700, T]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256-floor(256.0*time/10.0),256

[State 700, AD]
type = angledraw
trigger1 = 1
scale = 0.7+(0.1*time),0.7+(0.1*time)

[State 700, Zeeky]
type = destroyself
trigger1 = time >= 10

;-----------------------
; Darkness Effect
[Statedef 701]
anim = 1998
velset = 0,0

[State 701, BGPFX]
type = bgpalfx
trigger1 = time < 32
time = 1
mul = 256-(6*time),256-(6*time),256-(6*time)

[State 701, BGPFX]
type = bgpalfx
trigger1 = time >= 32
time = 1
mul = 64,64,64

[state 701, CS]
type = changestate
trigger1 = root,stateno != [2000,2199]
trigger1 = root,stateno != [4000,4199]
trigger2 = root,stateno = 2001
value = 702

;-----------------------
; Darkness Effect - Fade back in
[Statedef 702]
anim = 1998+0*(var(0):=192)
velset = 0,0

[state 701, VS]
type = null
trigger1 = var(0)>0
trigger1 = var(0):=var(0)-(6*time)

[state 701, CS]
type = destroyself
trigger1 = var(0)<=0

[State 701, BGPFX]
type = bgpalfx
trigger1 = var(0)>0
time = 1
mul = 256-var(0),256-var(0),256-var(0)

;--------------------------
; Kanako / Suwako Gauge Helper
[Statedef 30000]
type = S
movetype = I
physics = N
anim = 1998

[State 21000, VS]
type = varset
trigger1 = var(51)!=(root,var(51))
var(51)=root,var(51)

;Kanako Gauge Handling
;See Kanako Helper in State 215 for example on how to use
[State -2, VS]
type = parentvarset
trigger1 = root,fvar(15)>1000.0
fvar(15)=1000.0
ignorehitpause = 1

[State -2, VA]
type = parentvaradd
trigger1 = root,fvar(15)<1000.0 && root,fvar(15)>=0
fvar(15) = root,fvar(16)
ignorehitpause = 1

;Suwako Gauge Handling
[State -2, VS]
type = parentvarset
trigger1 = root,fvar(17)>1000.0
fvar(17)=1000.0
ignorehitpause = 1

[State -2, VA]
type = parentvaradd
trigger1 = root,fvar(17)<1000.0 && root,fvar(17)>=0
fvar(17) = root,fvar(18)
ignorehitpause = 1

;Wind Gauge Handling
[State -2, VS]
type = parentvarset
trigger1 = root,fvar(19)>1000.0
fvar(19)=1000.0
ignorehitpause = 1

[State -2, VA]
type = parentvaradd
trigger1 = root,fvar(19)<1000.0
trigger1 = root,statetype != A
fvar(19) = ifelse(root,fvar(21)<0.0,0.0,(root,fvar(20))*ifelse((root,fvar(19))>=500.0,1.0,ifelse((root,fvar(19))>=250.0,0.75,0.5)))
ignorehitpause = 1

[State -2, VA]
type = parentvaradd
trigger1 = root,fvar(21)<0.0
fvar(21) = 1.0
ignorehitpause = 1

[State Kanako]
type = VarSet
trigger1 = Time = 0
fvar(15) = root,fvar(15)
[State Suwako]
type = VarSet
trigger1 = Time = 0
fvar(17) = root,fvar(17)
[State Wind]
type = VarSet
trigger1 = Time = 0
fvar(19) = root,fvar(19)

[State 21000, Explod]
type = explod
trigger1 = numexplod(30000)=0
anim = 30040
id = 30000
scale = 0.5,0.5
pos = 62*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),57
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 4
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

;==============
;Kanako Portion
;==============
[State 21000, Explod]
type = explod
trigger1 = numexplod(30010)=0
;trigger1 = root,fvar(15)>=1000.0
anim = 30010
id = 30010
scale = 0.35,0.35
pos = 80*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),79
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 21000, Explod]
type = explod
trigger1 = numexplod(30011)=0
;trigger1 = root,fvar(15)>=1000.0
anim = 30001+4*(teamside!=1)
id = 30011
scale = 0.5*0.72151,0.5
pos = 64*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),59
postype = left
facing = 1;ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1;numexplod(30012)=1
ID = 30011;2
scale = 0.5*0.72152*ifelse(root,fvar(15)<0,0.0,(root,fvar(15)/1000.0)),0.5
anim = ifelse((root,fvar(15)<1000.0),30002+4*(teamside!=1),30001+4*(teamside!=1))
pos = 64*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),59
postype = left
ignorehitpause =1

;==============
;Suwako Portion
;==============
[State 21000, Explod]
type = explod
trigger1 = numexplod(30020)=0
;trigger1 = root,fvar(15)>=1000.0
anim = 30020
id = 30020
scale = 0.35,0.35
pos = 107*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),80
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 21000, Explod]
type = explod
trigger1 = numexplod(30021)=0
;trigger1 = root,fvar(17)>=1000.0
anim = 30001+4*(teamside!=1)
id = 30021
scale = 0.5*0.72151,0.5
pos = 95*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),59
postype = left
facing = 1;ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = 1;numexplod(30022)=1
ID = 30021
scale = 0.5*0.72152*ifelse(root,fvar(17)<0,0.0,(root,fvar(17)/1000.0)),0.5
anim = ifelse((root,fvar(17)<1000.0),30002+4*(teamside!=1),30001+4*(teamside!=1))
ignorehitpause =1

;==============
;Wind Portion
;==============
[State 21000, Explod]
type = explod
triggerall = 0   ;AR: wind is on the lifebar
trigger1 = numexplod(30031)=0
;trigger1 = root,fvar(19)>=1000.0
anim = 30003
id = 30031
scale = 0.5*1.5063291,0.5
pos = 26*ifelse(teamside=1,1,-1)+ifelse(teamside=1,0,floor(gamewidth/1.0)),204+5
postype = left
facing = ifelse(teamside=1,1,-1)
vfacing = 1
bindtime = -1
removetime = -1
sprpriority = 5
ontop = 1
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(30031)=1
ID = 30031
scale = 0.5*1.5063291*ifelse(root,fvar(19)<0,0.0,(root,fvar(19)/1000.0)),0.5
ignorehitpause =1

[State 21000, REX]
type = removeexplod
trigger1 = numexplod(30032)=1
trigger1 = root,fvar(19)>=1000.0
id = 30032

;--------------------
[State Kanako]
type = VarSet
trigger1 = 1
fvar(15) = root,fvar(15)
[State Suwako]
type = VarSet
trigger1 = 1
fvar(17) = root,fvar(17)
[State Wind]
type = VarSet
trigger1 = 1
fvar(19) = root,fvar(19)

;--------------------------
; Wind Force Helper
[Statedef 31000]
type = A
movetype = I
physics = N
juggle = 0
anim = 1998
sprpriority = 5

[State 31000, VS]
type = varset
trigger1 = var(1)<=0
trigger1 = fvar(0) != 0.0
fvar(0) = 0.0

[State 31000, VS]
type = varset
trigger1 = var(1)<=0
trigger1 = fvar(1) != 0.0
fvar(1) = 0.0

[State 310, Explod]
type = explod
trigger1 = facing = 1
trigger1 = var(1)>0
trigger1 = var(5)%24=0
anim = 310+1*(var(0)=45)+2*(var(0)=90)+3*(var(0)=135)+4*(var(0)=180)+5*(var(0)=225)+6*(var(0)=270)+7*(var(0)=315)
id = 310
scale = 2.0,2.0
vel = 22.0*cos(var(0)*pi/180.0),-22.0*sin(var(0)*pi/180.0)
pos = floor(gamewidth/2.0)-floor(416.0*cos(var(0)*pi/180.0)),floor(gameheight/2.0)+floor(416*sin(var(0)*pi/180.0))
postype = left
facing = 1;root,facing
vfacing = 1
bindtime = 1
removetime = 38
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 310, Explod]
type = explod
trigger1 = facing != 1
trigger1 = var(1)>0
trigger1 = var(5)%24=0
anim = 310+3*(var(0)=45)+2*(var(0)=90)+1*(var(0)=135)+4*(var(0)=180)+7*(var(0)=225)+6*(var(0)=270)+5*(var(0)=315)
id = 310
scale = 2.0,2.0
vel = -22.0*cos(var(0)*pi/180.0),-22.0*sin(var(0)*pi/180.0)
pos = floor(gamewidth/2.0)+floor(416.0*cos(var(0)*pi/180.0)),floor(gameheight/2.0)+floor(416*sin(var(0)*pi/180.0))
postype = left
facing = 1
vfacing = 1
bindtime = 1
removetime = 38
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 31000, CS]
type = changestate
triggerall = root,alive
triggerall = root,movetype != H
triggerall = root,fvar(19)>=333.3;250.0
triggerall = root,command = "ar_x"   ;AR: X = Wind Summon
trigger1 = root,command = "holdfwd"
trigger1 = (var(0):=(0+45*(root,command="holdup")+315*(root,command="holddown")))||1
trigger2 = root,command = "holdback"
trigger2 = (var(0):=(180-45*(root,command="holdup")+45*(root,command="holddown")))||1
trigger3 = root,command = "holdup"
trigger3 = (var(0):=(90+45*(root,command="holdback")-45*(root,command="holdfwd")))||1
trigger4 = root,command = "holddown"
trigger4 = (var(0):=(270-45*(root,command="holdback")+45*(root,command="holdfwd")))||1
trigger5 = root,command != "holdfwd" && root,command != "holdback"   ;AR: no direction = up
trigger5 = root,command != "holdup" && root,command != "holddown"
trigger5 = (var(0):=90)||1
value = 31001

[State 310, Varadd]
type = varadd
trigger1 = var(1)>0
var(1) = -1

[State 310, Varadd]
type = varadd
trigger1 = var(1)>0
var(5) = 1

[State 310, Varadd]
type = varset
trigger1 = var(1)<=0 && var(5)>0
var(5) = 0

;--------------------------
; Wind Force Helper
[Statedef 31001]
type = A
movetype = I
physics = N
juggle = 0
anim = 1998
sprpriority = 5

[State 31001, T]
type = turn
trigger1 = time = 0
trigger1 = facing != (root,facing)

[State 310, Psnd]
type = playsnd
trigger1 = time = 0
value = 100,0
channel = 1
ignorehitpause = 1

[State 31001, Deplete Wind Meter]
type = parentvarset
trigger1 = time = 0
fvar(19) = (root,fvar(19))-333.3;250.0 

[State 31001, Cooldown]
type = parentvarset
trigger1 = time = 0
fvar(21) = -70.0 ;70 tick delay before gauge begins to recharge

[State 31001, Deplete Wind Meter]
type = parentvarset
trigger1 = time = 0
fvar(20) = (250.0/75.0) ;Add 18.2% Wind gauge per second during recharge (2.75 second recharge)

[State 310, Reset Timer]
type = varset
trigger1 = time = 0
var(1) = 70
ignorehitpause

[State 310, MultiVarset]
type = null
trigger1 = 1
trigger1 = (fvar(0):=2.0*cos(var(0)*pi/180.0))||1
trigger1 = (fvar(1):=-2.0*sin(var(0)*pi/180.0))||1

[State 310, Explod]
type = explod
trigger1 = facing = 1
trigger1 = var(1)>0
trigger1 = var(5)%24=0
anim = 310+1*(var(0)=45)+2*(var(0)=90)+3*(var(0)=135)+4*(var(0)=180)+5*(var(0)=225)+6*(var(0)=270)+7*(var(0)=315)
id = 310
scale = 2.0,2.0
vel = 22.0*cos(var(0)*pi/180.0),-22.0*sin(var(0)*pi/180.0)
pos = floor(gamewidth/2.0)-floor(416.0*cos(var(0)*pi/180.0)),floor(gameheight/2.0)+floor(416*sin(var(0)*pi/180.0))
postype = left
facing = 1
vfacing = 1
bindtime = 1
removetime = 38
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 310, Explod]
type = explod
trigger1 = facing != 1
trigger1 = var(1)>0
trigger1 = var(5)%24=0
anim = 310+3*(var(0)=45)+2*(var(0)=90)+1*(var(0)=135)+4*(var(0)=180)+7*(var(0)=225)+6*(var(0)=270)+5*(var(0)=315)
id = 310
scale = 2.0,2.0
vel = -22.0*cos(var(0)*pi/180.0),-22.0*sin(var(0)*pi/180.0)
pos = floor(gamewidth/2.0)+floor(416.0*cos(var(0)*pi/180.0)),floor(gameheight/2.0)+floor(416*sin(var(0)*pi/180.0))
postype = left
facing = 1
vfacing = 1
bindtime = 1
removetime = 38
sprpriority = 5
shadow = 0,0,0
ownpal = 1
removeongethit = 0

[State 31001, CS]
type = changestate
trigger1 = time >= 20
value = 31000

[State 310, Varadd]
type = varadd
trigger1 = var(1)>0
var(1) = -1

[State 310, Varadd]
type = varadd
trigger1 = var(1)>0
var(5) = 1

;-----------------------
; Guard Stars
[Statedef 123]
velset = 0,0
sprpriority = 5

[State 123, CA]
type = changeanim
trigger1 = time = 0
trigger1 = prevstateno != 124
value = ifelse(ishelper(123),123,124)

[State 124, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 123, BTP]
type = bindtoparent
trigger1 = 1
pos = 25, -50+20*(root,statetype=C)

[State 123, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 123, Zeeky]
type = destroyself
trigger1 = root,stateno = [2000,4999]

[State 123, Zeeky]
type = changestate
trigger1 = root,stateno != [120,159]
value = 124

;-----------------------
; Guard Stars - Disappear
[Statedef 124]
velset = 0,0
sprpriority = 5

[State 124, T]
type = trans
trigger1 = 1
trans = add
ignorehitpause = 1

[State 123, BTP]
type = bindtoparent
trigger1 = 1
pos = 25, -50+20*(root,statetype=C)

[State 123, ASS]
type = assertspecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 123, Zeeky]
type = changestate
trigger1 = root,stateno = [120,159]
value = 123

[State 124, PFX]
type = palfx
trigger1 = 1
time = 1
mul = 256-(32*time),256-(32*time),256-(32*time)

[State 123, Zeeky]
type = destroyself
trigger1 = root,stateno = [2000,4999]

[State 123, Zeeky]
type = destroyself
trigger1 = time >= 8

;-----------------------
; AI Tree Helper
[Statedef 20010]
velset = 0,0
anim = 1998
sprpriority = 8
; Variable Usage
; Var(0) = RNG
; Var(1) = Next state for Root to enter
; Var(2) = Cooldown until next value of Var(1) is passed to Root
; Var(3) = Maximum number of possible state options available

[State 20010, TURN]
type = turn
trigger1 = facing != root,facing
ignorehitpause = 1

[State 20010, RAND]
type = varset
trigger1 = 1
var(0) = random

[State 20010, BTR]
type = bindtoroot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

;===================
; AI TREE STARTS HERE
;===================

[State 20010, Ground Idle]
type = null
triggerall = numenemy
triggerall = root,AILevel > 0 && var(2)=0
triggerall = root,statetype != A
triggerall = root,ctrl || root,stateno = 100 || root,stateno = 105
;triggerall = !(root,inguarddist)
triggerall = (enemynear(0),statetype != A && enemynear(0),statetype != L)
triggerall = (var(3):=16)||1 ; Number of Options
trigger1 = floor(var(3)*var(0)/1000.0)=0
trigger1 = (var(1):=200+200*(random%2=0))||1
trigger1 = var(2):=11-root,AILevel
trigger2 = floor(var(3)*var(0)/1000.0)=1
trigger2 = (var(1):=210+200*(random%2=0))||1
trigger2 = var(2):=11-root,AILevel
trigger3 = floor(Var(3)*var(0)/1000.0)=2
trigger3 = (var(1):=215)||1
trigger3 = var(2):=11-root,AILevel
trigger4 = floor(var(3)*var(0)/1000.0)=3
trigger4 = (var(1):=220+200*(random%2=0))||1
trigger4 = var(2):=11-root,AILevel
trigger5 = floor(var(3)*var(0)/1000.0)=4
trigger5 = (var(1):=225)||1
trigger5 = var(2):=11-root,AILevel
trigger6 = floor(var(3)*var(0)/1000.0)=5
trigger6 = (var(1):=800)||1
trigger6 = var(2):=11-root,AILevel
trigger7 = floor(var(3)*var(0)/1000.0)=6
trigger7 = (var(1):=801)||1
trigger7 = var(2):=11-root,AILevel
trigger8 = floor(var(3)*var(0)/1000.0)=7
trigger8 = (var(1):=1000+(random%3))||1
trigger8 = var(2):=11-root,AILevel
trigger9 = floor(var(3)*var(0)/1000.0)=8
trigger9 = (var(1):=1100+(random%3))||1
trigger9 = var(2):=11-root,AILevel
trigger10 = floor(var(3)*var(0)/1000.0)=9
trigger10 = (var(1):=1200+(random%3))||1
trigger10 = var(2):=11-root,AILevel
trigger11 = floor(var(3)*var(0)/1000.0)=10
trigger11 = (var(1):=1300+(random%3))||1
trigger11 = var(2):=11-root,AILevel
trigger12 = floor(var(3)*var(0)/1000.0)=11
trigger12 = (var(1):=2000)||1
trigger12 = var(2):=11-root,AILevel
trigger13 = floor(var(3)*var(0)/1000.0)=12
trigger13 = (var(1):=2100)||1
trigger13 = var(2):=11-root,AILevel
trigger14 = floor(var(3)*var(0)/1000.0)=13
trigger14 = (var(1):=4000)||1
trigger14 = var(2):=11-root,AILevel
trigger15 = floor(var(3)*var(0)/1000.0)=14
trigger15 = (var(1):=100)||1
trigger15 = var(2):=11-root,AILevel
trigger16 = floor(var(3)*var(0)/1000.0)=15
trigger16 = (var(1):=105)||1
trigger16 = var(2):=11-root,AILevel

[State 20010, Ground Idle]
type = null
triggerall = root,AILevel > 0 && var(2)=0
triggerall = root,statetype = A
triggerall = root,ctrl || root,stateno = 110 || root,stateno = 115
triggerall = (var(3):=7)||1 ; Number of Options
trigger1 = floor(var(3)*var(0)/1000.0)=0
trigger1 = (var(1):=600)||1
trigger1 = var(2):=11-root,AILevel
trigger2 = floor(var(3)*var(0)/1000.0)=1
trigger2 = (var(1):=610)||1
trigger2 = var(2):=11-root,AILevel
trigger3 = floor(Var(3)*var(0)/1000.0)=2
trigger3 = (var(1):=620)||1
trigger3 = var(2):=11-root,AILevel
trigger4 = floor(var(3)*var(0)/1000.0)=3
trigger4 = (var(1):=625)||1
trigger4 = var(2):=11-root,AILevel
trigger5 = floor(var(3)*var(0)/1000.0)=4
trigger5 = (var(1):=2000)||1
trigger5 = var(2):=11-root,AILevel
trigger6 = floor(var(3)*var(0)/1000.0)=5
trigger6 = (var(1):=100)||1
trigger6 = var(2):=11-root,AILevel
trigger7 = floor(var(3)*var(0)/1000.0)=6
trigger7 = (var(1):=105)||1
trigger7 = var(2):=11-root,AILevel

[State 20010, Light]
type = null
triggerall = root,AILevel > 0 && var(2)=0
triggerall = root,statetype = A
triggerall = root,stateno = 200 || root,stateno = 400
triggerall = (var(3):=7)||1 ; Number of Options
trigger1 = floor(var(3)*var(0)/1000.0)=0
trigger1 = (var(1):=200+200*(random%2=0))||1
trigger1 = var(2):=11-root,AILevel
trigger2 = floor(var(3)*var(0)/1000.0)=1
trigger2 = (var(1):=210+200*(random%2=0))||1
trigger2 = var(2):=11-root,AILevel
trigger3 = floor(Var(3)*var(0)/1000.0)=2
trigger3 = (var(1):=215)||1
trigger3 = var(2):=11-root,AILevel
trigger4 = floor(var(3)*var(0)/1000.0)=3
trigger4 = (var(1):=220+200*(random%2=0))||1
trigger4 = var(2):=11-root,AILevel
trigger5 = floor(var(3)*var(0)/1000.0)=4
trigger5 = (var(1):=225)||1
trigger5 = var(2):=11-root,AILevel

[State 20010, Medium]
type = null
triggerall = root,AILevel > 0 && var(2)=0
triggerall = root,statetype = A
triggerall = root,stateno = 210 || root,stateno = 410
triggerall = (var(3):=7)||1 ; Number of Options
trigger1 = floor(var(3)*var(0)/1000.0)=0
trigger1 = (var(1):=220)||1
trigger1 = var(2):=11-root,AILevel
trigger2 = floor(var(3)*var(0)/1000.0)=1
trigger2 = (var(1):=225)||1
trigger2 = var(2):=11-root,AILevel
trigger3 = floor(Var(3)*var(0)/1000.0)=2
trigger3 = (var(1):=420)||1
trigger3 = var(2):=11-root,AILevel
trigger4 = floor(var(3)*var(0)/1000.0)=3
trigger4 = (var(1):=1000+(random%3))||1
trigger4 = var(2):=11-root,AILevel
trigger5 = floor(var(3)*var(0)/1000.0)=4
trigger5 = (var(1):=1100+(random%3))||1
trigger5 = var(2):=11-root,AILevel
trigger6 = floor(var(3)*var(0)/1000.0)=5
trigger6 = (var(1):=1200+(random%3))||1
trigger6 = var(2):=11-root,AILevel
trigger7 = floor(var(3)*var(0)/1000.0)=6
trigger7 = (var(1):=1300+(random%3))||1
trigger7 = var(2):=11-root,AILevel

[State 20010, Medium]
type = null
triggerall = root,AILevel > 0 && var(2)=0
triggerall = root,statetype = A
triggerall = root,stateno = 215 || root,stateno = 220 || root,stateno = 225; || root,stateno = 410
triggerall = (var(3):=4)||1 ; Number of Options
trigger1 = floor(var(3)*var(0)/1000.0)=0
trigger1 = (var(1):=1000+(random%3))||1
trigger1 = var(2):=11-root,AILevel
trigger2 = floor(var(3)*var(0)/1000.0)=1
trigger2 = (var(1):=1100+(random%3))||1
trigger2 = var(2):=11-root,AILevel
trigger3 = floor(var(3)*var(0)/1000.0)=2
trigger3 = (var(1):=1200+(random%3))||1
trigger3 = var(2):=11-root,AILevel
trigger4 = floor(var(3)*var(0)/1000.0)=3
trigger4 = (var(1):=1300+(random%3))||1
trigger4 = var(2):=11-root,AILevel

[State 20010, Specials]
type = null
triggerall = root,AILevel > 0 && var(2)=0
triggerall = root,statetype = A
triggerall = root,stateno = [1000,1999]
triggerall = (var(3):=3)||1 ; Number of Options
trigger1 = floor(var(3)*var(0)/1000.0)=0
trigger1 = (var(1):=2000)||1
trigger1 = var(2):=11-root,AILevel
trigger2 = floor(var(3)*var(0)/1000.0)=1
trigger2 = (var(1):=2100)||1
trigger2 = var(2):=11-root,AILevel
trigger3 = floor(var(3)*var(0)/1000.0)=2
trigger3 = (var(1):=4000)||1
trigger3 = var(2):=11-root,AILevel

;===================
; AI TREE STOPS HERE
;===================

[State 20010, PVS]
type = parentvarset
trigger1 = var(2)=11-root,AILevel
trigger2 = var(2)=10-root,AILevel
var(58) = var(1)
;persistent = 0

[State 20010, VA]
type = varadd
trigger1 = var(2)>0
var(2) = -1

[State 20010, PVS]
type = parentvarset
trigger1 = var(2)<=0
var(58) = 0

[State 20010, Zeeky]
type = destroyself
trigger1 = root,AILevel <= 0
trigger2 = root,roundstate != 2