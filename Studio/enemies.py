for j in range(7):
 for f in range(68):
  canvas()
  slot=(f-12)//10 if 12<=f<52 else -1
  t=(f-12)%10 if slot>=0 else 0
  wind=slot>=0 and t<4
  strike=slot>=0 and 4<=t<7
  stun=52<=f<60
  dead=f>=60
  phase=math.pi*f/3
  # Each action has its own anticipation, extension and return.
  dx,dy=(0,0)
  if f<6:dx=[-1,0,1,1,2,1][f]
  if slot>=0:
   dx=[[-2,-3,-5,-8,3,10,7,5,3,1],[0,2,4,5,9,13,12,8,5,2],[-2,-4,-6,-5,0,3,6,4,3,1],[0,-3,-6,-9,-5,6,9,7,3,0]][slot][t]
   dy=[[1,2,3,5,0,-2,-1,1,2,0],[1,3,5,7,7,6,4,3,2,0],[2,4,8,10,-4,-6,-2,4,2,1],[-1,-3,-5,-6,-4,0,6,8,5,2]][slot][t]
  if stun:dx=-8+f%4*2;dy=2+f%4 if f<56 else 9-f%4
  if dead:dx=-(f-60)*2;dy=(f-60)*3
  x=40+dx
  y=[51,57,51,46,53,42,38][j]+dy+int(2*math.cos(phase))

  if j==6:y=max(26,y)
  c,h,g=[('892c52','fc6760','ffc642'),('602c78','cc52bd','97ff76'),('205866','69aaa1','ff5050'),('4b4575','a191c9',Y),('9e314a','ff9739','ffff8b'),('87412b','dc9652','ff5b29'),('45235c','af5780','ffbc48')][j]
  if wind:g=W
  if stun or dead:g=S
  if j==4:
   for z in [1,-1]:
    u=x+z*(31 if strike else 24+slot);v=y+int(13*math.cos(phase))-(15 if wind else 0)+slot*5+(13 if dead else 0)
    p(c,x,y,u,v,u-z*7,v+11,u-z*14,v+9,x,y+12)
    l(x,y,u,v,h,3)
    for k in range(3):l(u-k*z*5,v+k*2,u-5*z-k*z*5,v+k*2+9,h)
    l(x+z*6,y+5,x+z*12,y+16,S,2);l(x+z*12,y+16,x+z*6,y+19,W)
   joint(x,y,10,c,h);joint(x+2,y,7,K,h);e(x+3,y,4,4,g);b(x+3,y-2,2,5,K)
  else:
   for z in [-1,1]:
    for q in ([-11,11] if j==1 else [0]):
     u=x+q+z*(int(8*math.cos(phase)) if 6<=f<12 else 8)
     v=75-(int(5*max(0,z*math.sin(phase))) if 6<=f<12 else 0)
     w=5 if j<3 else 9
     limb(x+q,y+6,u-3,v-8,w,c,h);limb(u-3,v-8,u,v-3,w,steel,h);boot(u,v,c,h)
   if j<=1:
    e(x,y,18 if j else 11,11,c)
    for i in range(4):
     u=x-12+i*5;spike(u,y-5,u-7,y-18+i,h,bone)
     l(u,y-4,u+3,y+6,h,2)
    joint(x+11,y-3,9,c,h);visor(x+9,y-7,11,g)
    b(x+10,y,12,5,K)
    for i in range(4):spike(x+12+i*3,y,x+11+i*3,y+6,bone,W)
    if j:spike(x+15,y-4,x+32,y-15,h,W)
    else:
     u=x+(33 if strike else 13+slot*2);v=y+([-16,4,-21,-8][slot] if wind else (slot*6-7 if strike else 6))
     limb(x-6,y,u,v,6,c,h);joint(x-6,y,6,c,h)
     for i in range(3):l(u,v+i*3,u+10,v-7+i*3,bone,2)
   else:
    plate(x-11,y-5,22,22,c,h,D);joint(x+2,y-9,10,c,h);visor(x,y-11,13,g)
    if j==2:
     y+=slot*2 if wind else 0
     p(c,x-7,y-16,x-21,y+21,x-5,y+15,x+2,y-7)
     l(x-7,y-16,x-21,y+21,h,2)
     plate(x+2,y+2,29,8,steel,S,K);b(x+12,y+4,16,2,g);joint(x-4,y+3,6,c,h)
     b(x+8,y-3,9,4,K);b(x+13,y-2,5,2,g)
    if j==3:
     u=x+(25 if strike else 12)+slot*2
     joint(x-9,y,10,c,h);plate(u-4,y-15,15,40,steel,h,K)
     for i in range(4):plate(u-6,y-12+i*9,13,9,c,h,D)
     b(u+6,y-6,3,22,g);b(x-17,y-5,4,8,O)
    if j in [5,6]:
     for z in [-1,1]:
      u=x+z*19;v=y+([-9,7,-18,-22][slot] if wind else [14,6,22,29][slot] if strike else 10)
      spike(u,y,u+z*7,y-21,h,bone);joint(u,y,11,c,h)
      limb(u,y,u+z*3,v,10,steel,S);plate(u+z*3-8,v-6,17,15,c,h,D)
      for i in range(3):b(u+z*3-5+i*4,v,2,6,g)
     joint(x,y+7,9,D,h);e(x,y+7,5,5,g);b(x-2,y+4,4,4,W)
     if j==6:
      for i in [-1,0,1]:spike(x+i*7,y-15,x+i*11,y-30,h,Y)
      for z in [-1,1]:l(x+z*22,v,x+z*35,max(-4,v-22),Y,3)
  if slot>=0:
   # biomechanical second limb, telescoping spine, or muzzle
   progress=[0,2,4,6,11,15,12,7,3,0][t]
   u=x+8+progress+(5 if strike else 0)
   v=y+[-5,9,-14,-21][slot]+(slot*7 if strike else 0)
   if j in [2,4]:
    joint(u,v,4 if wind else 6,c,g)
    if wind: e(u+3,v,1+t,1+t,g)
    if strike:l(u+4,v,u+14,v+(slot-1)*3,g,3)
   elif j in [0,1,3,5,6]:
    limb(x-6,y+3,u,v,6,c,h);joint(u,v,5,c,h)
    for k in range(3):l(u,v+k*3,u+10,v+k*3+slot*4-7,bone,2)
  if dead:
   for i in range(5):b(x-12+i*7,y-14-(f-60)*i,3,3,h)
  stamp(384+j*68+f)
sheet.save('Source/art/legion.png')
