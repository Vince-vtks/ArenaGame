"""Anatomical fragments, lens splashes and fluid decals for Carnage."""
import brood as b
from brood import np, Image, ImageDraw, ImageFilter, R, out, put, beast, pi, sin, cos, K, red, pink, bone, D, meat
from pathlib import Path
import json
sheet=Image.new("RGBA",(1536,96*17))
sizes=[0]*272
offsets=[0]*272
yy,xx=np.mgrid[:128,:128]
def piece(img,mask,index):
 data=np.array(img)
 cut=np.where(mask,255,0).astype('uint8')
 edge=(np.array(Image.fromarray(cut).filter(ImageFilter.MinFilter(5)))==0)&mask&(data[:,:,3]>0)
 data[~mask]=0
 for n,col in enumerate([(89,4,36,255),(254,45,46,255),(248,115,91,255),(168,13,39,255),(255,216,157,255)]):
  data[edge&((xx*17+yy*13+xx*yy)%5==n)]=col
 obj=Image.fromarray(data)
 assert obj.getbbox(),index
 x,y,u,v=obj.getbbox()
 offsets[index]=[(x+u)//2-64,(y+v)//2-84]
 obj=obj.crop(obj.getbbox())
 assert max(obj.size)<=95,(index,obj.size)
 sizes[index]=list(obj.size)
 sheet.alpha_composite(obj,((index%16)*96+48-obj.width//2,(index//16)*96+48-obj.height//2))
def fragments():
 for j in range(10):
  # Six cut planes intersect exposed tissues along a serrated edge.
  mid=[60,64,58,56,60,54,51,59,58,56][j]
  for k in range(7):
   pic=beast(j,5,(k,5)) if k<6 else beast(j,1)
   X=xx-(59 if k<6 else 64)
   Y=yy-mid-(4 if k<6 else 0)
   saw=(xx*7+yy*11+xx*yy)%5-2
   curve=[X,Y,Y+X*.82,Y+3,Y-.36*X,Y+X*.54,Y+6][k]
   plane=curve+saw+.87*np.sin((xx+yy)*.48)<0
   piece(pic,plane,j*24+k*2)
   piece(pic,~plane,j*24+k*2+1)
  pic=beast(j,1)
  # A separate set of radial breaks concentrates at the chest.
  seeds=[(64,mid-10),(50,mid+1),(80,mid+3),(56,mid+16),(74,mid+16),(64,mid+1)]
  sectors=np.argmin([(xx-x)**2+(yy-y)**2+(xx*13+yy*11+x*yy)%24 for x,y in seeds],axis=0)
  for n in range(6):piece(pic,sectors==n,j*24+14+n)
  piece(beast(j,59 if j<7 else 41),xx>=0,j*24+20)
  piece(beast(j,62 if j<7 else 46),xx>=0,j*24+21)
 for j in range(3):
  boss=Image.open(out/'aberrations.png').crop((0,j*128,128,(j+1)*128))
  seg=np.floor((np.arctan2(yy-64,xx-64)+pi+(xx*7+yy*17)%9*.012)*4/pi).astype('int')%8
  for i in range(8):piece(boss,seg==i,240+j*8+i)
 for k in range(8):
  b.canvas()
  for i in range(5):b.mass(55+R.randint(-3,4),60+R.randint(-3,3),R.randint(2,5),3,meat if k<5 else b.iron,red if k<5 else b.zinc)
  piece(b.outlined(),xx>=0,264+k)
 sheet.save(out/'remains.png')
 Path('Source/fragments.gd').write_text('extends RefCounted\nconst SIZE='+json.dumps(sizes)+'\nconst ORIGIN='+json.dumps(offsets)+'\n')
def paint():
 lens=Image.new("RGBA",(512,256))
 for k in range(8):
  mask=Image.new('L',(128,128));d=ImageDraw.Draw(mask)
  cx=R.randint(50,72);cy=R.randint(37,54)
  for i in range(34):
   a=R.random()*2*pi;r=R.random()**1.8*34
   x=cx+cos(a)*r;y=cy+sin(a)*r*.76
   rad=R.randint(6,23)*(1-r/58)
   d.ellipse((x-rad,y-rad*.86,x+rad,y+rad*.86),255)
  for i in range(29):
   a=R.random()*2*pi;r=R.randint(22,67)
   x=cx+cos(a)*r;y=cy+sin(a)*r*.81
   d.polygon([(cx-6*sin(a),cy+7*cos(a)),(x,y),(cx+7*sin(a),cy-7*cos(a))],255)
   for n in range(6):
    x+=R.randint(-8,8);y+=R.randint(-6,7)
    rad=R.choice([1,1,1,2,3])
    d.ellipse((x-rad,y-rad,x+rad,y+rad*1.35),255)
  for i in range(6):
   x=cx+R.randint(-17,17);v=R.randint(67,112)
   d.line([(x,cy),(x-1,v-13),(x,v)],255,R.randint(1,5));d.ellipse((x-2,v-3,x+2,v+3),255)
  alpha=np.array(mask)
  a=np.zeros((128,128,4),np.uint8)
  a[:,:,3]=alpha
  fill=alpha>0
  a[fill,:3]=(153,5,32)
  a[fill & (np.array(mask.filter(ImageFilter.MinFilter(13)))==0),:3]=(201,12,30)
  a[fill & (np.array(mask.filter(ImageFilter.MinFilter(5)))==0),:3]=(102,3,33)
  a[fill & (np.roll(alpha,1,axis=0)==0),:3]=(255,85,58)
  a[fill & (np.roll(alpha,-1,axis=0)==0),:3]=(71,5,34)
  lens.alpha_composite(Image.fromarray(a),(k%4*128,k//4*128))
 lens.save(out/'lens.png')
 b.canvas((288,18))
 for k in range(6):
  for i in range(24):
   x=k*48+R.randint(5,42);v=R.randint(1,6)
   b.oval(x,3,R.randint(2,5),2,R.choice([D,meat,red]))
   if i%4==0:b.line((x,4),(x,v*2+3),meat,R.randint(1,3))
   if i%3==0:b.line((x,2),(x+3,2),pink)
 b.im.save(out/"spill.png")

if __name__=="__main__":
 paint()
 fragments()
 print("Verified",sum(bool(v) for v in sizes),"nonempty fragments")

