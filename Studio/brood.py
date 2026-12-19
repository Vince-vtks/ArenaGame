"""Parametric pixel rigs for the ten creatures. World pivot at (64,84)."""
import math,random
from pathlib import Path
from PIL import Image,ImageDraw,ImageFilter
import numpy as np
from math import sin,cos,pi
out=Path('Source/art')
K='#110d21'; D='#42142b'; meat='#8b1c3c'; red='#de3542'; pink='#ff9376'; bone='#ffe2ad'; white='#fffae4'
iron='#303150'; zinc='#75819c'; ice='#56ffcf'; gold='#ffb03d'; ash='#978295'
C=['#d53947','#a43663','#cb4541','#922a48','#c62356','#c04429','#ae2547','#cb354c','#c25c3e','#993570']
G=['#ffe453','#b9ff41',ice,gold,'#ffec75','#ff782f','#57fff4','#ff403a','#fff649','#ea7aff']
R=random.Random(44)
def canvas(size=(128,128)):
 global im,d
 im=Image.new('RGBA',size);d=ImageDraw.Draw(im)
def oval(x,y,r,h,c):d.ellipse((round(x-r),round(y-h),round(x+r),round(y+h)),c)
def line(a,b,c,w=1):d.line([tuple(map(round,a)),tuple(map(round,b))],c,w)
def poly(c,*pts):d.polygon([tuple(map(round,p)) for p in pts],c)
def outlined():
 m=im.getchannel('A').filter(ImageFilter.MaxFilter(3))
 bg=Image.new('RGBA',im.size,K);bg.putalpha(m);bg.alpha_composite(im);return bg
def mass(x,y,r,h,c,light=pink):
 oval(x,y,r+1,h+1,K);oval(x,y,r,h,D);oval(x-1,y-1,r-1,h-1,c)
 line((x-r+2,y-2),(x-2,y-h+1),light,2)
 line((x-r+2,y+2),(x-1,y-h+4),light)
def sinew(a,b,w,c):
 line(a,b,K,w+2);line(a,b,D,w)
 line((a[0]-1,a[1]-1),(b[0]-1,b[1]-1),c,max(2,w-2))
 line((a[0]-2,a[1]-2),(b[0]-2,b[1]-2),pink)
def horn(x,y,u,v,r=4):
 poly('#934151',(x-r,y),(x+r,y),(u,v))
 poly(bone,(x-r+1,y-1),(x+1,y),(u,v))
 line((x-r+1,y-2),(u,v),white)
def eye(x,y,r,c):
 oval(x,y,r+2,r+1,K);oval(x,y,r,r,c);line((x+1,y-r),(x+1,y+r),D,2);oval(x-1,y-1,1,1,white)
def jaw(x,y,w,gap):
 poly(K,(x-w,y-3),(x+w,y-2),(x+w-1,y+gap),(x-2,y+gap+1))
 for i in range(-w+2,w,4):
  poly(bone,(x+i-1,y-2),(x+i+1,y-2),(x+i,y+2+i%3))
  line((x+i+1,y+gap),(x+i+1,y+gap-2),white)
 line((x-2,y+gap+1),(x+w,y+gap),red,2)
def carapace(x,y,r,c,h):
 poly(K,(x-r-2,y),(x-r+2,y-r),(x+2,y-r-2),(x+r+2,y-2),(x+r,y+r),(x-4,y+r-1))
 poly(c,(x-r,y),(x-r+3,y-r+2),(x+2,y-r),(x+r,y-1),(x+r-2,y+r-2),(x-3,y+r-3))
 line((x-r+2,y-2),(x,y-r+1),h,2);line((x,y-r+1),(x+r-1,y),h)
 for j in range(3): line((x+j*3-5,y-1),(x+j*3-2,y+3),K,2)
def sinpos(j,f):
 if j>=7:
  phase,t=divmod(f,6)
  return [0,2,t-2,t//2,6-2*t,0,-6+t,-2*t][phase],[0,1,t//2,t,6-t,5-t,2+t,4*t][phase],phase==1,phase in (2,3),phase==4,phase==6,phase==7,t,phase
 slot=(f-12)//10 if 12<=f<52 else -1
 t=(f-12)%10 if slot>=0 else f%6
 dx=[-1,0,1,1,2,1][f%6];dy=0
 if slot>=0:
  dx=[-2,-3,-5,-8,3,10,7,5,3,1][t]+(4 if slot==1 else 0)
  dy=[1,2,3,5,0,-2,-1,1,2,0][t]+[0,4,-4,-1][slot]
 if f>=52:dx=-8+f%4*2;dy=2+f%4 if f<56 else 9-f%4
 if f>=60:dx=-(f-60)*2;dy=(f-60)*3
 return dx,dy,6<=f<12,slot>=0 and t<4,slot>=0 and 4<=t<7,52<=f<60,f>=60,t,slot
def beast(j,f,struggle=None):
 canvas()
 dx,dy,walk,wind,hit,stun,dead,t,slot=sinpos(j,f)
 a=f*pi/3; c=C[j]; g=white if wind else G[j]
 if struggle:
  cut,t=struggle
  dx=[1,4,0,-4,4,-5][t];dy=[0,-3,1,4,0,4][t]+(6 if cut==3 else 0)
  a=t*1.72;stun=True
 x=64+dx;y=[60,64,58,56,60,54,51,59,58,56][j]+dy+round(1.7*cos(a))
 gait=round(cos(a)*9) if walk else 0
 if dead: y=min(y,78)
 if j==4:
  y=max(y,34)
  for side in (-1,1):
   u=x+side*(30+int(sin(a)*6));v=y+round(cos(a)*18)-(12 if wind else 0)
   if hit:v=y+16
   for k in range(4):
    q=(u+side*(9-k*6),v+17-k)
    poly(['#661c46','#921b4c'][k%2],(x,y),(u,v-12),q)
    line((u,v-12),q,pink if not k else c,2)
   sinew((x,y),(u,v-12),4,c);horn(u,v-12,u+side*7,v-22,3)
   line((x+side*4,y+3),(x+side*9,y+15),c,5);horn(x+side*9,y+15,x+side*4,y+21,3)
 elif j==1:
  for side in [-1,1]:
   hip=(x+side*12,y+6)
   for z in [-1,1]:
    foot=(64+side*16+z*(4+gait),82-max(0,int(z*side*sin(a)*7))*int(walk))
    knee=(hip[0]-6+z*4,hip[1]+6-z*3)
    sinew(hip,knee,7,c);sinew(knee,foot,5,c);line(foot,(foot[0]+5,foot[1]),bone,2)
  mass(x-6,y+1,17,8,c)
  line((x-18,y),(x-28,y+4),c,4);horn(x-28,y+4,x-37,y+int(8*sin(a)))
 elif j>=7:
  for z in [-1,1]:
   foot=(64+z*(12+gait),82-max(0,int(z*sin(a)*8))*int(walk))
   elbow=(x+z*15,y+9)
   sinew((x,y+3),elbow,6,c);sinew(elbow,foot,5,c)
   horn(*foot,foot[0]+8,83)
  for n in range(3):
   path=[(x-8+i*2,y+3+round(4*sin(i*.5+n+a))+n*3) for i in range(9)]
   d.line(path,D,4);d.line(path,c,2)
 else:
  width=[9,8,7,11,8,15,12][j];size=[6,6,5,8,5,11,9][j]
  for z in [-1,1]:
   foot=(64+z*(width+gait),82-max(0,int(z*sin(a)*8))*int(walk))
   knee=(x+z*width+4+z*gait//2,round((y+88)/2))
   sinew((x+z*4,y+6),knee,size+1,c);sinew(knee,foot,size,c)
   mass(*knee,4,3,c);line((foot[0]-2,foot[1]-2),(foot[0]+4,foot[1]-1),D,5)
   for n in [0,3]:line((foot[0]+n,foot[1]-2),(foot[0]+n+3,83),bone)
 if j==6:
  for k in range(6):
   u=x-6-k*4;v=y+17+int(sin(a+k*.8)*4)
   poly('#751231',(x,y-8),(u-10,v+13-k),(u-6,v-3))
   line((x,y-7),(u-7,v),red)
 w=[9,13,9,13,7,17,14,9,11,12][j]
 mass(x,y,w,8 if j in [1,4] else 11,c)
 for k in range(3):
  v=y-4+k*5
  line((x-w+2,v-1),(x+1,v+2),D,4)
  line((x-w+2,v-2),(x+1,v+1),bone,2)
  line((x+2,v+1),(x+w-1,v-1),pink,2)
 if j in (0,1,3,5,6):
  for i in range(3):
   u=x-w+i*4
   horn(u,y-7-i,u-9+i*3,y-14-i*3)
 stretch=18 if hit else -7 if wind else 0
 if j==1:
  u=x+13+stretch//2;v=y-4+(3 if wind else 0)
  mass(u,v,11,10,c);horn(u-4,v-6,u+16,v-14,6)
  eye(u+5,v-2,3,g);jaw(u+6,v+5,9,5+int(hit)*4)
  horn(u+9,v+6,u+12,v+15,2)
 elif j==2:
  for i in range(3):
   d.line([(x-7,y-5),(x-16-i*4,y+4+i),(x-13-i*4,y+15+round(sin(a+i)*3))],c,3)
  mass(x+1,y-9,11,10,c);eye(x+5,y-10,7,g)
  u=x+23+stretch//2
  sinew((x+1,y+4),(u,y),10,c)
  for n in range(3):line((u-n*5,y-4),(u+2-n*5,y+4),bone,2)
  oval(u+4,y,3,4,K);oval(u+4,y,2,3,g)
 elif j>=7:
  mass(x-3,y-7,11,10,c)
  for i in range(2+j-7):
   v=y-7-i*4
   horn(x-8,v,x-20-i*2,v-7)
  length=[28,21,24][j-7]+(t if wind else -4 if hit else 0)
  for i in range(3 if j==8 else 1):
   v=y-1+i*5-(5 if j==8 else 0)
   sinew((x,v),(x+length,v-2),6,c)
   line((x+5,v-3),(x+length,v-5),bone,2)
   line((x+length,v-5),(x+length,v+1),iron,3);oval(x+length+1,v-2,1,2,g)
  for tendon in range(3):
   u=x-6+tendon*6
   v=y+9+round(3*sin(a+tendon))
   d.line([(u,y+1),(u-3,v),(u+3,v+4),(u+1,v+9)],D,4)
   d.line([(u,y+1),(u-3,v),(u+3,v+4),(u+1,v+9)],pink,1)
  if j==9:
   for i in range(6):
    ang=a*.33+i*pi/3
    oval(x-2+13*cos(ang),y-6+13*sin(ang),3,3,g)
   carapace(x+4,y+8,6,iron,ash)
  eye(x,y-8,6 if j!=8 else 4,g)
  if j==8:
   eye(x-7,y-4,2,g);eye(x+7,y-6,2,g)
  jaw(x,y+7,6,4)
 else:
  if j!=4:
   for z in [1,-1]:
    r=12 if j in [3,5,6] else 8
    u=x+z*(r+3)
    v=y-3+int(z*cos(a)*2)
    hand=(x+(22 if z==1 else -14)+stretch+z*gait//2,y+10+round(3*sin(a))-(18 if wind else (slot*4 if hit else 0)))
    hand=(min(103 if j in [3,0,6] else 113,hand[0]),hand[1])
    if struggle: hand=(x+z*19,y-5+round(z*sin(a)*12))
    if j==5 and wind:hand=(x+z*22,y-22)
    if j==6 and z<0:hand=(x-20,y-12+round(sin(a)*5))
    sinew((x,v),(u,v),r,c);sinew((u,v),hand,r-1,c)
    mass(u,v,r-2,r-3,c)
    if j==3 and z>0:
     q=hand[0]-2;h=y-17
     poly(K,(q-8,h+5),(q+7,h),(q+10,h+34),(q-4,h+40))
     poly(iron,(q-7,h+6),(q+5,h+2),(q+7,h+32),(q-3,h+37))
     line((q+4,h+3),(q+7,h+32),zinc,3)
     for n in range(3):horn(q,h+10+n*8,q+12,h+5+n*8,3)
     eye(q-1,h+18,3,g)
    elif j==5:
     mass(*hand,11,10,c);carapace(*hand,9,iron,bone)
     for i in range(3):oval(hand[0]-5+i*5,hand[1]+6,2,3,pink)
    else:
     mass(*hand,5,5,c)
     for i in range(3):
      horn(hand[0]+i*3-3,hand[1],hand[0]+i*3+(14 if hit else 6),hand[1]+(2 if hit else 8)+i,2)
     if j==6:carapace(u,v,8,iron,gold)
  u=x+4;v=y-(7 if j==5 else 10)
  mass(u,v,8,7,c)
  if j==6:
   for i in range(-2,3):horn(u+i*4,v-4,u+i*7,v-18+abs(i)*3)
   eye(u+1,v-2,4,g)
  elif j==4:
   horn(u-3,v-4,u-12,v-12);eye(u+3,v,3,g)
  else:
   if j==0:horn(u-1,v-3,u-12,v-12)
   if j==3:carapace(u-1,v-1,8,iron,ash)
   if j==5:eye(u-4,v,2,g)
   eye(u+4,v-1,3,g)
  jaw(u+4,v+5,6,3+int(hit)*4+int(stun)*2)
 if struggle:
  v=y+1
  for i in range(t+1):
   u=x-6+i*2
   if cut==0:u=x;v=y-11+i*4
   elif cut in [2,5]:v=y+7-i*3
   elif cut==3:v=y-8
   line((u,v),(u+3,v-1),K,3);line((u,v),(u+3,v-1),red)
 return outlined()

def put(sheet,idx,img,tile=128,cols=24):
 sheet.alpha_composite(img,(idx%cols*tile,idx//cols*tile))
if __name__=='__main__':
 atlas=Image.new("RGBA",(3072,128*26))
 pain=Image.new("RGBA",(3072,128*16))
 for j in range(10):
  for f in range(68 if j<7 else 48):
   img=beast(j,f)
   x,y,u,v=img.getbbox()
   assert min(x,y,128-u,128-v)>0,(j,f,img.getbbox())
   put(atlas,j*68+f if j<7 else 476+48*(j-7)+f,img)
  for cut in range(6):
   for t in range(6):put(pain,j*36+cut*6+t,beast(j,t,(cut,t)))
 atlas.save(out/'brood.png')
 pain.save(out/'wounds.png')
 print('620 enemy frames, 360 resistance frames')

