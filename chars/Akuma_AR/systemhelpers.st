;=================================================== HELPER COMBO DETECTOR =====
[StateDef 1099]
physics = N
movetype = I
anim = 9741
ctrl = 0
velSet = 0, 0

[State 0, BindToRoot]
type = BindToRoot
trigger1 = 1
time = 1
pos = 0,-100
ignorehitpause = 1

[State 1000, Strength];Damage Dampener On
type = varset
trigger1 = time = 0
var(3) = 1

[State 1000, Strength];Damage Dampener Off
type = varset
trigger1 = time = 1
var(3) = 0

[State 1000, Strength];Combo Detector
type = varset
trigger1 = time = 2
var(4) = 1

[State 1008, End]
type = DestroySelf
trigger1 = (enemynear, hitshakeover);time > 19
trigger1 = time > 24
;=================================================== NORMAL LIGHT HITSPARK =====
[Statedef 8050]
physics = N
anim = 9741
velset = 0,0

[State 8010, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8050
ID = 8050
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 10
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time < 3
ID = 8050
scale = .075+((time)*.05),.075+((time)*.05)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time > 2
ID = 8050
scale = .15-((time-2)*.01875),.15-((time-2)*.01875)

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8051
ID = 8051
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 10
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time < 3
ID = 8051
scale = .075+((time)*.05),.075+((time)*.05)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time > 2
ID = 8051
scale = .15-((time-2)*.01875),.15-((time-2)*.01875)

[State 8010, Center]
type = explod
trigger1 = !time
anim = 8057
ID = 8057
scale = .1,.1
postype = p1
pos = 0,0
facing = ifelse(random<500,1,-1)
vfacing = ifelse(random<500,1,-1)
sprpriority = -5
removetime = 15
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
ID = 8057
scale = .025+(time*.015),.025+(time*.015)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
trigger1 = time > 10
ID = 8057
trans = addalpha
alpha = 256 -(17*time), 256

[State 8010, End]
type = removeexplod
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

[State 8010, End]
type = destroyself
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h
;================================================== NORMAL MEDIUM HITSPARK =====
[Statedef 8051]
physics = N
anim = 9741
velset = 0, 0

[State 8010, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8050
ID = 8050
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 9
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time < 3
ID = 8050
scale = .1+((time)*.05),.1+((time)*.05)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time > 2
ID = 8050
scale = .15-((time-2)*.018),.15-((time-2)*.018)

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8051
ID = 8051
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 4
removetime = 9
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time < 3
ID = 8051
scale = .1+((time)*.05),.1+((time)*.05)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time > 2
ID = 8051
scale = .15-((time-2)*.018),.15-((time-2)*.018)

[State 8010, Center]
type = explod
trigger1 = !time
anim = 8057
ID = 8057
scale = .2,.2
postype = p1
pos = 0,0
facing = ifelse(random<500,1,-1)
vfacing = ifelse(random<500,1,-1)
sprpriority = -5
removetime = 15
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
ID = 8057
scale = .075+(time*.0125),.075+(time*.0125)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
trigger1 = time > 10
ID = 8057
trans = addalpha
alpha = 256 -(17*time), 256

[State 8010, End]
type = removeexplod
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

[State 8010, End]
type = destroyself
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

;================================================== NORMAL STRONG HITSPARK =====
[Statedef 8052]
physics = N
anim = 9741
velset = 0, 0

[State 8010, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8050
ID = 8050
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 10
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time < 3
ID = 8050
scale = .15+((time)*.05),.15+((time)*.05)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time > 2
ID = 8050
scale = .2-((time-2)*.022),.2-((time-2)*.022)

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8051
ID = 8051
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 4
removetime = 10
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time < 3
ID = 8051
scale = .15+((time)*.05),.15+((time)*.05)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time > 2
ID = 8051
scale = .2-((time-2)*.022),.2-((time-2)*.022)

[State 8010, Center]
type = explod
trigger1 = !time
anim = 8057
ID = 8057
scale = .2,.2
postype = p1
pos = 0,0
facing = ifelse(random<500,1,-1)
vfacing = ifelse(random<500,1,-1)
sprpriority = -5
removetime = 15
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
ID = 8057
scale = .075+(time*.0125),.075+(time*.0125)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
trigger1 = time > 10
ID = 8057
trans = addalpha
alpha = 256 -(17*time), 256

[State 8010, End]
type = removeexplod
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

[State 8010, End]
type = destroyself
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h
;================================================== SPECIAL/ULTRA HITSPARK =====
[Statedef 8053]
physics = N
anim = 9741
velset = 0, 0

[State 8010, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8050
ID = 8050
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 8;11
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time < 3
ID = 8050
scale = .25+((time)*.065),.25+((time)*.065)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8050) = 1
trigger1 = time > 2
ID = 8050
scale = .3-((time-2)*.05),.3-((time-2)*.05)
;trans = addalpha
;alpha = 256-((time-2)*28),256

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8051
ID = 8051
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 8;11
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time < 3
ID = 8051
scale = .25+((time)*.065),.25+((time)*.065)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8051) = 1
trigger1 = time > 2
ID = 8051
scale = .3-((time-2)*.05),.3-((time-2)*.05)

[State 8010, Center]
type = explod
trigger1 = !time
anim = 8057
ID = 8057
scale = .2,.2
postype = p1
pos = 0,0
facing = ifelse(random<500,1,-1)
vfacing = ifelse(random<500,1,-1)
sprpriority = -5
removetime = 15
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
ID = 8057
scale = .1+(time*.015),.1+(time*.015)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8057) = 1
trigger1 = time > 10
ID = 8057
trans = addalpha
alpha = 256 -(17*time), 256

[State 8010, Impact];White Circle
type = explod
trigger1 = !time
anim = 8080
ID = 8080
postype = p1
scale = .325,.325
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
sprpriority = 4
removetime = 5
pausemovetime = -1
supermovetime = -1

[State 8010, Impact];White Circle
type = explod
trigger1 = !time
anim = 8080
ID = 8080
postype = p1
scale = .325,.325
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
sprpriority = 4
removetime = 5
pausemovetime = -1
supermovetime = -1

[State 8010, Scale]
type = modifyexplod
trigger1 = numexplod(8080)
trigger1 = time > 1
ID = 8080
scale = .325-((time-1)*.05),.325-((time-1)*.05)
trans = addalpha
alpha = 156,256

[State 8010, End]
type = removeexplod
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

[State 8010, End]
type = destroyself
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h


;========================================================= ENERGY HITSPARK =====
[Statedef 8055]
physics = N
anim = 9741
velset = 0, 0

[State 8010, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow

[State 8010, Main Spark]
type = explod
trigger1 = !time
anim = 8055
ID = 8055
scale = .1,.1
postype = p1
pos = 0,0
sprpriority = 5
removetime = 10
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8055) = 1
trigger1 = time < 3
ID = 8055
scale = .25+((time)*.065),.25+((time)*.065)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8055) = 1
trigger1 = time > 2
ID = 8055
scale = .3-((time-2)*.033),.3-((time-2)*.033)
;trans = addalpha
;alpha = 256-((time-2)*28),256

[State 8010, Center]
type = explod
trigger1 = !time
anim = 8058
ID = 8058
scale = .2,.2
postype = p1
pos = 0,0
facing = ifelse(random<500,1,-1)
vfacing = ifelse(random<500,1,-1)
sprpriority = -5
removetime = 15
supermovetime = 9999
pausemovetime = 9999

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8058) = 1
ID = 8058
scale = .1+(time*.015),.1+(time*.015)

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = numexplod(8058) = 1
trigger1 = time > 10
ID = 8058
trans = addalpha
alpha = 256 -(17*time), 256

[State 8010, Impact];White Circle
type = explod
trigger1 = !time
anim = 8080
ID = 8080
postype = p1
scale = .325,.325
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
sprpriority = 4
removetime = 5
pausemovetime = -1
supermovetime = -1

[State 8010, Impact];White Circle
type = explod
trigger1 = !time
anim = 8080
ID = 8080
postype = p1
scale = .325,.325
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
sprpriority = 4
removetime = 5
pausemovetime = -1
supermovetime = -1

[State 8010, Scale]
type = modifyexplod
trigger1 = numexplod(8080)
trigger1 = time > 0
ID = 8080
scale = .325-((time-0)*.05),.325-((time-0)*.05)
trans = addalpha
alpha = 156,256

[State 8010, End]
type = removeexplod
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

[State 8010, End]
type = destroyself
trigger1 = animtime = 0
trigger2 = time >= 15
trigger3 = enemynear,movetype!=h

;======================================================= GUARDSPARK NORMAL =====
[Statedef 8300]
physics = N
anim = 9741
velset = 0, 0
sprpriority = 5

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State Varset];Facing Randomizer
type = varset
trigger1 = time = 0
var(7) = ifelse(random<500,-1,1)

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 8300
ID = 8300
pos = 0,0
postype = p1
facing = -1
vfacing = -1*var(7)
bindtime = 1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .175,.175;.35,.35
sprpriority = 5
ownpal = 1
trans = add

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 8305
ID = 8305
pos = 0,0
postype = p1
facing = 1
vfacing = -1*var(7)
bindtime = 1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .225,.1875;.45,.375
sprpriority = 5
ownpal = 1
trans = add

[State 8010, End]
type = removeexplod
trigger1 = time >= 16

[State 8010, End]
type = destroyself
trigger1 = time >= 16
;====================================================== GUARDSPARK SPECIAL =====
[Statedef 8305]
physics = N
anim = 9741
velset = 0, 0
sprpriority = 5

[State Varset];Facing Randomizer
type = varset
trigger1 = time = 0
var(7) = ifelse(random<500,-1,1)

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 8300
ID = 8300
pos = 0,0
postype = p1
facing = -1
vfacing = -1*var(7)
bindtime = 1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .25,.25;.5,.5
sprpriority = 5
ownpal = 1
trans = add

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 8305
ID = 8305
pos = 0,0
postype = p1
facing = 1
vfacing = -1*var(7)
bindtime = 1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .325,.2625;.65,0.525
sprpriority = 5
ownpal = 1
trans = add

[State 8010, End]
type = removeexplod
trigger1 = time >= 16

[State 8010, End]
type = destroyself
trigger1 = time >= 16
;============================= SUPERSPARK LVL1 =================================
[Statedef 8500]
physics = N
anim = 9741

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 59
flag = nofg
;flag2 = nobardisplay

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 3000;shinku hadoken
time = 1
pos = -25,-50

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 3010;air shinku hadoken
time = 1
pos = -20,-75

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 3100;empyreans end
time = 1
pos = -30,-44

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 3200;sip of calamity
time = 1
pos = -28,-78

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 3300;adamant cleaver
time = 1
pos = -18,-124

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 4000;empyreans end
time = 1
pos = 8,-75

[State 0, BGPalFX]
type = BGPalFX
triggerall = time <= 10
trigger1 = 1
time = 1
add = 0-(25*time),0-(25*time),0-(25*time)
color = 256-(25*time)

[State 0, BGPalFX]
type = BGPalFX
triggerall = time = [11,59]
trigger1 = 1
time = 1
add = -256,-256,-256
color = 0

[State 0, BGPalFX]
type = BGPalFX
triggerall = time = [60,64]
trigger1 = 1
time = 1
add = -206+(50*(time-60)),-206+(50*(time-60)),-206+(50*(time-60))
;color = 50+(50*(time-60))

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S8500,0
channel = 17
volumescale = 125

[State 0, Explod]
type = Explod
trigger1 = numexplod(8500) <= 0
trigger1 = time = 12
anim = 8500
ID = 8500
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .45,.35
sprpriority = 6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, StopSnd]
type = StopSnd
trigger1 = time > 65
trigger2 = parent, movetype = H
channel = 17
ignorehitpause = 1

[State 3, RemoveExplod]
type = RemoveExplod
trigger1 = time > 65
trigger2 = parent, movetype = H

[State 1150, ChangeState]
type = Destroyself
trigger1 = time > 65
trigger2 = parent, movetype = H

;============================= SUPERSPARK LVL1 =================================
[Statedef 8600]
physics = N
anim = 9741

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time <= 59
flag = nofg
;flag2 = nobardisplay

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 3200   ;sip of calamity
time = 1
pos = -28,-78

[State 0, BindToParent]
type = BindToParent
trigger1 = parent,stateno = 4000   ;raging demon
time = 1
pos = 8,-75

[State 0, BGPalFX]
type = BGPalFX
triggerall = time <= 10
trigger1 = 1
time = 1
add = 0-(25*time),0-(25*time),0-(25*time)
color = 256-(25*time)

[State 0, BGPalFX]
type = BGPalFX
triggerall = time = [11,59]
trigger1 = 1
time = 1
add = -256,-256,-256
color = 0

;[State 0, BGPalFX]
;type = BGPalFX
;triggerall = time = [60,64]
;trigger1 = 1
;time = 1
;add = -206+(50*(time-60)),-206+(50*(time-60)),-206+(50*(time-60))
;;color = 50+(50*(time-60))

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S8500,1
channel = 17
volumescale = 150

[State 0, Explod]
type = Explod
trigger1 = numexplod(8500) <= 0
trigger1 = time = 12
anim = 8500
ID = 8500
pos = 0,0
postype = p1
facing = 1
bindtime = -1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .45,.35
sprpriority = 6
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, StopSnd]
type = StopSnd
trigger1 = time > 65
trigger2 = parent, movetype = H
channel = 17
ignorehitpause = 1

[State 3, RemoveExplod]
type = RemoveExplod
trigger1 = time > 65
trigger2 = parent, movetype = H

[State 1150, ChangeState]
type = Destroyself
trigger1 = time > 65
trigger2 = parent, movetype = H

;=================================================================== EX FX =====
[Statedef 8700]
physics = N
anim = 9741

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 8700
ID = 8700
pos = 0,0
postype = p1
facing = 1
bindtime = 1
removetime = -2
supermovetime = 999
pausemovetime = 999
scale = .5,.5
sprpriority = 3
ownpal = 1
removeongethit = 1
ignorehitpause = 1
trans = add

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = s8700,0
volumescale = 75
channel = 17

[State 3, RemoveExplod]
type = RemoveExplod
trigger1 = time > 15
trigger2 = parent, movetype = H

[State 1150, ChangeState]
type = Destroyself
trigger1 = time > 15
trigger2 = parent, movetype = H





