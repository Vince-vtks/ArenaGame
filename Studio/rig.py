from forms import forms
import json
sheet=Image.new('RGBA',(128*24,128*37))
# use old foot coordinates in the drawing helpers, plus a margin around weapons
def stamp(n):
 sheet.alpha_composite(edge(),(n%24*128,n//24*128))
def canvas():
 new(128,128)
 # shift the origin for the legacy palette and plate helpers
 global d
 class Offset:
  def rectangle(self,a,c):ImageDraw.Draw(im).rectangle(self.map(a),c)
  def line(self,a,c,w):ImageDraw.Draw(im).line(self.map(a),c,w)
  def polygon(self,a,c):ImageDraw.Draw(im).polygon(self.map(a),c)
  def ellipse(self,a,c):ImageDraw.Draw(im).ellipse(self.map(a),c)
  def map(self,a):return [v+(24 if i%2==0 else 8) for i,v in enumerate(a)]
 d=Offset()
def poly(c,*pts):p(c,*sum((list(a) for a in pts),[]))
paths=[]
def pose(state,t,m=-1,variant=0,link=-1):
 canvas()
 blade=m>=0
 run=state in ['walk','run']
 dash=state in ['dash','evade','boost','plunge','rise']
 low=state=='low'
 air=state in ['jump','fall','jet','evade','drop'] or (13<=m<=19 or m in [22,23,27])
 a=t*math.pi/6
 bend=round(2*abs(math.sin(a))) if run else 0
 lean=0
 spread=8
 lift=0
 if state=='idle':bend=[0,0,1,1,2,2,1,1][t];lean=[0,1,1,1,0,0,-1,-1][t]
 if state=='run':lean=5;bend+=2
 if state=='low':bend=12+t%2;spread=13;lean=3
 if state=='start':lean=7-t;bend=5-t;spread=12-t
 if state=='stop':lean=t-6;bend=5-t;spread=14-t
 if state=='land':bend=[8,10,7,4,2,0][t];spread=13-t
 if state=='jump':lift=4+t;lean=2+t//2
 if state=='fall':lift=8-t;lean=3-t
 if state=='drop':lift=2;spread=3+t;lean=-t
 if state=='jet':lift=10-t;lean=t-4
 if dash:
  air=state!='dash'
  lean=[1,7,12,11,8,4][t];bend=[9,7,3,4,7,6][t] if not air else 1
  spread=[11,16,19,17,13,9][t];lift=[8,10,9,6,5,4][t]
  if state=='rise':lean-=7;lift+=3;spread-=7
  if state=='plunge':bend+=6;lean-=5;spread-=8
 if state=='watch':lean=[3,4,5,5,4,3,2,2][t];bend=[2,2,3,4,4,4,3,2][t];spread=12
 if state=='adjust':lean=[0,-1,-3,-4,-4,-2,1,1][t];bend=[0,1,2,1,0,1,2,1][t]
 if state=='brace':lean=[6,9,10,7,3,0,-1,1][t];bend=[8,12,13,10,7,4,3,2][t];spread=14
 if state=='recoil':lean=[-5,-9,-11,-8,-6,-5][t];bend=[1,2,4,6,5,4][t];spread=15
 if state=='flick':lean=[-1,2,7,9,6,3,1,-1][t];bend=[6,5,1,0,1,3,4,5][t];spread=14
 if state=='draw':lean=[-2,-4,-1,3,4][t];bend=[2,6,5,4,2][t];spread=11
 if state=='holster':lean=[5,3,-2,-3,1][t];bend=[4,3,2,1,0][t];spread=11
 if state=='run':lean+=round(2*math.cos(2*a));spread=12
 if state=='jump':bend=[7,4,0,-2,-2,0][t];lift=[1,2,4,7,10,12][t];lean=[6,5,4,3,2,1][t]
 if state=='fall':lean=[0,-1,0,2,4,6][t];spread=11
 if state=='jet':lean=[-5,-3,2,6,5,3,2][t];spread=10;lift=[5,11,14,12,8,7,5][t]
 if state in ['hurt','stun','fail']:lean=[-5,-8,-6,-3,-1,0][t];bend=t if state=='hurt' else 6-t;spread=12
 if state=='death':bend=[0,3,7,12,16,19,21,23][t];lean=-2*t;spread=11+t
 if state in ['guard','perfect']:lean=([0,2,4,6,6,5,4,3,2,1,1,0,-1,-1][t] if state=='guard' else t-4);spread=12;bend=3+int(t*.23)
 if state=='charge':bend=6+t%2;lean=-4;spread=13
 if blade:
  heavy=m in [8,9,10,11,12,16,21,23,25,27]
  lean=([-4,-6,-3,1,5,8,7,5,2] if heavy else [-2,-3,0,3,5,5,4,2,0])[t]
  bend=[2,4,3,1,0,1,3,4,2][t]
  if m in [2,4,5,7,12,20]:bend+=4;lean+=2
  if m in [6,9,14,19]:bend=7-t
  if m in [10,16,23]:bend=t
  spread=9+int(4*math.sin(math.pi*t/8))
  lift=4+int(5*abs(math.sin(t*.6)))
 if blade and m in [25,28]:bend+=3
 if blade and link>=0:
  bend+=[4,1,6,-3,4,7,2,5,-2,1,5,4][link]//(t+1)
  lean+=[7,-6,5,3,-2,9,-3,-4,3,5,2,-4][link]//(t+1)
 # Four stances share the exact grip and blade coordinates during contact.
 grip=(47+lean,53+bend)
 if blade:
  load=[1,2,2,1,0,0,1,2,1][t]
  if variant==1: # deep front lunge, rear knee almost touching floor
   lean+=4-load;bend+=5+load;spread+=5;lift+=3
  elif variant==2: # rising backhand, lifted front knee
   lean-=5-load;bend-=3;spread-=4;lift+=4
  elif variant==3: # reverse guard, trailing arm
   lean+=(-5 if t<4 else 3);bend+=2*load;spread+=3
 twist=round(4*math.sin(a)) if run else 0
 if blade:twist=([-6,-5,-4,0,5,7,6,3,1][t])*(-1 if variant in [2,3] else 1)
 if state in ['guard','flick']:twist=4
 if state=='saw':
  lean,bend,spread,twist,lift=saw_stance(t,variant)
  air=variant==5
 x=40+lean;y=48+bend
 hip=40+round(.52*lean)-twist//3
 # Trailing mantle and free gauntlet lag the shoulder.
 tail=[2,-2,-4,-3,1,4,6,7,5,1,-2,0][t%12] if run or blade else round(2*math.sin(a))
 length=31 if dash or run else 23
 p('702236',x-6,y-2,x-length,y+2+tail,x-length+8,y+5+tail,x-25,y+9+tail,x-7,y+6)
 l(x-8,y,x-length+4,y+3+tail,red,2)
 if not blade and state not in ['death','saw']:
  hand=(x-19-twist,y+11+twist)
  if state=='jet':hand=(x-20,y-5+t*2)
  if state=='adjust':hand=(x-13,y+8-t)
  if state=='brace':hand=(x-20,y+13)
  limb(x-6,y+3,*hand,6,steel,blue);joint(*hand,4,steel,shade)
 for z in [-1,1]:
  step=round((14 if state=='run' else 9)*math.cos(a)) if run else spread
  u=40+z*step
  v=75-(int((10 if state=='run' else 6)*max(0,z*math.sin(a))) if run else (lift+z*4 if air else 0))
  if dash and z<0:u-=7;v-=4
  if state=='death':u+=t*2
  if air and (state=='fall' or m in [15,16,18]):u-=z*5;v+=z*5
  if blade and variant==1 and z<0: u-=4;v-=3
  if blade and variant==2 and z>0: u+=5;v-=9-abs(t-4)
  if blade and variant==3: u-=z*4 if t<4 else -z*2
  k=(x+u)//2+4+(4 if low or air else 0)
  if blade and variant==1 and z<0:k-=7
  if blade and variant==3:k+=z*4
  limb(hip+z*2,y+11,k,v-11,8,D,steel);limb(k,v-10,u,v-4,7,steel,blue)
  joint(k,v-10,4,steel,shade);b(k,v-12,3,2,O);boot(u,v,steel,blue)

 if blade:
  # non-weapon hand braces the blade or opens for balance
  ex=x-13-variant*2;ey=y-5+load*2
  wrist=[(x-9,y+13),(x-25,y+9-load*3),(x-20,y-9-load*2),(x-29+load,y+1)][variant]
  limb(x-6,y+5,ex,ey,6,D,blue);limb(ex,ey,*wrist,7,steel,shade)
  joint(*wrist,4,steel,blue)
  p(red,x-6,y,x-21-load*3,y-3,x-16-variant*3,y+1,x-10,y+3)
 # engine pack and exhaust
 plate(x-17,y-5,10,19,steel,blue,K)
 for i in range(3):b(x-16,y+i*4,5,2,A if dash or state=='jet' else O)
 if dash:
  for i in range(3):p(A,x-16,y+i*4,x-34-i*3,y+i*4,x-16,y+i*4+2)
 if state=='jet':
  p(A,x-17,y+13,x-14,y+26,x-10,y+13);l(x-14,y+13,x-14,y+19,W,2)
 p(D,x-11,y-3,x+10,y-2,hip+9,y+15,hip-9,y+15)
 p(steel,x-9,y-2,x+10,y,hip+6,y+13,hip-8,y+12)
 for band in range(3):l(hip-6,y+6+band*3,hip+7,y+7+band*3,blue,1)
 b(hip-8,y+13,17,3,K);b(hip+twist//2,y+13,5,2,shade)
 l(x-13,y-1,x+6,y-2,blue,2)
 p(shade,x-4,y,x+12,y,x+9,y+9,x+5,y+11,x-4,y+4)
 b(x+6,y+3,4,3,A)
 # helmet
 h=y-14+(2 if dash else 0)+(4 if state in ['stun','death'] else 0);q=x+2+lean//3+twist//3
 e(q,h+6,10,9,K);e(q,h+5,9,7,steel)
 p(bone,q-9,h+4,q-5,h-2,q+4,h-2,q+10,h+2,q+8,h+4)
 b(q-3,h-2,4,5,shade);b(q-2,h-2,2,5,O)
 visor(q-2,h+5,13,A)
 p(blue,q,h+8,q+6,h+9,q+10,h+7,q+9,h+13,q+5,h+15,q,h+13)
 for n in range(3):b(q+3+n*2,h+10,1,3,K)
 joint(q-6,h+7,4,steel,blue);b(q-7,h+6,2,2,O)
 b(x-11,y-1,12,3,red)
 if blade or state=='charge':
  extra=([0,31,-43,67][variant]*([1,.6,0,0,0,0,0,-.55,-.92][t])) if blade else 0
  if blade and m==0 and t in [0,1,7,8]:
   extra=[[75,50,-10,-15],[-32,-32,7,10],[210,152,82,103],[-69,-61,-67,-84]][variant][[0,1,7,8].index(t)]
  if link>=0:extra=([94,172,-57,40,120,56,70,128,45,138,-42,93][link])/(t+1)
  angle=((forms[m][-1][t]+extra) if blade else 185+t*3)*math.pi/180
  ux,uy=math.cos(angle),math.sin(angle)
  hx,hy=grip
  reach=min(96-hx,42+(6 if m in [2,12,17,18,20,26] and 2<=t<=6 else 0))
  def pt(r,w=0):return (round(hx+ux*r-uy*w),round(hy+uy*r+ux*w))
  if uy>0:reach=min(reach,int((111-hy)/uy))
  if blade and not variant and link<0:paths[m].append([hx-40,hy-76,pt(reach)[0]-40,pt(reach)[1]-76])
  elbow=(x-6+int(ux*6),y+9+round(uy*8))
  if variant:elbow=[elbow,(x+4,y+12),(x-8,y-7),(x-13,y+1+load*3)][variant]
  limb(x-6,y,*elbow,7,steel,shade);limb(*elbow,*pt(5),7,steel,blue)
  if blade and t in [3,4,5] and m not in [2,12,17,18,20,26]:
   sign=1 if forms[m][-1][t]>forms[m][-1][t-1] else -1
   poly('205468' if not heavy else 'a74821',pt(reach-5,0),pt(reach-9,-14*sign),pt(16,0))
   l(*pt(reach-9,-12*sign),*pt(reach-4,-4*sign),A if not heavy else Y,1)
  l(*pt(-5),*pt(reach),K,6)
  energy=Y if m in [8,9,10,11,12,16,20,21,23] else A
  for width,c in [(7,K),(6,blue),(4,steel)]:
   poly(c,pt(11,-width),pt(reach,-width),pt(reach-5,width),pt(14,width))
  l(*pt(14,5),*pt(reach-5,5),energy,3);l(*pt(reach-5,5),*pt(reach,-5),W,2)
  l(*pt(15,-3),*pt(reach-7,-3),S,1)
  for n in range(3):l(*pt(17+n*4,2),*pt(20+n*4,-1),energy)
  l(*pt(10,-9),*pt(10,9),O,3);joint(*pt(5),4,M,S)
 elif state=='saw':
  saw_arms(x,y,t,variant)
 elif state=='flick':
  u=x+[10,14,19,23,21,17,14,10][t];v=y-7+t
  limb(x-7,y+7,u,v,8,M,bone)
  for n in [-1,1]:
   l(u,v,u+3,v+n*(8+min(t,7-t)*3),Y,4)
   l(u+2,v,u+5,v+n*(8+min(t,7-t)*3),W,2)
  joint(u,v,6,steel,Y)
 elif state in ['draw','holster']:
  phase=t if state=='draw' else 4-t
  limb(x-6,y+5,x+5+phase*2,y+13-phase*2,8,steel,bone)
  l(x+3,y+10,x+6+phase*6,y+28-phase*6,K,8)
  l(x+3,y+8,x+6+phase*6,y+26-phase*6,S,2)
  joint(x+6+phase,y+8,4,M,shade)
 elif state in ['guard','perfect','fail']:
  u=x+10+([0,2,4,6,8,9,10,10,9,8,8,7,6,5][t] if state=='guard' else 9-t)
  v=y-4+(t*3 if state=='fail' else ([-1,-2,-2,-3,-5,-5,-6,-5,-4,-4,-3,-2,-1,0][t] if state=='guard' else -t))
  limb(x-5,y+5,u,v,8,steel,shade);plate(u-4,v-6,9,16,blue,A if state!='fail' else O,K)
 elif state=='reload':
  u=x+6;v=y+2+abs(4-t)//2
  limb(x-4,y+6,u+6,v+7,7,M,shade)
  l(u-3,v+5,u+22,v-7,K,9);l(u-2,v+3,u+21,v-9,S,2)
  l(u+9,v+2,u+18,v-2,O,4)
  l(u+6,v+4,u+6,v+15-t, Y,4)
  joint(u+4,v+18-abs(t-5)*2,4,steel,S)
  if t<5:b(u+3,v+10-t,4,6,red);b(u+3,v+15-t,4,2,Y)
 elif dash or state in ['hurt','stun','death']:
  limb(x-5,y+6,x-16+t,y+(9 if dash else 4+t),7,steel,shade)
 else:
  limb(x-7,y+6,x+6,y+9,7,steel,blue)
 u=x-9+twist;v=y+2+(round(math.sin(a)*3) if run else -abs(twist)//2)
 joint(u,v,9,steel,blue)
 p(shade,u-9,v+2,u-7,v-5,u-2,v-8,u+4,v-7,u+9,v,u+4,v+5,u-6,v+5)
 p(bone,u-9,v+2,u-6,v-5,u-2,v-7,u+4,v-6,u+6,v-3)
 for i in [-5,0]:l(u+i,v+3,u+i+4,v-3,red,3)
 b(u-4,v+6,8,2,K);b(u-3,v+6,5,1,A)
legacy=sheet
sheet=Image.new("RGBA",(24*128,50*128))
for m in range(len(forms)):
 paths.append([])
 for variant in range(4):
  for t in range(9):
   pose('blade',t,m,variant)
   stamp((m*4+variant)*9+t+(144 if m==28 else 0))
   if m<24 and not variant:legacy.alpha_composite(edge(),((m*9+t)%24*128,(m*9+t)//24*128))
exec(open("Studio/scouts.py").read())
sheet.save("Source/art/duel.png")
sheet=legacy
frames={}
index=216
for state,n in zip('idle walk run start stop low jump fall land jet drop dash evade guard perfect fail reload charge hurt stun death'.split(),[8,12,12,5,5,4,6,6,6,7,5,6,6,5,6,6,9,6,6,6,8]):
 frames[state]=[index,n]
 for t in range(n):
  pose(state,t);stamp(index);index+=1
assert index<=360
for j in range(5):
 for t in range(3):
  canvas()
  a=(j-2)*math.pi/4
  def pt(r,w=0):
   return (round(49+math.cos(a)*(r-t*2)-math.sin(a)*w),round(54+math.sin(a)*(r-t*2)+math.cos(a)*w))
  limb(37,54,*pt(6,4),7,steel,shade)
  l(*pt(-2),*pt(29),K,7);l(*pt(3,-1),*pt(29,-1),S,3)
  l(*pt(11,4),*pt(26,4),D,5);l(*pt(13,4),*pt(24,4),blue,2)
  poly(steel,pt(-3,-6),pt(17,-6),pt(19,5),pt(-3,6))
  l(*pt(-2,-5),*pt(16,-5),S,2);l(*pt(4,-2),*pt(14,-2),A,2)
  l(*pt(27,-4),*pt(27,4),M,4);joint(*pt(2,5),4,M,S)
  l(*pt(12-t*3,5),*pt(21-t*3,5),O,5)
  for n in range(3):l(*pt(13-t*3+n*3,4),*pt(13-t*3+n*3,7),K)
  if t==1:b(46,45,5,3,Y)
  if t==2:poly(Y,pt(26,-8),pt(45,0),pt(26,8));l(*pt(26),*pt(40),W,3)
  stamp(360+j*3+t)
# Combat-ready blade overlays, independent from the running cycle.
for t in range(12):
 canvas()
 theta=math.radians([-36,-34,-32,-30,-31,-33,-25,-22,-19,-16,-20,-24][t])
 ax=48+int(t>=6)*4;ay=56+round(2*math.sin(t*math.pi/6))
 def grip_at(r,o):
  return (round(ax+math.cos(theta)*r-math.sin(theta)*o),round(ay+math.sin(theta)*r+math.cos(theta)*o))
 limb(36,55,ax,ay,6,steel,S)
 for w,c in [(6,K),(5,blue),(3,steel)]:
  poly(c,grip_at(7,-w),grip_at(39,-w),grip_at(34,w),grip_at(9,w))
 l(*grip_at(9,4),*grip_at(34,4),A,2)
 l(*grip_at(34,4),*grip_at(39,-4),W,2)
 l(*grip_at(7,-8),*grip_at(7,8),O,3)
 for i in [13,17,21]:l(*grip_at(i,1),*grip_at(i+2,-1),A)
 joint(ax,ay,4,steel,shade)
 stamp(860+t)
frames['guard']=[872,14]
for t in range(14):
 pose('guard',t)
 stamp(872+t)
exec(open("Studio/kinetic.py").read())
with open("Source/moves.gd","w") as out:
 out.write("extends RefCounted\n# Generated from Studio/forms.py and Studio/rig.py\n")
 for key,data in [('DATA',[f[:-1] for f in forms]),('PATHS',paths),('FRAMES',frames)]:
  out.write("const "+key+" = "+json.dumps(data).replace('], [','],\n[')+"\n")

