# Three observer rigs. Eight phases of six frames per variant.
for j,(c,h,g) in enumerate([('962844','ff775e','ff3c48'),('9d561d','ffc448','fff682'),('5d3291','e387ff','ff4df6')]):
 for f in range(48):
  canvas()
  state,t=divmod(f,6)
  x=40+[[0,1,1,0,-1,-1][t],2,t-2,2+t//2,4-t,0,-6+t,-2*t][state]
  y=48+[[0,0,1,2,2,1][t],int(math.cos(t*2)*2),t//2,2+t//2,6-t,5-t,2+t,4*t][state]
  for side in (-1,1):
   stride=round(11*math.cos(t*math.pi/3)) if state==1 else 8+int(state==3)*4
   u=40+side*stride
   v=75-(round(max(0,side*math.sin(t*math.pi/3))*7) if state==1 else 0)
   limb(x,y+6,u-2,v-10,6,D,c);limb(u-2,v-10,u,v-4,5,steel,h);boot(u,v,c,shade)
  p(c,x-6,y-9,x-26,y+22,x-15,y+16,x-9,y+22,x+7,y+6)
  l(x-6,y-9,x-26,y+22,h,2)
  plate(x-9,y-5,17,18,steel,c,D)
  joint(x,y-10,9,c,h)
  visor(x,y-13,11,g if state!=7 else S)
  b(x+3,y-6,5,3,S)
  if j==0:spike(x-6,y-12,x-10,y-26,h,W)
  if j==1:
   for i in range(3):plate(x-16+i*5,y-20+i*2,5,14,c,h,D)
  if j==2:
   for a in range(0,360,45):
    ang=math.radians(a+t*4);e(x+int(14*math.cos(ang)),y-12+int(14*math.sin(ang)),1,1,g)
   joint(x-12,y,7,c,h)
  kick=[0,5,t//2,5-t,t*2,7-t,6,2][state]
  incline=[7,8+t,6-t,2-t//2,-4+t,3+t,9,13][state]
  u=x+35-kick;v=y+incline
  limb(x-6,y+5,u-10,v+4,6,steel,S)
  l(x,y,u,v,K,8);l(x,y-2,u,v-2,S,2);l(x+4,y,u,v,c,3)
  plate(x+8,y-5,11,6,c,h,D);joint(x-5,y+2,6,c,h)
  for n in range(j+1):b(u-4-n*4,v-3,2,7,g)
  if state==3:
   limb(x-6,y+5,x+14+t,y+10-t,5,c,h)
   joint(x+14+t,y+10-t,4,steel,shade)
   b(u-3,v-4,2+t,2,W)
  if state==4 and t<3:
   p(Y,u,v-5,u+16-2*t,v,u,v+5);l(u,v,u+10,v,W,2)
  if state==7:
   for n in range(5):b(x-12+n*6,y-t*n-4,3,2,h)
  stamp(1008+j*48+f)
