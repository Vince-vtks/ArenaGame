"""Rebuild the cylinder, aim/recoil atlas and short mechanical effects."""
from pathlib import Path
import struct, wave
def helpers(name, stop):
    code = Path("Studio",name+".py").read_text()
    exec(code[:code.index(stop)],globals())
helpers("art",'exec(open("Studio/actors')
helpers("actors",'exec(open("Studio/rig')
helpers("rig","legacy=sheet")
sheet=Image.new("RGBA",(24*128,5*128))
for back in range(2):
 for j in range(17):
  for t in range(3):
   canvas()
   a=(j-8)*math.pi/16-t*.07
   def pt(x,y=0):
    return round(47+(x-t*2)*math.cos(a)-y*math.sin(a)),round(54+(x-t*2)*math.sin(a)+y*math.cos(a))
   if back:
    limb(34,50,45,59,8,D,blue)
    limb(45,59,*pt(1,5),7,M,shade)
    joint(40,54,6,steel,bone)
   else:limb(34,56,*pt(0,4),7,steel,shade)
   poly(K,pt(-3,-6),pt(23,-6),pt(23,1),pt(8,3),pt(1,9),pt(-5,8))
   l(*pt(0,0),*pt(-2,9),O,4)
   l(*pt(6,-3),*pt(23,-3),blue,5)
   l(*pt(5,-5),*pt(23,-5),W)
   l(*pt(13,-2),*pt(22,-2),A,2)
   l(*pt(21,-7),*pt(21,0),S,3)
   joint(*pt(6,-1),6,steel,Y)
   for q in range(5):e(*pt(6+3*math.cos(q*1.257+t),-1+3*math.sin(q*1.257+t)),1,1,K)
   e(*pt(6,-1),1,1,A)
   joint(*pt(-1,5),4,M,S)
   if t==2:
    poly(A,pt(21,-3),pt(30,-10),pt(29,-5),pt(45,-3),pt(29,0),pt(30,4))
    l(*pt(22,-3),*pt(35,-3),W,3)
   stamp(back*51+j*3+t)
for t in range(9):
 pose('cylinder',t)
 x=52+abs(t-4)
 y=53+abs(t-4)//2
 limb(34,60,x-2,y+4,7,steel,S)
 l(x-3,y+1,x+20,y-8,K,8)
 l(x-2,y-2,x+18,y-10,S,2)
 l(x+9,y-3,x+18,y-7,A,2)
 joint(x+4,y,6,steel,Y)
 for j in range(5):e(round(x+4+3*math.cos(j*1.257+t)),round(y+3*math.sin(j*1.257+t)),1,1,K)
 z=abs(t-4)*2
 if t<5:l(x+4,y+z+3,x+5,y+z+7,A,3)
 limb(42,65,x+6,y+z+5,6,M,shade)
 joint(x+6,y+z+5,4,steel,S)
 stamp(102+t)
sheet.save('Source/art/cylinder.png')

for name,length in [('latch',.134),('bore',.35),('arc',.26)]:
 data=[]
 prev=0
 for i in range(int(44100*length)):
  t=i/44100
  noise=random.uniform(-1,1)
  prev=.88*prev+.12*noise
  if name=='latch':
   u=t%0.064
   x=(.6*math.sin(u*(12500-u*75000))+.38*noise)*math.exp(-u*53)
  elif name=='bore':
   x=math.tanh(6*prev+math.sin(380*t+18*(1-math.exp(-45*t))))*math.exp(-12*t)+noise*.3*math.exp(-70*t)
  else:
   x=math.tanh(noise*1.2+math.sin(4800*t*math.exp(-6*t)))*math.exp(-18*t)+prev*math.exp(-8*t)
  data.append(int(26000*x*min(1,(length-t)*200)))
 with wave.open("Source/art/"+name+".wav","wb") as w:
  w.setparams((1,2,44100,0,'NONE','NONE'))
  w.writeframes(struct.pack('<%dh'%len(data),*data))


# Repeating vertical reactor bay, repeat pitch identical to the level.
new(216,208)
for x in [46,170]:
 for i in range(-1,5):
  y=i*52
  l(x,y,x+(1 if x==46 else -1)*47,y+35,'17152e',10)
  l(x,y-2,x+(1 if x==46 else -1)*47,y+32,'57405e',2)
 for k,c in enumerate(['16142c','4b3657','271e40','352445','594463','17152e']):
  b(x-8+k*3,0,3,208,c)
 for y in range(4,208,26):plate(x-10,y,22,10,'392744','795367','15152c')
for i,c in enumerate(['14132b','4a2d4d','291e3c','16152c','413054','185263','163445','174054']):
 b(69+i*5,0,78-i*10,208,c)
for y in range(3,208,8):
 b(96,y,24,1,'24707a')
 b(99,y+1,3,6,'1e5968')
for y in [21,158]:
 for side in [-1,1]:
  l(108+side*41,y+9,108+side*66,y+29,'120f29',7)
  l(108+side*41,y+8,108+side*66,y+28,'a2615d',2)
 plate(61,y,94,22,'3d3053','845265','14132b')
 b(68,y+5,80,10,'221933')
 for x in range(71,147,7):
  b(x,y+7,4,5,'92515d')
  b(x,y+7,3,2,'df885c')
for r,c in [(54,'141329'),(50,'65405d'),(48,'302340'),(42,'17172e'),(34,'4b3656'),(32,'241932'),(27,'14152c'),(24,'185162'),(21,'1e344b')]:
 e(108,102,r,r,c)
for i in range(24):
 a=i*math.pi/12
 def ray(r):return round(108+r*math.cos(a)),round(102+r*math.sin(a))
 l(*ray(37),*ray(47),'15132c',5)
 l(*ray(38),*ray(44),'986072' if i%3==0 else '543553',2)
 if i%3==0:e(*ray(29),2,2,'c07a60')
p('328291',110,84,96,105,106,105,103,119,120,98,110,98)
save('reactor')
