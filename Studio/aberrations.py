"""Bosses, left facing. Four breathing, four damage and four collapse frames."""
import brood as b
from brood import *
atlas=Image.new("RGBA",(1536,384))
for j in range(3):
 for f in range(12):
  canvas()
  a=f*pi/2
  broken=f>=4
  ch=max(0,f-7)
  x=64+(f%2)*ch*2;y=63+round(2*cos(a))+ch*4
  g=[gold,ice,'#fa5c97'][j]
  h=['#974346','#526a92','#974367'][j]
  if j==0:
   for z in [-1,1]:
    for k in range(3):
     u=x+z*(24+k*10);v=y-7+k*7
     sinew((u,v),(u-z*5,103+2*sin(a+k)),12,meat)
     carapace(u,99,10,iron,zinc)
    for k in range(4):
     u=x+z*(12+k*9)
     horn(u,y-20,u+z*13,y-44+int(4*sin(a+k)),7)
    mass(x+z*29,y,20,21,red)
    if not broken or z>0:carapace(x+z*39,y-4,17,iron,h)
   mass(x,y,33,30,meat)
   jaw(x,y+3,26,13+f%4*2)
   for z in [-1,1]:
    horn(x+z*21,y,x+z*17,y+21,6)
    eye(x+z*13,y-9,7,g)
   if not broken:carapace(x,y-23,15,iron,bone)
  elif j==1:
   for k in range(8):
    u=x+round(15*cos(k*1.1))
    v=y
    for t in range(11):
     q=(u-5+round(5*cos(t*.57+a+k)),v+round(sin(k*.27+.15+t*.19)*4))
     sinew((u,v),q,max(2,9-t),C[1])
     u,v=q
     if t%2==0:oval(u,v,1,1,ice)
   for r,c in [(42,K),(39,iron),(37,h),(33,meat),(29,D)]:oval(x+11,y,r,r,c)
   for k in range(17):
    q=k*2*pi/17+f%4*.045
    u=x+11+round(35*cos(q));v=y+round(35*sin(q))
    if not broken or k%2:carapace(u,v,7,iron,zinc)
    else:mass(u,v,6,6,red)
   for k in range(36):
    r=30-k*.55
    u=x+11+round(r*cos(k*.27));v=y+round(r*sin(k*.27))
    mass(u,v,5,5,h if k%2 else red)
   x-=14
   mass(x,y,21,22,C[1]);eye(x-6,y-4,13,g);jaw(x-2,y+12,12,6)
  else:
   for z in [-1,1]:
    for k in range(4):
     u=x+z*(19+8*k);v=y-8+k*5
     horn(u,v,u+z*12,v-37+k*2,8)
     sinew((x,y),(u,v+12),11,meat)
     if not broken or k%2:carapace(u,v,10,iron,h)
     else:eye(u,v,5,g)
     horn(u,v+6,u+z*6,v+21,4)
    for i in range(3):
     u=x+z*(8+i*7)
     horn(u,y-12,u+z*5,y-49+i*9,6)
   mass(x,y,24,27,C[6])
   for k in range(4):
    for z in [-1,1]:
     line((x+z*18,y+k*6),(x+z*3,y+k*6+5),D,6)
     line((x+z*18,y+k*6),(x+z*3,y+k*6+5),bone,3)
   jaw(x,y-1,12,5+f%4)
   for i in [-1,0,1]:eye(x+i*12,y-11+abs(i)*3,6 if not i else 4,g)
   if not broken:carapace(x,y-21,11,'#602a55',gold)
  if broken:
   for i in range(3):
    u=x+R.randint(-12,12)
    line((u,y),(u+R.randint(-4,4),y+R.randint(10,31)),red,3)
   mass(x,y+12,10+f%3,9,red);eye(x,y+12,5,g)
  for i in range(ch*2):
   u=x+R.randint(-34,34);v=y+R.randint(-29,21)
   mass(u,v,7,6,D,red);line((u,v),(u-5,v+17),meat,3)
  sprite=outlined()
  if ch:
   yy,xx=np.mgrid[:128,:128]
   direction=np.arctan2(yy-64,xx-64)+pi+(xx*7+yy*17)%9*.012
   radius=np.hypot(xx-64,yy-64)
   tear=(direction<ch*pi*.5)&(radius>24-3*ch+np.sin(direction*11)*4)
   body=np.array(sprite)
   body[tear]=0
   # Light catches the broken rim of the exposed pulsing core.
   edge=np.array(Image.fromarray(tear.astype('uint8')).filter(ImageFilter.MaxFilter(5)))>0
   body[edge & ~tear & (body[:,:,3]>0)]=[241,61,44,255]
   sprite=Image.fromarray(body)
  put(atlas,j*12+f,sprite,128,12)
atlas.save(out/'aberrations.png')

