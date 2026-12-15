;---------------------------------------------------------------------------
; States that are always executed (use statedef -2)
;---------------------------------------------------------------------------
[Statedef -2]

;---------------------------------------------------------------------------
; Abstract Reordered: own proration is off (the shared AR combo scaling does it)
[State -2, AR own proration off]
type = VarSet
triggerall = !IsHelper
trigger1 = 1
fvar(10) = 1.0
ignorehitpause = 1

;Abstract Reordered: EX specials (special + C, 500 meter). var(37) = EX flag (set by the command), var(38) = cost paid
[State -2, AR EX cost]
type = PowerAdd
triggerall = !IsHelper
trigger1 = var(37) = 1 && var(38) = 0 && StateNo = [1000, 1899]
value = -500
ignorehitpause = 1

[State -2, AR EX paid]
type = VarSet
triggerall = !IsHelper
trigger1 = var(37) = 1 && StateNo = [1000, 1899]
var(38) = 1
ignorehitpause = 1

[State -2, AR EX reset]
type = VarSet
triggerall = !IsHelper
trigger1 = !(StateNo = [1000, 1899])
var(37) = 0
ignorehitpause = 1

[State -2, AR EX reset paid]
type = VarSet
triggerall = !IsHelper
trigger1 = var(37) = 0
var(38) = 0
ignorehitpause = 1

[State -2, AR EX glow]
type = PalFX
triggerall = !IsHelper
trigger1 = var(37) = 1 && StateNo = [1000, 1899]
time = 1
add = 110, 10, 45

[State -2, AR EX flash]
type = PalFX
triggerall = !IsHelper
trigger1 = var(37) = 1 && StateNo = [1000, 1899] && Time <= 8
time = 1
add = 255, 40, 110

[State -2, AR EX sound]
type = PlaySnd
triggerall = !IsHelper
trigger1 = var(37) = 1 && StateNo = [1000, 1899] && Time = 1
value = 1200, 1
channel = 6
volumescale = 120

[State -2, AR EX ring]
type = Explod
triggerall = !IsHelper
trigger1 = var(37) = 1 && StateNo = [1000, 1899] && Time = 1
anim = 8010
ID = 8700
pos = 0, -45
postype = p1
removetime = 12
scale = 0.8, 0.8
sprpriority = 6
ontop = 1
ownpal = 1

[State -2, AR EX damage]
type = AttackMulSet
triggerall = !IsHelper
trigger1 = 1
value = ifelse(var(37) = 1 && StateNo = [1000, 1899], 1.25, 1)


;Abstract Reordered: Blood Drive gauge on the lifebar tab (var(41) fills, var(44) = install time left)
[State -2, AR lifebar label]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_mlabel"
value = 28
ignorehitpause = 1

[State -2, AR lifebar meter]
type = MapSet
triggerall = !IsHelper
trigger1 = 1
map = "ar_meter"
value = cond(var(44) > 0, var(44) * 1000 / 1200, var(41))
ignorehitpause = 1

[State -2, AR blood round reset]
type = VarSet
triggerall = !IsHelper
trigger1 = RoundState < 2
var(41) = 0
ignorehitpause = 1

[State -2, AR blood round reset 2]
type = VarSet
triggerall = !IsHelper
trigger1 = RoundState < 2
var(44) = 0
ignorehitpause = 1

;Vampire Kiss connecting (state 1201) feeds the gauge: 200 per grab, five grabs fill it
[State -2, AR blood fill]
type = VarAdd
triggerall = !IsHelper
triggerall = var(44) <= 0 && var(45) = 0
trigger1 = StateNo = 1201 || StateNo = 7811
var(41) = 200
ignorehitpause = 1

[State -2, AR blood fill guard on]
type = VarSet
triggerall = !IsHelper
trigger1 = StateNo = 1201 || StateNo = 7811
var(45) = 1
ignorehitpause = 1

[State -2, AR blood fill guard off]
type = VarSet
triggerall = !IsHelper
trigger1 = StateNo != 1201 && StateNo != 7811
var(45) = 0
ignorehitpause = 1

[State -2, AR blood clamp]
type = VarSet
triggerall = !IsHelper
trigger1 = var(41) > 1000
var(41) = 1000
ignorehitpause = 1

;full gauge = Blood Drive install (20 seconds)
[State -2, AR blood drive tick]
type = VarAdd
triggerall = !IsHelper
trigger1 = var(44) > 0 && RoundState = 2 && !(StateNo = [4000, 4999])
var(44) = -1
ignorehitpause = 1

[State -2, AR blood drive fade reset]
type = VarSet
triggerall = !IsHelper
trigger1 = RoundState < 2
var(55) = 0
ignorehitpause = 1

[State -2, AR blood drive fade tick]
type = VarAdd
triggerall = !IsHelper
trigger1 = var(55) > 0
var(55) = -1
ignorehitpause = 1

[State -2, AR blood drive fade]
type = BGPalFX
triggerall = !IsHelper
trigger1 = var(55) > 0
time = 1
add = (30 - abs(var(55) - 30)) * 4, -(30 - abs(var(55) - 30)), -(30 - abs(var(55) - 30))
ignorehitpause = 1

[State -2, AR blood drive glow]
type = PalFX
triggerall = !IsHelper
trigger1 = var(44) > 0
time = 1
add = 40 + 20 * sin(GameTime / 4.0), 0, 0
ignorehitpause = 1

[State -2, AR blood drive heal]
type = LifeAdd
triggerall = !IsHelper
trigger1 = var(44) > 0 && MoveHit = 1 && StateNo = [200, 699] && Time = 0
value = 6
kill = 0
absolute = 1
ignorehitpause = 1


;-----------------------------------
; Millenium Vampire Shiz
[State -2, Timer]
type = varadd
trigger1 = stateno != 4100
trigger1 = var(50)>0
var(50) = -1
ignorehitpause = 1

[State -2, Lock Power]
type = powerset
trigger1 = var(50)>0
value = 0
ignorehitpause = 1

[State -2, LifeSteal]
type = lifeadd
trigger1 = var(49)>0
value = var(49)+0*floor(var(49):=0)
ignorehitpause = 1

;-----------------------------------
; Projectile Interaction Stuff
[State 21300, Hitsound]
type = playsnd
trigger1 = projhit21300=1
trigger1 = projhit21301=1
value = 1,11
channel = 3

[State 21300, Hitflag]
type = varset
trigger1 = projcontact21300=1
var(36)=1
ignorehitpause = 1

[State 21300, Hitsound]
type = playsnd
trigger1 = projhit24010=1
value = 1,2
channel = 3
[State 21300, Hitsound]
type = playsnd
trigger1 = projguarded24010=1
value = 2,0
channel = 3

[State 21300, Hitsound]
type = varset
trigger1 = projhit24010=1
fvar(10)=fvar(10)*0.95*cond(fvar(10)>=1.0,(fvar(30)),1.0)

[State 21300, Prorate]
type = varset
trigger1 = projhit21300=1
fvar(10) = fvar(10)*0.85*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1
[State 21300, Prorate]
type = varset
trigger1 = projhit21301=1
fvar(10) = fvar(10)*0.8*cond(fvar(10)>=1.0,(fvar(30)),1.0)
ignorehitpause = 1

;-----------------------------------
; Sound Effect Channel Stop When Hit
[State -2, StopSnd]
type = stopsnd
trigger1 = movetype = H
trigger1 = time <=2
channel = 7

[State -2, StopSnd]
type = stopsnd
trigger1 = movetype = H
trigger1 = time <=2
channel = 1

;-----------------------------------
; A.I. Helper
[State -2, AI Helper]
type = helper
trigger1 = AILevel > 0
trigger1 = roundstate=2
trigger1 = numhelper(20010)=0
name = "AI Helper"
ID = 20010
pos = 0,0
postype = p1
stateno = 20010
ownpal = 0
facing = 1
ignorehitpause = 1

;-----------------------------------
; Air Dash Limiter Reset
[State -2, Varset]
type = Varset
trigger1 = statetype=S || statetype=C
trigger1 = var(8)>=1
trigger1 = !((var(8)=1 && stateno = 100) || (var(8)=2 && stateno = 105))
trigger2 = var(8)=[1,2]
trigger2 = movetype = H
var(8) = 0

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

;--------RESET--------
[State -2, P2 Recovery] ;Notice how ID 200 is being used. ID must match those Hitdefs
type = targetstate
trigger1 = numtarget(555)
trigger1 = (target(555),stateno=5020) && (target(555),alive) && (target(555),hitfall) ;Hit out of the air while alive and already falling
ID = 555 ;200
value = 5085 ;5025
ignorehitpause = 1

;-----------------------------------
; Debugging Tools
[State 0, DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "var(10) = %d damage dampen = %f Spellcard = %d Super Timer = %d Juggle = %d"
params = var(4),fvar(11),var(11),var(16),var(34)
ignorehitpause = 1

;-----------------------------------
; Juggle Code Stuff
[State Movehitoner]
type = VarSet
trigger1 = numenemy
var(31) = ifelse((movehit=1||projhit21300=1||projhit21301=1)&&(enemynear,movereversed!=[1,2]),var(31)+1,0)
ignorehitpause = 1

[State Juggle Points Set]
type = VarSet
trigger1 = var(31) = [1,2]
trigger1 = projhit21300=1 || projhit21301=1
trigger1 = numtarget
trigger1 = (target,statetype=A) || (target,statetype=L)
var(34) = var(34) | floor(exp(4*ln(2)) + 0.5) ;Flag the move if the move has hit in a juggle way.
ignorehitpause = 1
persistent = 0

[State reset all juggle vars]
type = VarSet
triggerall = var(33)
trigger1 = !numenemy
trigger2 = numenemy
trigger2 = enemynear,movetype!=H || ((enemynear,statetype!=A) && (enemynear,statetype!=L))
var(33) = 0
ignorehitpause = 1
[State reset all juggle vars]
type = VarSet
triggerall = var(34)
trigger1 = !numenemy
trigger2 = numenemy
trigger2 = enemynear,movetype!=H || ((enemynear,statetype!=A) && (enemynear,statetype!=L))
var(34) = 0
ignorehitpause = 1

;===============================================================================
; COUNTER HIT (Taken from Vans, who based his on Sander's Method)
;===============================================================================
[State -2, VarSet] ;Checks if opponent is in attack state
type = VarSet
triggerall = numenemy
trigger1 = enemy,movetype=A
var(42) = 1
ignorehitpause = 1

[State -2, VarSet] ;This resets the condition if counter not succesful and succesful
type = VarSet
triggerall = numenemy
trigger1 = enemy,movetype=I || var(43)>=1 ;Enemy is Idle | Counter was Succesful
trigger2 = var(43)>10 && enemy,movetype=H ;10 ticks passed & enemy is on gethit state
trigger3 = var(46)
trigger4 = (time<=1) && (stateno!=[5000,5199]) && (movetype!=H)
var(42) = 0+0*(var(46):=ifelse((var(46) && stateno=1100),1,0))
ignorehitpause = 1

[State -2, VarSet] ;Counter Hit Succesful
type = VarSet
trigger1 = var(42)=1 && movehit ;Counter Check Ok, Move Hit Succesfully.
trigger1 = stateno != [190,199] ;Does not activate during intros.
trigger1 = stateno != [800,899] ;Does not activate during throws.
trigger1 = stateno != [1200,1202]
trigger2 = var(42)=1 && projhit24010=1 ;Counter Check Ok, Projectile Hit Succesfully.
;trigger3 = var(42)=1 && var(46)=1 ;Counter Check Ok, Projectile Hit Succesfully.
var(43) = 1
ignorehitpause = 1

[State -2, VarAdd] ;Counter Hit Timer
type = VarAdd
trigger1 = var(43)>=1 ;Counter was succesful
var(43) = 1
ignorehitpause = 1

[State -2, VarSet] ;Counter Hit Reset
type = VarSet
trigger1 = var(43)>=22 && movehit ;Reset if 22 ticks passed and move hit
trigger2 = p2movetype!=H ;Reset if P2 is no longer in gethit state
trigger3 = movetype=H ;Reset if P1 is getting hit
trigger4 = var(43)>=22 && projhit24010=1 ;Reset if 22 ticks passed and projectile hit
;trigger5 = var(43)>=22 && var(46)=1
var(43) = 0
ignorehitpause = 1

[State -2, Counterhit Explod]
type = Explod
triggerall = numenemy
triggerall = stateno != [800,899] ;Does not activate during throws.
triggerall = stateno != [1200,1202]
triggerall = !enemynear,movereversed
triggerall = var(42)=1
triggerall = enemy,movetype=H ;Enemy was indeed HIT, otherwise this'd be retarded.
triggerall = numexplod(980)+numexplod(981)=0
trigger1 = movehit || projhit24010=1 ;Move hits
anim = 980+1*(teamside!=1)
ID = 980
pos = ifelse(teamside=1,10,320-10),(12*numexplod(980))+120
postype = left
facing = 1
vfacing = 1
bindtime = -1
removetime = -2
pausemovetime = 65535
supermovetime = 65535
;scale = .5,.5
sprpriority = 999
ontop = 1
ownpal = 1
ignorehitpause = 1

;-----------------------------------
; Level 3 Selection
[State -2, VS]
type = varset
trigger1 = numhelper(20002)
trigger1 = helper(20002),var(1)>0
trigger1 = helper(20002),var(1)<=helper(20002),var(5)
var(51) = helper(20002),var(1)

[State -2, RMP]
type = remappal
trigger1 = numhelper(20002)
source = 1,1
dest = 1,var(51)

[State -2, VS]
type = varset
trigger1 = numhelper(20002)
trigger1 = helper(20002),var(10)>0
trigger1 = helper(20002),var(10)<=2
var(52) = helper(20002),var(10)

;----------------------------------
; Custom Cornerpush System by PotS
;----------------------------------
[State -2, Superpause Check]
type = null ;VarAdd
trigger1 = Var(9)
var(9) = -1

[State -3, Corner Push Reset] ;Reset
type = varset
trigger1 = fvar(5)
trigger1 = numtarget
trigger1 = (target,hitover) || (target,gethitvar(hitshaketime) > 0 && target,time <= 0)
fvar(5) = 0

[State -3, Corner Push Initial Vel] ;Get initial velocity
type = varset
trigger1 = movecontact=1 && numtarget
fvar(5) = (target,gethitvar(xvel))
ignorehitpause = 1

[State -3, Corner Push Apply] ;Apply corner push
type = posadd
triggerall = fvar(5)
triggerall = (statetype=S || statetype=C) && numtarget
triggerall = !hitpausetime && (target,gethitvar(hitshaketime) <= 0)
triggerall = (target,statetype=S || target,statetype=C) && !(target,gethitvar(yvel)) && !(target,hitfall) ;See note below
trigger1 = target,frontedgebodydist <= abs(target,vel x)
trigger1 = (target,gethitvar(xvel) * target,facing) > 0
trigger2 = target,backedgebodydist <= abs(target,vel x)
trigger2 = (target,gethitvar(xvel) * target,facing) < 0
x = ifelse(target,frontedgebodydist <= 0,-1,1) * (target,facing) * fvar(5)

[State -2, Freeze Pos During Superpause]
type = null ;PosFreeze
trigger1 = Var(9)
value = 1

[State -3, Corner Push Friction] ;Apply friction to the velocity
type = varset
trigger1 = numtarget
trigger1 = target,gethitvar(hitshaketime) <= 0
fvar(5) = fvar(5)*0.85

;-----MODIFIED DAMAGE DAMPENER-----------------------------
[State -2, Min Scaling Test]
type = null
trigger1 = (stateno=[200,629])
trigger1 = (fvar(9):=0.1)||1
trigger2 = (stateno=[1000,1999])
trigger2 = (fvar(9):=0.1)||1
trigger3 = (stateno=[2000,4999])
trigger3 = (fvar(9):=0.15)||1

[State -2, Reset var when the opponent recovers]
type = Varset
trigger1 = numenemy
trigger1 = (enemynear,movetype!=H)
trigger2 = !numenemy
fvar(10) = 1.0

[State -2, Reset var when the opponent recovers]
type = Varset
trigger1 = numenemy
trigger1 = (enemynear,movetype!=H)
trigger2 = !numenemy
var(4) = 0

[State -2, Reset Groundbounce when the opponent recovers]
type = Varset
trigger1 = numenemy
trigger1 = (enemynear,movetype!=H)
trigger2 = !numenemy
var(15) = 0

[State -2, Final Dampen]
type = null
trigger1 = (stateno!=[2000,4999])
trigger1 = (fvar(11):=ifelse(fvar(9)>fvar(10),fvar(9),fvar(10))*ifelse(var(4)>0,0.5,1)) || 1
ignorehitpause = 1

[State -2, Final Dampen]
type = null
trigger1 = (stateno=[2000,3999])
trigger1 = (fvar(11):=ifelse(fvar(9)>fvar(10),fvar(9),fvar(10))) || 1
ignorehitpause = 1

[State -2, Final Dampen]
type = null
trigger1 = (stateno=[4000,4999])
trigger1 = (fvar(11):=1)||1
ignorehitpause = 1

[State reset Combo Rate Flag]
type = VarSet
triggerall = var(57)
trigger1 = numenemy
trigger1 = (enemynear,movetype!=H)
trigger2 = !numenemy
var(57) = 0
ignorehitpause = 1

;-----------------------------------
[State -3, Prevent Undergound Juggles by POTS]
type = targetbind
trigger1 = var(31)=1 ;movehit=1
trigger1 = numtarget=1 && numenemy
trigger1 = (target,time<=1) && (target,ID=enemynear,ID) ;This is just to prevent Simul issues as usual
trigger1 = !(target,hitshakeover) && (target,hitfall) && (target,pos y>0)
pos = ceil(p2dist x),ceil(-pos y) ;Keeps P2 at the same horizontal distance, but resets his Y position
ignorehitpause = 1

;-----------------------------------
; Throw Flag
[State -2, Throws Allowed]
type = varset
triggerall = numenemy
trigger1 = enemynear,movetype != H
trigger1 = enemynear,stateno != 140
trigger1 = (enemynear,ctrl && enemynear,time >= 1) || (enemynear,time >= 8)
trigger2 = enemynear,movetype = A
trigger3 = (enemynear,stateno != [0,52]) && (enemynear,stateno != [120,155]) && (enemynear,stateno != [5000,5120])
var(30) = 0
[State -2, Throws Disallowed]
type = varset
triggerall = numenemy
trigger1 = enemynear,stateno = [150,155]
trigger2 = (enemynear,stateno = 51 || enemynear,stateno = 140) && (enemynear,prevstateno = [150,155])
trigger3 = enemynear,movetype = H && enemynear,statetype != A && !var(20)
trigger4 = (enemynear,stateno = [5020,5040]) && enemynear,hitfall = 0
trigger5 = enemynear,stateno = 40 && enemynear,prevstateno != 52 && (enemynear,anim != [0,29])
var(30) = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
; States that are executed when in self's state file (use statedef -3)
;---------------------------------------------------------------------------
[Statedef -3]
[State -3, Prevent Crossup]
type = width
trigger1 = movetype != H
edge = 8,0
ignorehitpause = 1

;-----------------------------------
; Sounds
[State -3, Hitsound 1]
type = PlaySnd
triggerall = Time = 1
triggerall = Random <= 500
triggerall = Life > 0 ;Too lazy to use Alive trigger
trigger1 = StateNo = 5000
trigger2 = StateNo = 5020
value = 5000,0
channel = 0

[State -3, Hitsound 2]
type = PlaySnd
triggerall = Time = 1
triggerall = Random <= 500
triggerall = Life > 0 ;Too lazy to use Alive trigger
trigger1 = StateNo = 5010
trigger2 = StateNo = 5070
value = 5000,1
channel = 0

[State -3, Hitsound 3]
type = PlaySnd
triggerall = Time = 1
triggerall = Random <= 500
triggerall = Life > 0 ;Too lazy to use Alive trigger
trigger1 = StateNo = 5030
value = 5000,2
channel = 0

[State -3, Getup Sound]
type = PlaySnd
triggerall = Time = 1
triggerall = Random <= 500
triggerall = Life > 0 ;Too lazy to use Alive trigger
trigger1 = StateNo = 5120
value = 5120,0
channel = 0

;Abstract Reordered: Fate's song (9900,0 in her snd, channel 7) mutes the stage music until the next round
[State -2, AR Fate mute stage]
type = AssertSpecial
triggerall = !IsHelper
trigger1 = map(rm_fate) = 1
flag = nomusic
ignorehitpause = 1

[State -2, AR Fate song stop]
type = StopSnd
triggerall = !IsHelper
trigger1 = map(rm_fate) = 1 && RoundState < 2
channel = 7
ignorehitpause = 1

[State -2, AR Fate flag reset]
type = MapSet
triggerall = !IsHelper
trigger1 = RoundState < 2
map = "rm_fate"
value = 0
ignorehitpause = 1
