from PIL import Image,ImageDraw,ImageFont,ImageFilter
import math,random
random.seed(13)
R=random.randint
C=random.choice
def col(c):return '#'+c if type(c)==str else c
def new(w,h):
 global im,d
 im=Image.new('RGBA',(w,h));d=ImageDraw.Draw(im)
def b(x,y,w,h,c):d.rectangle((x,y,x+w-1,y+h-1),col(c))
def l(x,y,u,v,c,w=1):d.line((x,y,u,v),col(c),w)
def p(c,*a):d.polygon(a,col(c))
def e(x,y,w,h,c):d.ellipse((x-w,y-h,x+w,y+h),col(c))
def save(n):im.save('Source/art/'+n+'.png')
K='0e1020';D='24233e';M='495174';S='8596ae';W='fff3cd';O='ff592a';Y='ffb63f';A='55ffee';T='127380';F='ce3445'
def edge():
 mask=im.getchannel('A').filter(ImageFilter.MaxFilter(3))
 bg=Image.new('RGBA',im.size,col(K));bg.putalpha(mask);bg.alpha_composite(im);return bg
def plate(x,y,w,h,c,hli,shade):
 b(x,y,w,h,shade);b(x,y,w,h-3,c);b(x+1,y,w-2,2,hli);l(x,y+2,x,y+h-3,hli);b(x+w-2,y+2,2,h-2,shade)
 for i in [x+2,x+w-4]:b(i,y+3,2,2,K);b(i,y+3,1,1,S)
exec(open("Studio/actors.py").read())
for j in range(3):
 new(128,96)
 c,h,s,g=[('915039','f99b43','542e39',Y),('396481','93def9','293253',A),('94354e','ff6852','492043','ffb732')][j]
 if j==0:
  for x in range(24,112,12):
   e(x,80,11,10,K);e(x,80,8,7,M);e(x,80,5,5,D);e(x,80,2,2,S)
  plate(10,62,107,14,c,h,s)
 elif j==1:
  for x in [26,101]:
   plate(x-11,23,22,47,M,S,D);b(x-8,70,16,5,A);b(x-5,73,10,6,W)
  p(c,10,36,4,6,48,29,79,29,123,6,115,40)
 else:
  for x in [22,98]:
   l(x,80,62,40,K,20);l(x,80,62,40,M,13);plate(x-13,75,31,16,c,h,D);e(x,64,12,12,s);e(x,64,7,7,h)
  for x in [35,87]:plate(x,3,9,38,M,S,D)
 plate(38,23,53,48,c,h,s);plate(47,15,36,14,M,S,D)
 for x in range(51,81,5):b(x,19,3,7,K)
 for x in [18,87]:
  plate(x,31,25,32,c,h,s)
  for y in range(39,59,5):b(x+5,y,16,3,K);b(x+6,y,13,1,h)
 for r,cl in [(24,K),(22,M),(20,S),(18,D),(15,K),(12,s),(9,g),(6,W)]:
  e(64,46,r,r,cl)
 for a in range(0,360,45):
  x=64+round(math.cos(math.radians(a))*20);y=46+round(math.sin(math.radians(a))*20)
  e(x,y,2,2,K);b(x,y-1,2,1,W)
 plate(4,48,28,13,M,S,D);b(4,51,4,7,g)
 exec(open("Studio/titans.py").read())
 edge().save('Source/art/boss%d'%j+'.png')
new(64,64);e(32,32,31,31,K);e(32,32,28,28,O);e(32,32,23,23,D);p(Y,35,6,13,36,29,36,24,57,51,25,35,25);save('icon')
for j,(sky,mid,end,far,near,lit,metal,hi) in enumerate([
('372d66','ed6556','ffca74','a64e58','532f48',Y,'514354','e39559'),
('173967','56adbe','e5fbef','6091b0','315270',A,'385574','b6faff'),
('151333','5d3077','fe5471','642552','321e48','ff4a73','483760','ff6b73')]):
 new(480,270)
 def rgb(c):return bytes.fromhex(c)
 for y in range(270):
  t=min(y/96,2)
  u,v=(sky,mid) if t<1 else (mid,end)
  b(0,y,480,1,tuple(round(a+(z-a)*(t if t<1 else t-1)) for a,z in zip(rgb(u),rgb(v))))
 if j==2:
  for _ in range(170):b(R(0,479),R(0,90),1,1,C([W,S,M]))
 for r,alpha in [(63,18),(51,33),(40,55),(34,255)]:
  layer=Image.new('RGBA',im.size);ImageDraw.Draw(layer).ellipse((330-r,95-r,330+r,95+r),(*rgb(['ffec95','eaffff','ff94a0'][j]),alpha));im.alpha_composite(layer)
 for _ in range(37):
  x=R(0,480);y=R(38,149)
  for n in range(5):b(x+R(-37,32),y+R(-4,4),R(8,63),R(1,3),C([mid,end]) if y>97 else mid)
 save('sky%d'%j)
 new(640,270)
 for x in range(0,640,12):
  y=R(117,165)
  if j==1:
   u=R(60,145)
   p(far,x-65,190,x,u,x+85,190);p('add7e2',x-24,u+30,x,u,x+27,u+28,x+5,u+16,x,u+24,x-5,u+17)
  else:
   if j==2:y-=R(0,60)
   w=R(14,32);b(x,y,w,180,far);b(x+5,y-7,8,7,far);b(x+7,y-23,1,20,far)
   for a in range(y+5,181,6):
    for k in range(x+2,x+w,6):
     if R(0,3)==1:b(k,a,3,2,lit)
 b(0,182,640,90,near)
 for _ in range(600):b(R(0,639),R(182,238),R(1,20),1,C([mid,far,near,near]))
 save('far%d'%j)
 new(640,270)
 for x in [45,257,514]:
  if j==0:
   y=R(70,112)
   for k in [x,x+26]:
    l(k,y,k-9,213,near,6);l(k,y,k+25,211,near,3)
   l(x-40,y,x+114,y,near,7);l(x-40,y,x+12,y-34,near,3);l(x+12,y-34,x+114,y,near,2);b(x+10,y-35,4,36,near);b(x-26,y-11,28,15,near)
   l(x+80,y,x+80,y+46,near);b(x+69,y+46,26,17,near)
  if j==2:
   y=R(38,85);b(x,y,49,190,near);b(x+6,y-14,37,18,near);b(x+7,y-9,32,2,lit)
   for i in range(7):b(x+4+i*6,y+8,3,R(13,86),far)
   for i in range(3):b(x+9,y+33+i*9,13,3,lit)
  if j==1:
   for q in range(x-45,x+98,12):
    y=R(90,170)
    for k in range(6):
     a=k*3+5;p(near,q,y+k*10,q-a,y+28+k*10,q+a,y+28+k*10)
     p('75abbf',q,y+k*10,q-a,y+25+k*10,q-3,y+13+k*10)
    b(q-2,y+55,4,98,near)
 for x in range(0,640,80):
  if j!=1:
   y=R(148,197);b(x,y,48,80,near);b(x+4,y-8,20,9,near);b(x+10,y-39,7,37,near)
   for i in range(3):b(x+10,y-36+i*9,7,2,far)
   for i in range(6):b(x+2+i*7,y+6,4,6,C([far,lit,far]))
  for k in range(80):
   for h0 in [0,5]:b(x+k,156+int(math.sin(k/80*math.pi)*15)+h0,1,1,near)
  b(x,148,4,86,near);b(x-2,149,8,2,lit)
 save('mid%d'%j)
 new(320,86)
 for x in range(0,320,40):
  b(x,0,40,52,K);plate(x,0,40,10,metal,hi,D);plate(x+1,12,38,31,metal,M,D)
  if x%80:
   for a in range(5):b(x+6,18+a*4,28,3,K);b(x+6,18+a*4,26,1,M)
  else:
   l(x+3,16,x+34,39,D,5);l(x+3,15,x+34,38,M,2);b(x+6,34,8,2,lit)
  for a in range(12):b(x+R(1,37),R(2,7),2,1,C([K,M,hi]))
  b(x,58,40,16,K);plate(x,58,40,13,metal,hi,D)
  for a in range(0,31,10):l(x+a+3,67,x+a+7,62,Y if j!=1 else A,3)
  p(D,x,74,x+10,84,x+29,84,x+39,74)
  b(x+11,76,18,3,K);b(x+14,76,12,1,lit)
 save('deck%d'%j)
new(64,64)
for r in range(31,0,-1):e(32,32,r,r,(255,255,255,int(210*(1-r/32)**2)))
save('glow')
new(96*7,10)
font=ImageFont.truetype('C:/Windows/Fonts/consolab.ttf',11)
for i in range(96):d.text((i*7,-2),chr(32+i),font=font,fill='white')
im=im.point(lambda a:255 if a>90 else 0);save('font')
new(240,105)
for word,sz,y,ca,cb in [('IRON',60,-3,W,'91aabf'),('REBELLION',46,48,'ffcb49','f13820')]:
 ft=ImageFont.truetype('C:/Windows/Fonts/impact.ttf',sz)
 for dy,co,w in [(4,K,3),(2,'783037',2),(0,K,2),(0,ca,0)]:
  d.text((7,y+dy),word,font=ft,fill=col(co),stroke_width=w,stroke_fill=col(co))
 for yy in range(y+int(sz*.6),y+sz):
  for xx in range(240):
   if im.getpixel((xx,yy))[:3]==tuple(rgb(ca)):b(xx,yy,1,1,cb)
for _ in range(160):
 x=R(8,189);y=R(8,90)
 if im.getpixel((x,y))[3]:b(x,y,R(1,3),1,D)
im=im.transform(im.size,Image.Transform.AFFINE,(1,.12,-11,0,1,0));save('logo')

for j in range(3):
 new(156,94)
 c,h,s,g=[('704151','bb6750','3a2943',Y),('325574','83b7ca','203654',A),('552846','9c3860','2d1f42','ff5070')][j]
 for x,y in [(2,60),(38,60),(21,26)]:
  plate(x,y,34,34,c,h,s)
  for a in range(6,29,5):b(x+a,y+7,2,22,s)
  l(x+3,y+28,x+28,y+4,s,4);l(x+4,y+28,x+29,y+4,h)
  b(x+6,y+5,7,3,g)
  if j==1:b(x,y,34,3,'d0ffff')
 for i in [87,128]:
  plate(i,45,17,49,c,h,s)
  b(i+3,19,10,26,s);b(i+4,18,3,26,h);plate(i,10,19,14,c,h,s)
  b(i+2,12,15,4,g)
 for a in range(3):
  l(95,30+a*5,137,30+a*5,s,3)
  l(96,29+a*5,137,29+a*5,h)
 plate(96,54,39,34,c,h,s)
 e(115,70,12,12,s);e(115,70,9,9,h);e(115,70,7,7,s)
 l(115,70,119,65,g,2)
 save('props%d'%j)
